// MUMUP ALPHA O — native C++17 port of unifiedDecision (Lean 4).
// Decision only. No DPLL/CDCL, external solver, or enumeration in solve().
// DIMACS input; optional checked arena audit and resource limits.
// Proof boundary: native execution checks the arena invariant, but this is
// not a machine-checked universal proof of C++ or compiler semantics.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <sstream>
#include <stdexcept>
#include <string>
#include <tuple>
#include <vector>
using Id = std::size_t;
using Lit = std::int64_t;
using Clause = std::vector<Lit>;
using CNF = std::vector<Clause>;
using Clock = std::chrono::steady_clock;
struct Limit : std::runtime_error { using std::runtime_error::runtime_error; };
struct Input { Id n; CNF f; };
struct Budget {
    Id maxNodes=0; std::uint64_t ms=0; bool audit=false;
    Clock::time_point start=Clock::now();
    std::uint64_t ticks=0;
    void check() { if (++ticks % 1024 == 0 && ms &&
        std::chrono::duration<double,std::milli>(Clock::now()-start).count() >= ms)
        throw Limit("time limit"); }
};
static Id var(Lit x) { return static_cast<Id>(x < 0 ? -x : x); }
static bool has(const Clause& c,Lit x) { return std::find(c.begin(),c.end(),x)!=c.end(); }
static CNF clean(const CNF& f, Budget& b) {
    CNF r; for (const auto& c:f) { bool taut=false; for (Lit x:c) {
        b.check(); if(has(c,-x)){taut=true;break;}}
        if(!taut)r.push_back(c); } return r;
}
// The same p,q,l ordering as findGlobalComplement / findGlobalEquality.
// Choosing the least partner is equivalent to List.finRange.find?.
static CNF pairReduce(const CNF& f,bool equal,Budget& b) {
    for(const auto& p:f)for(const auto& q:f){b.check();for(Lit i:p){
        if(i<=0||!has(q,-i))continue;
        Id best=0;
        for(Lit j:p){b.check();if(var(j)!=var(i)&&(equal?j<0:j>0)&&has(q,-j)
            &&(!best||var(j)<best))best=var(j);}
        if(best){CNF r=f;for(auto& c:r)for(Lit& x:c){b.check();if(var(x)==var(i)){
            Lit v=static_cast<Lit>(best);x=(x>0? v:-v);if(!equal)x=-x;}}
            return clean(r,b);}}}return f;
}
static CNF triangle(const CNF& f,Budget& b){
    CNF c=clean(f,b);
    struct Occ {Id p=0,q=0,pi=0,qi=0;};
    std::map<Id,Occ> occurrences;
    for(Id k=0;k<c.size();++k)for(Lit x:c[k]){b.check();auto& o=occurrences[var(x)];
        if(x>0){if(!o.p||o.pi!=k){++o.p;o.pi=k;}}
        else if(!o.q||o.qi!=k){++o.q;o.qi=k;}}
    for(auto [i,o]:occurrences)if(o.p==1&&o.q==1){
        Clause r;for(Lit x:c[o.pi])if(var(x)!=i)r.push_back(x);
        for(Lit x:c[o.qi])if(var(x)!=i)r.push_back(x);
        CNF out{r};for(Id k=0;k<c.size();++k)if(k!=o.pi&&k!=o.qi)out.push_back(c[k]);
        return clean(out,b);}return c;
}
static CNF unifiedReduction(const CNF& f,Budget& b){return triangle(pairReduce(pairReduce(f,false,b),true,b),b);}
struct Key {
    unsigned tag; Id a,b;
    bool operator<(const Key& x)const{return std::tie(tag,a,b)<std::tie(x.tag,x.a,x.b);}
    bool operator==(const Key& x)const{return tag==x.tag&&a==x.a&&b==x.b;}
};
class Arena {
    std::vector<Key> nodes;
    std::map<Key,Id> index;
    Budget& budget; Id n;
    static void require(bool h){if(!h)throw std::logic_error("arena invariant failure");}
    bool valid(Key k,Id id) const {
        switch(k.tag){case 0:return k.a<=1&&k.b==0;
        case 1:return k.a>=1&&k.a<=n&&k.b<=1;
        case 2:case 3:return k.a<id&&k.b<id;
        default:return false;}
    }
    Id intern(Key k){
        budget.check();require(valid(k,nodes.size()));require(index.size()==nodes.size());
        auto it=index.find(k);
        if(it!=index.end()){require(it->second<nodes.size()&&nodes[it->second]==k);return it->second;}
        if(budget.maxNodes&&nodes.size()>=budget.maxNodes)throw Limit("node limit");
        Id id=nodes.size();nodes.push_back(k);
        try { auto r=index.emplace(k,id);require(r.second&&r.first->second==id); }
        catch(...){nodes.pop_back();throw;}
        require(index.size()==nodes.size());return id;
    }
    Id constant(bool b){return intern({0,Id(b),0});}
    Id atom(Lit l){return intern({1,var(l),Id(l>0)});}
    Id smart(unsigned t,Id p,Id q){
        Key a=nodes.at(p),b=nodes.at(q);require(t==2||t==3);
        Id absorbing=(t==3); if(a.tag==0&&a.a==absorbing)return p;
        if(b.tag==0&&b.a==absorbing)return q;
        if(a.tag==0)return q;
        if(b.tag==0)return p;
        return intern({t,p,q});
    }
    Id compressed(unsigned t,Id p,Id q){
        budget.check();if(p==q)return p;Key a=nodes.at(p),b=nodes.at(q);
        if(a.tag==1&&b.tag==1&&a.a==b.a&&a.b!=b.b)return constant(t==3);
        return smart(t,p,q);
    }
    // Explicit stack simulates the exact recursive postorder tree traversal.
    // Shared subexpressions are revisited, as in Lean (no substitution memoization).
    Id rewrite(Id root,Id i,bool value,bool substitution){
        struct Frame{Id id,left;unsigned phase;};std::vector<Frame> stack{{root,0,0}};
        Id result=0;
        while(!stack.empty()){
            budget.check();auto& f=stack.back();Key k=nodes.at(f.id);
            if(k.tag<2){result=(substitution&&k.tag==1&&k.a==i)?constant(k.b?value:!value):f.id;stack.pop_back();}
            else if(f.phase==0){f.phase=1;stack.push_back({k.a,0,0});}
            else if(f.phase==1){f.left=result;f.phase=2;stack.push_back({k.b,0,0});}
            else{result=compressed(k.tag,f.left,result);stack.pop_back();}
        }return result;
    }
    bool evaluate(Id root,const std::vector<unsigned char>* assignment=nullptr){
        // Topological evaluation is extensionally identical to evalExpr.
        // Limit to IDs <= root: every edge points to a smaller ID.
        std::vector<unsigned char> values(root+1);
        for(Id j=0;j<=root;++j){budget.check();Key k=nodes[j];switch(k.tag){
            case 0:values[j]=k.a;break;
            case 1:values[j]=(assignment?bool(assignment->at(k.a)):false)==bool(k.b);break;
            case 2:values[j]=values[k.a]&&values[k.b];break;
            case 3:values[j]=values[k.a]||values[k.b];break;
            default:throw std::logic_error("bad tag");}}
        return values[root];
    }
public:
    Arena(Id variables,Budget& b):budget(b),n(variables){}
    void checkInvariant() const {
        require(index.size()==nodes.size());
        for(Id j=0;j<nodes.size();++j){Key k=nodes[j];require(valid(k,j));auto it=index.find(k);
            require(it!=index.end()&&it->second==j);}
    }
    Id build(const CNF& f){Id root=constant(true);
        for(auto c=f.rbegin();c!=f.rend();++c){Id r=constant(false);
            for(auto l=c->rbegin();l!=c->rend();++l)r=smart(3,atom(*l),r);
            root=smart(2,r,root);}return root;}
    Id compress(Id e){return rewrite(e,0,false,false);}
    Id project(Id e,Id i){Id p=rewrite(e,i,false,true),q=rewrite(e,i,true,true);return compressed(3,p,q);}
    bool decide(const CNF& f){Id e=compress(build(f));if(budget.audit)checkInvariant();
        for(Id i=1;i<=n;++i){e=project(e,i);if(budget.audit)checkInvariant();}
        checkInvariant();return evaluate(e);}
};
static bool solve(const Input& in,Budget& b){
    CNF reduced=unifiedReduction(in.f,b);
    // Both branches of Lean unifiedDecision are compressedDecision phi.
    Arena red(in.n,b);bool test=red.decide(reduced);
    Arena orig(in.n,b);if(test)return orig.decide(in.f);else return orig.decide(in.f);
}
static Input readDimacs(std::istream& s){
    std::string line;Input in{0,{}};bool header=false;Id m=0;Clause c;
    while(std::getline(s,line)){std::istringstream ss(line);std::string token;if(!(ss>>token)||token=="c")continue;
        if(token=="p"){std::string fmt,extra;Lit nn,mm;if(header||!(ss>>fmt>>nn>>mm)||fmt!="cnf"||nn<0||mm<0||(ss>>extra))throw std::runtime_error("invalid DIMACS header");
            if(static_cast<std::uint64_t>(nn)>=std::numeric_limits<Id>::max()||static_cast<std::uint64_t>(mm)>std::numeric_limits<Id>::max())throw std::runtime_error("header exceeds native size");
            in.n=static_cast<Id>(nn);m=static_cast<Id>(mm);header=true;continue;}
        if(!header)throw std::runtime_error("missing p cnf header");
        do {std::size_t end=0;Lit x=std::stoll(token,&end);if(end!=token.size())throw std::runtime_error("bad literal");
            if(x==0){if(in.f.size()>=m)throw std::runtime_error("too many clauses");in.f.push_back(std::move(c));c.clear();}
            else{if(x==std::numeric_limits<Lit>::min()||var(x)>in.n)throw std::runtime_error("literal out of range");c.push_back(x);}
        }while(ss>>token);
    }if(!header||!c.empty()||in.f.size()!=m)throw std::runtime_error("missing header, clause terminator or clause count mismatch");return in;
}
// Independent reference oracle used ONLY by --self-test, never by solve().
static bool reference(const Input& in){for(std::uint64_t a=0;a<(1ULL<<in.n);++a){bool all=true;
    for(auto& c:in.f){bool any=false;for(Lit l:c)any|=bool((a>>(var(l)-1))&1)==(l>0);if(!any){all=false;break;}}if(all)return true;}return false;}
static void selfTest(){std::uint64_t total=0;for(Id n=0;n<=4;++n){std::vector<Clause> clauses(1);for(Id i=1;i<=n;++i){auto old=clauses;for(auto c:old){c.push_back(Lit(i));clauses.push_back(c);c.back()=-Lit(i);clauses.push_back(c);}}
    auto test=[&](CNF f){Input x{n,std::move(f)};Budget b;b.audit=true;if(solve(x,b)!=reference(x))throw std::logic_error("self-test mismatch");++total;};
    test({});for(auto& a:clauses){test({a});for(auto& b:clauses){test({a,b});for(auto& c:clauses)test({a,b,c});}}}
    std::cout<<"c self-test: "<<total<<" formulas; 0 mismatches; arena checks passed\n";}
int main(int argc,char**argv){try{Budget b;std::string path;for(int i=1;i<argc;++i){std::string a=argv[i];
    if(a=="--self-test"){selfTest();return 0;}if(a=="--audit"){b.audit=true;continue;}
    if(a=="--help"){std::cout<<"Usage: mumup [--audit] [--max-nodes N] [--timeout-ms N] [input.cnf|-]\n       mumup --self-test\n";return 0;}
    if(a=="--max-nodes"||a=="--timeout-ms"){if(++i>=argc)throw std::runtime_error("missing limit");std::string v=argv[i];if(v.empty()||v.find_first_not_of("0123456789")!=std::string::npos)throw std::runtime_error("invalid limit");auto k=std::stoull(v);if(a=="--max-nodes"){if(k>std::numeric_limits<Id>::max())throw std::runtime_error("limit too large");b.maxNodes=Id(k);}else b.ms=k;continue;}
    if(!path.empty())throw std::runtime_error("only one input path supported");
    path=a;}
    Input in;if(path.empty()||path=="-")in=readDimacs(std::cin);else{std::ifstream f(path);if(!f)throw std::runtime_error("cannot open input");in=readDimacs(f);}
    b.start=Clock::now();bool sat=solve(in,b);std::cout<<(sat?"s SATISFIABLE\n":"s UNSATISFIABLE\n");return sat?10:20;
    }catch(const Limit& e){std::cout<<"c "<<e.what()<<"\ns UNKNOWN\n";return 0;}catch(const std::bad_alloc&){std::cout<<"c memory exhausted\ns UNKNOWN\n";return 0;}catch(const std::exception& e){std::cerr<<"error: "<<e.what()<<'\n';return 1;}}
