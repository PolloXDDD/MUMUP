#!/usr/bin/env python3
"""Produce typed Lean syntax for the exact C++17 subset in MUMUP_solver.cpp.

This is an untrusted producer. The Lean printer and token checks use an
independent path back to the source. Refuse constructs outside the fragment.
"""
from pathlib import Path
from hashlib import sha256
import json,re,sys
import tree_sitter as ts, tree_sitter_cpp as cpp
root=Path(__file__).resolve().parents[1]
source=(root/'MUMUP_solver.cpp').read_bytes()
if sha256(source).hexdigest()!='b58a97822493a88887026121f569a2d74aa52c5b3390a94948f0048e7efccfd2':
    sys.exit('Input changed. Revalidate the C++ translation unit.')
tree=ts.Parser(ts.Language(cpp.language())).parse(source)
if tree.root_node.has_error:sys.exit('C++ parse failed')
def check(b,e):
    if not b: raise ValueError(str(e))
def text(n):return n.text.decode()
def compact(n):return re.sub(r'\s+','',text(n))
def ch(n):return [x for x in n.named_children if x.type!='comment']
def field(n,f):return n.child_by_field_name(f)
def name(n):return compact(n).removeprefix('&')
def quote(s):return json.dumps(s)
def term(*xs):return '('+' '.join(xs)+')'
def seq(a,b):return a if b=='.skip' else f'(.seq {a}\n{b})'
def loc(g,x):
    for i,(y,t) in enumerate(g):
        if y==x:return (t,'(.up '*i+'.here'+')'*i)
    raise ValueError(f'Unbound {x} in {g}')
def local(g,x):
    t,l=loc(g,x)
    return t,term('.localVar',l)
def un(op,x,t):return t,term('.unary',op,x)
def binop(op,x,y,t):return t,term('.binary',op,x,y)
names={'pairReduce':'pair','unifiedReduction':'reduce','operator<':'less','operator==':'eq','checkInvariant':'invariant'}
ty={'Id':'num','unsigned':'num','Lit':'lit','bool':'bool','Key':'key','Clause':'clause','CNF':'cnf',
    'std::vector<Frame>':'stack','std::vector<unsignedchar>':'bytes','std::map<Id,Occ>':'table',
    'Budget':'budget','Input':'input','Arena':'instanceA','void':'unit'}
functions={}
sigs={}
def visit(n):
    if n.type=='function_definition' and n.start_point.row<155:
        decl=field(n,'declarator'); nm=compact(field(decl,'declarator'))
        if nm=='Arena':return
        key=names.get(nm,nm)
        args=[('*this','key')] if key in ['eq','less'] else []
        for p in ch(field(decl,'parameters')):
            v=name(field(p,'declarator')).removeprefix('*')
            args.append((v,ty[compact(field(p,'type'))] if v!='assignment' else 'assignment'))
        functions[key]=n
        sigs[key]=(args,ty[compact(field(n,'type'))])
        return
    for c in ch(n):visit(c)
visit(tree.root_node)
check(len(functions)==24,functions.keys())
def call(f,args):
    params,t=sigs[f]
    check(len(params)==len(args),(f,args))
    xs='.nil'
    for x in reversed(args):xs=term('.cons',x,xs)
    return t,term('.call','.'+f,xs)
def as_type(v,want):
    t,s=v
    if not want or t==want:return v
    code={('num','bool'):'.nz',('assignment','bool'):'.nonnull',('bool','num'):'.implicitNum'}
    check((t,want) in code,(t,s,want))
    return un(code[t,want],s,want)
def ex(n,g,want=None):
    return as_type(raw_ex(n,g,want),want)
def raw_ex(n,g,want):
    u=compact(n); typ=n.type
    def E(x,t=None):return ex(x,g,t)[1]
    if u.startswith('++ticks%1024'):return 'bool','(.zero .expired)'
    if u=='std::find(c.begin(),c.end(),x)!=c.end()':
        return binop('.findElt',local(g,'c')[1],local(g,'x')[1],'bool')
    if u=='std::tie(tag,a,b)<std::tie(x.tag,x.a,x.b)':
        return binop('.lessTuple',local(g,'*this')[1],local(g,'x')[1],'bool')
    if u in ['nodes.size()','index.size()','budget.maxNodes','budget.audit','budget']:
        t,op={'nodes.size()':('num','sizeNodes'),'index.size()':('num','sizeIndex'),
            'budget.maxNodes':('num','maxNodes'),'budget.audit':('bool','audit'),
            'budget':('budget','budget')}[u]
        return t,f'(.zero .{op})'
    if typ=='identifier':
        if u=='n':return 'num','(.zero .vars)'
        if u in ('tag','a','b') and ('*this','key') in g:
            return un('.'+u,local(g,'*this')[1],'num')
        return local(g,u)
    if typ in ['true','false']:return 'bool',f'(.zero (.bit {u}))'
    if typ=='number_literal':
        check(u in ['0','1','2','3'],u)
        return ('lit',f'(.zero (.int {u}))') if want=='lit' else ('num',f'(.zero (.num {u}))')
    if typ=='parenthesized_expression':
        t,x=ex(ch(n)[0],g)
        return un('.par',x,t)
    if typ=='pointer_expression':
        check(u=='*l',u);return un('.derefL',local(g,'l')[1],'lit')
    if typ=='unary_expression':
        op=text(field(n,'operator'));t,x=ex(field(n,'argument'),g)
        if op=='-':return un('.neg',x,'lit')
        check(op=='!',u)
        return un('.notB' if t=='bool' else '.notN',x,'bool')
    if typ=='binary_expression':
        op=text(field(n,'operator'));left,right=field(n,'left'),field(n,'right')
        if op in ['&&','||']:
            return 'bool',term('.conj' if op=='&&' else '.disj',E(left,'bool'),E(right,'bool'))
        a,x=ex(left,g)
        if a=='it':
            check(op=='!=' and compact(right)=='index.end()',u);return un('.hit',x,'bool')
        y=E(right,a)
        if a=='key':
            check(op=='==',u);return call('eq',[x,y])
        if op=='+':return binop('.plus',x,y,'num')
        opcodes={'==':'eq','!=':'ne','<':'lt','<=':'le','>':'gt','>=':'ge'}
        return binop('.'+opcodes[op]+{'num':'N','lit':'L','bool':'B'}[a],x,y,'bool')
    if typ=='conditional_expression':
        cond=E(field(n,'condition'),'bool');t,x=ex(field(n,'consequence'),g)
        return t,term('.ite',cond,x,E(field(n,'alternative'),t))
    if typ=='field_expression':
        a=field(n,'argument');t,x=ex(a,g)
        k=compact(field(n,'field'))
        if t=='key':return un('.'+k,x,'num')
        if t=='it':check(k=='second',u);return un('.itSecond',x,'num')
        if t=='insertion':return un('.'+k,x,'it' if k=='first' else 'bool')
        if t=='input':return un('.inN' if k=='n' else '.inF',x,'num' if k=='n' else 'cnf')
        if t=='ref':
            _,ref=binop('.frameAt',local(g,'stack')[1],x,'frame')
            return un('.'+('frameId' if k=='id' else k),ref,'num')
        if t=='occ':
            check(k in ('p','pi','q','qi'),u)
            return un(term('.ocCount' if len(k)==1 else '.ocLast','true' if k[0]=='p' else 'false'),x,'num')
    if typ=='subscript_expression':
        arg=field(n,'argument');i=E(ch(field(n,'indices'))[0],'num')
        if compact(arg)=='nodes':return un('.node',i,'key')
        t,x=ex(arg,g)
        if t=='bytes':return binop('.byte',x,i,'bool')
        if t=='cnf':return binop('.clause',x,i,'clause')
    if typ=='initializer_list':
        check(want in ('key','frame'),(u,want))
        return want,term('.'+want,*(E(x,'num') for x in ch(n)))
    if typ=='call_expression':
        f=field(n,'function');fn=compact(f);args=ch(field(n,'arguments'))
        if fn=='static_cast<Id>':return un('.toId',E(args[0],'lit'),'num')
        if fn=='static_cast<Lit>':return un('.toLit',E(args[0],'num'),'lit')
        if fn=='Id':return un('.fromBool',E(args[0],'bool'),'num')
        if fn=='bool':
            at,ax=ex(args[0],g)
            return un('.boolCopy' if at=='bool' else '.toBool',ax,'bool')
        if fn=='nodes.at':return un('.atNode',E(args[0],'num'),'key')
        if fn=='index.find':return un('.find',E(args[0],'key'),'it')
        if fn=='index.emplace':return binop('.ins',E(args[0],'key'),E(args[1],'num'),'insertion')
        if fn=='assignment->at':return binop('.bitAt',local(g,'assignment')[1],E(args[0],'num'),'bool')
        if fn=='stack.back':return un('.top',local(g,'stack')[1],'ref')
        if fn=='stack.empty':return un('.endStack',local(g,'stack')[1],'bool')
        if fn=='c.size':return un('.sizeF',local(g,'c')[1],'num')
        if fn in ('budget.check','b.check'):
            return 'unit',term('.tick',E(field(f,'argument'),'budget'))
        if fn=='evaluate' and len(args)==1:return 'bool',term('.evaluateDefault',E(args[0],'num'))
        key=names.get(fn,fn)
        params,_=sigs[key]
        return call(key,[E(x,p[1]) for x,p in zip(args,params,strict=True)])
    raise ValueError((n.start_point,typ,u))

def rhs(n,g,want=None):
    if n.type=='call_expression' and compact(field(n,'function')).endswith('.decide'):
        r=field(field(n,'function'),'argument'); ft=ch(field(n,'arguments'))[0]
        return 'bool',term('.decideOn',loc(g,compact(r))[1],ex(ft,g,'cnf')[1])
    t,v=ex(n,g,want)
    return t,term('.expr',v)

def stmts(ns,g,r):
    ns=[n for n in ns if n.type!='comment']
    if not ns:return '.skip'
    n,rest=ns[0],ns[1:]
    if n.type=='declaration':
        tyName=compact(field(n,'type'))
        bindings=[n.children[i] for i in range(len(n.children)) if n.field_name_for_child(i)=='declarator']
        def bind(j,g):
            if j==len(bindings):return stmts(rest,g,r)
            z=bindings[j]
            lhs=field(z,'declarator') if z.type=='init_declarator' else z
            x=name(lhs);v=field(z,'value')
            t=ty.get(tyName)
            style='normal' if j==0 else 'comma'
            if tyName=='auto':style='autoVar'
            check(all(key!=x for key,_ in g),('shadow',x,g))
            if lhs.type=='reference_declarator':
                style='reference'
                if v.type=='subscript_expression':
                    p=loc(g,compact(field(v,'argument')))[1]
                    k=ex(ch(field(v,'indices'))[0],g,'num')[1]
                    return f'(.entryRef {quote(x)} {p} {k}\n{bind(j+1,[(x,"occ")]+g)})'
            if v is None:
                style='implicitInit'
                init='(.expr (.zero .'+{'cnf':'emptyF','clause':'emptyC','table':'emptyMap'}[t]+'))'
            elif v.type=='argument_list':
                style='directInit'
                if t=='bytes':init=term('.expr',un('.initBytes',ex(ch(v)[0],g,'num')[1],'bytes')[1])
                elif t=='instanceA':
                    aa,bb=ch(v)
                    init=term('.expr',binop('.newArena',ex(aa,g,'num')[1],ex(bb,g,'budget')[1],t)[1])
                else: raise ValueError(tyName)
            elif v.type=='initializer_list':
                style='braces'
                code,elem={'cnf':('.singleC','clause'),'stack':('.initStack','frame')}[t]
                init=term('.expr',un(code,ex(ch(v)[0],g,elem)[1],t)[1])
            else:t,init=rhs(v,g,t)
            check(t is not None,(tyName,x))
            return f'(.decl (t := .{t}) .{style} {quote(x)} {init}\n{bind(j+1,[(x,t)]+g)})'
        return bind(0,g)
    return seq(stmt(n,g,r),stmts(rest,g,r))

def mutate(n,g):
    u=compact(n)
    def L(x):return loc(g,x)[1]
    def E(v,t):return ex(v,g,t)[1]
    if n.type=='call_expression':
        f=field(n,'function');fn=compact(f);args=ch(field(n,'arguments'))
        if fn in ('b.check','budget.check','require','checkInvariant'):return term('.call',E(n,'unit'))
        if fn=='nodes.push_back':return term('.pushNode',E(args[0],'key'))
        if fn=='nodes.pop_back':return '.popNode'
        if fn=='stack.pop_back':return term('.popFrame',L('stack'))
        if fn.endswith('.push_back'):
            x=compact(field(f,'argument')); t,v=loc(g,x)
            op,elem={'clause':('.pushLit','lit'),'cnf':('.pushC','clause'),'stack':('.pushFrame','frame')}[t]
            return term(op,v,E(args[0],elem))
    if n.type=='assignment_expression':
        a=field(n,'left');b=field(n,'right');x=compact(a)
        if a.type=='identifier':
            t,v=loc(g,x)
            return term('.assign',v,E(b,t))
        if x in ('f.left','f.phase'):
            return term('.frame',L('stack'),L('f'),'true' if x=='f.phase' else 'false',E(b,'num'))
        if x in ('o.pi','o.qi'):
            return term('.last',L('o'),'true' if x=='o.pi' else 'false',E(b,'num'))
        if a.type=='subscript_expression' and compact(field(a,'argument'))=='values':
            return term('.storeByte',L('values'),E(ch(field(a,'indices'))[0],'num'),E(b,'bool'))
    if u in ('++o.p','++o.q'):return term('.inc',L('o'),'true' if u=='++o.p' else 'false')
    raise ValueError((u,g))

# Name subtrees at loop boundaries without changing the surface syntax.
# This permits a modular proof of one iteration for arbitrary local states.
fragments=[]
def loopbody(n,g,r):
    body=stmt(n,g,r)
    name='body_'+str(n.start_point.row+1)+'_'+str(n.start_point.column+1)
    ctx='['+','.join(f'({quote(v)},.{t})' for v,t in g)+']'
    fragments.append(f'def {name} : Stmt {ctx} .{r} :=\n  '+body.replace('\n','\n  ')+'\n')
    return name

def stmt(n,g,r):
    typ=n.type;u=compact(n)
    def E(x,t):return ex(x,g,t)[1]
    def cond(t):return E(field(field(n,'condition'),'value'),t)
    def go(x):return stmt(x,g,r)
    if typ=='compound_statement':return term('.block',stmts(ch(n),g,r))
    if typ=='expression_statement':return term('.mut',mutate(ch(n)[0],g))
    if typ=='return_statement':return term('.ret',rhs(ch(n)[0],g,r)[1])
    if typ=='throw_statement':
        exname={'throwstd::logic_error("arenainvariantfailure");':'logic',
                'throwstd::logic_error("badtag");':'badTag','throwLimit("nodelimit");':'limit',
                'throwLimit("timelimit");':'timeout','throw;':'rethrow'}
        return term('.throwE','.'+exname[u])
    if typ=='struct_specifier':return term('.localType','.'+compact(field(n,'name')).lower())
    if typ=='break_statement':return '.brk'
    if typ=='continue_statement':return '.cont'
    if typ=='if_statement':
        a=field(n,'alternative')
        return term('.branch',cond('bool'),go(field(n,'consequence')),go(ch(a)[0]) if a else '.skip')
    if typ=='while_statement':return term('.whileDo',cond('bool'),loopbody(field(n,'body'),g,r))
    if typ=='try_statement':
        body,handle=ch(n)
        check(compact(handle)=='catch(...){nodes.pop_back();throw;}',u)
        return term('.tryRethrow',go(body),'.popNode')
    if typ=='switch_statement':
        cases=[];labels=[]
        for case in ch(field(n,'body')):
            tag=field(case,'value');labels.append(text(tag) if tag else 'default')
            cases.append(stmts(ch(case)[1 if tag else 0:],g,r))
        check(labels==['0','1','2','3','default'],labels)
        return term('.switch','true' if cases[2]=='.skip' else 'false',cond('num'),*cases)
    if typ=='for_range_loop':
        var=field(n,'declarator');x=name(var);src=field(n,'right');body=field(n,'body')
        if var.type=='structured_binding_declarator':
            i,o=map(text,ch(var))
            return term('.entries',quote(i),quote(o),loc(g,compact(src))[1],loopbody(body,[(o,'occ'),(i,'num')]+g,r))
        if u.startswith('for(auto&'):
            y=name(field(body,'declarator'))
            check(compact(field(body,'right'))==x and compact(field(body,'declarator'))=='&'+y,u)
            return term('.mutLits',quote(x),quote(y),loc(g,compact(src))[1],loopbody(field(body,'body'),[(y,'lit')]+g,r))
        ts,z=ex(src,g)
        tyout,op={'clause':('lit','.literals'),'cnf':('clause','.clauses')}[ts]
        return term('.iter',quote(x),term(op,z),loopbody(body,[(x,tyout)]+g,r))
    if typ=='for_statement':
        init=field(field(n,'initializer'),'declarator');x=name(field(init,'declarator'))
        test=field(n,'condition');v=compact(field(init,'value'))
        check(compact(field(test,'left'))==x and compact(field(n,'update'))=='++'+x,u)
        if v in ('0','1'):
            rel=compact(field(test,'operator'));z=E(field(test,'right'),'num')
            check(rel=='<=' or (rel=='<' and v=='0'),u)
            dom=term('.below',z) if rel=='<' else term('.through','true' if v=='1' else 'false',z)
            tyout='num'
        else:
            op,a,tyout={'f.rbegin()':('.revClauses','f','clause'),'c->rbegin()':('.revLits','c','lit')}[v]
            check(compact(field(test,'operator'))=='!=' and compact(field(test,'right'))==v.replace('rbegin','rend'),u)
            dom=term(op,local(g,a)[1])
        return term('.iter',quote(x),dom,loopbody(field(n,'body'),[(x,tyout)]+g,r))
    raise ValueError((typ,n.start_point,u[:60]))

def generate():
    out=['-- Generated from MUMUP_solver.cpp by scripts/frontend.py.','import Certificate.Cpp.Statement',
         'namespace MUMUP.Native.Cpp.Source','set_option maxRecDepth 8192','set_option maxHeartbeats 4000000','']
    for f,n in functions.items():
        fragments.clear()
        g,r=sigs[f]; body=stmt(field(n,'body'),g,r)
        out.extend(fragments)
        out.append(f'-- MUMUP_solver.cpp L{n.start_point.row+1}–{n.end_point.row+1}')
        out.append(f'def f_{f} : Stmt (Fn.args .{f}) .{r} :=\n  '+body.replace('\n','\n  ')+'\n')
    out.append('def program : Program')
    out.extend(f'  | .{f} => f_{f}' for f in functions)
    out+=['','end MUMUP.Native.Cpp.Source','']
    return '\n'.join(out)

def write(path,content):
    p=root/path
    if '--check' in sys.argv:
        if not p.is_file() or p.read_text()!=content:sys.exit(f'{p.name} stale')
    else:p.write_text(content)

if __name__=='__main__':
    write('Certificate/Cpp/Source.lean',generate())
    for key,n in functions.items():print(f'{n.start_point.row+1:3}-{n.end_point.row+1:3} {key}')
