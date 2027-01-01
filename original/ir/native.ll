; ModuleID = 'native_obligations.cpp'
source_filename = "native_obligations.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

module asm ".globl _ZSt21ios_base_library_initv"

%"class.std::basic_ostream" = type { ptr, %"class.std::basic_ios" }
%"class.std::basic_ios" = type { %"class.std::ios_base", ptr, i8, i8, ptr, ptr, ptr, ptr }
%"class.std::ios_base" = type { ptr, i64, i64, i32, i32, i32, ptr, %"struct.std::ios_base::_Words", [8 x %"struct.std::ios_base::_Words"], i32, ptr, %"class.std::locale" }
%"struct.std::ios_base::_Words" = type { ptr, i64 }
%"class.std::locale" = type { ptr }
%"class.std::basic_istream" = type { ptr, i64, %"class.std::basic_ios" }
%"class.std::vector" = type { %"struct.std::_Vector_base" }
%"struct.std::_Vector_base" = type { %"struct.std::_Vector_base<std::vector<long>, std::allocator<std::vector<long>>>::_Vector_impl" }
%"struct.std::_Vector_base<std::vector<long>, std::allocator<std::vector<long>>>::_Vector_impl" = type { %"struct.std::_Vector_base<std::vector<long>, std::allocator<std::vector<long>>>::_Vector_impl_data" }
%"struct.std::_Vector_base<std::vector<long>, std::allocator<std::vector<long>>>::_Vector_impl_data" = type { ptr, ptr, ptr }
%"class.std::vector.13" = type { %"struct.std::_Vector_base.14" }
%"struct.std::_Vector_base.14" = type { %"struct.std::_Vector_base<long, std::allocator<long>>::_Vector_impl" }
%"struct.std::_Vector_base<long, std::allocator<long>>::_Vector_impl" = type { %"struct.std::_Vector_base<long, std::allocator<long>>::_Vector_impl_data" }
%"struct.std::_Vector_base<long, std::allocator<long>>::_Vector_impl_data" = type { ptr, ptr, ptr }
%class.anon = type { ptr, ptr }
%struct.Budget = type { i64, i64, i8, %"class.std::chrono::time_point", i64 }
%"class.std::chrono::time_point" = type { %"class.std::chrono::duration" }
%"class.std::chrono::duration" = type { i64 }
%"class.std::__cxx11::basic_string" = type { %"struct.std::__cxx11::basic_string<char>::_Alloc_hider", i64, %union.anon }
%"struct.std::__cxx11::basic_string<char>::_Alloc_hider" = type { ptr }
%union.anon = type { i64, [8 x i8] }
%struct.Input = type { i64, %"class.std::vector" }
%"class.std::basic_ifstream" = type { %"class.std::basic_istream.base", %"class.std::basic_filebuf", %"class.std::basic_ios" }
%"class.std::basic_istream.base" = type { ptr, i64 }
%"class.std::basic_filebuf" = type { %"class.std::basic_streambuf", %union.pthread_mutex_t, %"class.std::__basic_file", i32, %struct.__mbstate_t, %struct.__mbstate_t, %struct.__mbstate_t, ptr, i64, i8, i8, i8, i8, ptr, ptr, i8, ptr, ptr, i64, ptr, ptr }
%"class.std::basic_streambuf" = type { ptr, ptr, ptr, ptr, ptr, ptr, ptr, %"class.std::locale" }
%union.pthread_mutex_t = type { %struct.__pthread_mutex_s }
%struct.__pthread_mutex_s = type { i32, i32, i32, i32, i32, i16, i16, %struct.__pthread_internal_list }
%struct.__pthread_internal_list = type { ptr, ptr }
%"class.std::__basic_file" = type <{ ptr, i8, [7 x i8] }>
%struct.__mbstate_t = type { i32, %union.anon.4 }
%union.anon.4 = type { i32 }
%"class.std::__cxx11::basic_istringstream" = type { %"class.std::basic_istream.base", %"class.std::__cxx11::basic_stringbuf", %"class.std::basic_ios" }
%"class.std::__cxx11::basic_stringbuf" = type { %"class.std::basic_streambuf", i32, %"class.std::__cxx11::basic_string" }
%"class.std::map.28" = type { %"class.std::_Rb_tree.29" }
%"class.std::_Rb_tree.29" = type { %"struct.std::_Rb_tree<unsigned long, std::pair<const unsigned long, Occ>, std::_Select1st<std::pair<const unsigned long, Occ>>, std::less<unsigned long>>::_Rb_tree_impl" }
%"struct.std::_Rb_tree<unsigned long, std::pair<const unsigned long, Occ>, std::_Select1st<std::pair<const unsigned long, Occ>>, std::less<unsigned long>>::_Rb_tree_impl" = type { [8 x i8], %"struct.std::_Rb_tree_header" }
%"struct.std::_Rb_tree_header" = type { %"struct.std::_Rb_tree_node_base", i64 }
%"struct.std::_Rb_tree_node_base" = type { i32, ptr, ptr, ptr }
%class.Arena = type { %"class.std::vector.5", %"class.std::map", ptr, i64 }
%"class.std::vector.5" = type { %"struct.std::_Vector_base.6" }
%"struct.std::_Vector_base.6" = type { %"struct.std::_Vector_base<Key, std::allocator<Key>>::_Vector_impl" }
%"struct.std::_Vector_base<Key, std::allocator<Key>>::_Vector_impl" = type { %"struct.std::_Vector_base<Key, std::allocator<Key>>::_Vector_impl_data" }
%"struct.std::_Vector_base<Key, std::allocator<Key>>::_Vector_impl_data" = type { ptr, ptr, ptr }
%"class.std::map" = type { %"class.std::_Rb_tree" }
%"class.std::_Rb_tree" = type { %"struct.std::_Rb_tree<Key, std::pair<const Key, unsigned long>, std::_Select1st<std::pair<const Key, unsigned long>>, std::less<Key>>::_Rb_tree_impl" }
%"struct.std::_Rb_tree<Key, std::pair<const Key, unsigned long>, std::_Select1st<std::pair<const Key, unsigned long>>, std::less<Key>>::_Rb_tree_impl" = type { [8 x i8], %"struct.std::_Rb_tree_header" }
%struct.Key = type { i32, i64, i64 }
%struct.Frame = type { i64, i64, i32 }

$_ZN5InputD2Ev = comdat any

$__clang_call_terminate = comdat any

$_ZNSt6vectorIS_IlSaIlEESaIS1_EEC2ERKS3_ = comdat any

$_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev = comdat any

$_ZSt8_DestroyIPSt6vectorIlSaIlEEEvT_S4_ = comdat any

$_ZSt16__do_uninit_copyIN9__gnu_cxx17__normal_iteratorIPKSt6vectorIlSaIlEES2_IS4_SaIS4_EEEEPS4_ET0_T_SC_SB_ = comdat any

$_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJRKS1_EEEvDpOT_ = comdat any

$_ZSt16__do_uninit_copyIPKSt6vectorIlSaIlEEPS2_ET0_T_S7_S6_ = comdat any

$_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJS1_EEEvDpOT_ = comdat any

$_ZN5Arena6decideERKSt6vectorIS0_IlSaIlEESaIS2_EE = comdat any

$_ZN5ArenaD2Ev = comdat any

$_ZN6Budget5checkEv = comdat any

$_ZN5LimitCI2St13runtime_errorEPKc = comdat any

$_ZN5LimitD0Ev = comdat any

$_ZN5Arena5buildERKSt6vectorIS0_IlSaIlEESaIS2_EE = comdat any

$_ZNK5Arena14checkInvariantEv = comdat any

$_ZN5Arena8evaluateEmPKSt6vectorIhSaIhEE = comdat any

$_ZN5Arena7rewriteEmmbb = comdat any

$_ZN5Arena10compressedEjmm = comdat any

$_ZN5Arena6internE3Key = comdat any

$_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE22_M_emplace_hint_uniqueIJRS0_RmEEESt17_Rb_tree_iteratorIS3_ESt23_Rb_tree_const_iteratorIS3_EDpOT_ = comdat any

$_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS3_ERS2_ = comdat any

$_ZN5Arena5smartEjmm = comdat any

$_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE8_M_eraseEPSt13_Rb_tree_nodeIS3_E = comdat any

$_ZTS5Limit = comdat any

$_ZTI5Limit = comdat any

$_ZTV5Limit = comdat any

@_ZTVN10__cxxabiv120__si_class_type_infoE = external global [0 x ptr]
@_ZTS5Limit = linkonce_odr dso_local constant [7 x i8] c"5Limit\00", comdat, align 1
@_ZTISt13runtime_error = external constant ptr
@_ZTI5Limit = linkonce_odr dso_local constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTS5Limit, ptr @_ZTISt13runtime_error }, comdat, align 8
@_ZTISt9bad_alloc = external constant ptr
@_ZTISt9exception = external constant ptr
@.str = private unnamed_addr constant [12 x i8] c"--self-test\00", align 1
@.str.1 = private unnamed_addr constant [8 x i8] c"--audit\00", align 1
@.str.2 = private unnamed_addr constant [7 x i8] c"--help\00", align 1
@_ZSt4cout = external global %"class.std::basic_ostream", align 8
@.str.3 = private unnamed_addr constant [96 x i8] c"Usage: mumup [--audit] [--max-nodes N] [--timeout-ms N] [input.cnf|-]\0A       mumup --self-test\0A\00", align 1
@.str.4 = private unnamed_addr constant [12 x i8] c"--max-nodes\00", align 1
@.str.5 = private unnamed_addr constant [13 x i8] c"--timeout-ms\00", align 1
@.str.6 = private unnamed_addr constant [14 x i8] c"missing limit\00", align 1
@.str.7 = private unnamed_addr constant [11 x i8] c"0123456789\00", align 1
@.str.8 = private unnamed_addr constant [14 x i8] c"invalid limit\00", align 1
@.str.10 = private unnamed_addr constant [30 x i8] c"only one input path supported\00", align 1
@_ZSt3cin = external global %"class.std::basic_istream", align 8
@.str.12 = private unnamed_addr constant [18 x i8] c"cannot open input\00", align 1
@.str.13 = private unnamed_addr constant [15 x i8] c"s SATISFIABLE\0A\00", align 1
@.str.14 = private unnamed_addr constant [17 x i8] c"s UNSATISFIABLE\0A\00", align 1
@_ZSt4cerr = external global %"class.std::basic_ostream", align 8
@.str.15 = private unnamed_addr constant [8 x i8] c"error: \00", align 1
@.str.16 = private unnamed_addr constant [30 x i8] c"c memory exhausted\0As UNKNOWN\0A\00", align 1
@.str.17 = private unnamed_addr constant [3 x i8] c"c \00", align 1
@.str.18 = private unnamed_addr constant [12 x i8] c"\0As UNKNOWN\0A\00", align 1
@.str.19 = private unnamed_addr constant [14 x i8] c"c self-test: \00", align 1
@.str.20 = private unnamed_addr constant [46 x i8] c" formulas; 0 mismatches; arena checks passed\0A\00", align 1
@.str.21 = private unnamed_addr constant [49 x i8] c"cannot create std::vector larger than max_size()\00", align 1
@.str.22 = private unnamed_addr constant [26 x i8] c"vector::_M_realloc_append\00", align 1
@.str.23 = private unnamed_addr constant [19 x i8] c"self-test mismatch\00", align 1
@_ZTISt11logic_error = external constant ptr
@.str.24 = private unnamed_addr constant [7 x i8] c"stoull\00", align 1
@.str.27 = private unnamed_addr constant [4 x i8] c"cnf\00", align 1
@.str.28 = private unnamed_addr constant [22 x i8] c"invalid DIMACS header\00", align 1
@.str.29 = private unnamed_addr constant [27 x i8] c"header exceeds native size\00", align 1
@.str.30 = private unnamed_addr constant [21 x i8] c"missing p cnf header\00", align 1
@.str.31 = private unnamed_addr constant [12 x i8] c"bad literal\00", align 1
@.str.32 = private unnamed_addr constant [17 x i8] c"too many clauses\00", align 1
@.str.33 = private unnamed_addr constant [21 x i8] c"literal out of range\00", align 1
@.str.34 = private unnamed_addr constant [59 x i8] c"missing header, clause terminator or clause count mismatch\00", align 1
@_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE = external unnamed_addr constant [4 x ptr], align 8
@_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE = external unnamed_addr constant { [16 x ptr] }, align 8
@_ZTVSt15basic_streambufIcSt11char_traitsIcEE = external unnamed_addr constant { [16 x ptr] }, align 8
@.str.35 = private unnamed_addr constant [50 x i8] c"basic_string: construction from null is not valid\00", align 1
@.str.36 = private unnamed_addr constant [6 x i8] c"stoll\00", align 1
@.str.37 = private unnamed_addr constant [11 x i8] c"time limit\00", align 1
@_ZTV5Limit = linkonce_odr dso_local unnamed_addr constant { [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTI5Limit, ptr @_ZNSt13runtime_errorD2Ev, ptr @_ZN5LimitD0Ev, ptr @_ZNKSt13runtime_error4whatEv] }, comdat, align 8
@.str.38 = private unnamed_addr constant [74 x i8] c"vector::_M_range_check: __n (which is %zu) >= this->size() (which is %zu)\00", align 1
@.str.39 = private unnamed_addr constant [11 x i8] c"node limit\00", align 1
@.str.40 = private unnamed_addr constant [24 x i8] c"arena invariant failure\00", align 1
@.str.41 = private unnamed_addr constant [8 x i8] c"bad tag\00", align 1
@_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE = external unnamed_addr constant [4 x ptr], align 8

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z10mumup_mainiPPc(i32 noundef %0, ptr nocapture noundef readonly %1) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca %"class.std::vector", align 8
  %8 = alloca %"class.std::vector.13", align 8
  %9 = alloca %class.anon, align 8
  %10 = alloca %"class.std::vector", align 8
  %11 = alloca %"class.std::vector", align 8
  %12 = alloca [1 x %"class.std::vector.13"], align 8
  %13 = alloca %"class.std::vector", align 8
  %14 = alloca [2 x %"class.std::vector.13"], align 8
  %15 = alloca %"class.std::vector", align 8
  %16 = alloca [3 x %"class.std::vector.13"], align 8
  %17 = alloca i64, align 8
  %18 = alloca %struct.Budget, align 8
  %19 = alloca %"class.std::__cxx11::basic_string", align 8
  %20 = alloca %"class.std::__cxx11::basic_string", align 8
  %21 = alloca %"class.std::__cxx11::basic_string", align 8
  %22 = alloca %struct.Input, align 8
  %23 = alloca %struct.Input, align 8
  %24 = alloca %"class.std::basic_ifstream", align 8
  %25 = alloca %struct.Input, align 8
  call void @llvm.lifetime.start.p0(i64 40, ptr nonnull %18) #26
  %26 = getelementptr inbounds i8, ptr %18, i64 24
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(17) %18, i8 0, i64 17, i1 false)
  %27 = tail call i64 @_ZNSt6chrono3_V212steady_clock3nowEv() #26
  store i64 %27, ptr %26, align 8
  %28 = getelementptr inbounds i8, ptr %18, i64 32
  store i64 0, ptr %28, align 8, !tbaa !5
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %19) #26
  %29 = getelementptr inbounds i8, ptr %19, i64 16
  store ptr %29, ptr %19, align 8, !tbaa !13
  %30 = getelementptr inbounds i8, ptr %19, i64 8
  store i64 0, ptr %30, align 8, !tbaa !16
  store i8 0, ptr %29, align 8, !tbaa !18
  %31 = icmp sgt i32 %0, 1
  br i1 %31, label %34, label %32

32:                                               ; preds = %2
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %22) #26
  %33 = getelementptr inbounds i8, ptr %22, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %33, i8 0, i64 24, i1 false)
  br label %1093

34:                                               ; preds = %2
  %35 = getelementptr inbounds i8, ptr %20, i64 16
  %36 = getelementptr inbounds i8, ptr %20, i64 8
  %37 = getelementptr inbounds i8, ptr %21, i64 16
  %38 = getelementptr inbounds i8, ptr %21, i64 8
  %39 = getelementptr inbounds i8, ptr %18, i64 8
  %40 = getelementptr inbounds i8, ptr %18, i64 16
  %41 = getelementptr inbounds i8, ptr %7, i64 8
  %42 = getelementptr inbounds i8, ptr %7, i64 16
  %43 = getelementptr inbounds i8, ptr %8, i64 8
  %44 = getelementptr inbounds i8, ptr %8, i64 16
  %45 = getelementptr inbounds i8, ptr %9, i64 8
  %46 = getelementptr inbounds i8, ptr %10, i64 8
  %47 = getelementptr inbounds i8, ptr %10, i64 16
  %48 = getelementptr inbounds i8, ptr %12, i64 8
  %49 = getelementptr inbounds i8, ptr %12, i64 16
  %50 = getelementptr inbounds i8, ptr %12, i64 24
  %51 = getelementptr inbounds i8, ptr %11, i64 16
  %52 = getelementptr inbounds i8, ptr %11, i64 8
  %53 = getelementptr inbounds i8, ptr %14, i64 8
  %54 = getelementptr inbounds i8, ptr %14, i64 16
  %55 = getelementptr inbounds i8, ptr %14, i64 24
  %56 = getelementptr inbounds i8, ptr %14, i64 32
  %57 = getelementptr inbounds i8, ptr %14, i64 40
  %58 = getelementptr inbounds i8, ptr %14, i64 48
  %59 = getelementptr inbounds i8, ptr %13, i64 16
  %60 = getelementptr inbounds i8, ptr %13, i64 8
  %61 = getelementptr inbounds i8, ptr %16, i64 8
  %62 = getelementptr inbounds i8, ptr %16, i64 16
  %63 = getelementptr inbounds i8, ptr %16, i64 24
  %64 = getelementptr inbounds i8, ptr %16, i64 32
  %65 = getelementptr inbounds i8, ptr %16, i64 40
  %66 = getelementptr inbounds i8, ptr %16, i64 48
  %67 = getelementptr inbounds i8, ptr %16, i64 56
  %68 = getelementptr inbounds i8, ptr %16, i64 64
  %69 = getelementptr inbounds i8, ptr %16, i64 72
  %70 = getelementptr inbounds i8, ptr %15, i64 16
  %71 = getelementptr inbounds i8, ptr %15, i64 8
  br label %72

72:                                               ; preds = %34, %1071
  %73 = phi i32 [ 1, %34 ], [ %1072, %1071 ]
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %20) #26
  %74 = sext i32 %73 to i64
  %75 = getelementptr inbounds ptr, ptr %1, i64 %74
  %76 = load ptr, ptr %75, align 8, !tbaa !19
  store ptr %35, ptr %20, align 8, !tbaa !13
  %77 = icmp eq ptr %76, null
  br i1 %77, label %78, label %80

78:                                               ; preds = %72
  invoke void @_ZSt19__throw_logic_errorPKc(ptr noundef nonnull @.str.35) #27
          to label %79 unwind label %925

79:                                               ; preds = %78
  unreachable

80:                                               ; preds = %72
  %81 = call noundef i64 @strlen(ptr noundef nonnull dereferenceable(1) %76) #26
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %17) #26
  store i64 %81, ptr %17, align 8, !tbaa !20
  %82 = icmp ugt i64 %81, 15
  br i1 %82, label %83, label %87

83:                                               ; preds = %80
  %84 = invoke noundef ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm(ptr noundef nonnull align 8 dereferenceable(32) %20, ptr noundef nonnull align 8 dereferenceable(8) %17, i64 noundef 0)
          to label %85 unwind label %923

85:                                               ; preds = %83
  store ptr %84, ptr %20, align 8, !tbaa !21
  %86 = load i64, ptr %17, align 8, !tbaa !20
  store i64 %86, ptr %35, align 8, !tbaa !18
  br label %87

87:                                               ; preds = %85, %80
  %88 = phi ptr [ %84, %85 ], [ %35, %80 ]
  switch i64 %81, label %91 [
    i64 1, label %89
    i64 0, label %92
  ]

89:                                               ; preds = %87
  %90 = load i8, ptr %76, align 1, !tbaa !18
  store i8 %90, ptr %88, align 1, !tbaa !18
  br label %92

91:                                               ; preds = %87
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %88, ptr nonnull align 1 %76, i64 %81, i1 false)
  br label %92

92:                                               ; preds = %91, %89, %87
  %93 = load i64, ptr %17, align 8, !tbaa !20
  store i64 %93, ptr %36, align 8, !tbaa !16
  %94 = load ptr, ptr %20, align 8, !tbaa !21
  %95 = getelementptr inbounds i8, ptr %94, i64 %93
  store i8 0, ptr %95, align 1, !tbaa !18
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %17) #26
  %96 = load i64, ptr %36, align 8, !tbaa !16
  switch i64 %96, label %1048 [
    i64 11, label %97
    i64 7, label %933
    i64 6, label %938
    i64 12, label %947
  ]

97:                                               ; preds = %92
  %98 = load ptr, ptr %20, align 8, !tbaa !21
  %99 = call i32 @bcmp(ptr noundef nonnull dereferenceable(11) %98, ptr noundef nonnull dereferenceable(11) @.str, i64 11)
  %100 = icmp eq i32 %99, 0
  br i1 %100, label %101, label %944

101:                                              ; preds = %97
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %10)
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %11)
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %13)
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %15)
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %5) #26
  store i64 0, ptr %5, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %6) #26
  store i64 0, ptr %6, align 8, !tbaa !20
  br label %109

102:                                              ; preds = %416
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %6) #26
  %103 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l(ptr noundef nonnull align 8 dereferenceable(8) @_ZSt4cout, ptr noundef nonnull @.str.19, i64 noundef 13)
          to label %104 unwind label %929

104:                                              ; preds = %102
  %105 = load i64, ptr %5, align 8, !tbaa !20
  %106 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZNSo9_M_insertImEERSoT_(ptr noundef nonnull align 8 dereferenceable(8) @_ZSt4cout, i64 noundef %105)
          to label %107 unwind label %929

107:                                              ; preds = %104
  %108 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l(ptr noundef nonnull align 8 dereferenceable(8) %106, ptr noundef nonnull @.str.20, i64 noundef 45)
          to label %922 unwind label %929

109:                                              ; preds = %416, %101
  %110 = phi i64 [ 0, %101 ], [ %418, %416 ]
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %7) #26
  %111 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #28
          to label %112 unwind label %927

112:                                              ; preds = %109
  store ptr %111, ptr %7, align 8, !tbaa !22
  %113 = getelementptr inbounds i8, ptr %111, i64 24
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %111, i8 0, i64 24, i1 false)
  store ptr %113, ptr %42, align 8, !tbaa !24
  store ptr %113, ptr %41, align 8, !tbaa !25
  %114 = icmp eq i64 %110, 0
  br i1 %114, label %115, label %116

115:                                              ; preds = %158, %112
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %9) #26
  store ptr %6, ptr %9, align 8, !tbaa !19
  store ptr %5, ptr %45, align 8, !tbaa !19
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, i8 0, i64 24, i1 false)
  invoke fastcc void @"_ZZL8selfTestvENK3$_0clESt6vectorIS0_IlSaIlEESaIS2_EE"(ptr noundef nonnull align 8 dereferenceable(16) %9, ptr noundef nonnull %10)
          to label %360 unwind label %420

116:                                              ; preds = %112, %158
  %117 = phi i64 [ %159, %158 ], [ 1, %112 ]
  %118 = load ptr, ptr %41, align 8, !tbaa !25
  %119 = load ptr, ptr %7, align 8, !tbaa !22
  %120 = ptrtoint ptr %118 to i64
  %121 = ptrtoint ptr %119 to i64
  %122 = sub i64 %120, %121
  %123 = icmp eq ptr %118, %119
  br i1 %123, label %131, label %124

124:                                              ; preds = %116
  %125 = sdiv exact i64 %122, 24
  %126 = icmp ugt i64 %125, 384307168202282325
  br i1 %126, label %127, label %129, !prof !26

127:                                              ; preds = %124
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %128 unwind label %164

128:                                              ; preds = %127
  unreachable

129:                                              ; preds = %124
  %130 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %122) #28
          to label %131 unwind label %162

131:                                              ; preds = %129, %116
  %132 = phi ptr [ null, %116 ], [ %130, %129 ]
  %133 = invoke noundef ptr @_ZSt16__do_uninit_copyIN9__gnu_cxx17__normal_iteratorIPKSt6vectorIlSaIlEES2_IS4_SaIS4_EEEEPS4_ET0_T_SC_SB_(ptr %119, ptr %118, ptr noundef %132)
          to label %134 unwind label %138

134:                                              ; preds = %131
  %135 = icmp eq ptr %132, %133
  br i1 %135, label %155, label %136

136:                                              ; preds = %134
  %137 = sub nsw i64 0, %117
  br label %166

138:                                              ; preds = %131
  %139 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  %140 = icmp eq ptr %132, null
  br i1 %140, label %893, label %141

141:                                              ; preds = %138
  call void @_ZdlPvm(ptr noundef nonnull %132, i64 noundef %122) #30
  br label %893

142:                                              ; preds = %318, %152
  %143 = phi ptr [ %153, %152 ], [ %132, %318 ]
  %144 = load ptr, ptr %143, align 8, !tbaa !27
  %145 = icmp eq ptr %144, null
  br i1 %145, label %152, label %146

146:                                              ; preds = %142
  %147 = getelementptr inbounds i8, ptr %143, i64 16
  %148 = load ptr, ptr %147, align 8, !tbaa !29
  %149 = ptrtoint ptr %148 to i64
  %150 = ptrtoint ptr %144 to i64
  %151 = sub i64 %149, %150
  call void @_ZdlPvm(ptr noundef nonnull %144, i64 noundef %151) #30
  br label %152

152:                                              ; preds = %146, %142
  %153 = getelementptr inbounds i8, ptr %143, i64 24
  %154 = icmp eq ptr %153, %133
  br i1 %154, label %155, label %142, !llvm.loop !30

155:                                              ; preds = %152, %134
  %156 = icmp eq ptr %132, null
  br i1 %156, label %158, label %157

157:                                              ; preds = %155
  call void @_ZdlPvm(ptr noundef nonnull %132, i64 noundef %122) #30
  br label %158

158:                                              ; preds = %157, %155
  %159 = add i64 %117, 1
  %160 = load i64, ptr %6, align 8, !tbaa !20
  %161 = icmp ugt i64 %159, %160
  br i1 %161, label %115, label %116, !llvm.loop !32

162:                                              ; preds = %129
  %163 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %893

164:                                              ; preds = %127
  %165 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %893

166:                                              ; preds = %318, %136
  %167 = phi ptr [ %132, %136 ], [ %319, %318 ]
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %8) #26
  %168 = getelementptr inbounds i8, ptr %167, i64 8
  %169 = load ptr, ptr %168, align 8, !tbaa !33
  %170 = load ptr, ptr %167, align 8, !tbaa !27
  %171 = ptrtoint ptr %169 to i64
  %172 = ptrtoint ptr %170 to i64
  %173 = sub i64 %171, %172
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %8, i8 0, i64 24, i1 false)
  %174 = icmp eq ptr %169, %170
  br i1 %174, label %184, label %175

175:                                              ; preds = %166
  %176 = icmp ugt i64 %173, 9223372036854775800
  br i1 %176, label %177, label %179, !prof !26

177:                                              ; preds = %175
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %178 unwind label %323

178:                                              ; preds = %177
  unreachable

179:                                              ; preds = %175
  %180 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %173) #28
          to label %181 unwind label %321

181:                                              ; preds = %179
  %182 = load ptr, ptr %168, align 8, !tbaa !19
  %183 = ptrtoint ptr %182 to i64
  br label %184

184:                                              ; preds = %181, %166
  %185 = phi i64 [ %183, %181 ], [ %171, %166 ]
  %186 = phi ptr [ %182, %181 ], [ %169, %166 ]
  %187 = phi ptr [ %180, %181 ], [ null, %166 ]
  store ptr %187, ptr %8, align 8, !tbaa !27
  store ptr %187, ptr %43, align 8, !tbaa !33
  %188 = getelementptr inbounds i8, ptr %187, i64 %173
  store ptr %188, ptr %44, align 8, !tbaa !29
  %189 = sub i64 %185, %172
  %190 = icmp sgt i64 %189, 8
  br i1 %190, label %191, label %192, !prof !34

191:                                              ; preds = %184
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %187, ptr align 8 %170, i64 %189, i1 false)
  br label %194

192:                                              ; preds = %184
  %193 = icmp eq i64 %189, 8
  br i1 %193, label %197, label %194

194:                                              ; preds = %192, %191
  %195 = getelementptr inbounds i8, ptr %187, i64 %189
  store ptr %195, ptr %43, align 8, !tbaa !33
  %196 = icmp eq ptr %186, %169
  br i1 %196, label %205, label %201

197:                                              ; preds = %192
  %198 = load i64, ptr %170, align 8, !tbaa !20
  store i64 %198, ptr %187, align 8, !tbaa !20
  %199 = getelementptr inbounds i8, ptr %187, i64 8
  store ptr %199, ptr %43, align 8, !tbaa !33
  %200 = icmp eq ptr %186, %169
  br i1 %200, label %209, label %201

201:                                              ; preds = %197, %194
  %202 = phi ptr [ %199, %197 ], [ %195, %194 ]
  %203 = getelementptr inbounds i8, ptr %187, i64 %189
  store i64 %117, ptr %202, align 8, !tbaa !20
  %204 = getelementptr inbounds i8, ptr %203, i64 8
  store ptr %204, ptr %43, align 8, !tbaa !33
  br label %229

205:                                              ; preds = %194
  %206 = icmp eq i64 %189, 9223372036854775800
  br i1 %206, label %207, label %209

207:                                              ; preds = %205
  invoke void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.22) #27
          to label %208 unwind label %327

208:                                              ; preds = %207
  unreachable

209:                                              ; preds = %205, %197
  %210 = ashr exact i64 %189, 3
  %211 = call i64 @llvm.umax.i64(i64 %210, i64 1)
  %212 = add nsw i64 %211, %210
  %213 = icmp ult i64 %212, %210
  %214 = call i64 @llvm.umin.i64(i64 %212, i64 1152921504606846975)
  %215 = select i1 %213, i64 1152921504606846975, i64 %214
  %216 = icmp ne i64 %215, 0
  call void @llvm.assume(i1 %216)
  %217 = shl nuw nsw i64 %215, 3
  %218 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %217) #28
          to label %219 unwind label %325

219:                                              ; preds = %209
  %220 = getelementptr inbounds i8, ptr %218, i64 %189
  store i64 %117, ptr %220, align 8, !tbaa !20
  %221 = icmp sgt i64 %189, 0
  br i1 %221, label %222, label %223

222:                                              ; preds = %219
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %218, ptr align 8 %187, i64 %189, i1 false)
  br label %223

223:                                              ; preds = %222, %219
  %224 = icmp eq ptr %187, null
  br i1 %224, label %226, label %225

225:                                              ; preds = %223
  call void @_ZdlPvm(ptr noundef nonnull %187, i64 noundef %189) #30
  br label %226

226:                                              ; preds = %225, %223
  %227 = getelementptr inbounds i8, ptr %220, i64 8
  store ptr %218, ptr %8, align 8, !tbaa !27
  store ptr %227, ptr %43, align 8, !tbaa !33
  %228 = getelementptr inbounds i64, ptr %218, i64 %215
  store ptr %228, ptr %44, align 8, !tbaa !29
  br label %229

229:                                              ; preds = %226, %201
  %230 = phi ptr [ %218, %226 ], [ %187, %201 ]
  %231 = phi ptr [ %227, %226 ], [ %204, %201 ]
  %232 = load ptr, ptr %41, align 8, !tbaa !25
  %233 = load ptr, ptr %42, align 8, !tbaa !24
  %234 = icmp eq ptr %232, %233
  br i1 %234, label %265, label %235

235:                                              ; preds = %229
  %236 = ptrtoint ptr %231 to i64
  %237 = ptrtoint ptr %230 to i64
  %238 = sub i64 %236, %237
  %239 = ashr exact i64 %238, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %232, i8 0, i64 24, i1 false)
  %240 = icmp eq ptr %231, %230
  br i1 %240, label %245, label %241

241:                                              ; preds = %235
  %242 = icmp ugt i64 %239, 1152921504606846975
  br i1 %242, label %283, label %243, !prof !26

243:                                              ; preds = %241
  %244 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %238) #28
          to label %245 unwind label %329

245:                                              ; preds = %243, %235
  %246 = phi ptr [ null, %235 ], [ %244, %243 ]
  store ptr %246, ptr %232, align 8, !tbaa !27
  %247 = getelementptr inbounds i8, ptr %232, i64 8
  store ptr %246, ptr %247, align 8, !tbaa !33
  %248 = getelementptr inbounds i64, ptr %246, i64 %239
  %249 = getelementptr inbounds i8, ptr %232, i64 16
  store ptr %248, ptr %249, align 8, !tbaa !29
  %250 = load ptr, ptr %8, align 8, !tbaa !19
  %251 = load ptr, ptr %43, align 8, !tbaa !19
  %252 = ptrtoint ptr %251 to i64
  %253 = ptrtoint ptr %250 to i64
  %254 = sub i64 %252, %253
  %255 = icmp sgt i64 %254, 8
  br i1 %255, label %256, label %257, !prof !34

256:                                              ; preds = %245
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %246, ptr align 8 %250, i64 %254, i1 false)
  br label %261

257:                                              ; preds = %245
  %258 = icmp eq i64 %254, 8
  br i1 %258, label %259, label %261

259:                                              ; preds = %257
  %260 = load i64, ptr %250, align 8, !tbaa !20
  store i64 %260, ptr %246, align 8, !tbaa !20
  br label %261

261:                                              ; preds = %259, %257, %256
  %262 = getelementptr inbounds i8, ptr %246, i64 %254
  store ptr %262, ptr %247, align 8, !tbaa !33
  %263 = load ptr, ptr %41, align 8, !tbaa !25
  %264 = getelementptr inbounds i8, ptr %263, i64 24
  store ptr %264, ptr %41, align 8, !tbaa !25
  br label %268

265:                                              ; preds = %229
  invoke void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJRKS1_EEEvDpOT_(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %8)
          to label %266 unwind label %329

266:                                              ; preds = %265
  %267 = load ptr, ptr %41, align 8, !tbaa !25
  br label %268

268:                                              ; preds = %266, %261
  %269 = phi ptr [ %267, %266 ], [ %264, %261 ]
  %270 = load ptr, ptr %43, align 8, !tbaa !19
  %271 = getelementptr inbounds i8, ptr %270, i64 -8
  store i64 %137, ptr %271, align 8, !tbaa !20
  %272 = load ptr, ptr %42, align 8, !tbaa !24
  %273 = icmp eq ptr %269, %272
  br i1 %273, label %307, label %274

274:                                              ; preds = %268
  %275 = load ptr, ptr %8, align 8, !tbaa !27
  %276 = ptrtoint ptr %270 to i64
  %277 = ptrtoint ptr %275 to i64
  %278 = sub i64 %276, %277
  %279 = ashr exact i64 %278, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %269, i8 0, i64 24, i1 false)
  %280 = icmp eq ptr %270, %275
  br i1 %280, label %287, label %281

281:                                              ; preds = %274
  %282 = icmp ugt i64 %279, 1152921504606846975
  br i1 %282, label %283, label %285, !prof !26

283:                                              ; preds = %281, %241
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %284 unwind label %331

284:                                              ; preds = %283
  unreachable

285:                                              ; preds = %281
  %286 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %278) #28
          to label %287 unwind label %329

287:                                              ; preds = %285, %274
  %288 = phi ptr [ null, %274 ], [ %286, %285 ]
  store ptr %288, ptr %269, align 8, !tbaa !27
  %289 = getelementptr inbounds i8, ptr %269, i64 8
  store ptr %288, ptr %289, align 8, !tbaa !33
  %290 = getelementptr inbounds i64, ptr %288, i64 %279
  %291 = getelementptr inbounds i8, ptr %269, i64 16
  store ptr %290, ptr %291, align 8, !tbaa !29
  %292 = load ptr, ptr %8, align 8, !tbaa !19
  %293 = load ptr, ptr %43, align 8, !tbaa !19
  %294 = ptrtoint ptr %293 to i64
  %295 = ptrtoint ptr %292 to i64
  %296 = sub i64 %294, %295
  %297 = icmp sgt i64 %296, 8
  br i1 %297, label %298, label %299, !prof !34

298:                                              ; preds = %287
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %288, ptr align 8 %292, i64 %296, i1 false)
  br label %303

299:                                              ; preds = %287
  %300 = icmp eq i64 %296, 8
  br i1 %300, label %301, label %303

301:                                              ; preds = %299
  %302 = load i64, ptr %292, align 8, !tbaa !20
  store i64 %302, ptr %288, align 8, !tbaa !20
  br label %303

303:                                              ; preds = %301, %299, %298
  %304 = getelementptr inbounds i8, ptr %288, i64 %296
  store ptr %304, ptr %289, align 8, !tbaa !33
  %305 = load ptr, ptr %41, align 8, !tbaa !25
  %306 = getelementptr inbounds i8, ptr %305, i64 24
  store ptr %306, ptr %41, align 8, !tbaa !25
  br label %310

307:                                              ; preds = %268
  invoke void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJRKS1_EEEvDpOT_(ptr noundef nonnull align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(24) %8)
          to label %308 unwind label %329

308:                                              ; preds = %307
  %309 = load ptr, ptr %8, align 8, !tbaa !27
  br label %310

310:                                              ; preds = %308, %303
  %311 = phi ptr [ %309, %308 ], [ %292, %303 ]
  %312 = icmp eq ptr %311, null
  br i1 %312, label %318, label %313

313:                                              ; preds = %310
  %314 = load ptr, ptr %44, align 8, !tbaa !29
  %315 = ptrtoint ptr %314 to i64
  %316 = ptrtoint ptr %311 to i64
  %317 = sub i64 %315, %316
  call void @_ZdlPvm(ptr noundef nonnull %311, i64 noundef %317) #30
  br label %318

318:                                              ; preds = %313, %310
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %8) #26
  %319 = getelementptr inbounds i8, ptr %167, i64 24
  %320 = icmp eq ptr %319, %133
  br i1 %320, label %142, label %166

321:                                              ; preds = %179
  %322 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %342

323:                                              ; preds = %177
  %324 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %342

325:                                              ; preds = %209
  %326 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %333

327:                                              ; preds = %207
  %328 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %333

329:                                              ; preds = %307, %285, %265, %243
  %330 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %333

331:                                              ; preds = %283
  %332 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %333

333:                                              ; preds = %331, %329, %327, %325
  %334 = phi { ptr, i32 } [ %326, %325 ], [ %328, %327 ], [ %330, %329 ], [ %332, %331 ]
  %335 = load ptr, ptr %8, align 8, !tbaa !27
  %336 = icmp eq ptr %335, null
  br i1 %336, label %342, label %337

337:                                              ; preds = %333
  %338 = load ptr, ptr %44, align 8, !tbaa !29
  %339 = ptrtoint ptr %338 to i64
  %340 = ptrtoint ptr %335 to i64
  %341 = sub i64 %339, %340
  call void @_ZdlPvm(ptr noundef nonnull %335, i64 noundef %341) #30
  br label %342

342:                                              ; preds = %337, %333, %323, %321
  %343 = phi { ptr, i32 } [ %334, %333 ], [ %334, %337 ], [ %322, %321 ], [ %324, %323 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %8) #26
  br label %344

344:                                              ; preds = %354, %342
  %345 = phi ptr [ %355, %354 ], [ %132, %342 ]
  %346 = load ptr, ptr %345, align 8, !tbaa !27
  %347 = icmp eq ptr %346, null
  br i1 %347, label %354, label %348

348:                                              ; preds = %344
  %349 = getelementptr inbounds i8, ptr %345, i64 16
  %350 = load ptr, ptr %349, align 8, !tbaa !29
  %351 = ptrtoint ptr %350 to i64
  %352 = ptrtoint ptr %346 to i64
  %353 = sub i64 %351, %352
  call void @_ZdlPvm(ptr noundef nonnull %346, i64 noundef %353) #30
  br label %354

354:                                              ; preds = %348, %344
  %355 = getelementptr inbounds i8, ptr %345, i64 24
  %356 = icmp eq ptr %355, %133
  br i1 %356, label %357, label %344, !llvm.loop !30

357:                                              ; preds = %354
  %358 = icmp eq ptr %132, null
  br i1 %358, label %893, label %359

359:                                              ; preds = %357
  call void @_ZdlPvm(ptr noundef nonnull %132, i64 noundef %122) #30
  br label %893

360:                                              ; preds = %115
  %361 = load ptr, ptr %10, align 8, !tbaa !22
  %362 = load ptr, ptr %46, align 8, !tbaa !25
  %363 = icmp eq ptr %361, %362
  br i1 %363, label %377, label %364

364:                                              ; preds = %360, %374
  %365 = phi ptr [ %375, %374 ], [ %361, %360 ]
  %366 = load ptr, ptr %365, align 8, !tbaa !27
  %367 = icmp eq ptr %366, null
  br i1 %367, label %374, label %368

368:                                              ; preds = %364
  %369 = getelementptr inbounds i8, ptr %365, i64 16
  %370 = load ptr, ptr %369, align 8, !tbaa !29
  %371 = ptrtoint ptr %370 to i64
  %372 = ptrtoint ptr %366 to i64
  %373 = sub i64 %371, %372
  call void @_ZdlPvm(ptr noundef nonnull %366, i64 noundef %373) #30
  br label %374

374:                                              ; preds = %368, %364
  %375 = getelementptr inbounds i8, ptr %365, i64 24
  %376 = icmp eq ptr %375, %362
  br i1 %376, label %377, label %364, !llvm.loop !30

377:                                              ; preds = %374, %360
  %378 = icmp eq ptr %361, null
  br i1 %378, label %384, label %379

379:                                              ; preds = %377
  %380 = load ptr, ptr %47, align 8, !tbaa !24
  %381 = ptrtoint ptr %380 to i64
  %382 = ptrtoint ptr %361 to i64
  %383 = sub i64 %381, %382
  call void @_ZdlPvm(ptr noundef nonnull %361, i64 noundef %383) #30
  br label %384

384:                                              ; preds = %379, %377
  %385 = load ptr, ptr %7, align 8, !tbaa !19
  %386 = load ptr, ptr %41, align 8, !tbaa !19
  %387 = icmp eq ptr %385, %386
  br i1 %387, label %388, label %422

388:                                              ; preds = %384
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %9) #26
  br label %408

389:                                              ; preds = %499
  %390 = load ptr, ptr %7, align 8, !tbaa !22
  %391 = load ptr, ptr %41, align 8, !tbaa !25
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %9) #26
  %392 = icmp eq ptr %390, %391
  br i1 %392, label %408, label %393

393:                                              ; preds = %389, %403
  %394 = phi ptr [ %404, %403 ], [ %390, %389 ]
  %395 = load ptr, ptr %394, align 8, !tbaa !27
  %396 = icmp eq ptr %395, null
  br i1 %396, label %403, label %397

397:                                              ; preds = %393
  %398 = getelementptr inbounds i8, ptr %394, i64 16
  %399 = load ptr, ptr %398, align 8, !tbaa !29
  %400 = ptrtoint ptr %399 to i64
  %401 = ptrtoint ptr %395 to i64
  %402 = sub i64 %400, %401
  call void @_ZdlPvm(ptr noundef nonnull %395, i64 noundef %402) #30
  br label %403

403:                                              ; preds = %397, %393
  %404 = getelementptr inbounds i8, ptr %394, i64 24
  %405 = icmp eq ptr %404, %391
  br i1 %405, label %406, label %393, !llvm.loop !30

406:                                              ; preds = %403
  %407 = load ptr, ptr %7, align 8, !tbaa !22
  br label %408

408:                                              ; preds = %406, %389, %388
  %409 = phi ptr [ %407, %406 ], [ %390, %389 ], [ %385, %388 ]
  %410 = icmp eq ptr %409, null
  br i1 %410, label %416, label %411

411:                                              ; preds = %408
  %412 = load ptr, ptr %42, align 8, !tbaa !24
  %413 = ptrtoint ptr %412 to i64
  %414 = ptrtoint ptr %409 to i64
  %415 = sub i64 %413, %414
  call void @_ZdlPvm(ptr noundef nonnull %409, i64 noundef %415) #30
  br label %416

416:                                              ; preds = %411, %408
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %7) #26
  %417 = load i64, ptr %6, align 8, !tbaa !20
  %418 = add i64 %417, 1
  store i64 %418, ptr %6, align 8, !tbaa !20
  %419 = icmp ult i64 %418, 5
  br i1 %419, label %109, label %102, !llvm.loop !35

420:                                              ; preds = %115
  %421 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %10) #26
  br label %891

422:                                              ; preds = %384, %499
  %423 = phi ptr [ %500, %499 ], [ %385, %384 ]
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %12) #26
  %424 = getelementptr inbounds i8, ptr %423, i64 8
  %425 = load ptr, ptr %424, align 8, !tbaa !33
  %426 = load ptr, ptr %423, align 8, !tbaa !27
  %427 = ptrtoint ptr %425 to i64
  %428 = ptrtoint ptr %426 to i64
  %429 = sub i64 %427, %428
  %430 = ashr exact i64 %429, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %12, i8 0, i64 24, i1 false)
  %431 = icmp eq ptr %425, %426
  br i1 %431, label %438, label %432

432:                                              ; preds = %422
  %433 = icmp ugt i64 %430, 1152921504606846975
  br i1 %433, label %434, label %436, !prof !26

434:                                              ; preds = %432
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %435 unwind label %504

435:                                              ; preds = %434
  unreachable

436:                                              ; preds = %432
  %437 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %429) #28
          to label %438 unwind label %502

438:                                              ; preds = %436, %422
  %439 = phi ptr [ null, %422 ], [ %437, %436 ]
  store ptr %439, ptr %12, align 8, !tbaa !27
  store ptr %439, ptr %48, align 8, !tbaa !33
  %440 = getelementptr inbounds i64, ptr %439, i64 %430
  store ptr %440, ptr %49, align 8, !tbaa !29
  %441 = load ptr, ptr %423, align 8, !tbaa !19
  %442 = load ptr, ptr %424, align 8, !tbaa !19
  %443 = ptrtoint ptr %442 to i64
  %444 = ptrtoint ptr %441 to i64
  %445 = sub i64 %443, %444
  %446 = icmp sgt i64 %445, 8
  br i1 %446, label %447, label %448, !prof !34

447:                                              ; preds = %438
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %439, ptr align 8 %441, i64 %445, i1 false)
  br label %452

448:                                              ; preds = %438
  %449 = icmp eq i64 %445, 8
  br i1 %449, label %450, label %452

450:                                              ; preds = %448
  %451 = load i64, ptr %441, align 8, !tbaa !20
  store i64 %451, ptr %439, align 8, !tbaa !20
  br label %452

452:                                              ; preds = %450, %448, %447
  %453 = getelementptr inbounds i8, ptr %439, i64 %445
  store ptr %453, ptr %48, align 8, !tbaa !33
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %11, i8 0, i64 24, i1 false)
  %454 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #28
          to label %457 unwind label %455

455:                                              ; preds = %452
  %456 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %508

457:                                              ; preds = %452
  store ptr %454, ptr %11, align 8, !tbaa !22
  %458 = getelementptr inbounds i8, ptr %454, i64 24
  store ptr %458, ptr %51, align 8, !tbaa !24
  %459 = invoke noundef ptr @_ZSt16__do_uninit_copyIPKSt6vectorIlSaIlEEPS2_ET0_T_S7_S6_(ptr noundef nonnull %12, ptr noundef nonnull %50, ptr noundef nonnull %454)
          to label %462 unwind label %460

460:                                              ; preds = %457
  %461 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @_ZdlPvm(ptr noundef nonnull %454, i64 noundef 24) #30
  br label %508

462:                                              ; preds = %457
  store ptr %459, ptr %52, align 8, !tbaa !25
  invoke fastcc void @"_ZZL8selfTestvENK3$_0clESt6vectorIS0_IlSaIlEESaIS2_EE"(ptr noundef nonnull align 8 dereferenceable(16) %9, ptr noundef nonnull %11)
          to label %463 unwind label %506

463:                                              ; preds = %462
  %464 = load ptr, ptr %11, align 8, !tbaa !22
  %465 = load ptr, ptr %52, align 8, !tbaa !25
  %466 = icmp eq ptr %464, %465
  br i1 %466, label %480, label %467

467:                                              ; preds = %463, %477
  %468 = phi ptr [ %478, %477 ], [ %464, %463 ]
  %469 = load ptr, ptr %468, align 8, !tbaa !27
  %470 = icmp eq ptr %469, null
  br i1 %470, label %477, label %471

471:                                              ; preds = %467
  %472 = getelementptr inbounds i8, ptr %468, i64 16
  %473 = load ptr, ptr %472, align 8, !tbaa !29
  %474 = ptrtoint ptr %473 to i64
  %475 = ptrtoint ptr %469 to i64
  %476 = sub i64 %474, %475
  call void @_ZdlPvm(ptr noundef nonnull %469, i64 noundef %476) #30
  br label %477

477:                                              ; preds = %471, %467
  %478 = getelementptr inbounds i8, ptr %468, i64 24
  %479 = icmp eq ptr %478, %465
  br i1 %479, label %480, label %467, !llvm.loop !30

480:                                              ; preds = %477, %463
  %481 = icmp eq ptr %464, null
  br i1 %481, label %487, label %482

482:                                              ; preds = %480
  %483 = load ptr, ptr %51, align 8, !tbaa !24
  %484 = ptrtoint ptr %483 to i64
  %485 = ptrtoint ptr %464 to i64
  %486 = sub i64 %484, %485
  call void @_ZdlPvm(ptr noundef nonnull %464, i64 noundef %486) #30
  br label %487

487:                                              ; preds = %482, %480
  %488 = load ptr, ptr %12, align 8, !tbaa !27
  %489 = icmp eq ptr %488, null
  br i1 %489, label %495, label %490

490:                                              ; preds = %487
  %491 = load ptr, ptr %49, align 8, !tbaa !29
  %492 = ptrtoint ptr %491 to i64
  %493 = ptrtoint ptr %488 to i64
  %494 = sub i64 %492, %493
  call void @_ZdlPvm(ptr noundef nonnull %488, i64 noundef %494) #30
  br label %495

495:                                              ; preds = %490, %487
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %12) #26
  %496 = load ptr, ptr %7, align 8, !tbaa !19
  %497 = load ptr, ptr %41, align 8, !tbaa !19
  %498 = icmp eq ptr %496, %497
  br i1 %498, label %499, label %519

499:                                              ; preds = %633, %495
  %500 = getelementptr inbounds i8, ptr %423, i64 24
  %501 = icmp eq ptr %500, %386
  br i1 %501, label %389, label %422

502:                                              ; preds = %436
  %503 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %517

504:                                              ; preds = %434
  %505 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %517

506:                                              ; preds = %462
  %507 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %11) #26
  br label %508

508:                                              ; preds = %506, %460, %455
  %509 = phi { ptr, i32 } [ %507, %506 ], [ %461, %460 ], [ %456, %455 ]
  %510 = load ptr, ptr %12, align 8, !tbaa !27
  %511 = icmp eq ptr %510, null
  br i1 %511, label %517, label %512

512:                                              ; preds = %508
  %513 = load ptr, ptr %49, align 8, !tbaa !29
  %514 = ptrtoint ptr %513 to i64
  %515 = ptrtoint ptr %510 to i64
  %516 = sub i64 %514, %515
  call void @_ZdlPvm(ptr noundef nonnull %510, i64 noundef %516) #30
  br label %517

517:                                              ; preds = %512, %508, %504, %502
  %518 = phi { ptr, i32 } [ %503, %502 ], [ %505, %504 ], [ %509, %508 ], [ %509, %512 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %12) #26
  br label %891

519:                                              ; preds = %495, %633
  %520 = phi ptr [ %634, %633 ], [ %496, %495 ]
  call void @llvm.lifetime.start.p0(i64 48, ptr nonnull %14) #26
  %521 = load ptr, ptr %424, align 8, !tbaa !33
  %522 = load ptr, ptr %423, align 8, !tbaa !27
  %523 = ptrtoint ptr %521 to i64
  %524 = ptrtoint ptr %522 to i64
  %525 = sub i64 %523, %524
  %526 = ashr exact i64 %525, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %14, i8 0, i64 24, i1 false)
  %527 = icmp eq ptr %521, %522
  br i1 %527, label %534, label %528

528:                                              ; preds = %519
  %529 = icmp ugt i64 %526, 1152921504606846975
  br i1 %529, label %530, label %532, !prof !26

530:                                              ; preds = %528
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %531 unwind label %638

531:                                              ; preds = %530
  unreachable

532:                                              ; preds = %528
  %533 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %525) #28
          to label %534 unwind label %636

534:                                              ; preds = %532, %519
  %535 = phi ptr [ null, %519 ], [ %533, %532 ]
  store ptr %535, ptr %14, align 8, !tbaa !27
  store ptr %535, ptr %53, align 8, !tbaa !33
  %536 = getelementptr inbounds i64, ptr %535, i64 %526
  store ptr %536, ptr %54, align 8, !tbaa !29
  %537 = load ptr, ptr %423, align 8, !tbaa !19
  %538 = load ptr, ptr %424, align 8, !tbaa !19
  %539 = ptrtoint ptr %538 to i64
  %540 = ptrtoint ptr %537 to i64
  %541 = sub i64 %539, %540
  %542 = icmp sgt i64 %541, 8
  br i1 %542, label %543, label %544, !prof !34

543:                                              ; preds = %534
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %535, ptr align 8 %537, i64 %541, i1 false)
  br label %548

544:                                              ; preds = %534
  %545 = icmp eq i64 %541, 8
  br i1 %545, label %546, label %548

546:                                              ; preds = %544
  %547 = load i64, ptr %537, align 8, !tbaa !20
  store i64 %547, ptr %535, align 8, !tbaa !20
  br label %548

548:                                              ; preds = %546, %544, %543
  %549 = getelementptr inbounds i8, ptr %535, i64 %541
  store ptr %549, ptr %53, align 8, !tbaa !33
  %550 = getelementptr inbounds i8, ptr %520, i64 8
  %551 = load ptr, ptr %550, align 8, !tbaa !33
  %552 = load ptr, ptr %520, align 8, !tbaa !27
  %553 = ptrtoint ptr %551 to i64
  %554 = ptrtoint ptr %552 to i64
  %555 = sub i64 %553, %554
  %556 = ashr exact i64 %555, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %55, i8 0, i64 24, i1 false)
  %557 = icmp eq ptr %551, %552
  br i1 %557, label %564, label %558

558:                                              ; preds = %548
  %559 = icmp ugt i64 %556, 1152921504606846975
  br i1 %559, label %560, label %562, !prof !26

560:                                              ; preds = %558
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %561 unwind label %642

561:                                              ; preds = %560
  unreachable

562:                                              ; preds = %558
  %563 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %555) #28
          to label %564 unwind label %640

564:                                              ; preds = %562, %548
  %565 = phi ptr [ null, %548 ], [ %563, %562 ]
  store ptr %565, ptr %55, align 8, !tbaa !27
  store ptr %565, ptr %56, align 8, !tbaa !33
  %566 = getelementptr inbounds i64, ptr %565, i64 %556
  store ptr %566, ptr %57, align 8, !tbaa !29
  %567 = load ptr, ptr %520, align 8, !tbaa !19
  %568 = load ptr, ptr %550, align 8, !tbaa !19
  %569 = ptrtoint ptr %568 to i64
  %570 = ptrtoint ptr %567 to i64
  %571 = sub i64 %569, %570
  %572 = icmp sgt i64 %571, 8
  br i1 %572, label %573, label %574, !prof !34

573:                                              ; preds = %564
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %565, ptr align 8 %567, i64 %571, i1 false)
  br label %578

574:                                              ; preds = %564
  %575 = icmp eq i64 %571, 8
  br i1 %575, label %576, label %578

576:                                              ; preds = %574
  %577 = load i64, ptr %567, align 8, !tbaa !20
  store i64 %577, ptr %565, align 8, !tbaa !20
  br label %578

578:                                              ; preds = %576, %574, %573
  %579 = getelementptr inbounds i8, ptr %565, i64 %571
  store ptr %579, ptr %56, align 8, !tbaa !33
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %13, i8 0, i64 24, i1 false)
  %580 = invoke noalias noundef nonnull dereferenceable(48) ptr @_Znwm(i64 noundef 48) #28
          to label %583 unwind label %581

581:                                              ; preds = %578
  %582 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %656

583:                                              ; preds = %578
  store ptr %580, ptr %13, align 8, !tbaa !22
  %584 = getelementptr inbounds i8, ptr %580, i64 48
  store ptr %584, ptr %59, align 8, !tbaa !24
  %585 = invoke noundef ptr @_ZSt16__do_uninit_copyIPKSt6vectorIlSaIlEEPS2_ET0_T_S7_S6_(ptr noundef nonnull %14, ptr noundef nonnull %58, ptr noundef nonnull %580)
          to label %588 unwind label %586

586:                                              ; preds = %583
  %587 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @_ZdlPvm(ptr noundef nonnull %580, i64 noundef 48) #30
  br label %656

588:                                              ; preds = %583
  store ptr %585, ptr %60, align 8, !tbaa !25
  invoke fastcc void @"_ZZL8selfTestvENK3$_0clESt6vectorIS0_IlSaIlEESaIS2_EE"(ptr noundef nonnull align 8 dereferenceable(16) %9, ptr noundef nonnull %13)
          to label %589 unwind label %654

589:                                              ; preds = %588
  %590 = load ptr, ptr %13, align 8, !tbaa !22
  %591 = load ptr, ptr %60, align 8, !tbaa !25
  %592 = icmp eq ptr %590, %591
  br i1 %592, label %606, label %593

593:                                              ; preds = %589, %603
  %594 = phi ptr [ %604, %603 ], [ %590, %589 ]
  %595 = load ptr, ptr %594, align 8, !tbaa !27
  %596 = icmp eq ptr %595, null
  br i1 %596, label %603, label %597

597:                                              ; preds = %593
  %598 = getelementptr inbounds i8, ptr %594, i64 16
  %599 = load ptr, ptr %598, align 8, !tbaa !29
  %600 = ptrtoint ptr %599 to i64
  %601 = ptrtoint ptr %595 to i64
  %602 = sub i64 %600, %601
  call void @_ZdlPvm(ptr noundef nonnull %595, i64 noundef %602) #30
  br label %603

603:                                              ; preds = %597, %593
  %604 = getelementptr inbounds i8, ptr %594, i64 24
  %605 = icmp eq ptr %604, %591
  br i1 %605, label %606, label %593, !llvm.loop !30

606:                                              ; preds = %603, %589
  %607 = icmp eq ptr %590, null
  br i1 %607, label %613, label %608

608:                                              ; preds = %606
  %609 = load ptr, ptr %59, align 8, !tbaa !24
  %610 = ptrtoint ptr %609 to i64
  %611 = ptrtoint ptr %590 to i64
  %612 = sub i64 %610, %611
  call void @_ZdlPvm(ptr noundef nonnull %590, i64 noundef %612) #30
  br label %613

613:                                              ; preds = %608, %606
  %614 = load ptr, ptr %55, align 8, !tbaa !27
  %615 = icmp eq ptr %614, null
  br i1 %615, label %621, label %616

616:                                              ; preds = %613
  %617 = load ptr, ptr %57, align 8, !tbaa !29
  %618 = ptrtoint ptr %617 to i64
  %619 = ptrtoint ptr %614 to i64
  %620 = sub i64 %618, %619
  call void @_ZdlPvm(ptr noundef nonnull %614, i64 noundef %620) #30
  br label %621

621:                                              ; preds = %616, %613
  %622 = load ptr, ptr %14, align 8, !tbaa !27
  %623 = icmp eq ptr %622, null
  br i1 %623, label %629, label %624

624:                                              ; preds = %621
  %625 = load ptr, ptr %54, align 8, !tbaa !29
  %626 = ptrtoint ptr %625 to i64
  %627 = ptrtoint ptr %622 to i64
  %628 = sub i64 %626, %627
  call void @_ZdlPvm(ptr noundef nonnull %622, i64 noundef %628) #30
  br label %629

629:                                              ; preds = %624, %621
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %14) #26
  %630 = load ptr, ptr %7, align 8, !tbaa !19
  %631 = load ptr, ptr %41, align 8, !tbaa !19
  %632 = icmp eq ptr %630, %631
  br i1 %632, label %633, label %675

633:                                              ; preds = %822, %629
  %634 = getelementptr inbounds i8, ptr %520, i64 24
  %635 = icmp eq ptr %634, %497
  br i1 %635, label %499, label %519

636:                                              ; preds = %532
  %637 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %673

638:                                              ; preds = %530
  %639 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %673

640:                                              ; preds = %562
  %641 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %645

642:                                              ; preds = %560
  %643 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  %644 = load ptr, ptr %14, align 8, !tbaa !27
  br label %645

645:                                              ; preds = %642, %640
  %646 = phi ptr [ %535, %640 ], [ %644, %642 ]
  %647 = phi { ptr, i32 } [ %641, %640 ], [ %643, %642 ]
  %648 = icmp eq ptr %646, null
  br i1 %648, label %673, label %649

649:                                              ; preds = %645
  %650 = load ptr, ptr %54, align 8, !tbaa !29
  %651 = ptrtoint ptr %650 to i64
  %652 = ptrtoint ptr %646 to i64
  %653 = sub i64 %651, %652
  call void @_ZdlPvm(ptr noundef nonnull %646, i64 noundef %653) #30
  br label %673

654:                                              ; preds = %588
  %655 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %13) #26
  br label %656

656:                                              ; preds = %654, %586, %581
  %657 = phi { ptr, i32 } [ %655, %654 ], [ %587, %586 ], [ %582, %581 ]
  %658 = load ptr, ptr %55, align 8, !tbaa !27
  %659 = icmp eq ptr %658, null
  br i1 %659, label %665, label %660

660:                                              ; preds = %656
  %661 = load ptr, ptr %57, align 8, !tbaa !29
  %662 = ptrtoint ptr %661 to i64
  %663 = ptrtoint ptr %658 to i64
  %664 = sub i64 %662, %663
  call void @_ZdlPvm(ptr noundef nonnull %658, i64 noundef %664) #30
  br label %665

665:                                              ; preds = %660, %656
  %666 = load ptr, ptr %14, align 8, !tbaa !27
  %667 = icmp eq ptr %666, null
  br i1 %667, label %673, label %668

668:                                              ; preds = %665
  %669 = load ptr, ptr %54, align 8, !tbaa !29
  %670 = ptrtoint ptr %669 to i64
  %671 = ptrtoint ptr %666 to i64
  %672 = sub i64 %670, %671
  call void @_ZdlPvm(ptr noundef nonnull %666, i64 noundef %672) #30
  br label %673

673:                                              ; preds = %668, %665, %649, %645, %638, %636
  %674 = phi { ptr, i32 } [ %637, %636 ], [ %639, %638 ], [ %647, %645 ], [ %647, %649 ], [ %657, %668 ], [ %657, %665 ]
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %14) #26
  br label %891

675:                                              ; preds = %629, %822
  %676 = phi ptr [ %823, %822 ], [ %630, %629 ]
  call void @llvm.lifetime.start.p0(i64 72, ptr nonnull %16) #26
  %677 = load ptr, ptr %424, align 8, !tbaa !33
  %678 = load ptr, ptr %423, align 8, !tbaa !27
  %679 = ptrtoint ptr %677 to i64
  %680 = ptrtoint ptr %678 to i64
  %681 = sub i64 %679, %680
  %682 = ashr exact i64 %681, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %16, i8 0, i64 24, i1 false)
  %683 = icmp eq ptr %677, %678
  br i1 %683, label %690, label %684

684:                                              ; preds = %675
  %685 = icmp ugt i64 %682, 1152921504606846975
  br i1 %685, label %686, label %688, !prof !26

686:                                              ; preds = %684
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %687 unwind label %827

687:                                              ; preds = %686
  unreachable

688:                                              ; preds = %684
  %689 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %681) #28
          to label %690 unwind label %825

690:                                              ; preds = %688, %675
  %691 = phi ptr [ null, %675 ], [ %689, %688 ]
  store ptr %691, ptr %16, align 8, !tbaa !27
  store ptr %691, ptr %61, align 8, !tbaa !33
  %692 = getelementptr inbounds i64, ptr %691, i64 %682
  store ptr %692, ptr %62, align 8, !tbaa !29
  %693 = load ptr, ptr %423, align 8, !tbaa !19
  %694 = load ptr, ptr %424, align 8, !tbaa !19
  %695 = ptrtoint ptr %694 to i64
  %696 = ptrtoint ptr %693 to i64
  %697 = sub i64 %695, %696
  %698 = icmp sgt i64 %697, 8
  br i1 %698, label %699, label %700, !prof !34

699:                                              ; preds = %690
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %691, ptr align 8 %693, i64 %697, i1 false)
  br label %704

700:                                              ; preds = %690
  %701 = icmp eq i64 %697, 8
  br i1 %701, label %702, label %704

702:                                              ; preds = %700
  %703 = load i64, ptr %693, align 8, !tbaa !20
  store i64 %703, ptr %691, align 8, !tbaa !20
  br label %704

704:                                              ; preds = %702, %700, %699
  %705 = getelementptr inbounds i8, ptr %691, i64 %697
  store ptr %705, ptr %61, align 8, !tbaa !33
  %706 = load ptr, ptr %550, align 8, !tbaa !33
  %707 = load ptr, ptr %520, align 8, !tbaa !27
  %708 = ptrtoint ptr %706 to i64
  %709 = ptrtoint ptr %707 to i64
  %710 = sub i64 %708, %709
  %711 = ashr exact i64 %710, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %63, i8 0, i64 24, i1 false)
  %712 = icmp eq ptr %706, %707
  br i1 %712, label %719, label %713

713:                                              ; preds = %704
  %714 = icmp ugt i64 %711, 1152921504606846975
  br i1 %714, label %715, label %717, !prof !26

715:                                              ; preds = %713
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %716 unwind label %832

716:                                              ; preds = %715
  unreachable

717:                                              ; preds = %713
  %718 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %710) #28
          to label %719 unwind label %829

719:                                              ; preds = %717, %704
  %720 = phi ptr [ null, %704 ], [ %718, %717 ]
  store ptr %720, ptr %63, align 8, !tbaa !27
  store ptr %720, ptr %64, align 8, !tbaa !33
  %721 = getelementptr inbounds i64, ptr %720, i64 %711
  store ptr %721, ptr %65, align 8, !tbaa !29
  %722 = load ptr, ptr %520, align 8, !tbaa !19
  %723 = load ptr, ptr %550, align 8, !tbaa !19
  %724 = ptrtoint ptr %723 to i64
  %725 = ptrtoint ptr %722 to i64
  %726 = sub i64 %724, %725
  %727 = icmp sgt i64 %726, 8
  br i1 %727, label %728, label %729, !prof !34

728:                                              ; preds = %719
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %720, ptr align 8 %722, i64 %726, i1 false)
  br label %733

729:                                              ; preds = %719
  %730 = icmp eq i64 %726, 8
  br i1 %730, label %731, label %733

731:                                              ; preds = %729
  %732 = load i64, ptr %722, align 8, !tbaa !20
  store i64 %732, ptr %720, align 8, !tbaa !20
  br label %733

733:                                              ; preds = %731, %729, %728
  %734 = getelementptr inbounds i8, ptr %720, i64 %726
  store ptr %734, ptr %64, align 8, !tbaa !33
  %735 = getelementptr inbounds i8, ptr %676, i64 8
  %736 = load ptr, ptr %735, align 8, !tbaa !33
  %737 = load ptr, ptr %676, align 8, !tbaa !27
  %738 = ptrtoint ptr %736 to i64
  %739 = ptrtoint ptr %737 to i64
  %740 = sub i64 %738, %739
  %741 = ashr exact i64 %740, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %66, i8 0, i64 24, i1 false)
  %742 = icmp eq ptr %736, %737
  br i1 %742, label %749, label %743

743:                                              ; preds = %733
  %744 = icmp ugt i64 %741, 1152921504606846975
  br i1 %744, label %745, label %747, !prof !26

745:                                              ; preds = %743
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %746 unwind label %832

746:                                              ; preds = %745
  unreachable

747:                                              ; preds = %743
  %748 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %740) #28
          to label %749 unwind label %829

749:                                              ; preds = %747, %733
  %750 = phi ptr [ null, %733 ], [ %748, %747 ]
  store ptr %750, ptr %66, align 8, !tbaa !27
  store ptr %750, ptr %67, align 8, !tbaa !33
  %751 = getelementptr inbounds i64, ptr %750, i64 %741
  store ptr %751, ptr %68, align 8, !tbaa !29
  %752 = load ptr, ptr %676, align 8, !tbaa !19
  %753 = load ptr, ptr %735, align 8, !tbaa !19
  %754 = ptrtoint ptr %753 to i64
  %755 = ptrtoint ptr %752 to i64
  %756 = sub i64 %754, %755
  %757 = icmp sgt i64 %756, 8
  br i1 %757, label %758, label %759, !prof !34

758:                                              ; preds = %749
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %750, ptr align 8 %752, i64 %756, i1 false)
  br label %763

759:                                              ; preds = %749
  %760 = icmp eq i64 %756, 8
  br i1 %760, label %761, label %763

761:                                              ; preds = %759
  %762 = load i64, ptr %752, align 8, !tbaa !20
  store i64 %762, ptr %750, align 8, !tbaa !20
  br label %763

763:                                              ; preds = %761, %759, %758
  %764 = getelementptr inbounds i8, ptr %750, i64 %756
  store ptr %764, ptr %67, align 8, !tbaa !33
  %765 = invoke noalias noundef nonnull dereferenceable(72) ptr @_Znwm(i64 noundef 72) #28
          to label %768 unwind label %766

766:                                              ; preds = %763
  %767 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %864

768:                                              ; preds = %763
  store ptr %765, ptr %15, align 8, !tbaa !22
  %769 = getelementptr inbounds i8, ptr %765, i64 72
  store ptr %769, ptr %70, align 8, !tbaa !24
  %770 = invoke noundef ptr @_ZSt16__do_uninit_copyIPKSt6vectorIlSaIlEEPS2_ET0_T_S7_S6_(ptr noundef nonnull %16, ptr noundef nonnull %69, ptr noundef nonnull %765)
          to label %773 unwind label %771

771:                                              ; preds = %768
  %772 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @_ZdlPvm(ptr noundef nonnull %765, i64 noundef 72) #30
  br label %864

773:                                              ; preds = %768
  store ptr %770, ptr %71, align 8, !tbaa !25
  invoke fastcc void @"_ZZL8selfTestvENK3$_0clESt6vectorIS0_IlSaIlEESaIS2_EE"(ptr noundef nonnull align 8 dereferenceable(16) %9, ptr noundef nonnull %15)
          to label %774 unwind label %851

774:                                              ; preds = %773
  %775 = load ptr, ptr %15, align 8, !tbaa !22
  %776 = load ptr, ptr %71, align 8, !tbaa !25
  %777 = icmp eq ptr %775, %776
  br i1 %777, label %791, label %778

778:                                              ; preds = %774, %788
  %779 = phi ptr [ %789, %788 ], [ %775, %774 ]
  %780 = load ptr, ptr %779, align 8, !tbaa !27
  %781 = icmp eq ptr %780, null
  br i1 %781, label %788, label %782

782:                                              ; preds = %778
  %783 = getelementptr inbounds i8, ptr %779, i64 16
  %784 = load ptr, ptr %783, align 8, !tbaa !29
  %785 = ptrtoint ptr %784 to i64
  %786 = ptrtoint ptr %780 to i64
  %787 = sub i64 %785, %786
  call void @_ZdlPvm(ptr noundef nonnull %780, i64 noundef %787) #30
  br label %788

788:                                              ; preds = %782, %778
  %789 = getelementptr inbounds i8, ptr %779, i64 24
  %790 = icmp eq ptr %789, %776
  br i1 %790, label %791, label %778, !llvm.loop !30

791:                                              ; preds = %788, %774
  %792 = icmp eq ptr %775, null
  br i1 %792, label %798, label %793

793:                                              ; preds = %791
  %794 = load ptr, ptr %70, align 8, !tbaa !24
  %795 = ptrtoint ptr %794 to i64
  %796 = ptrtoint ptr %775 to i64
  %797 = sub i64 %795, %796
  call void @_ZdlPvm(ptr noundef nonnull %775, i64 noundef %797) #30
  br label %798

798:                                              ; preds = %793, %791
  %799 = load ptr, ptr %66, align 8, !tbaa !27
  %800 = icmp eq ptr %799, null
  br i1 %800, label %806, label %801

801:                                              ; preds = %798
  %802 = load ptr, ptr %68, align 8, !tbaa !29
  %803 = ptrtoint ptr %802 to i64
  %804 = ptrtoint ptr %799 to i64
  %805 = sub i64 %803, %804
  call void @_ZdlPvm(ptr noundef nonnull %799, i64 noundef %805) #30
  br label %806

806:                                              ; preds = %801, %798
  %807 = load ptr, ptr %63, align 8, !tbaa !27
  %808 = icmp eq ptr %807, null
  br i1 %808, label %814, label %809

809:                                              ; preds = %806
  %810 = load ptr, ptr %65, align 8, !tbaa !29
  %811 = ptrtoint ptr %810 to i64
  %812 = ptrtoint ptr %807 to i64
  %813 = sub i64 %811, %812
  call void @_ZdlPvm(ptr noundef nonnull %807, i64 noundef %813) #30
  br label %814

814:                                              ; preds = %809, %806
  %815 = load ptr, ptr %16, align 8, !tbaa !27
  %816 = icmp eq ptr %815, null
  br i1 %816, label %822, label %817

817:                                              ; preds = %814
  %818 = load ptr, ptr %62, align 8, !tbaa !29
  %819 = ptrtoint ptr %818 to i64
  %820 = ptrtoint ptr %815 to i64
  %821 = sub i64 %819, %820
  call void @_ZdlPvm(ptr noundef nonnull %815, i64 noundef %821) #30
  br label %822

822:                                              ; preds = %817, %814
  call void @llvm.lifetime.end.p0(i64 72, ptr nonnull %16) #26
  %823 = getelementptr inbounds i8, ptr %676, i64 24
  %824 = icmp eq ptr %823, %631
  br i1 %824, label %633, label %675

825:                                              ; preds = %688
  %826 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %889

827:                                              ; preds = %686
  %828 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %889

829:                                              ; preds = %747, %717
  %830 = phi ptr [ %63, %717 ], [ %66, %747 ]
  %831 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %835

832:                                              ; preds = %745, %715
  %833 = phi ptr [ %63, %715 ], [ %66, %745 ]
  %834 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %835

835:                                              ; preds = %832, %829
  %836 = phi ptr [ %830, %829 ], [ %833, %832 ]
  %837 = phi { ptr, i32 } [ %831, %829 ], [ %834, %832 ]
  br label %838

838:                                              ; preds = %849, %835
  %839 = phi ptr [ %836, %835 ], [ %840, %849 ]
  %840 = getelementptr inbounds i8, ptr %839, i64 -24
  %841 = load ptr, ptr %840, align 8, !tbaa !27
  %842 = icmp eq ptr %841, null
  br i1 %842, label %849, label %843

843:                                              ; preds = %838
  %844 = getelementptr inbounds i8, ptr %839, i64 -8
  %845 = load ptr, ptr %844, align 8, !tbaa !29
  %846 = ptrtoint ptr %845 to i64
  %847 = ptrtoint ptr %841 to i64
  %848 = sub i64 %846, %847
  call void @_ZdlPvm(ptr noundef nonnull %841, i64 noundef %848) #30
  br label %849

849:                                              ; preds = %843, %838
  %850 = icmp eq ptr %840, %16
  br i1 %850, label %889, label %838

851:                                              ; preds = %773
  %852 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  %853 = load ptr, ptr %15, align 8, !tbaa !22
  %854 = load ptr, ptr %71, align 8, !tbaa !25
  %855 = icmp eq ptr %853, %854
  br i1 %855, label %857, label %856

856:                                              ; preds = %851
  call void @_Z10mumup_mainiPPc.cold.1(ptr %853, ptr %854) #31
  br label %857

857:                                              ; preds = %856, %851
  %858 = icmp eq ptr %853, null
  br i1 %858, label %864, label %859

859:                                              ; preds = %857
  %860 = load ptr, ptr %70, align 8, !tbaa !24
  %861 = ptrtoint ptr %860 to i64
  %862 = ptrtoint ptr %853 to i64
  %863 = sub i64 %861, %862
  call void @_ZdlPvm(ptr noundef nonnull %853, i64 noundef %863) #30
  br label %864

864:                                              ; preds = %859, %857, %771, %766
  %865 = phi { ptr, i32 } [ %772, %771 ], [ %852, %857 ], [ %852, %859 ], [ %767, %766 ]
  %866 = load ptr, ptr %66, align 8, !tbaa !27
  %867 = icmp eq ptr %866, null
  br i1 %867, label %873, label %868

868:                                              ; preds = %864
  %869 = load ptr, ptr %68, align 8, !tbaa !29
  %870 = ptrtoint ptr %869 to i64
  %871 = ptrtoint ptr %866 to i64
  %872 = sub i64 %870, %871
  call void @_ZdlPvm(ptr noundef nonnull %866, i64 noundef %872) #30
  br label %873

873:                                              ; preds = %868, %864
  %874 = load ptr, ptr %63, align 8, !tbaa !27
  %875 = icmp eq ptr %874, null
  br i1 %875, label %881, label %876

876:                                              ; preds = %873
  %877 = load ptr, ptr %65, align 8, !tbaa !29
  %878 = ptrtoint ptr %877 to i64
  %879 = ptrtoint ptr %874 to i64
  %880 = sub i64 %878, %879
  call void @_ZdlPvm(ptr noundef nonnull %874, i64 noundef %880) #30
  br label %881

881:                                              ; preds = %876, %873
  %882 = load ptr, ptr %16, align 8, !tbaa !27
  %883 = icmp eq ptr %882, null
  br i1 %883, label %889, label %884

884:                                              ; preds = %881
  %885 = load ptr, ptr %62, align 8, !tbaa !29
  %886 = ptrtoint ptr %885 to i64
  %887 = ptrtoint ptr %882 to i64
  %888 = sub i64 %886, %887
  call void @_ZdlPvm(ptr noundef nonnull %882, i64 noundef %888) #30
  br label %889

889:                                              ; preds = %849, %884, %881, %827, %825
  %890 = phi { ptr, i32 } [ %826, %825 ], [ %828, %827 ], [ %865, %884 ], [ %865, %881 ], [ %837, %849 ]
  call void @llvm.lifetime.end.p0(i64 72, ptr nonnull %16) #26
  br label %891

891:                                              ; preds = %889, %673, %517, %420
  %892 = phi { ptr, i32 } [ %421, %420 ], [ %518, %517 ], [ %890, %889 ], [ %674, %673 ]
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %9) #26
  br label %893

893:                                              ; preds = %891, %359, %357, %164, %162, %141, %138
  %894 = phi { ptr, i32 } [ %892, %891 ], [ %139, %141 ], [ %139, %138 ], [ %343, %357 ], [ %343, %359 ], [ %163, %162 ], [ %165, %164 ]
  %895 = load ptr, ptr %7, align 8, !tbaa !22
  %896 = load ptr, ptr %41, align 8, !tbaa !25
  %897 = icmp eq ptr %895, %896
  br i1 %897, label %913, label %898

898:                                              ; preds = %893, %908
  %899 = phi ptr [ %909, %908 ], [ %895, %893 ]
  %900 = load ptr, ptr %899, align 8, !tbaa !27
  %901 = icmp eq ptr %900, null
  br i1 %901, label %908, label %902

902:                                              ; preds = %898
  %903 = getelementptr inbounds i8, ptr %899, i64 16
  %904 = load ptr, ptr %903, align 8, !tbaa !29
  %905 = ptrtoint ptr %904 to i64
  %906 = ptrtoint ptr %900 to i64
  %907 = sub i64 %905, %906
  call void @_ZdlPvm(ptr noundef nonnull %900, i64 noundef %907) #30
  br label %908

908:                                              ; preds = %902, %898
  %909 = getelementptr inbounds i8, ptr %899, i64 24
  %910 = icmp eq ptr %909, %896
  br i1 %910, label %911, label %898, !llvm.loop !30

911:                                              ; preds = %908
  %912 = load ptr, ptr %7, align 8, !tbaa !22
  br label %913

913:                                              ; preds = %911, %893
  %914 = phi ptr [ %912, %911 ], [ %895, %893 ]
  %915 = icmp eq ptr %914, null
  br i1 %915, label %921, label %916

916:                                              ; preds = %913
  %917 = load ptr, ptr %42, align 8, !tbaa !24
  %918 = ptrtoint ptr %917 to i64
  %919 = ptrtoint ptr %914 to i64
  %920 = sub i64 %918, %919
  call void @_ZdlPvm(ptr noundef nonnull %914, i64 noundef %920) #30
  br label %921

921:                                              ; preds = %916, %913
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %7) #26
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %6) #26
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #26
  br label %1074

922:                                              ; preds = %107
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #26
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %10)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %11)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %13)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %15)
  br label %1059

923:                                              ; preds = %83
  %924 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1084

925:                                              ; preds = %78
  %926 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1084

927:                                              ; preds = %109
  %928 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1074

929:                                              ; preds = %1058, %942, %107, %104, %102
  %930 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1074

931:                                              ; preds = %1053
  %932 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1074

933:                                              ; preds = %92
  %934 = load ptr, ptr %20, align 8, !tbaa !21
  %935 = call i32 @bcmp(ptr %934, ptr nonnull @.str.1, i64 %96)
  %936 = icmp eq i32 %935, 0
  br i1 %936, label %937, label %1048

937:                                              ; preds = %933
  store i8 1, ptr %40, align 8, !tbaa !36
  br label %1059

938:                                              ; preds = %92
  %939 = load ptr, ptr %20, align 8, !tbaa !21
  %940 = call i32 @bcmp(ptr %939, ptr nonnull @.str.2, i64 %96)
  %941 = icmp eq i32 %940, 0
  br i1 %941, label %942, label %1048

942:                                              ; preds = %938
  %943 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l(ptr noundef nonnull align 8 dereferenceable(8) @_ZSt4cout, ptr noundef nonnull @.str.3, i64 noundef 95)
          to label %1059 unwind label %929

944:                                              ; preds = %97
  %945 = call i32 @bcmp(ptr %98, ptr nonnull @.str.4, i64 %96)
  %946 = icmp eq i32 %945, 0
  br i1 %946, label %951, label %1048

947:                                              ; preds = %92
  %948 = load ptr, ptr %20, align 8, !tbaa !21
  %949 = call i32 @bcmp(ptr %948, ptr nonnull @.str.5, i64 %96)
  %950 = icmp eq i32 %949, 0
  br i1 %950, label %951, label %1048

951:                                              ; preds = %947, %944
  %952 = add nsw i32 %73, 1
  %953 = icmp slt i32 %952, %0
  br i1 %953, label %958, label %954

954:                                              ; preds = %951
  %955 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %955, ptr noundef nonnull @.str.6)
          to label %1053 unwind label %956

956:                                              ; preds = %954
  %957 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @__cxa_free_exception(ptr %955) #26
  br label %1074

958:                                              ; preds = %951
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %21) #26
  %959 = sext i32 %952 to i64
  %960 = getelementptr inbounds ptr, ptr %1, i64 %959
  %961 = load ptr, ptr %960, align 8, !tbaa !19
  store ptr %37, ptr %21, align 8, !tbaa !13
  %962 = icmp eq ptr %961, null
  br i1 %962, label %963, label %965

963:                                              ; preds = %958
  invoke void @_ZSt19__throw_logic_errorPKc(ptr noundef nonnull @.str.35) #27
          to label %964 unwind label %991

964:                                              ; preds = %963
  unreachable

965:                                              ; preds = %958
  %966 = call noundef i64 @strlen(ptr noundef nonnull dereferenceable(1) %961) #26
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #26
  store i64 %966, ptr %4, align 8, !tbaa !20
  %967 = icmp ugt i64 %966, 15
  br i1 %967, label %968, label %972

968:                                              ; preds = %965
  %969 = invoke noundef ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm(ptr noundef nonnull align 8 dereferenceable(32) %21, ptr noundef nonnull align 8 dereferenceable(8) %4, i64 noundef 0)
          to label %970 unwind label %989

970:                                              ; preds = %968
  store ptr %969, ptr %21, align 8, !tbaa !21
  %971 = load i64, ptr %4, align 8, !tbaa !20
  store i64 %971, ptr %37, align 8, !tbaa !18
  br label %972

972:                                              ; preds = %970, %965
  %973 = phi ptr [ %969, %970 ], [ %37, %965 ]
  switch i64 %966, label %976 [
    i64 1, label %974
    i64 0, label %977
  ]

974:                                              ; preds = %972
  %975 = load i8, ptr %961, align 1, !tbaa !18
  store i8 %975, ptr %973, align 1, !tbaa !18
  br label %977

976:                                              ; preds = %972
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %973, ptr nonnull align 1 %961, i64 %966, i1 false)
  br label %977

977:                                              ; preds = %976, %974, %972
  %978 = load i64, ptr %4, align 8, !tbaa !20
  store i64 %978, ptr %38, align 8, !tbaa !16
  %979 = load ptr, ptr %21, align 8, !tbaa !21
  %980 = getelementptr inbounds i8, ptr %979, i64 %978
  store i8 0, ptr %980, align 1, !tbaa !18
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #26
  %981 = load i64, ptr %38, align 8, !tbaa !16
  %982 = icmp eq i64 %981, 0
  br i1 %982, label %986, label %983

983:                                              ; preds = %977
  %984 = call noundef i64 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE17find_first_not_ofEPKcmm(ptr noundef nonnull align 8 dereferenceable(32) %21, ptr noundef nonnull @.str.7, i64 noundef 0, i64 noundef 10) #26
  %985 = icmp eq i64 %984, -1
  br i1 %985, label %997, label %986

986:                                              ; preds = %983, %977
  %987 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %987, ptr noundef nonnull @.str.8)
          to label %988 unwind label %993

988:                                              ; preds = %986
  invoke void @__cxa_throw(ptr nonnull %987, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #29
          to label %1361 unwind label %995

989:                                              ; preds = %968
  %990 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1046

991:                                              ; preds = %963
  %992 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1046

993:                                              ; preds = %986
  %994 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @__cxa_free_exception(ptr %987) #26
  br label %1036

995:                                              ; preds = %988
  %996 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1036

997:                                              ; preds = %983
  %998 = load ptr, ptr %21, align 8, !tbaa !21
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %3) #26
  %999 = tail call ptr @__errno_location() #32
  %1000 = load i32, ptr %999, align 4, !tbaa !37
  store i32 0, ptr %999, align 4, !tbaa !37
  %1001 = call noundef i64 @__isoc23_strtoull(ptr noundef %998, ptr noundef nonnull %3, i32 noundef 10)
  %1002 = load ptr, ptr %3, align 8, !tbaa !19
  %1003 = icmp eq ptr %1002, %998
  br i1 %1003, label %1004, label %1011

1004:                                             ; preds = %997
  invoke void @_ZSt24__throw_invalid_argumentPKc(ptr noundef nonnull @.str.24) #27
          to label %1005 unwind label %1006

1005:                                             ; preds = %1004
  unreachable

1006:                                             ; preds = %1013, %1004
  %1007 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  %1008 = load i32, ptr %999, align 4, !tbaa !37
  %1009 = icmp eq i32 %1008, 0
  br i1 %1009, label %1010, label %1023

1010:                                             ; preds = %1006
  store i32 %1000, ptr %999, align 4, !tbaa !37
  br label %1023

1011:                                             ; preds = %997
  %1012 = load i32, ptr %999, align 4, !tbaa !37
  switch i32 %1012, label %1016 [
    i32 34, label %1013
    i32 0, label %1015
  ]

1013:                                             ; preds = %1011
  invoke void @_ZSt20__throw_out_of_rangePKc(ptr noundef nonnull @.str.24) #27
          to label %1014 unwind label %1006

1014:                                             ; preds = %1013
  unreachable

1015:                                             ; preds = %1011
  store i32 %1000, ptr %999, align 4, !tbaa !37
  br label %1016

1016:                                             ; preds = %1011, %1015
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #26
  %1017 = load i64, ptr %36, align 8, !tbaa !16
  %1018 = icmp eq i64 %1017, 11
  br i1 %1018, label %1019, label %1025

1019:                                             ; preds = %1016
  %1020 = load ptr, ptr %20, align 8, !tbaa !21
  %1021 = call i32 @bcmp(ptr noundef nonnull dereferenceable(11) %1020, ptr noundef nonnull dereferenceable(11) @.str.4, i64 11)
  %1022 = icmp eq i32 %1021, 0
  br i1 %1022, label %1024, label %1025

1023:                                             ; preds = %1006, %1010
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #26
  br label %1036

1024:                                             ; preds = %1019
  store i64 %1001, ptr %18, align 8, !tbaa !39
  br label %1026

1025:                                             ; preds = %1016, %1019
  store i64 %1001, ptr %39, align 8, !tbaa !40
  br label %1026

1026:                                             ; preds = %1025, %1024
  %1027 = load ptr, ptr %21, align 8, !tbaa !21
  %1028 = icmp eq ptr %1027, %37
  br i1 %1028, label %1029, label %1032

1029:                                             ; preds = %1026
  %1030 = load i64, ptr %38, align 8, !tbaa !16
  %1031 = icmp ult i64 %1030, 16
  call void @llvm.assume(i1 %1031)
  br label %1035

1032:                                             ; preds = %1026
  %1033 = load i64, ptr %37, align 8, !tbaa !18
  %1034 = add i64 %1033, 1
  call void @_ZdlPvm(ptr noundef %1027, i64 noundef %1034) #30
  br label %1035

1035:                                             ; preds = %1029, %1032
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %21) #26
  br label %1059

1036:                                             ; preds = %1023, %995, %993
  %1037 = phi { ptr, i32 } [ %996, %995 ], [ %994, %993 ], [ %1007, %1023 ]
  %1038 = load ptr, ptr %21, align 8, !tbaa !21
  %1039 = icmp eq ptr %1038, %37
  br i1 %1039, label %1040, label %1043

1040:                                             ; preds = %1036
  %1041 = load i64, ptr %38, align 8, !tbaa !16
  %1042 = icmp ult i64 %1041, 16
  call void @llvm.assume(i1 %1042)
  br label %1046

1043:                                             ; preds = %1036
  %1044 = load i64, ptr %37, align 8, !tbaa !18
  %1045 = add i64 %1044, 1
  call void @_ZdlPvm(ptr noundef %1038, i64 noundef %1045) #30
  br label %1046

1046:                                             ; preds = %989, %991, %1043, %1040
  %1047 = phi { ptr, i32 } [ %1037, %1040 ], [ %1037, %1043 ], [ %990, %989 ], [ %992, %991 ]
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %21) #26
  br label %1074

1048:                                             ; preds = %944, %938, %933, %92, %947
  %1049 = load i64, ptr %30, align 8, !tbaa !16
  %1050 = icmp eq i64 %1049, 0
  br i1 %1050, label %1058, label %1051

1051:                                             ; preds = %1048
  %1052 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %1052, ptr noundef nonnull @.str.10)
          to label %1053 unwind label %1056

1053:                                             ; preds = %1051, %954
  %1054 = phi ptr [ %955, %954 ], [ %1052, %1051 ]
  invoke void @__cxa_throw(ptr nonnull %1054, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #29
          to label %1055 unwind label %931

1055:                                             ; preds = %1053
  unreachable

1056:                                             ; preds = %1051
  %1057 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @__cxa_free_exception(ptr %1052) #26
  br label %1074

1058:                                             ; preds = %1048
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %19, ptr noundef nonnull align 8 dereferenceable(32) %20)
          to label %1059 unwind label %929

1059:                                             ; preds = %1058, %942, %922, %1035, %937
  %1060 = phi i32 [ 4, %937 ], [ 4, %1035 ], [ 1, %922 ], [ 1, %942 ], [ 0, %1058 ]
  %1061 = phi i32 [ %73, %937 ], [ %952, %1035 ], [ %73, %922 ], [ %73, %942 ], [ %73, %1058 ]
  %1062 = load ptr, ptr %20, align 8, !tbaa !21
  %1063 = icmp eq ptr %1062, %35
  br i1 %1063, label %1064, label %1067

1064:                                             ; preds = %1059
  %1065 = load i64, ptr %36, align 8, !tbaa !16
  %1066 = icmp ult i64 %1065, 16
  call void @llvm.assume(i1 %1066)
  br label %1070

1067:                                             ; preds = %1059
  %1068 = load i64, ptr %35, align 8, !tbaa !18
  %1069 = add i64 %1068, 1
  call void @_ZdlPvm(ptr noundef %1062, i64 noundef %1069) #30
  br label %1070

1070:                                             ; preds = %1064, %1067
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %20) #26
  switch i32 %1060, label %1288 [
    i32 0, label %1071
    i32 4, label %1071
  ]

1071:                                             ; preds = %1070, %1070
  %1072 = add nsw i32 %1061, 1
  %1073 = icmp slt i32 %1072, %0
  br i1 %1073, label %72, label %1086, !llvm.loop !41

1074:                                             ; preds = %927, %931, %929, %921, %1056, %1046, %956
  %1075 = phi { ptr, i32 } [ %957, %956 ], [ %1047, %1046 ], [ %1057, %1056 ], [ %894, %921 ], [ %928, %927 ], [ %930, %929 ], [ %932, %931 ]
  %1076 = load ptr, ptr %20, align 8, !tbaa !21
  %1077 = icmp eq ptr %1076, %35
  br i1 %1077, label %1078, label %1081

1078:                                             ; preds = %1074
  %1079 = load i64, ptr %36, align 8, !tbaa !16
  %1080 = icmp ult i64 %1079, 16
  call void @llvm.assume(i1 %1080)
  br label %1084

1081:                                             ; preds = %1074
  %1082 = load i64, ptr %35, align 8, !tbaa !18
  %1083 = add i64 %1082, 1
  call void @_ZdlPvm(ptr noundef %1076, i64 noundef %1083) #30
  br label %1084

1084:                                             ; preds = %923, %925, %1081, %1078
  %1085 = phi { ptr, i32 } [ %1075, %1078 ], [ %1075, %1081 ], [ %924, %923 ], [ %926, %925 ]
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %20) #26
  br label %1299

1086:                                             ; preds = %1071
  %1087 = load i64, ptr %30, align 8, !tbaa !16
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %22) #26
  %1088 = getelementptr inbounds i8, ptr %22, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %1088, i8 0, i64 24, i1 false)
  switch i64 %1087, label %1157 [
    i64 0, label %1093
    i64 1, label %1089
  ]

1089:                                             ; preds = %1086
  %1090 = load ptr, ptr %19, align 8, !tbaa !21
  %1091 = load i8, ptr %1090, align 1
  %1092 = icmp eq i8 %1091, 45
  br i1 %1092, label %1093, label %1157

1093:                                             ; preds = %32, %1086, %1089
  %1094 = phi ptr [ %33, %32 ], [ %1088, %1086 ], [ %1088, %1089 ]
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %23) #26
  invoke fastcc void @_ZL10readDimacsRSi(ptr dead_on_unwind nonnull writable sret(%struct.Input) align 8 %23, ptr noundef nonnull align 8 dereferenceable(16) @_ZSt3cin)
          to label %1095 unwind label %1155

1095:                                             ; preds = %1093
  %1096 = load i64, ptr %23, align 8, !tbaa !42
  store i64 %1096, ptr %22, align 8, !tbaa !42
  %1097 = getelementptr inbounds i8, ptr %23, i64 8
  %1098 = load ptr, ptr %1094, align 8, !tbaa !22
  %1099 = getelementptr inbounds i8, ptr %22, i64 16
  %1100 = load ptr, ptr %1099, align 8, !tbaa !25
  %1101 = getelementptr inbounds i8, ptr %22, i64 24
  %1102 = load ptr, ptr %1101, align 8, !tbaa !24
  %1103 = load ptr, ptr %1097, align 8, !tbaa !22
  store ptr %1103, ptr %1094, align 8, !tbaa !22
  %1104 = getelementptr inbounds i8, ptr %23, i64 16
  %1105 = getelementptr inbounds i8, ptr %23, i64 24
  %1106 = load <2 x ptr>, ptr %1104, align 8, !tbaa !19
  store <2 x ptr> %1106, ptr %1099, align 8, !tbaa !19
  %1107 = icmp eq ptr %1098, %1100
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %1097, i8 0, i64 24, i1 false)
  br i1 %1107, label %1121, label %1108

1108:                                             ; preds = %1095, %1118
  %1109 = phi ptr [ %1119, %1118 ], [ %1098, %1095 ]
  %1110 = load ptr, ptr %1109, align 8, !tbaa !27
  %1111 = icmp eq ptr %1110, null
  br i1 %1111, label %1118, label %1112

1112:                                             ; preds = %1108
  %1113 = getelementptr inbounds i8, ptr %1109, i64 16
  %1114 = load ptr, ptr %1113, align 8, !tbaa !29
  %1115 = ptrtoint ptr %1114 to i64
  %1116 = ptrtoint ptr %1110 to i64
  %1117 = sub i64 %1115, %1116
  call void @_ZdlPvm(ptr noundef nonnull %1110, i64 noundef %1117) #30
  br label %1118

1118:                                             ; preds = %1112, %1108
  %1119 = getelementptr inbounds i8, ptr %1109, i64 24
  %1120 = icmp eq ptr %1119, %1100
  br i1 %1120, label %1121, label %1108, !llvm.loop !30

1121:                                             ; preds = %1118, %1095
  %1122 = icmp eq ptr %1098, null
  br i1 %1122, label %1127, label %1123

1123:                                             ; preds = %1121
  %1124 = ptrtoint ptr %1102 to i64
  %1125 = ptrtoint ptr %1098 to i64
  %1126 = sub i64 %1124, %1125
  call void @_ZdlPvm(ptr noundef nonnull %1098, i64 noundef %1126) #30
  br label %1127

1127:                                             ; preds = %1121, %1123
  %1128 = load ptr, ptr %1097, align 8, !tbaa !22
  %1129 = load ptr, ptr %1104, align 8, !tbaa !25
  %1130 = icmp eq ptr %1128, %1129
  br i1 %1130, label %1146, label %1131

1131:                                             ; preds = %1127, %1141
  %1132 = phi ptr [ %1142, %1141 ], [ %1128, %1127 ]
  %1133 = load ptr, ptr %1132, align 8, !tbaa !27
  %1134 = icmp eq ptr %1133, null
  br i1 %1134, label %1141, label %1135

1135:                                             ; preds = %1131
  %1136 = getelementptr inbounds i8, ptr %1132, i64 16
  %1137 = load ptr, ptr %1136, align 8, !tbaa !29
  %1138 = ptrtoint ptr %1137 to i64
  %1139 = ptrtoint ptr %1133 to i64
  %1140 = sub i64 %1138, %1139
  call void @_ZdlPvm(ptr noundef nonnull %1133, i64 noundef %1140) #30
  br label %1141

1141:                                             ; preds = %1135, %1131
  %1142 = getelementptr inbounds i8, ptr %1132, i64 24
  %1143 = icmp eq ptr %1142, %1129
  br i1 %1143, label %1144, label %1131, !llvm.loop !30

1144:                                             ; preds = %1141
  %1145 = load ptr, ptr %1097, align 8, !tbaa !22
  br label %1146

1146:                                             ; preds = %1144, %1127
  %1147 = phi ptr [ %1145, %1144 ], [ %1128, %1127 ]
  %1148 = icmp eq ptr %1147, null
  br i1 %1148, label %1154, label %1149

1149:                                             ; preds = %1146
  %1150 = load ptr, ptr %1105, align 8, !tbaa !24
  %1151 = ptrtoint ptr %1150 to i64
  %1152 = ptrtoint ptr %1147 to i64
  %1153 = sub i64 %1151, %1152
  call void @_ZdlPvm(ptr noundef nonnull %1147, i64 noundef %1153) #30
  br label %1154

1154:                                             ; preds = %1146, %1149
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %23) #26
  br label %1245

1155:                                             ; preds = %1093
  %1156 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %23) #26
  br label %1286

1157:                                             ; preds = %1086, %1089
  call void @llvm.lifetime.start.p0(i64 520, ptr nonnull %24) #26
  invoke void @_ZNSt14basic_ifstreamIcSt11char_traitsIcEEC1ERKNSt7__cxx1112basic_stringIcS1_SaIcEEESt13_Ios_Openmode(ptr noundef nonnull align 8 dereferenceable(256) %24, ptr noundef nonnull align 8 dereferenceable(32) %19, i32 noundef 8)
          to label %1158 unwind label %1170

1158:                                             ; preds = %1157
  %1159 = load ptr, ptr %24, align 8, !tbaa !47
  %1160 = getelementptr i8, ptr %1159, i64 -24
  %1161 = load i64, ptr %1160, align 8
  %1162 = getelementptr inbounds i8, ptr %24, i64 %1161
  %1163 = getelementptr inbounds i8, ptr %1162, i64 32
  %1164 = load i32, ptr %1163, align 8, !tbaa !49
  %1165 = and i32 %1164, 5
  %1166 = icmp eq i32 %1165, 0
  br i1 %1166, label %1176, label %1167

1167:                                             ; preds = %1158
  %1168 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %1168, ptr noundef nonnull @.str.12)
          to label %1169 unwind label %1174

1169:                                             ; preds = %1167
  invoke void @__cxa_throw(ptr nonnull %1168, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #29
          to label %1361 unwind label %1172

1170:                                             ; preds = %1157
  %1171 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1243

1172:                                             ; preds = %1169
  %1173 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1240

1174:                                             ; preds = %1167
  %1175 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @__cxa_free_exception(ptr %1168) #26
  br label %1240

1176:                                             ; preds = %1158
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %25) #26
  invoke fastcc void @_ZL10readDimacsRSi(ptr dead_on_unwind nonnull writable sret(%struct.Input) align 8 %25, ptr noundef nonnull align 8 dereferenceable(16) %24)
          to label %1177 unwind label %1238

1177:                                             ; preds = %1176
  %1178 = load i64, ptr %25, align 8, !tbaa !42
  store i64 %1178, ptr %22, align 8, !tbaa !42
  %1179 = getelementptr inbounds i8, ptr %25, i64 8
  %1180 = load ptr, ptr %1088, align 8, !tbaa !22
  %1181 = getelementptr inbounds i8, ptr %22, i64 16
  %1182 = load ptr, ptr %1181, align 8, !tbaa !25
  %1183 = getelementptr inbounds i8, ptr %22, i64 24
  %1184 = load ptr, ptr %1183, align 8, !tbaa !24
  %1185 = getelementptr inbounds i8, ptr %25, i64 16
  %1186 = load <2 x ptr>, ptr %1179, align 8, !tbaa !19
  store <2 x ptr> %1186, ptr %1088, align 8, !tbaa !19
  %1187 = getelementptr inbounds i8, ptr %25, i64 24
  %1188 = load ptr, ptr %1187, align 8, !tbaa !24
  store ptr %1188, ptr %1183, align 8, !tbaa !24
  %1189 = icmp eq ptr %1180, %1182
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %1179, i8 0, i64 24, i1 false)
  br i1 %1189, label %1203, label %1190

1190:                                             ; preds = %1177, %1200
  %1191 = phi ptr [ %1201, %1200 ], [ %1180, %1177 ]
  %1192 = load ptr, ptr %1191, align 8, !tbaa !27
  %1193 = icmp eq ptr %1192, null
  br i1 %1193, label %1200, label %1194

1194:                                             ; preds = %1190
  %1195 = getelementptr inbounds i8, ptr %1191, i64 16
  %1196 = load ptr, ptr %1195, align 8, !tbaa !29
  %1197 = ptrtoint ptr %1196 to i64
  %1198 = ptrtoint ptr %1192 to i64
  %1199 = sub i64 %1197, %1198
  call void @_ZdlPvm(ptr noundef nonnull %1192, i64 noundef %1199) #30
  br label %1200

1200:                                             ; preds = %1194, %1190
  %1201 = getelementptr inbounds i8, ptr %1191, i64 24
  %1202 = icmp eq ptr %1201, %1182
  br i1 %1202, label %1203, label %1190, !llvm.loop !30

1203:                                             ; preds = %1200, %1177
  %1204 = icmp eq ptr %1180, null
  br i1 %1204, label %1209, label %1205

1205:                                             ; preds = %1203
  %1206 = ptrtoint ptr %1184 to i64
  %1207 = ptrtoint ptr %1180 to i64
  %1208 = sub i64 %1206, %1207
  call void @_ZdlPvm(ptr noundef nonnull %1180, i64 noundef %1208) #30
  br label %1209

1209:                                             ; preds = %1203, %1205
  %1210 = load ptr, ptr %1179, align 8, !tbaa !22
  %1211 = load ptr, ptr %1185, align 8, !tbaa !25
  %1212 = icmp eq ptr %1210, %1211
  br i1 %1212, label %1228, label %1213

1213:                                             ; preds = %1209, %1223
  %1214 = phi ptr [ %1224, %1223 ], [ %1210, %1209 ]
  %1215 = load ptr, ptr %1214, align 8, !tbaa !27
  %1216 = icmp eq ptr %1215, null
  br i1 %1216, label %1223, label %1217

1217:                                             ; preds = %1213
  %1218 = getelementptr inbounds i8, ptr %1214, i64 16
  %1219 = load ptr, ptr %1218, align 8, !tbaa !29
  %1220 = ptrtoint ptr %1219 to i64
  %1221 = ptrtoint ptr %1215 to i64
  %1222 = sub i64 %1220, %1221
  call void @_ZdlPvm(ptr noundef nonnull %1215, i64 noundef %1222) #30
  br label %1223

1223:                                             ; preds = %1217, %1213
  %1224 = getelementptr inbounds i8, ptr %1214, i64 24
  %1225 = icmp eq ptr %1224, %1211
  br i1 %1225, label %1226, label %1213, !llvm.loop !30

1226:                                             ; preds = %1223
  %1227 = load ptr, ptr %1179, align 8, !tbaa !22
  br label %1228

1228:                                             ; preds = %1226, %1209
  %1229 = phi ptr [ %1227, %1226 ], [ %1210, %1209 ]
  %1230 = icmp eq ptr %1229, null
  br i1 %1230, label %1236, label %1231

1231:                                             ; preds = %1228
  %1232 = load ptr, ptr %1187, align 8, !tbaa !24
  %1233 = ptrtoint ptr %1232 to i64
  %1234 = ptrtoint ptr %1229 to i64
  %1235 = sub i64 %1233, %1234
  call void @_ZdlPvm(ptr noundef nonnull %1229, i64 noundef %1235) #30
  br label %1236

1236:                                             ; preds = %1228, %1231
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %25) #26
  call void @_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(256) %24, ptr noundef nonnull @_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE) #26
  %1237 = getelementptr inbounds i8, ptr %24, i64 256
  call void @_ZNSt8ios_baseD2Ev(ptr noundef nonnull align 8 dereferenceable(264) %1237) #26
  call void @llvm.lifetime.end.p0(i64 520, ptr nonnull %24) #26
  br label %1245

1238:                                             ; preds = %1176
  %1239 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %25) #26
  br label %1240

1240:                                             ; preds = %1238, %1174, %1172
  %1241 = phi { ptr, i32 } [ %1173, %1172 ], [ %1175, %1174 ], [ %1239, %1238 ]
  call void @_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(256) %24, ptr noundef nonnull @_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE) #26
  %1242 = getelementptr inbounds i8, ptr %24, i64 256
  call void @_ZNSt8ios_baseD2Ev(ptr noundef nonnull align 8 dereferenceable(264) %1242) #26
  br label %1243

1243:                                             ; preds = %1240, %1170
  %1244 = phi { ptr, i32 } [ %1241, %1240 ], [ %1171, %1170 ]
  call void @llvm.lifetime.end.p0(i64 520, ptr nonnull %24) #26
  br label %1286

1245:                                             ; preds = %1236, %1154
  %1246 = phi ptr [ %1088, %1236 ], [ %1094, %1154 ]
  %1247 = call i64 @_ZNSt6chrono3_V212steady_clock3nowEv() #26
  store i64 %1247, ptr %26, align 8, !tbaa !20
  %1248 = invoke fastcc noundef zeroext i1 @_ZL5solveRK5InputR6Budget(ptr noundef nonnull align 8 dereferenceable(32) %22, ptr noundef nonnull align 8 dereferenceable(40) %18)
          to label %1249 unwind label %1284

1249:                                             ; preds = %1245
  %1250 = select i1 %1248, ptr @.str.13, ptr @.str.14
  %1251 = select i1 %1248, i64 14, i64 16
  %1252 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l(ptr noundef nonnull align 8 dereferenceable(8) @_ZSt4cout, ptr noundef nonnull %1250, i64 noundef %1251)
          to label %1253 unwind label %1284

1253:                                             ; preds = %1249
  %1254 = select i1 %1248, i32 10, i32 20
  %1255 = load ptr, ptr %1246, align 8, !tbaa !22
  %1256 = getelementptr inbounds i8, ptr %22, i64 16
  %1257 = load ptr, ptr %1256, align 8, !tbaa !25
  %1258 = icmp eq ptr %1255, %1257
  br i1 %1258, label %1274, label %1259

1259:                                             ; preds = %1253, %1269
  %1260 = phi ptr [ %1270, %1269 ], [ %1255, %1253 ]
  %1261 = load ptr, ptr %1260, align 8, !tbaa !27
  %1262 = icmp eq ptr %1261, null
  br i1 %1262, label %1269, label %1263

1263:                                             ; preds = %1259
  %1264 = getelementptr inbounds i8, ptr %1260, i64 16
  %1265 = load ptr, ptr %1264, align 8, !tbaa !29
  %1266 = ptrtoint ptr %1265 to i64
  %1267 = ptrtoint ptr %1261 to i64
  %1268 = sub i64 %1266, %1267
  call void @_ZdlPvm(ptr noundef nonnull %1261, i64 noundef %1268) #30
  br label %1269

1269:                                             ; preds = %1263, %1259
  %1270 = getelementptr inbounds i8, ptr %1260, i64 24
  %1271 = icmp eq ptr %1270, %1257
  br i1 %1271, label %1272, label %1259, !llvm.loop !30

1272:                                             ; preds = %1269
  %1273 = load ptr, ptr %1246, align 8, !tbaa !22
  br label %1274

1274:                                             ; preds = %1272, %1253
  %1275 = phi ptr [ %1273, %1272 ], [ %1255, %1253 ]
  %1276 = icmp eq ptr %1275, null
  br i1 %1276, label %1283, label %1277

1277:                                             ; preds = %1274
  %1278 = getelementptr inbounds i8, ptr %22, i64 24
  %1279 = load ptr, ptr %1278, align 8, !tbaa !24
  %1280 = ptrtoint ptr %1279 to i64
  %1281 = ptrtoint ptr %1275 to i64
  %1282 = sub i64 %1280, %1281
  call void @_ZdlPvm(ptr noundef nonnull %1275, i64 noundef %1282) #30
  br label %1283

1283:                                             ; preds = %1274, %1277
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %22) #26
  br label %1288

1284:                                             ; preds = %1249, %1245
  %1285 = landingpad { ptr, i32 }
          cleanup
          catch ptr @_ZTI5Limit
          catch ptr @_ZTISt9bad_alloc
          catch ptr @_ZTISt9exception
  br label %1286

1286:                                             ; preds = %1284, %1243, %1155
  %1287 = phi { ptr, i32 } [ %1285, %1284 ], [ %1156, %1155 ], [ %1244, %1243 ]
  call void @_ZN5InputD2Ev(ptr noundef nonnull align 8 dereferenceable(32) %22) #26
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %22) #26
  br label %1299

1288:                                             ; preds = %1070, %1283
  %1289 = phi i32 [ %1254, %1283 ], [ 0, %1070 ]
  %1290 = load ptr, ptr %19, align 8, !tbaa !21
  %1291 = icmp eq ptr %1290, %29
  br i1 %1291, label %1292, label %1295

1292:                                             ; preds = %1288
  %1293 = load i64, ptr %30, align 8, !tbaa !16
  %1294 = icmp ult i64 %1293, 16
  call void @llvm.assume(i1 %1294)
  br label %1298

1295:                                             ; preds = %1288
  %1296 = load i64, ptr %29, align 8, !tbaa !18
  %1297 = add i64 %1296, 1
  call void @_ZdlPvm(ptr noundef %1290, i64 noundef %1297) #30
  br label %1298

1298:                                             ; preds = %1292, %1295
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %19) #26
  call void @llvm.lifetime.end.p0(i64 40, ptr nonnull %18) #26
  br label %1354

1299:                                             ; preds = %1286, %1084
  %1300 = phi { ptr, i32 } [ %1287, %1286 ], [ %1085, %1084 ]
  %1301 = extractvalue { ptr, i32 } %1300, 0
  %1302 = extractvalue { ptr, i32 } %1300, 1
  %1303 = load ptr, ptr %19, align 8, !tbaa !21
  %1304 = icmp eq ptr %1303, %29
  br i1 %1304, label %1305, label %1308

1305:                                             ; preds = %1299
  %1306 = load i64, ptr %30, align 8, !tbaa !16
  %1307 = icmp ult i64 %1306, 16
  call void @llvm.assume(i1 %1307)
  br label %1311

1308:                                             ; preds = %1299
  %1309 = load i64, ptr %29, align 8, !tbaa !18
  %1310 = add i64 %1309, 1
  call void @_ZdlPvm(ptr noundef %1303, i64 noundef %1310) #30
  br label %1311

1311:                                             ; preds = %1305, %1308
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %19) #26
  call void @llvm.lifetime.end.p0(i64 40, ptr nonnull %18) #26
  %1312 = call i32 @llvm.eh.typeid.for.p0(ptr nonnull @_ZTI5Limit) #26
  %1313 = icmp eq i32 %1302, %1312
  br i1 %1313, label %1314, label %1326

1314:                                             ; preds = %1311
  %1315 = call ptr @__cxa_begin_catch(ptr %1301) #26
  %1316 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l(ptr noundef nonnull align 8 dereferenceable(8) @_ZSt4cout, ptr noundef nonnull @.str.17, i64 noundef 2)
          to label %1317 unwind label %1352

1317:                                             ; preds = %1314
  %1318 = load ptr, ptr %1315, align 8, !tbaa !47
  %1319 = getelementptr inbounds i8, ptr %1318, i64 16
  %1320 = load ptr, ptr %1319, align 8
  %1321 = call noundef ptr %1320(ptr noundef nonnull align 8 dereferenceable(16) %1315) #26
  %1322 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(ptr noundef nonnull align 8 dereferenceable(8) @_ZSt4cout, ptr noundef %1321)
          to label %1323 unwind label %1352

1323:                                             ; preds = %1317
  %1324 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l(ptr noundef nonnull align 8 dereferenceable(8) %1322, ptr noundef nonnull @.str.18, i64 noundef 11)
          to label %1325 unwind label %1352

1325:                                             ; preds = %1323
  call void @__cxa_end_catch()
  br label %1354

1326:                                             ; preds = %1311
  %1327 = call i32 @llvm.eh.typeid.for.p0(ptr nonnull @_ZTISt9bad_alloc) #26
  %1328 = icmp eq i32 %1302, %1327
  br i1 %1328, label %1329, label %1333

1329:                                             ; preds = %1326
  %1330 = call ptr @__cxa_begin_catch(ptr %1301) #26
  %1331 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l(ptr noundef nonnull align 8 dereferenceable(8) @_ZSt4cout, ptr noundef nonnull @.str.16, i64 noundef 29)
          to label %1332 unwind label %1350

1332:                                             ; preds = %1329
  call void @__cxa_end_catch()
  br label %1354

1333:                                             ; preds = %1326
  %1334 = call i32 @llvm.eh.typeid.for.p0(ptr nonnull @_ZTISt9exception) #26
  %1335 = icmp eq i32 %1302, %1334
  br i1 %1335, label %1336, label %1356

1336:                                             ; preds = %1333
  %1337 = call ptr @__cxa_begin_catch(ptr %1301) #26
  %1338 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l(ptr noundef nonnull align 8 dereferenceable(8) @_ZSt4cerr, ptr noundef nonnull @.str.15, i64 noundef 7)
          to label %1339 unwind label %1348

1339:                                             ; preds = %1336
  %1340 = load ptr, ptr %1337, align 8, !tbaa !47
  %1341 = getelementptr inbounds i8, ptr %1340, i64 16
  %1342 = load ptr, ptr %1341, align 8
  %1343 = call noundef ptr %1342(ptr noundef nonnull align 8 dereferenceable(8) %1337) #26
  %1344 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(ptr noundef nonnull align 8 dereferenceable(8) @_ZSt4cerr, ptr noundef %1343)
          to label %1345 unwind label %1348

1345:                                             ; preds = %1339
  %1346 = invoke noundef nonnull align 8 dereferenceable(8) ptr @_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(ptr noundef nonnull align 8 dereferenceable(8) %1344, i8 noundef signext 10)
          to label %1347 unwind label %1348

1347:                                             ; preds = %1345
  call void @__cxa_end_catch()
  br label %1354

1348:                                             ; preds = %1336, %1345, %1339
  %1349 = landingpad { ptr, i32 }
          cleanup
  invoke void @__cxa_end_catch()
          to label %1356 unwind label %1358

1350:                                             ; preds = %1329
  %1351 = landingpad { ptr, i32 }
          cleanup
  invoke void @__cxa_end_catch()
          to label %1356 unwind label %1358

1352:                                             ; preds = %1323, %1314, %1317
  %1353 = landingpad { ptr, i32 }
          cleanup
  invoke void @__cxa_end_catch()
          to label %1356 unwind label %1358

1354:                                             ; preds = %1325, %1332, %1347, %1298
  %1355 = phi i32 [ %1289, %1298 ], [ 0, %1325 ], [ 0, %1332 ], [ 1, %1347 ]
  ret i32 %1355

1356:                                             ; preds = %1352, %1350, %1348, %1333
  %1357 = phi { ptr, i32 } [ %1300, %1333 ], [ %1349, %1348 ], [ %1351, %1350 ], [ %1353, %1352 ]
  resume { ptr, i32 } %1357

1358:                                             ; preds = %1352, %1350, %1348
  %1359 = landingpad { ptr, i32 }
          catch ptr null
  %1360 = extractvalue { ptr, i32 } %1359, 0
  call void @__clang_call_terminate(ptr %1360) #33
  unreachable

1361:                                             ; preds = %1169, %988
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare i32 @__gxx_personality_v0(...)

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: inlinehint mustprogress uwtable
declare noundef nonnull align 8 dereferenceable(8) ptr @_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc(ptr noundef nonnull align 8 dereferenceable(8), ptr noundef) local_unnamed_addr #2

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

declare void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #3

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt13runtime_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #4

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define internal fastcc void @_ZL10readDimacsRSi(ptr dead_on_unwind noalias writable sret(%struct.Input) align 8 %0, ptr noundef nonnull align 8 dereferenceable(16) %1) unnamed_addr #0 personality ptr @__gxx_personality_v0 {
  %3 = alloca ptr, align 8
  %4 = alloca %"class.std::__cxx11::basic_string", align 8
  %5 = alloca %"class.std::vector.13", align 16
  %6 = alloca %"class.std::__cxx11::basic_istringstream", align 8
  %7 = alloca %"class.std::__cxx11::basic_string", align 8
  %8 = alloca %"class.std::__cxx11::basic_string", align 8
  %9 = alloca %"class.std::__cxx11::basic_string", align 8
  %10 = alloca i64, align 8
  %11 = alloca i64, align 8
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %4) #26
  %12 = getelementptr inbounds i8, ptr %4, i64 16
  store ptr %12, ptr %4, align 8, !tbaa !13
  %13 = getelementptr inbounds i8, ptr %4, i64 8
  store i64 0, ptr %13, align 8, !tbaa !16
  store i8 0, ptr %12, align 8, !tbaa !18
  %14 = getelementptr inbounds i8, ptr %0, i64 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %0, i8 0, i64 32, i1 false)
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5) #26
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  %15 = getelementptr i8, ptr %1, i64 240
  %16 = load ptr, ptr %1, align 8, !tbaa !47
  %17 = getelementptr i8, ptr %16, i64 -24
  %18 = load i64, ptr %17, align 8
  %19 = getelementptr i8, ptr %15, i64 %18
  %20 = load ptr, ptr %19, align 8, !tbaa !55
  %21 = icmp eq ptr %20, null
  br i1 %21, label %46, label %22

22:                                               ; preds = %2
  %23 = getelementptr inbounds i8, ptr %7, i64 16
  %24 = getelementptr inbounds i8, ptr %7, i64 8
  %25 = getelementptr inbounds i8, ptr %0, i64 16
  %26 = getelementptr inbounds i8, ptr %0, i64 24
  %27 = getelementptr inbounds i8, ptr %5, i64 8
  %28 = getelementptr inbounds i8, ptr %5, i64 16
  %29 = getelementptr inbounds i8, ptr %8, i64 16
  %30 = getelementptr inbounds i8, ptr %8, i64 8
  %31 = getelementptr inbounds i8, ptr %9, i64 16
  %32 = getelementptr inbounds i8, ptr %9, i64 8
  %33 = load ptr, ptr @_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE, align 8
  %34 = load ptr, ptr getelementptr inbounds (i8, ptr @_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE, i64 24), align 8
  %35 = getelementptr i8, ptr %33, i64 -24
  %36 = getelementptr inbounds i8, ptr %6, i64 16
  %37 = getelementptr inbounds i8, ptr %6, i64 88
  %38 = getelementptr inbounds i8, ptr %6, i64 104
  %39 = getelementptr inbounds i8, ptr %6, i64 96
  %40 = getelementptr inbounds i8, ptr %6, i64 72
  %41 = load ptr, ptr getelementptr inbounds (i8, ptr @_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE, i64 8), align 8
  %42 = load ptr, ptr getelementptr inbounds (i8, ptr @_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE, i64 16), align 8
  %43 = getelementptr i8, ptr %41, i64 -24
  %44 = getelementptr inbounds i8, ptr %6, i64 8
  %45 = getelementptr inbounds i8, ptr %6, i64 120
  br label %48

46:                                               ; preds = %359, %2
  invoke void @_ZSt16__throw_bad_castv() #27
          to label %47 unwind label %97

47:                                               ; preds = %46
  unreachable

48:                                               ; preds = %22, %359
  %49 = phi ptr [ %20, %22 ], [ %366, %359 ]
  %50 = phi i64 [ 0, %22 ], [ %339, %359 ]
  %51 = phi i8 [ 0, %22 ], [ %338, %359 ]
  %52 = getelementptr inbounds i8, ptr %49, i64 56
  %53 = load i8, ptr %52, align 8, !tbaa !57
  %54 = icmp eq i8 %53, 0
  br i1 %54, label %58, label %55

55:                                               ; preds = %48
  %56 = getelementptr inbounds i8, ptr %49, i64 67
  %57 = load i8, ptr %56, align 1, !tbaa !18
  br label %64

58:                                               ; preds = %48
  invoke void @_ZNKSt5ctypeIcE13_M_widen_initEv(ptr noundef nonnull align 8 dereferenceable(570) %49)
          to label %59 unwind label %95

59:                                               ; preds = %58
  %60 = load ptr, ptr %49, align 8, !tbaa !47
  %61 = getelementptr inbounds i8, ptr %60, i64 48
  %62 = load ptr, ptr %61, align 8
  %63 = invoke noundef signext i8 %62(ptr noundef nonnull align 8 dereferenceable(570) %49, i8 noundef signext 10)
          to label %64 unwind label %95

64:                                               ; preds = %59, %55
  %65 = phi i8 [ %57, %55 ], [ %63, %59 ]
  %66 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_(ptr noundef nonnull align 8 dereferenceable(16) %1, ptr noundef nonnull align 8 dereferenceable(32) %4, i8 noundef signext %65)
          to label %67 unwind label %95

67:                                               ; preds = %64
  %68 = load ptr, ptr %66, align 8, !tbaa !47
  %69 = getelementptr i8, ptr %68, i64 -24
  %70 = load i64, ptr %69, align 8
  %71 = getelementptr inbounds i8, ptr %66, i64 %70
  %72 = getelementptr inbounds i8, ptr %71, i64 32
  %73 = load i32, ptr %72, align 8, !tbaa !49
  %74 = and i32 %73, 5
  %75 = icmp eq i32 %74, 0
  br i1 %75, label %76, label %381

76:                                               ; preds = %67
  call void @llvm.lifetime.start.p0(i64 384, ptr nonnull %6) #26
  invoke void @_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode(ptr noundef nonnull align 8 dereferenceable(120) %6, ptr noundef nonnull align 8 dereferenceable(32) %4, i32 noundef 8)
          to label %77 unwind label %99

77:                                               ; preds = %76
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %7) #26
  store ptr %23, ptr %7, align 8, !tbaa !13
  store i64 0, ptr %24, align 8, !tbaa !16
  store i8 0, ptr %23, align 8, !tbaa !18
  %78 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(32) %7)
          to label %79 unwind label %103

79:                                               ; preds = %77
  %80 = load ptr, ptr %78, align 8, !tbaa !47
  %81 = getelementptr i8, ptr %80, i64 -24
  %82 = load i64, ptr %81, align 8
  %83 = getelementptr inbounds i8, ptr %78, i64 %82
  %84 = getelementptr inbounds i8, ptr %83, i64 32
  %85 = load i32, ptr %84, align 8, !tbaa !49
  %86 = and i32 %85, 5
  %87 = icmp eq i32 %86, 0
  br i1 %87, label %88, label %337, !llvm.loop !60

88:                                               ; preds = %79
  %89 = load i64, ptr %24, align 8, !tbaa !16
  %90 = icmp eq i64 %89, 1
  br i1 %90, label %91, label %209

91:                                               ; preds = %88
  %92 = load ptr, ptr %7, align 8, !tbaa !21
  %93 = load i8, ptr %92, align 1
  %94 = icmp eq i8 %93, 99
  br i1 %94, label %337, label %107, !llvm.loop !60

95:                                               ; preds = %58, %59, %64
  %96 = landingpad { ptr, i32 }
          cleanup
  br label %417

97:                                               ; preds = %397, %46
  %98 = landingpad { ptr, i32 }
          cleanup
  br label %417

99:                                               ; preds = %76
  %100 = landingpad { ptr, i32 }
          cleanup
  br label %379

101:                                              ; preds = %326
  %102 = landingpad { ptr, i32 }
          cleanup
  br label %368

103:                                              ; preds = %77
  %104 = landingpad { ptr, i32 }
          cleanup
  br label %368

105:                                              ; preds = %215
  %106 = landingpad { ptr, i32 }
          cleanup
  br label %368

107:                                              ; preds = %91
  %108 = load i8, ptr %92, align 1
  %109 = icmp eq i8 %108, 112
  br i1 %109, label %110, label %209

110:                                              ; preds = %107
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %8) #26
  store ptr %29, ptr %8, align 8, !tbaa !13
  store i64 0, ptr %30, align 8, !tbaa !16
  store i8 0, ptr %29, align 8, !tbaa !18
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %9) #26
  store ptr %31, ptr %9, align 8, !tbaa !13
  store i64 0, ptr %32, align 8, !tbaa !16
  store i8 0, ptr %31, align 8, !tbaa !18
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %10) #26
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %11) #26
  %111 = trunc nuw i8 %51 to i1
  br i1 %111, label %151, label %112

112:                                              ; preds = %110
  %113 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(32) %8)
          to label %114 unwind label %156

114:                                              ; preds = %112
  %115 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZNSi10_M_extractIlEERSiRT_(ptr noundef nonnull align 8 dereferenceable(16) %113, ptr noundef nonnull align 8 dereferenceable(8) %10)
          to label %116 unwind label %156

116:                                              ; preds = %114
  %117 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZNSi10_M_extractIlEERSiRT_(ptr noundef nonnull align 8 dereferenceable(16) %115, ptr noundef nonnull align 8 dereferenceable(8) %11)
          to label %118 unwind label %156

118:                                              ; preds = %116
  %119 = load ptr, ptr %117, align 8, !tbaa !47
  %120 = getelementptr i8, ptr %119, i64 -24
  %121 = load i64, ptr %120, align 8
  %122 = getelementptr inbounds i8, ptr %117, i64 %121
  %123 = getelementptr inbounds i8, ptr %122, i64 32
  %124 = load i32, ptr %123, align 8, !tbaa !49
  %125 = and i32 %124, 5
  %126 = icmp eq i32 %125, 0
  %127 = load i64, ptr %30, align 8
  %128 = icmp eq i64 %127, 3
  %129 = select i1 %126, i1 %128, i1 false
  br i1 %129, label %130, label %151

130:                                              ; preds = %118
  %131 = load ptr, ptr %8, align 8, !tbaa !21
  %132 = call i32 @bcmp(ptr noundef nonnull dereferenceable(3) %131, ptr noundef nonnull dereferenceable(3) @.str.27, i64 3)
  %133 = icmp ne i32 %132, 0
  %134 = load i64, ptr %10, align 8
  %135 = icmp slt i64 %134, 0
  %136 = select i1 %133, i1 true, i1 %135
  %137 = load i64, ptr %11, align 8
  %138 = icmp slt i64 %137, 0
  %139 = select i1 %136, i1 true, i1 %138
  br i1 %139, label %151, label %140

140:                                              ; preds = %130
  %141 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(32) %9)
          to label %142 unwind label %156

142:                                              ; preds = %140
  %143 = load ptr, ptr %141, align 8, !tbaa !47
  %144 = getelementptr i8, ptr %143, i64 -24
  %145 = load i64, ptr %144, align 8
  %146 = getelementptr inbounds i8, ptr %141, i64 %145
  %147 = getelementptr inbounds i8, ptr %146, i64 32
  %148 = load i32, ptr %147, align 8, !tbaa !49
  %149 = and i32 %148, 5
  %150 = icmp eq i32 %149, 0
  br i1 %150, label %151, label %162

151:                                              ; preds = %142, %130, %118, %110
  %152 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %152, ptr noundef nonnull @.str.28)
          to label %153 unwind label %160

153:                                              ; preds = %151, %165
  %154 = phi ptr [ %166, %165 ], [ %152, %151 ]
  invoke void @__cxa_throw(ptr nonnull %154, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #29
          to label %155 unwind label %158

155:                                              ; preds = %153
  unreachable

156:                                              ; preds = %112, %140, %114, %116
  %157 = landingpad { ptr, i32 }
          cleanup
  br label %189

158:                                              ; preds = %153
  %159 = landingpad { ptr, i32 }
          cleanup
  br label %189

160:                                              ; preds = %151
  %161 = landingpad { ptr, i32 }
          cleanup
  call void @__cxa_free_exception(ptr %152) #26
  br label %189

162:                                              ; preds = %142
  %163 = load i64, ptr %10, align 8, !tbaa !20
  %164 = icmp eq i64 %163, -1
  br i1 %164, label %165, label %169

165:                                              ; preds = %162
  %166 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %166, ptr noundef nonnull @.str.29)
          to label %153 unwind label %167

167:                                              ; preds = %165
  %168 = landingpad { ptr, i32 }
          cleanup
  call void @__cxa_free_exception(ptr %166) #26
  br label %189

169:                                              ; preds = %162
  %170 = load i64, ptr %11, align 8, !tbaa !20
  store i64 %163, ptr %0, align 8, !tbaa !42
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %11) #26
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %10) #26
  %171 = load ptr, ptr %9, align 8, !tbaa !21
  %172 = icmp eq ptr %171, %31
  br i1 %172, label %173, label %176

173:                                              ; preds = %169
  %174 = load i64, ptr %32, align 8, !tbaa !16
  %175 = icmp ult i64 %174, 16
  call void @llvm.assume(i1 %175)
  br label %179

176:                                              ; preds = %169
  %177 = load i64, ptr %31, align 8, !tbaa !18
  %178 = add i64 %177, 1
  call void @_ZdlPvm(ptr noundef %171, i64 noundef %178) #30
  br label %179

179:                                              ; preds = %173, %176
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %9) #26
  %180 = load ptr, ptr %8, align 8, !tbaa !21
  %181 = icmp eq ptr %180, %29
  br i1 %181, label %182, label %185

182:                                              ; preds = %179
  %183 = load i64, ptr %30, align 8, !tbaa !16
  %184 = icmp ult i64 %183, 16
  call void @llvm.assume(i1 %184)
  br label %188

185:                                              ; preds = %179
  %186 = load i64, ptr %29, align 8, !tbaa !18
  %187 = add i64 %186, 1
  call void @_ZdlPvm(ptr noundef %180, i64 noundef %187) #30
  br label %188

188:                                              ; preds = %182, %185
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %8) #26
  br label %337

189:                                              ; preds = %156, %158, %167, %160
  %190 = phi { ptr, i32 } [ %161, %160 ], [ %168, %167 ], [ %157, %156 ], [ %159, %158 ]
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %11) #26
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %10) #26
  %191 = load ptr, ptr %9, align 8, !tbaa !21
  %192 = icmp eq ptr %191, %31
  br i1 %192, label %193, label %196

193:                                              ; preds = %189
  %194 = load i64, ptr %32, align 8, !tbaa !16
  %195 = icmp ult i64 %194, 16
  call void @llvm.assume(i1 %195)
  br label %199

196:                                              ; preds = %189
  %197 = load i64, ptr %31, align 8, !tbaa !18
  %198 = add i64 %197, 1
  call void @_ZdlPvm(ptr noundef %191, i64 noundef %198) #30
  br label %199

199:                                              ; preds = %193, %196
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %9) #26
  %200 = load ptr, ptr %8, align 8, !tbaa !21
  %201 = icmp eq ptr %200, %29
  br i1 %201, label %202, label %205

202:                                              ; preds = %199
  %203 = load i64, ptr %30, align 8, !tbaa !16
  %204 = icmp ult i64 %203, 16
  call void @llvm.assume(i1 %204)
  br label %208

205:                                              ; preds = %199
  %206 = load i64, ptr %29, align 8, !tbaa !18
  %207 = add i64 %206, 1
  call void @_ZdlPvm(ptr noundef %200, i64 noundef %207) #30
  br label %208

208:                                              ; preds = %202, %205
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %8) #26
  br label %368

209:                                              ; preds = %88, %107
  %210 = trunc nuw i8 %51 to i1
  br i1 %210, label %211, label %213

211:                                              ; preds = %209
  %212 = tail call ptr @__errno_location() #32
  br label %218

213:                                              ; preds = %209
  %214 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %214, ptr noundef nonnull @.str.30)
          to label %215 unwind label %216

215:                                              ; preds = %213
  invoke void @__cxa_throw(ptr nonnull %214, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #29
          to label %437 unwind label %105

216:                                              ; preds = %213
  %217 = landingpad { ptr, i32 }
          cleanup
  call void @__cxa_free_exception(ptr %214) #26
  br label %368

218:                                              ; preds = %211, %328
  %219 = load ptr, ptr %7, align 8, !tbaa !21
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %3) #26
  %220 = load i32, ptr %212, align 4, !tbaa !37
  store i32 0, ptr %212, align 4, !tbaa !37
  %221 = call noundef i64 @__isoc23_strtoll(ptr noundef %219, ptr noundef nonnull %3, i32 noundef 10)
  %222 = load ptr, ptr %3, align 8, !tbaa !19
  %223 = icmp eq ptr %222, %219
  br i1 %223, label %224, label %232

224:                                              ; preds = %218
  invoke void @_ZSt24__throw_invalid_argumentPKc(ptr noundef nonnull @.str.36) #27
          to label %225 unwind label %226

225:                                              ; preds = %224
  unreachable

226:                                              ; preds = %235, %224
  %227 = landingpad { ptr, i32 }
          cleanup
  %228 = load i32, ptr %212, align 4, !tbaa !37
  %229 = icmp eq i32 %228, 0
  br i1 %229, label %230, label %231

230:                                              ; preds = %226
  store i32 %220, ptr %212, align 4, !tbaa !37
  br label %231

231:                                              ; preds = %230, %226
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #26
  br label %368

232:                                              ; preds = %218
  %233 = load i32, ptr %212, align 4, !tbaa !37
  %234 = icmp eq i32 %233, 34
  br i1 %234, label %235, label %237

235:                                              ; preds = %232
  invoke void @_ZSt20__throw_out_of_rangePKc(ptr noundef nonnull @.str.36) #27
          to label %236 unwind label %226

236:                                              ; preds = %235
  unreachable

237:                                              ; preds = %232
  %238 = ptrtoint ptr %222 to i64
  %239 = ptrtoint ptr %219 to i64
  %240 = sub i64 %238, %239
  %241 = icmp eq i32 %233, 0
  br i1 %241, label %242, label %243

242:                                              ; preds = %237
  store i32 %220, ptr %212, align 4, !tbaa !37
  br label %243

243:                                              ; preds = %242, %237
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #26
  %244 = load i64, ptr %24, align 8, !tbaa !16
  %245 = icmp eq i64 %240, %244
  br i1 %245, label %257, label %246

246:                                              ; preds = %243
  %247 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %247, ptr noundef nonnull @.str.31)
          to label %248 unwind label %255

248:                                              ; preds = %246, %288, %266
  %249 = phi ptr [ %267, %266 ], [ %289, %288 ], [ %247, %246 ]
  invoke void @__cxa_throw(ptr nonnull %249, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #29
          to label %250 unwind label %253

250:                                              ; preds = %248
  unreachable

251:                                              ; preds = %278, %306
  %252 = landingpad { ptr, i32 }
          cleanup
  br label %368

253:                                              ; preds = %248, %304
  %254 = landingpad { ptr, i32 }
          cleanup
  br label %368

255:                                              ; preds = %246
  %256 = landingpad { ptr, i32 }
          cleanup
  call void @__cxa_free_exception(ptr %247) #26
  br label %368

257:                                              ; preds = %243
  switch i64 %221, label %284 [
    i64 0, label %258
    i64 -9223372036854775808, label %288
  ]

258:                                              ; preds = %257
  %259 = load ptr, ptr %25, align 8, !tbaa !25
  %260 = load ptr, ptr %14, align 8, !tbaa !22
  %261 = ptrtoint ptr %259 to i64
  %262 = ptrtoint ptr %260 to i64
  %263 = sub i64 %261, %262
  %264 = sdiv exact i64 %263, 24
  %265 = icmp ult i64 %264, %50
  br i1 %265, label %270, label %266

266:                                              ; preds = %258
  %267 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %267, ptr noundef nonnull @.str.32)
          to label %248 unwind label %268

268:                                              ; preds = %266
  %269 = landingpad { ptr, i32 }
          cleanup
  call void @__cxa_free_exception(ptr %267) #26
  br label %368

270:                                              ; preds = %258
  %271 = load ptr, ptr %26, align 8, !tbaa !24
  %272 = icmp eq ptr %259, %271
  br i1 %272, label %278, label %273

273:                                              ; preds = %270
  %274 = load <2 x ptr>, ptr %5, align 16, !tbaa !19
  store <2 x ptr> %274, ptr %259, align 8, !tbaa !19
  %275 = getelementptr inbounds i8, ptr %259, i64 16
  %276 = load ptr, ptr %28, align 16, !tbaa !29
  store ptr %276, ptr %275, align 8, !tbaa !29
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) %5, i8 0, i64 24, i1 false)
  %277 = getelementptr inbounds i8, ptr %259, i64 24
  store ptr %277, ptr %25, align 8, !tbaa !25
  br label %326

278:                                              ; preds = %270
  invoke void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJS1_EEEvDpOT_(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull align 8 dereferenceable(24) %5)
          to label %279 unwind label %251

279:                                              ; preds = %278
  %280 = load ptr, ptr %5, align 16, !tbaa !27
  %281 = load ptr, ptr %27, align 8, !tbaa !33
  %282 = icmp eq ptr %281, %280
  br i1 %282, label %326, label %283

283:                                              ; preds = %279
  store ptr %280, ptr %27, align 8, !tbaa !33
  br label %326

284:                                              ; preds = %257
  %285 = call noundef i64 @llvm.abs.i64(i64 %221, i1 true)
  %286 = load i64, ptr %0, align 8, !tbaa !42
  %287 = icmp ugt i64 %285, %286
  br i1 %287, label %288, label %292

288:                                              ; preds = %257, %284
  %289 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %289, ptr noundef nonnull @.str.33)
          to label %248 unwind label %290

290:                                              ; preds = %288
  %291 = landingpad { ptr, i32 }
          cleanup
  call void @__cxa_free_exception(ptr %289) #26
  br label %368

292:                                              ; preds = %284
  %293 = load ptr, ptr %27, align 8, !tbaa !33
  %294 = load ptr, ptr %28, align 16, !tbaa !29
  %295 = icmp eq ptr %293, %294
  br i1 %295, label %298, label %296

296:                                              ; preds = %292
  store i64 %221, ptr %293, align 8, !tbaa !20
  %297 = getelementptr inbounds i8, ptr %293, i64 8
  store ptr %297, ptr %27, align 8, !tbaa !33
  br label %326

298:                                              ; preds = %292
  %299 = load ptr, ptr %5, align 16, !tbaa !27
  %300 = ptrtoint ptr %293 to i64
  %301 = ptrtoint ptr %299 to i64
  %302 = sub i64 %300, %301
  %303 = icmp eq i64 %302, 9223372036854775800
  br i1 %303, label %304, label %306

304:                                              ; preds = %298
  invoke void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.22) #27
          to label %305 unwind label %253

305:                                              ; preds = %304
  unreachable

306:                                              ; preds = %298
  %307 = ashr exact i64 %302, 3
  %308 = call i64 @llvm.umax.i64(i64 %307, i64 1)
  %309 = add nsw i64 %308, %307
  %310 = icmp ult i64 %309, %307
  %311 = call i64 @llvm.umin.i64(i64 %309, i64 1152921504606846975)
  %312 = select i1 %310, i64 1152921504606846975, i64 %311
  %313 = icmp ne i64 %312, 0
  call void @llvm.assume(i1 %313)
  %314 = shl nuw nsw i64 %312, 3
  %315 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %314) #28
          to label %316 unwind label %251

316:                                              ; preds = %306
  %317 = getelementptr inbounds i8, ptr %315, i64 %302
  store i64 %221, ptr %317, align 8, !tbaa !20
  %318 = icmp sgt i64 %302, 0
  br i1 %318, label %319, label %320

319:                                              ; preds = %316
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %315, ptr align 8 %299, i64 %302, i1 false)
  br label %320

320:                                              ; preds = %319, %316
  %321 = icmp eq ptr %299, null
  br i1 %321, label %323, label %322

322:                                              ; preds = %320
  call void @_ZdlPvm(ptr noundef nonnull %299, i64 noundef %302) #30
  br label %323

323:                                              ; preds = %322, %320
  %324 = getelementptr inbounds i8, ptr %317, i64 8
  store ptr %315, ptr %5, align 16, !tbaa !27
  store ptr %324, ptr %27, align 8, !tbaa !33
  %325 = getelementptr inbounds i64, ptr %315, i64 %312
  store ptr %325, ptr %28, align 16, !tbaa !29
  br label %326

326:                                              ; preds = %273, %323, %296, %283, %279
  %327 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(32) %7)
          to label %328 unwind label %101

328:                                              ; preds = %326
  %329 = load ptr, ptr %327, align 8, !tbaa !47
  %330 = getelementptr i8, ptr %329, i64 -24
  %331 = load i64, ptr %330, align 8
  %332 = getelementptr inbounds i8, ptr %327, i64 %331
  %333 = getelementptr inbounds i8, ptr %332, i64 32
  %334 = load i32, ptr %333, align 8, !tbaa !49
  %335 = and i32 %334, 5
  %336 = icmp eq i32 %335, 0
  br i1 %336, label %218, label %337, !llvm.loop !61

337:                                              ; preds = %328, %79, %91, %188
  %338 = phi i8 [ 1, %188 ], [ %51, %91 ], [ %51, %79 ], [ %51, %328 ]
  %339 = phi i64 [ %170, %188 ], [ %50, %91 ], [ %50, %79 ], [ %50, %328 ]
  %340 = load ptr, ptr %7, align 8, !tbaa !21
  %341 = icmp eq ptr %340, %23
  br i1 %341, label %342, label %345

342:                                              ; preds = %337
  %343 = load i64, ptr %24, align 8, !tbaa !16
  %344 = icmp ult i64 %343, 16
  call void @llvm.assume(i1 %344)
  br label %348

345:                                              ; preds = %337
  %346 = load i64, ptr %23, align 8, !tbaa !18
  %347 = add i64 %346, 1
  call void @_ZdlPvm(ptr noundef %340, i64 noundef %347) #30
  br label %348

348:                                              ; preds = %342, %345
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %7) #26
  store ptr %33, ptr %6, align 8, !tbaa !47
  %349 = load i64, ptr %35, align 8
  %350 = getelementptr inbounds i8, ptr %6, i64 %349
  store ptr %34, ptr %350, align 8, !tbaa !47
  store ptr getelementptr inbounds inrange(-16, 112) (i8, ptr @_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE, i64 16), ptr %36, align 8, !tbaa !47
  %351 = load ptr, ptr %37, align 8, !tbaa !21
  %352 = icmp eq ptr %351, %38
  br i1 %352, label %353, label %356

353:                                              ; preds = %348
  %354 = load i64, ptr %39, align 8, !tbaa !16
  %355 = icmp ult i64 %354, 16
  call void @llvm.assume(i1 %355)
  br label %359

356:                                              ; preds = %348
  %357 = load i64, ptr %38, align 8, !tbaa !18
  %358 = add i64 %357, 1
  call void @_ZdlPvm(ptr noundef %351, i64 noundef %358) #30
  br label %359

359:                                              ; preds = %353, %356
  store ptr getelementptr inbounds inrange(-16, 112) (i8, ptr @_ZTVSt15basic_streambufIcSt11char_traitsIcEE, i64 16), ptr %36, align 8, !tbaa !47
  call void @_ZNSt6localeD1Ev(ptr noundef nonnull align 8 dereferenceable(8) %40) #26
  store ptr %41, ptr %6, align 8, !tbaa !47
  %360 = load i64, ptr %43, align 8
  %361 = getelementptr inbounds i8, ptr %6, i64 %360
  store ptr %42, ptr %361, align 8, !tbaa !47
  store i64 0, ptr %44, align 8, !tbaa !62
  call void @_ZNSt8ios_baseD2Ev(ptr noundef nonnull align 8 dereferenceable(264) %45) #26
  call void @llvm.lifetime.end.p0(i64 384, ptr nonnull %6) #26
  %362 = load ptr, ptr %1, align 8, !tbaa !47
  %363 = getelementptr i8, ptr %362, i64 -24
  %364 = load i64, ptr %363, align 8
  %365 = getelementptr i8, ptr %15, i64 %364
  %366 = load ptr, ptr %365, align 8, !tbaa !55
  %367 = icmp eq ptr %366, null
  br i1 %367, label %46, label %48

368:                                              ; preds = %251, %253, %101, %105, %103, %255, %268, %290, %231, %216, %208
  %369 = phi { ptr, i32 } [ %190, %208 ], [ %217, %216 ], [ %256, %255 ], [ %269, %268 ], [ %291, %290 ], [ %227, %231 ], [ %102, %101 ], [ %104, %103 ], [ %106, %105 ], [ %252, %251 ], [ %254, %253 ]
  %370 = load ptr, ptr %7, align 8, !tbaa !21
  %371 = icmp eq ptr %370, %23
  br i1 %371, label %372, label %375

372:                                              ; preds = %368
  %373 = load i64, ptr %24, align 8, !tbaa !16
  %374 = icmp ult i64 %373, 16
  call void @llvm.assume(i1 %374)
  br label %378

375:                                              ; preds = %368
  %376 = load i64, ptr %23, align 8, !tbaa !18
  %377 = add i64 %376, 1
  call void @_ZdlPvm(ptr noundef %370, i64 noundef %377) #30
  br label %378

378:                                              ; preds = %372, %375
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %7) #26
  call void @_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(ptr noundef nonnull align 8 dereferenceable(120) %6) #26
  br label %379

379:                                              ; preds = %378, %99
  %380 = phi { ptr, i32 } [ %369, %378 ], [ %100, %99 ]
  call void @llvm.lifetime.end.p0(i64 384, ptr nonnull %6) #26
  br label %417

381:                                              ; preds = %67
  %382 = trunc nuw i8 %51 to i1
  br i1 %382, label %383, label %395

383:                                              ; preds = %381
  %384 = load ptr, ptr %5, align 16, !tbaa !19
  %385 = load ptr, ptr %27, align 8, !tbaa !19
  %386 = icmp eq ptr %384, %385
  br i1 %386, label %387, label %395

387:                                              ; preds = %383
  %388 = load ptr, ptr %25, align 8, !tbaa !25
  %389 = load ptr, ptr %14, align 8, !tbaa !22
  %390 = ptrtoint ptr %388 to i64
  %391 = ptrtoint ptr %389 to i64
  %392 = sub i64 %390, %391
  %393 = sdiv exact i64 %392, 24
  %394 = icmp eq i64 %393, %50
  br i1 %394, label %400, label %395

395:                                              ; preds = %387, %383, %381
  %396 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt13runtime_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %396, ptr noundef nonnull @.str.34)
          to label %397 unwind label %398

397:                                              ; preds = %395
  invoke void @__cxa_throw(ptr nonnull %396, ptr nonnull @_ZTISt13runtime_error, ptr nonnull @_ZNSt13runtime_errorD1Ev) #29
          to label %437 unwind label %97

398:                                              ; preds = %395
  %399 = landingpad { ptr, i32 }
          cleanup
  call void @__cxa_free_exception(ptr %396) #26
  br label %417

400:                                              ; preds = %387
  %401 = icmp eq ptr %384, null
  br i1 %401, label %407, label %402

402:                                              ; preds = %400
  %403 = load ptr, ptr %28, align 16, !tbaa !29
  %404 = ptrtoint ptr %403 to i64
  %405 = ptrtoint ptr %384 to i64
  %406 = sub i64 %404, %405
  call void @_ZdlPvm(ptr noundef nonnull %384, i64 noundef %406) #30
  br label %407

407:                                              ; preds = %400, %402
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #26
  %408 = load ptr, ptr %4, align 8, !tbaa !21
  %409 = icmp eq ptr %408, %12
  br i1 %409, label %410, label %413

410:                                              ; preds = %407
  %411 = load i64, ptr %13, align 8, !tbaa !16
  %412 = icmp ult i64 %411, 16
  call void @llvm.assume(i1 %412)
  br label %416

413:                                              ; preds = %407
  %414 = load i64, ptr %12, align 8, !tbaa !18
  %415 = add i64 %414, 1
  call void @_ZdlPvm(ptr noundef %408, i64 noundef %415) #30
  br label %416

416:                                              ; preds = %410, %413
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %4) #26
  ret void

417:                                              ; preds = %95, %97, %398, %379
  %418 = phi { ptr, i32 } [ %380, %379 ], [ %399, %398 ], [ %96, %95 ], [ %98, %97 ]
  %419 = load ptr, ptr %5, align 16, !tbaa !27
  %420 = icmp eq ptr %419, null
  br i1 %420, label %427, label %421

421:                                              ; preds = %417
  %422 = getelementptr inbounds i8, ptr %5, i64 16
  %423 = load ptr, ptr %422, align 16, !tbaa !29
  %424 = ptrtoint ptr %423 to i64
  %425 = ptrtoint ptr %419 to i64
  %426 = sub i64 %424, %425
  call void @_ZdlPvm(ptr noundef nonnull %419, i64 noundef %426) #30
  br label %427

427:                                              ; preds = %417, %421
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #26
  call void @_ZN5InputD2Ev(ptr noundef nonnull align 8 dereferenceable(32) %0) #26
  %428 = load ptr, ptr %4, align 8, !tbaa !21
  %429 = icmp eq ptr %428, %12
  br i1 %429, label %430, label %433

430:                                              ; preds = %427
  %431 = load i64, ptr %13, align 8, !tbaa !16
  %432 = icmp ult i64 %431, 16
  call void @llvm.assume(i1 %432)
  br label %436

433:                                              ; preds = %427
  %434 = load i64, ptr %12, align 8, !tbaa !18
  %435 = add i64 %434, 1
  call void @_ZdlPvm(ptr noundef %428, i64 noundef %435) #30
  br label %436

436:                                              ; preds = %430, %433
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %4) #26
  resume { ptr, i32 } %418

437:                                              ; preds = %397, %215
  unreachable
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN5InputD2Ev(ptr noundef nonnull align 8 dereferenceable(32) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = getelementptr inbounds i8, ptr %0, i64 8
  %3 = load ptr, ptr %2, align 8, !tbaa !22
  %4 = getelementptr inbounds i8, ptr %0, i64 16
  %5 = load ptr, ptr %4, align 8, !tbaa !25
  %6 = icmp eq ptr %3, %5
  br i1 %6, label %22, label %7

7:                                                ; preds = %1, %17
  %8 = phi ptr [ %18, %17 ], [ %3, %1 ]
  %9 = load ptr, ptr %8, align 8, !tbaa !27
  %10 = icmp eq ptr %9, null
  br i1 %10, label %17, label %11

11:                                               ; preds = %7
  %12 = getelementptr inbounds i8, ptr %8, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !29
  %14 = ptrtoint ptr %13 to i64
  %15 = ptrtoint ptr %9 to i64
  %16 = sub i64 %14, %15
  tail call void @_ZdlPvm(ptr noundef nonnull %9, i64 noundef %16) #30
  br label %17

17:                                               ; preds = %11, %7
  %18 = getelementptr inbounds i8, ptr %8, i64 24
  %19 = icmp eq ptr %18, %5
  br i1 %19, label %20, label %7, !llvm.loop !30

20:                                               ; preds = %17
  %21 = load ptr, ptr %2, align 8, !tbaa !22
  br label %22

22:                                               ; preds = %20, %1
  %23 = phi ptr [ %21, %20 ], [ %3, %1 ]
  %24 = icmp eq ptr %23, null
  br i1 %24, label %31, label %25

25:                                               ; preds = %22
  %26 = getelementptr inbounds i8, ptr %0, i64 24
  %27 = load ptr, ptr %26, align 8, !tbaa !24
  %28 = ptrtoint ptr %27 to i64
  %29 = ptrtoint ptr %23 to i64
  %30 = sub i64 %28, %29
  tail call void @_ZdlPvm(ptr noundef nonnull %23, i64 noundef %30) #30
  br label %31

31:                                               ; preds = %22, %25
  ret void
}

; Function Attrs: mustprogress uwtable
declare void @_ZNSt14basic_ifstreamIcSt11char_traitsIcEEC1ERKNSt7__cxx1112basic_stringIcS1_SaIcEEESt13_Ios_Openmode(ptr noundef nonnull align 8 dereferenceable(256), ptr noundef nonnull align 8 dereferenceable(32), i32 noundef) unnamed_addr #0 align 2

; Function Attrs: nounwind
declare i64 @_ZNSt6chrono3_V212steady_clock3nowEv() local_unnamed_addr #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #6

; Function Attrs: mustprogress uwtable
define internal fastcc noundef zeroext i1 @_ZL5solveRK5InputR6Budget(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef nonnull align 8 dereferenceable(40) %1) unnamed_addr #0 personality ptr @__gxx_personality_v0 {
  %3 = alloca %"class.std::vector", align 8
  %4 = alloca %"class.std::map.28", align 8
  %5 = alloca %"class.std::vector", align 8
  %6 = alloca [1 x %"class.std::vector.13"], align 8
  %7 = alloca %"class.std::vector", align 8
  %8 = alloca %"class.std::vector", align 8
  %9 = alloca %"class.std::vector", align 8
  %10 = alloca %class.Arena, align 8
  %11 = alloca %class.Arena, align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %9) #26
  %12 = getelementptr inbounds i8, ptr %0, i64 8
  tail call void @llvm.experimental.noalias.scope.decl(metadata !64)
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %7) #26, !noalias !64
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %8) #26, !noalias !64
  call fastcc void @_ZL10pairReduceRKSt6vectorIS_IlSaIlEESaIS1_EEbR6Budget(ptr dead_on_unwind nonnull writable sret(%"class.std::vector") align 8 %8, ptr noundef nonnull align 8 dereferenceable(24) %12, i1 noundef zeroext false, ptr noundef nonnull align 8 dereferenceable(40) %1), !noalias !64
  invoke fastcc void @_ZL10pairReduceRKSt6vectorIS_IlSaIlEESaIS1_EEbR6Budget(ptr dead_on_unwind nonnull writable sret(%"class.std::vector") align 8 %7, ptr noundef nonnull align 8 dereferenceable(24) %8, i1 noundef zeroext true, ptr noundef nonnull align 8 dereferenceable(40) %1)
          to label %13 unwind label %652, !noalias !64

13:                                               ; preds = %2
  call void @llvm.experimental.noalias.scope.decl(metadata !67)
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #26, !noalias !70
  invoke fastcc void @_ZL5cleanRKSt6vectorIS_IlSaIlEESaIS1_EER6Budget(ptr dead_on_unwind nonnull writable sret(%"class.std::vector") align 8 %3, ptr noundef nonnull readonly align 8 dereferenceable(24) %7, ptr noundef nonnull align 8 dereferenceable(40) %1)
          to label %14 unwind label %654

14:                                               ; preds = %13
  call void @llvm.lifetime.start.p0(i64 48, ptr nonnull %4) #26, !noalias !70
  %15 = getelementptr inbounds i8, ptr %4, i64 8
  store i32 0, ptr %15, align 8, !tbaa !71, !noalias !70
  %16 = getelementptr inbounds i8, ptr %4, i64 16
  store ptr null, ptr %16, align 8, !tbaa !75, !noalias !70
  %17 = getelementptr inbounds i8, ptr %4, i64 24
  store ptr %15, ptr %17, align 8, !tbaa !76, !noalias !70
  %18 = getelementptr inbounds i8, ptr %4, i64 32
  store ptr %15, ptr %18, align 8, !tbaa !77, !noalias !70
  %19 = getelementptr inbounds i8, ptr %4, i64 40
  store i64 0, ptr %19, align 8, !tbaa !78, !noalias !70
  %20 = getelementptr inbounds i8, ptr %3, i64 8
  %21 = load ptr, ptr %20, align 8, !tbaa !25, !noalias !70
  %22 = load ptr, ptr %3, align 8, !tbaa !22, !noalias !70
  %23 = icmp eq ptr %21, %22
  br i1 %23, label %555, label %27

24:                                               ; preds = %39
  %25 = load ptr, ptr %17, align 8, !tbaa !76, !noalias !70
  %26 = icmp eq ptr %25, %15
  br i1 %26, label %555, label %244

27:                                               ; preds = %14, %39
  %28 = phi ptr [ %40, %39 ], [ %22, %14 ]
  %29 = phi ptr [ %41, %39 ], [ %21, %14 ]
  %30 = phi i64 [ %42, %39 ], [ 0, %14 ]
  %31 = getelementptr inbounds %"class.std::vector.13", ptr %28, i64 %30
  %32 = load ptr, ptr %31, align 8, !tbaa !19, !noalias !67
  %33 = getelementptr inbounds i8, ptr %31, i64 8
  %34 = load ptr, ptr %33, align 8, !tbaa !19, !noalias !67
  %35 = icmp eq ptr %32, %34
  br i1 %35, label %39, label %48

36:                                               ; preds = %241
  %37 = load ptr, ptr %20, align 8, !tbaa !25, !noalias !70
  %38 = load ptr, ptr %3, align 8, !tbaa !22, !noalias !70
  br label %39

39:                                               ; preds = %36, %27
  %40 = phi ptr [ %38, %36 ], [ %28, %27 ]
  %41 = phi ptr [ %37, %36 ], [ %29, %27 ]
  %42 = add nuw i64 %30, 1
  %43 = ptrtoint ptr %41 to i64
  %44 = ptrtoint ptr %40 to i64
  %45 = sub i64 %43, %44
  %46 = sdiv exact i64 %45, 24
  %47 = icmp ult i64 %42, %46
  br i1 %47, label %27, label %24, !llvm.loop !79

48:                                               ; preds = %27, %241
  %49 = phi ptr [ %242, %241 ], [ %32, %27 ]
  %50 = load i64, ptr %49, align 8, !tbaa !20, !noalias !67
  invoke void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %1)
          to label %51 unwind label %224, !noalias !67

51:                                               ; preds = %48
  %52 = call noundef i64 @llvm.abs.i64(i64 %50, i1 true)
  %53 = load ptr, ptr %16, align 8, !tbaa !75, !noalias !70
  %54 = icmp eq ptr %53, null
  br i1 %54, label %73, label %55

55:                                               ; preds = %51, %55
  %56 = phi ptr [ %64, %55 ], [ %53, %51 ]
  %57 = phi ptr [ %61, %55 ], [ %15, %51 ]
  %58 = getelementptr inbounds i8, ptr %56, i64 32
  %59 = load i64, ptr %58, align 8, !tbaa !20, !noalias !67
  %60 = icmp ult i64 %59, %52
  %61 = select i1 %60, ptr %57, ptr %56
  %62 = select i1 %60, i64 24, i64 16
  %63 = getelementptr inbounds i8, ptr %56, i64 %62
  %64 = load ptr, ptr %63, align 8, !tbaa !19, !noalias !67
  %65 = icmp eq ptr %64, null
  br i1 %65, label %66, label %55, !llvm.loop !80

66:                                               ; preds = %55
  %67 = icmp eq ptr %61, %15
  br i1 %67, label %73, label %68

68:                                               ; preds = %66
  %69 = select i1 %60, ptr %57, ptr %56
  %70 = getelementptr inbounds i8, ptr %69, i64 32
  %71 = load i64, ptr %70, align 8, !tbaa !20, !noalias !67
  %72 = icmp ult i64 %52, %71
  br i1 %72, label %73, label %213

73:                                               ; preds = %68, %66, %51
  %74 = phi i1 [ false, %68 ], [ true, %66 ], [ true, %51 ]
  %75 = phi ptr [ %61, %68 ], [ %61, %66 ], [ %15, %51 ]
  %76 = invoke noalias noundef nonnull dereferenceable(72) ptr @_Znwm(i64 noundef 72) #28
          to label %77 unwind label %226, !noalias !67

77:                                               ; preds = %73
  %78 = getelementptr inbounds i8, ptr %76, i64 32
  store i64 %52, ptr %78, align 8, !tbaa !81, !noalias !67
  %79 = getelementptr inbounds i8, ptr %76, i64 40
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %79, i8 0, i64 32, i1 false), !noalias !67
  br i1 %74, label %80, label %112

80:                                               ; preds = %77
  %81 = load i64, ptr %19, align 8, !tbaa !78, !noalias !70
  %82 = icmp eq i64 %81, 0
  br i1 %82, label %88, label %83

83:                                               ; preds = %80
  %84 = load ptr, ptr %18, align 8, !tbaa !19, !noalias !70
  %85 = getelementptr inbounds i8, ptr %84, i64 32
  %86 = load i64, ptr %85, align 8, !tbaa !20, !noalias !67
  %87 = icmp ult i64 %86, %52
  br i1 %87, label %197, label %88

88:                                               ; preds = %83, %80
  br i1 %54, label %99, label %89

89:                                               ; preds = %88, %89
  %90 = phi ptr [ %96, %89 ], [ %53, %88 ]
  %91 = getelementptr inbounds i8, ptr %90, i64 32
  %92 = load i64, ptr %91, align 8, !tbaa !20, !noalias !67
  %93 = icmp ult i64 %52, %92
  %94 = select i1 %93, i64 16, i64 24
  %95 = getelementptr inbounds i8, ptr %90, i64 %94
  %96 = load ptr, ptr %95, align 8, !tbaa !19, !noalias !67
  %97 = icmp eq ptr %96, null
  br i1 %97, label %98, label %89, !llvm.loop !84

98:                                               ; preds = %89
  br i1 %93, label %99, label %107

99:                                               ; preds = %98, %88
  %100 = phi ptr [ %90, %98 ], [ %15, %88 ]
  %101 = load ptr, ptr %17, align 8, !tbaa !76, !noalias !70
  %102 = icmp eq ptr %100, %101
  br i1 %102, label %197, label %103

103:                                              ; preds = %99
  %104 = call noundef ptr @_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(ptr noundef nonnull %100) #34, !noalias !67
  %105 = getelementptr inbounds i8, ptr %104, i64 32
  %106 = load i64, ptr %105, align 8, !tbaa !20, !noalias !67
  br label %107

107:                                              ; preds = %103, %98
  %108 = phi i64 [ %106, %103 ], [ %92, %98 ]
  %109 = phi ptr [ %100, %103 ], [ %90, %98 ]
  %110 = phi ptr [ %104, %103 ], [ %90, %98 ]
  %111 = icmp ult i64 %108, %52
  br i1 %111, label %197, label %211

112:                                              ; preds = %77
  %113 = getelementptr inbounds i8, ptr %75, i64 32
  %114 = load i64, ptr %113, align 8, !tbaa !20, !noalias !67
  %115 = icmp ult i64 %52, %114
  br i1 %115, label %116, label %153

116:                                              ; preds = %112
  %117 = load ptr, ptr %17, align 8, !tbaa !19, !noalias !70
  %118 = icmp eq ptr %117, %75
  br i1 %118, label %193, label %119

119:                                              ; preds = %116
  %120 = call noundef ptr @_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(ptr noundef nonnull %75) #34, !noalias !67
  %121 = getelementptr inbounds i8, ptr %120, i64 32
  %122 = load i64, ptr %121, align 8, !tbaa !20, !noalias !67
  %123 = icmp ult i64 %122, %52
  br i1 %123, label %124, label %130

124:                                              ; preds = %119
  %125 = getelementptr inbounds i8, ptr %120, i64 24
  %126 = load ptr, ptr %125, align 8, !tbaa !85, !noalias !67
  %127 = icmp eq ptr %126, null
  %128 = select i1 %127, ptr null, ptr %75
  %129 = select i1 %127, ptr %120, ptr %75
  br label %197

130:                                              ; preds = %119
  br i1 %54, label %141, label %131

131:                                              ; preds = %130, %131
  %132 = phi ptr [ %138, %131 ], [ %53, %130 ]
  %133 = getelementptr inbounds i8, ptr %132, i64 32
  %134 = load i64, ptr %133, align 8, !tbaa !20, !noalias !67
  %135 = icmp ult i64 %52, %134
  %136 = select i1 %135, i64 16, i64 24
  %137 = getelementptr inbounds i8, ptr %132, i64 %136
  %138 = load ptr, ptr %137, align 8, !tbaa !19, !noalias !67
  %139 = icmp eq ptr %138, null
  br i1 %139, label %140, label %131, !llvm.loop !84

140:                                              ; preds = %131
  br i1 %135, label %141, label %148

141:                                              ; preds = %140, %130
  %142 = phi ptr [ %132, %140 ], [ %15, %130 ]
  %143 = icmp eq ptr %142, %117
  br i1 %143, label %197, label %144

144:                                              ; preds = %141
  %145 = call noundef ptr @_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(ptr noundef nonnull %142) #34, !noalias !67
  %146 = getelementptr inbounds i8, ptr %145, i64 32
  %147 = load i64, ptr %146, align 8, !tbaa !20, !noalias !67
  br label %148

148:                                              ; preds = %144, %140
  %149 = phi i64 [ %147, %144 ], [ %134, %140 ]
  %150 = phi ptr [ %142, %144 ], [ %132, %140 ]
  %151 = phi ptr [ %145, %144 ], [ %132, %140 ]
  %152 = icmp ult i64 %149, %52
  br i1 %152, label %197, label %211

153:                                              ; preds = %112
  %154 = icmp ult i64 %114, %52
  br i1 %154, label %155, label %211

155:                                              ; preds = %153
  %156 = load ptr, ptr %18, align 8, !tbaa !19, !noalias !70
  %157 = icmp eq ptr %156, %75
  br i1 %157, label %193, label %158

158:                                              ; preds = %155
  %159 = call noundef ptr @_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base(ptr noundef nonnull %75) #34, !noalias !67
  %160 = getelementptr inbounds i8, ptr %159, i64 32
  %161 = load i64, ptr %160, align 8, !tbaa !20, !noalias !67
  %162 = icmp ult i64 %52, %161
  br i1 %162, label %163, label %169

163:                                              ; preds = %158
  %164 = getelementptr inbounds i8, ptr %75, i64 24
  %165 = load ptr, ptr %164, align 8, !tbaa !85, !noalias !67
  %166 = icmp eq ptr %165, null
  %167 = select i1 %166, ptr null, ptr %159
  %168 = select i1 %166, ptr %75, ptr %159
  br label %197

169:                                              ; preds = %158
  br i1 %54, label %180, label %170

170:                                              ; preds = %169, %170
  %171 = phi ptr [ %177, %170 ], [ %53, %169 ]
  %172 = getelementptr inbounds i8, ptr %171, i64 32
  %173 = load i64, ptr %172, align 8, !tbaa !20, !noalias !67
  %174 = icmp ult i64 %52, %173
  %175 = select i1 %174, i64 16, i64 24
  %176 = getelementptr inbounds i8, ptr %171, i64 %175
  %177 = load ptr, ptr %176, align 8, !tbaa !19, !noalias !67
  %178 = icmp eq ptr %177, null
  br i1 %178, label %179, label %170, !llvm.loop !84

179:                                              ; preds = %170
  br i1 %174, label %180, label %188

180:                                              ; preds = %179, %169
  %181 = phi ptr [ %171, %179 ], [ %15, %169 ]
  %182 = load ptr, ptr %17, align 8, !tbaa !76, !noalias !70
  %183 = icmp eq ptr %181, %182
  br i1 %183, label %197, label %184

184:                                              ; preds = %180
  %185 = call noundef ptr @_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(ptr noundef nonnull %181) #34, !noalias !67
  %186 = getelementptr inbounds i8, ptr %185, i64 32
  %187 = load i64, ptr %186, align 8, !tbaa !20, !noalias !67
  br label %188

188:                                              ; preds = %184, %179
  %189 = phi i64 [ %187, %184 ], [ %173, %179 ]
  %190 = phi ptr [ %181, %184 ], [ %171, %179 ]
  %191 = phi ptr [ %185, %184 ], [ %171, %179 ]
  %192 = icmp ult i64 %189, %52
  br i1 %192, label %197, label %211

193:                                              ; preds = %155, %116
  %194 = phi ptr [ %117, %116 ], [ null, %155 ]
  %195 = phi ptr [ %117, %116 ], [ %156, %155 ]
  %196 = icmp eq ptr %195, null
  br i1 %196, label %211, label %197

197:                                              ; preds = %193, %188, %180, %163, %148, %141, %124, %107, %99, %83
  %198 = phi ptr [ %195, %193 ], [ %181, %180 ], [ %142, %141 ], [ %100, %99 ], [ %168, %163 ], [ %129, %124 ], [ %84, %83 ], [ %109, %107 ], [ %150, %148 ], [ %190, %188 ]
  %199 = phi ptr [ %194, %193 ], [ null, %180 ], [ null, %141 ], [ null, %99 ], [ %167, %163 ], [ %128, %124 ], [ null, %83 ], [ null, %107 ], [ null, %148 ], [ null, %188 ]
  %200 = icmp ne ptr %199, null
  %201 = icmp eq ptr %15, %198
  %202 = select i1 %200, i1 true, i1 %201
  br i1 %202, label %207, label %203

203:                                              ; preds = %197
  %204 = getelementptr inbounds i8, ptr %198, i64 32
  %205 = load i64, ptr %204, align 8, !tbaa !20, !noalias !67
  %206 = icmp ult i64 %52, %205
  br label %207

207:                                              ; preds = %203, %197
  %208 = phi i1 [ true, %197 ], [ %206, %203 ]
  call void @_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_(i1 noundef zeroext %208, ptr noundef nonnull %76, ptr noundef nonnull %198, ptr noundef nonnull align 8 dereferenceable(32) %15) #26, !noalias !67
  %209 = load i64, ptr %19, align 8, !tbaa !78, !noalias !70
  %210 = add i64 %209, 1
  store i64 %210, ptr %19, align 8, !tbaa !78, !noalias !70
  br label %213

211:                                              ; preds = %193, %188, %153, %148, %107
  %212 = phi ptr [ %194, %193 ], [ %191, %188 ], [ %151, %148 ], [ %110, %107 ], [ %75, %153 ]
  call void @_ZdlPvm(ptr noundef nonnull %76, i64 noundef 72) #30, !noalias !67
  br label %213

213:                                              ; preds = %211, %207, %68
  %214 = phi ptr [ %61, %68 ], [ %76, %207 ], [ %212, %211 ]
  %215 = icmp sgt i64 %50, 0
  br i1 %215, label %216, label %228

216:                                              ; preds = %213
  %217 = getelementptr inbounds i8, ptr %214, i64 40
  %218 = load i64, ptr %217, align 8, !tbaa !86, !noalias !67
  %219 = icmp ne i64 %218, 0
  %220 = getelementptr inbounds i8, ptr %214, i64 56
  %221 = load i64, ptr %220, align 8, !noalias !67
  %222 = icmp eq i64 %221, %30
  %223 = select i1 %219, i1 %222, i1 false
  br i1 %223, label %241, label %236

224:                                              ; preds = %48
  %225 = landingpad { ptr, i32 }
          cleanup
  br label %591

226:                                              ; preds = %73
  %227 = landingpad { ptr, i32 }
          cleanup
  br label %591

228:                                              ; preds = %213
  %229 = getelementptr inbounds i8, ptr %214, i64 48
  %230 = load i64, ptr %229, align 8, !tbaa !87, !noalias !67
  %231 = icmp ne i64 %230, 0
  %232 = getelementptr inbounds i8, ptr %214, i64 64
  %233 = load i64, ptr %232, align 8, !noalias !67
  %234 = icmp eq i64 %233, %30
  %235 = select i1 %231, i1 %234, i1 false
  br i1 %235, label %241, label %236

236:                                              ; preds = %228, %216
  %237 = phi i64 [ %218, %216 ], [ %230, %228 ]
  %238 = phi ptr [ %217, %216 ], [ %229, %228 ]
  %239 = phi ptr [ %220, %216 ], [ %232, %228 ]
  %240 = add i64 %237, 1
  store i64 %240, ptr %238, align 8, !tbaa !20, !noalias !67
  store i64 %30, ptr %239, align 8, !tbaa !20, !noalias !67
  br label %241

241:                                              ; preds = %236, %228, %216
  %242 = getelementptr inbounds i8, ptr %49, i64 8
  %243 = icmp eq ptr %242, %34
  br i1 %243, label %36, label %48

244:                                              ; preds = %24, %552
  %245 = phi ptr [ %553, %552 ], [ %25, %24 ]
  %246 = getelementptr inbounds i8, ptr %245, i64 40
  %247 = load i64, ptr %246, align 8, !noalias !67
  %248 = getelementptr inbounds i8, ptr %245, i64 48
  %249 = load i64, ptr %248, align 8, !noalias !67
  %250 = icmp eq i64 %247, 1
  %251 = icmp eq i64 %249, 1
  %252 = select i1 %250, i1 %251, i1 false
  br i1 %252, label %253, label %552

253:                                              ; preds = %244
  %254 = getelementptr inbounds i8, ptr %245, i64 32
  %255 = load i64, ptr %254, align 8, !noalias !67
  %256 = getelementptr inbounds i8, ptr %245, i64 56
  %257 = load i64, ptr %256, align 8, !noalias !67
  %258 = getelementptr inbounds i8, ptr %245, i64 64
  %259 = load i64, ptr %258, align 8, !noalias !67
  %260 = getelementptr inbounds %"class.std::vector.13", ptr %40, i64 %257
  %261 = load ptr, ptr %260, align 8, !tbaa !19, !noalias !67
  %262 = getelementptr inbounds i8, ptr %260, i64 8
  %263 = load ptr, ptr %262, align 8, !tbaa !19, !noalias !67
  %264 = icmp eq ptr %261, %263
  br i1 %264, label %267, label %277

265:                                              ; preds = %320
  %266 = load ptr, ptr %3, align 8, !tbaa !22, !noalias !70
  br label %267

267:                                              ; preds = %265, %253
  %268 = phi ptr [ %40, %253 ], [ %266, %265 ]
  %269 = phi ptr [ null, %253 ], [ %321, %265 ]
  %270 = phi ptr [ null, %253 ], [ %322, %265 ]
  %271 = phi ptr [ null, %253 ], [ %323, %265 ]
  %272 = getelementptr inbounds %"class.std::vector.13", ptr %268, i64 %259
  %273 = load ptr, ptr %272, align 8, !tbaa !19, !noalias !67
  %274 = getelementptr inbounds i8, ptr %272, i64 8
  %275 = load ptr, ptr %274, align 8, !tbaa !19, !noalias !67
  %276 = icmp eq ptr %273, %275
  br i1 %276, label %326, label %352

277:                                              ; preds = %253, %320
  %278 = phi ptr [ %323, %320 ], [ null, %253 ]
  %279 = phi ptr [ %322, %320 ], [ null, %253 ]
  %280 = phi ptr [ %321, %320 ], [ null, %253 ]
  %281 = phi ptr [ %324, %320 ], [ %261, %253 ]
  %282 = load i64, ptr %281, align 8, !tbaa !20, !noalias !67
  %283 = call noundef i64 @llvm.abs.i64(i64 %282, i1 true)
  %284 = icmp eq i64 %283, %255
  br i1 %284, label %320, label %285

285:                                              ; preds = %277
  %286 = icmp eq ptr %279, %280
  br i1 %286, label %289, label %287

287:                                              ; preds = %285
  store i64 %282, ptr %279, align 8, !tbaa !20, !noalias !67
  %288 = getelementptr inbounds i8, ptr %279, i64 8
  br label %320

289:                                              ; preds = %285
  %290 = ptrtoint ptr %279 to i64
  %291 = ptrtoint ptr %278 to i64
  %292 = sub i64 %290, %291
  %293 = icmp eq i64 %292, 9223372036854775800
  br i1 %293, label %294, label %296

294:                                              ; preds = %289
  invoke void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.22) #27
          to label %295 unwind label %318, !noalias !67

295:                                              ; preds = %294
  unreachable

296:                                              ; preds = %289
  %297 = ashr exact i64 %292, 3
  %298 = call i64 @llvm.umax.i64(i64 %297, i64 1)
  %299 = add nsw i64 %298, %297
  %300 = icmp ult i64 %299, %297
  %301 = call i64 @llvm.umin.i64(i64 %299, i64 1152921504606846975)
  %302 = select i1 %300, i64 1152921504606846975, i64 %301
  %303 = icmp ne i64 %302, 0
  call void @llvm.assume(i1 %303)
  %304 = shl nuw nsw i64 %302, 3
  %305 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %304) #28
          to label %306 unwind label %316, !noalias !67

306:                                              ; preds = %296
  %307 = getelementptr inbounds i8, ptr %305, i64 %292
  store i64 %282, ptr %307, align 8, !tbaa !20, !noalias !67
  %308 = icmp sgt i64 %292, 0
  br i1 %308, label %309, label %310

309:                                              ; preds = %306
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %305, ptr align 8 %278, i64 %292, i1 false), !noalias !67
  br label %310

310:                                              ; preds = %309, %306
  %311 = icmp eq ptr %278, null
  br i1 %311, label %313, label %312

312:                                              ; preds = %310
  call void @_ZdlPvm(ptr noundef nonnull %278, i64 noundef %292) #30, !noalias !67
  br label %313

313:                                              ; preds = %312, %310
  %314 = getelementptr inbounds i8, ptr %307, i64 8
  %315 = getelementptr inbounds i64, ptr %305, i64 %302
  br label %320

316:                                              ; preds = %296
  %317 = landingpad { ptr, i32 }
          cleanup
  br label %543

318:                                              ; preds = %294
  %319 = landingpad { ptr, i32 }
          cleanup
  br label %543

320:                                              ; preds = %313, %287, %277
  %321 = phi ptr [ %280, %277 ], [ %315, %313 ], [ %280, %287 ]
  %322 = phi ptr [ %279, %277 ], [ %314, %313 ], [ %288, %287 ]
  %323 = phi ptr [ %278, %277 ], [ %305, %313 ], [ %278, %287 ]
  %324 = getelementptr inbounds i8, ptr %281, i64 8
  %325 = icmp eq ptr %324, %263
  br i1 %325, label %265, label %277

326:                                              ; preds = %395, %267
  %327 = phi ptr [ %269, %267 ], [ %396, %395 ]
  %328 = phi ptr [ %270, %267 ], [ %397, %395 ]
  %329 = phi ptr [ %271, %267 ], [ %398, %395 ]
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5) #26, !noalias !70
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %6) #26, !noalias !70
  %330 = ptrtoint ptr %328 to i64
  %331 = ptrtoint ptr %329 to i64
  %332 = sub i64 %330, %331
  %333 = ashr exact i64 %332, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false), !noalias !70
  %334 = icmp eq ptr %328, %329
  br i1 %334, label %341, label %335

335:                                              ; preds = %326
  %336 = icmp ugt i64 %333, 1152921504606846975
  br i1 %336, label %337, label %339, !prof !26

337:                                              ; preds = %335
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %338 unwind label %433, !noalias !67

338:                                              ; preds = %337
  unreachable

339:                                              ; preds = %335
  %340 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %332) #28
          to label %341 unwind label %433, !noalias !67

341:                                              ; preds = %339, %326
  %342 = phi ptr [ null, %326 ], [ %340, %339 ]
  store ptr %342, ptr %6, align 8, !tbaa !27, !noalias !70
  %343 = getelementptr inbounds i8, ptr %6, i64 8
  store ptr %342, ptr %343, align 8, !tbaa !33, !noalias !70
  %344 = getelementptr inbounds i64, ptr %342, i64 %333
  %345 = getelementptr inbounds i8, ptr %6, i64 16
  store ptr %344, ptr %345, align 8, !tbaa !29, !noalias !70
  %346 = icmp sgt i64 %332, 8
  br i1 %346, label %347, label %348, !prof !34

347:                                              ; preds = %341
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %342, ptr align 8 %329, i64 %332, i1 false), !noalias !67
  br label %401

348:                                              ; preds = %341
  %349 = icmp eq i64 %332, 8
  br i1 %349, label %350, label %401

350:                                              ; preds = %348
  %351 = load i64, ptr %329, align 8, !tbaa !20, !noalias !67
  store i64 %351, ptr %342, align 8, !tbaa !20, !noalias !67
  br label %401

352:                                              ; preds = %267, %395
  %353 = phi ptr [ %398, %395 ], [ %271, %267 ]
  %354 = phi ptr [ %399, %395 ], [ %273, %267 ]
  %355 = phi ptr [ %397, %395 ], [ %270, %267 ]
  %356 = phi ptr [ %396, %395 ], [ %269, %267 ]
  %357 = load i64, ptr %354, align 8, !tbaa !20, !noalias !67
  %358 = call noundef i64 @llvm.abs.i64(i64 %357, i1 true)
  %359 = icmp eq i64 %358, %255
  br i1 %359, label %395, label %360

360:                                              ; preds = %352
  %361 = icmp eq ptr %355, %356
  br i1 %361, label %364, label %362

362:                                              ; preds = %360
  store i64 %357, ptr %355, align 8, !tbaa !20, !noalias !67
  %363 = getelementptr inbounds i8, ptr %355, i64 8
  br label %395

364:                                              ; preds = %360
  %365 = ptrtoint ptr %355 to i64
  %366 = ptrtoint ptr %353 to i64
  %367 = sub i64 %365, %366
  %368 = icmp eq i64 %367, 9223372036854775800
  br i1 %368, label %369, label %371

369:                                              ; preds = %364
  invoke void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.22) #27
          to label %370 unwind label %393, !noalias !67

370:                                              ; preds = %369
  unreachable

371:                                              ; preds = %364
  %372 = ashr exact i64 %367, 3
  %373 = call i64 @llvm.umax.i64(i64 %372, i64 1)
  %374 = add nsw i64 %373, %372
  %375 = icmp ult i64 %374, %372
  %376 = call i64 @llvm.umin.i64(i64 %374, i64 1152921504606846975)
  %377 = select i1 %375, i64 1152921504606846975, i64 %376
  %378 = icmp ne i64 %377, 0
  call void @llvm.assume(i1 %378)
  %379 = shl nuw nsw i64 %377, 3
  %380 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %379) #28
          to label %381 unwind label %391, !noalias !67

381:                                              ; preds = %371
  %382 = getelementptr inbounds i8, ptr %380, i64 %367
  store i64 %357, ptr %382, align 8, !tbaa !20, !noalias !67
  %383 = icmp sgt i64 %367, 0
  br i1 %383, label %384, label %385

384:                                              ; preds = %381
  call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %380, ptr align 8 %353, i64 %367, i1 false), !noalias !67
  br label %385

385:                                              ; preds = %384, %381
  %386 = icmp eq ptr %353, null
  br i1 %386, label %388, label %387

387:                                              ; preds = %385
  call void @_ZdlPvm(ptr noundef nonnull %353, i64 noundef %367) #30, !noalias !67
  br label %388

388:                                              ; preds = %387, %385
  %389 = getelementptr inbounds i8, ptr %382, i64 8
  %390 = getelementptr inbounds i64, ptr %380, i64 %377
  br label %395

391:                                              ; preds = %371
  %392 = landingpad { ptr, i32 }
          cleanup
  br label %543

393:                                              ; preds = %369
  %394 = landingpad { ptr, i32 }
          cleanup
  br label %543

395:                                              ; preds = %388, %362, %352
  %396 = phi ptr [ %356, %352 ], [ %390, %388 ], [ %356, %362 ]
  %397 = phi ptr [ %355, %352 ], [ %389, %388 ], [ %363, %362 ]
  %398 = phi ptr [ %353, %352 ], [ %380, %388 ], [ %353, %362 ]
  %399 = getelementptr inbounds i8, ptr %354, i64 8
  %400 = icmp eq ptr %399, %275
  br i1 %400, label %326, label %352

401:                                              ; preds = %350, %348, %347
  %402 = getelementptr inbounds i8, ptr %342, i64 %332
  store ptr %402, ptr %343, align 8, !tbaa !33, !noalias !70
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, i8 0, i64 24, i1 false), !noalias !70
  %403 = invoke noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #28
          to label %404 unwind label %409, !noalias !67

404:                                              ; preds = %401
  %405 = getelementptr inbounds i8, ptr %6, i64 24
  store ptr %403, ptr %5, align 8, !tbaa !22, !noalias !70
  %406 = getelementptr inbounds i8, ptr %403, i64 24
  %407 = getelementptr inbounds i8, ptr %5, i64 16
  store ptr %406, ptr %407, align 8, !tbaa !24, !noalias !70
  %408 = invoke noundef ptr @_ZSt16__do_uninit_copyIPKSt6vectorIlSaIlEEPS2_ET0_T_S7_S6_(ptr noundef nonnull %6, ptr noundef nonnull %405, ptr noundef nonnull %403)
          to label %419 unwind label %409, !noalias !67

409:                                              ; preds = %404, %401
  %410 = landingpad { ptr, i32 }
          cleanup
  %411 = load ptr, ptr %5, align 8, !tbaa !22, !noalias !70
  %412 = icmp eq ptr %411, null
  br i1 %412, label %435, label %413

413:                                              ; preds = %409
  %414 = getelementptr inbounds i8, ptr %5, i64 16
  %415 = load ptr, ptr %414, align 8, !tbaa !24, !noalias !70
  %416 = ptrtoint ptr %415 to i64
  %417 = ptrtoint ptr %411 to i64
  %418 = sub i64 %416, %417
  call void @_ZdlPvm(ptr noundef nonnull %411, i64 noundef %418) #30, !noalias !67
  br label %435

419:                                              ; preds = %404
  %420 = getelementptr inbounds i8, ptr %5, i64 8
  store ptr %408, ptr %420, align 8, !tbaa !25, !noalias !70
  %421 = load ptr, ptr %6, align 8, !tbaa !27, !noalias !70
  %422 = icmp eq ptr %421, null
  br i1 %422, label %428, label %423

423:                                              ; preds = %419
  %424 = load ptr, ptr %345, align 8, !tbaa !29, !noalias !70
  %425 = ptrtoint ptr %424 to i64
  %426 = ptrtoint ptr %421 to i64
  %427 = sub i64 %425, %426
  call void @_ZdlPvm(ptr noundef nonnull %421, i64 noundef %427) #30, !noalias !67
  br label %428

428:                                              ; preds = %423, %419
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %6) #26, !noalias !70
  %429 = load ptr, ptr %20, align 8, !tbaa !25, !noalias !70
  %430 = load ptr, ptr %3, align 8, !tbaa !22, !noalias !70
  %431 = icmp eq ptr %429, %430
  br i1 %431, label %432, label %445

432:                                              ; preds = %496, %428
  invoke fastcc void @_ZL5cleanRKSt6vectorIS_IlSaIlEESaIS1_EER6Budget(ptr dead_on_unwind nonnull writable sret(%"class.std::vector") align 8 %9, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(40) %1)
          to label %505 unwind label %537

433:                                              ; preds = %339, %337
  %434 = landingpad { ptr, i32 }
          cleanup
  br label %443

435:                                              ; preds = %413, %409
  %436 = load ptr, ptr %6, align 8, !tbaa !27, !noalias !70
  %437 = icmp eq ptr %436, null
  br i1 %437, label %443, label %438

438:                                              ; preds = %435
  %439 = load ptr, ptr %345, align 8, !tbaa !29, !noalias !70
  %440 = ptrtoint ptr %439 to i64
  %441 = ptrtoint ptr %436 to i64
  %442 = sub i64 %440, %441
  call void @_ZdlPvm(ptr noundef nonnull %436, i64 noundef %442) #30, !noalias !67
  br label %443

443:                                              ; preds = %438, %435, %433
  %444 = phi { ptr, i32 } [ %434, %433 ], [ %410, %435 ], [ %410, %438 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %6) #26, !noalias !70
  br label %541

445:                                              ; preds = %428, %496
  %446 = phi ptr [ %499, %496 ], [ %430, %428 ]
  %447 = phi i64 [ %497, %496 ], [ 0, %428 ]
  %448 = icmp eq i64 %447, %257
  %449 = icmp eq i64 %447, %259
  %450 = select i1 %448, i1 true, i1 %449
  br i1 %450, label %496, label %451

451:                                              ; preds = %445
  %452 = getelementptr inbounds %"class.std::vector.13", ptr %446, i64 %447
  %453 = load ptr, ptr %420, align 8, !tbaa !25, !noalias !70
  %454 = load ptr, ptr %407, align 8, !tbaa !24, !noalias !70
  %455 = icmp eq ptr %453, %454
  br i1 %455, label %491, label %456

456:                                              ; preds = %451
  %457 = getelementptr inbounds i8, ptr %452, i64 8
  %458 = load ptr, ptr %457, align 8, !tbaa !33, !noalias !67
  %459 = load ptr, ptr %452, align 8, !tbaa !27, !noalias !67
  %460 = ptrtoint ptr %458 to i64
  %461 = ptrtoint ptr %459 to i64
  %462 = sub i64 %460, %461
  %463 = ashr exact i64 %462, 3
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %453, i8 0, i64 24, i1 false), !noalias !67
  %464 = icmp eq ptr %458, %459
  br i1 %464, label %471, label %465

465:                                              ; preds = %456
  %466 = icmp ugt i64 %463, 1152921504606846975
  br i1 %466, label %467, label %469, !prof !26

467:                                              ; preds = %465
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %468 unwind label %494, !noalias !67

468:                                              ; preds = %467
  unreachable

469:                                              ; preds = %465
  %470 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %462) #28
          to label %471 unwind label %492, !noalias !67

471:                                              ; preds = %469, %456
  %472 = phi ptr [ null, %456 ], [ %470, %469 ]
  store ptr %472, ptr %453, align 8, !tbaa !27, !noalias !67
  %473 = getelementptr inbounds i8, ptr %453, i64 8
  store ptr %472, ptr %473, align 8, !tbaa !33, !noalias !67
  %474 = getelementptr inbounds i64, ptr %472, i64 %463
  %475 = getelementptr inbounds i8, ptr %453, i64 16
  store ptr %474, ptr %475, align 8, !tbaa !29, !noalias !67
  %476 = load ptr, ptr %452, align 8, !tbaa !19, !noalias !67
  %477 = load ptr, ptr %457, align 8, !tbaa !19, !noalias !67
  %478 = ptrtoint ptr %477 to i64
  %479 = ptrtoint ptr %476 to i64
  %480 = sub i64 %478, %479
  %481 = icmp sgt i64 %480, 8
  br i1 %481, label %482, label %483, !prof !34

482:                                              ; preds = %471
  call void @llvm.memmove.p0.p0.i64(ptr align 8 %472, ptr align 8 %476, i64 %480, i1 false), !noalias !67
  br label %487

483:                                              ; preds = %471
  %484 = icmp eq i64 %480, 8
  br i1 %484, label %485, label %487

485:                                              ; preds = %483
  %486 = load i64, ptr %476, align 8, !tbaa !20, !noalias !67
  store i64 %486, ptr %472, align 8, !tbaa !20, !noalias !67
  br label %487

487:                                              ; preds = %485, %483, %482
  %488 = getelementptr inbounds i8, ptr %472, i64 %480
  store ptr %488, ptr %473, align 8, !tbaa !33, !noalias !67
  %489 = load ptr, ptr %420, align 8, !tbaa !25, !noalias !70
  %490 = getelementptr inbounds i8, ptr %489, i64 24
  store ptr %490, ptr %420, align 8, !tbaa !25, !noalias !70
  br label %496

491:                                              ; preds = %451
  invoke void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJRKS1_EEEvDpOT_(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %452)
          to label %496 unwind label %492, !noalias !67

492:                                              ; preds = %491, %469
  %493 = landingpad { ptr, i32 }
          cleanup
  br label %539

494:                                              ; preds = %467
  %495 = landingpad { ptr, i32 }
          cleanup
  br label %539

496:                                              ; preds = %491, %487, %445
  %497 = add nuw i64 %447, 1
  %498 = load ptr, ptr %20, align 8, !tbaa !25, !noalias !70
  %499 = load ptr, ptr %3, align 8, !tbaa !22, !noalias !70
  %500 = ptrtoint ptr %498 to i64
  %501 = ptrtoint ptr %499 to i64
  %502 = sub i64 %500, %501
  %503 = sdiv exact i64 %502, 24
  %504 = icmp ult i64 %497, %503
  br i1 %504, label %445, label %432, !llvm.loop !88

505:                                              ; preds = %432
  %506 = load ptr, ptr %5, align 8, !tbaa !22, !noalias !70
  %507 = load ptr, ptr %420, align 8, !tbaa !25, !noalias !70
  %508 = icmp eq ptr %506, %507
  br i1 %508, label %524, label %509

509:                                              ; preds = %505, %519
  %510 = phi ptr [ %520, %519 ], [ %506, %505 ]
  %511 = load ptr, ptr %510, align 8, !tbaa !27
  %512 = icmp eq ptr %511, null
  br i1 %512, label %519, label %513

513:                                              ; preds = %509
  %514 = getelementptr inbounds i8, ptr %510, i64 16
  %515 = load ptr, ptr %514, align 8, !tbaa !29
  %516 = ptrtoint ptr %515 to i64
  %517 = ptrtoint ptr %511 to i64
  %518 = sub i64 %516, %517
  call void @_ZdlPvm(ptr noundef nonnull %511, i64 noundef %518) #30
  br label %519

519:                                              ; preds = %513, %509
  %520 = getelementptr inbounds i8, ptr %510, i64 24
  %521 = icmp eq ptr %520, %507
  br i1 %521, label %522, label %509, !llvm.loop !30

522:                                              ; preds = %519
  %523 = load ptr, ptr %5, align 8, !tbaa !22, !noalias !70
  br label %524

524:                                              ; preds = %522, %505
  %525 = phi ptr [ %523, %522 ], [ %506, %505 ]
  %526 = icmp eq ptr %525, null
  br i1 %526, label %532, label %527

527:                                              ; preds = %524
  %528 = load ptr, ptr %407, align 8, !tbaa !24, !noalias !70
  %529 = ptrtoint ptr %528 to i64
  %530 = ptrtoint ptr %525 to i64
  %531 = sub i64 %529, %530
  call void @_ZdlPvm(ptr noundef nonnull %525, i64 noundef %531) #30
  br label %532

532:                                              ; preds = %527, %524
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #26, !noalias !70
  %533 = icmp eq ptr %329, null
  br i1 %533, label %562, label %534

534:                                              ; preds = %532
  %535 = ptrtoint ptr %327 to i64
  %536 = sub i64 %535, %331
  call void @_ZdlPvm(ptr noundef nonnull %329, i64 noundef %536) #30
  br label %562

537:                                              ; preds = %432
  %538 = landingpad { ptr, i32 }
          cleanup
  br label %539

539:                                              ; preds = %537, %494, %492
  %540 = phi { ptr, i32 } [ %538, %537 ], [ %493, %492 ], [ %495, %494 ]
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %5) #26
  br label %541

541:                                              ; preds = %539, %443
  %542 = phi { ptr, i32 } [ %540, %539 ], [ %444, %443 ]
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #26, !noalias !70
  br label %543

543:                                              ; preds = %541, %393, %391, %318, %316
  %544 = phi ptr [ %327, %541 ], [ %279, %316 ], [ %279, %318 ], [ %355, %391 ], [ %355, %393 ]
  %545 = phi ptr [ %329, %541 ], [ %278, %316 ], [ %278, %318 ], [ %353, %391 ], [ %353, %393 ]
  %546 = phi { ptr, i32 } [ %542, %541 ], [ %317, %316 ], [ %319, %318 ], [ %392, %391 ], [ %394, %393 ]
  %547 = icmp eq ptr %545, null
  br i1 %547, label %591, label %548

548:                                              ; preds = %543
  %549 = ptrtoint ptr %544 to i64
  %550 = ptrtoint ptr %545 to i64
  %551 = sub i64 %549, %550
  call void @_ZdlPvm(ptr noundef nonnull %545, i64 noundef %551) #30
  br label %591

552:                                              ; preds = %244
  %553 = call noundef ptr @_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base(ptr noundef nonnull %245) #34, !noalias !67
  %554 = icmp eq ptr %553, %15
  br i1 %554, label %555, label %244

555:                                              ; preds = %552, %24, %14
  %556 = phi ptr [ %40, %24 ], [ %22, %14 ], [ %40, %552 ]
  %557 = phi ptr [ %41, %24 ], [ %21, %14 ], [ %41, %552 ]
  store ptr %556, ptr %9, align 8, !tbaa !22, !alias.scope !70
  %558 = getelementptr inbounds i8, ptr %9, i64 8
  store ptr %557, ptr %558, align 8, !tbaa !25, !alias.scope !70
  %559 = getelementptr inbounds i8, ptr %9, i64 16
  %560 = getelementptr inbounds i8, ptr %3, i64 16
  %561 = load ptr, ptr %560, align 8, !tbaa !24, !noalias !70
  store ptr %561, ptr %559, align 8, !tbaa !24, !alias.scope !70
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %3, i8 0, i64 24, i1 false), !noalias !70
  br label %562

562:                                              ; preds = %555, %534, %532
  %563 = load ptr, ptr %16, align 8, !tbaa !75, !noalias !70
  call fastcc void @_ZNSt8_Rb_treeImSt4pairIKmZL8triangleRKSt6vectorIS2_IlSaIlEESaIS4_EER6BudgetE3OccESt10_Select1stISC_ESt4lessImESaISC_EE8_M_eraseEPSt13_Rb_tree_nodeISC_E(ptr noundef %563)
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %4) #26, !noalias !70
  %564 = load ptr, ptr %3, align 8, !tbaa !22, !noalias !70
  %565 = load ptr, ptr %20, align 8, !tbaa !25, !noalias !70
  %566 = icmp eq ptr %564, %565
  br i1 %566, label %582, label %567

567:                                              ; preds = %562, %577
  %568 = phi ptr [ %578, %577 ], [ %564, %562 ]
  %569 = load ptr, ptr %568, align 8, !tbaa !27
  %570 = icmp eq ptr %569, null
  br i1 %570, label %577, label %571

571:                                              ; preds = %567
  %572 = getelementptr inbounds i8, ptr %568, i64 16
  %573 = load ptr, ptr %572, align 8, !tbaa !29
  %574 = ptrtoint ptr %573 to i64
  %575 = ptrtoint ptr %569 to i64
  %576 = sub i64 %574, %575
  call void @_ZdlPvm(ptr noundef nonnull %569, i64 noundef %576) #30
  br label %577

577:                                              ; preds = %571, %567
  %578 = getelementptr inbounds i8, ptr %568, i64 24
  %579 = icmp eq ptr %578, %565
  br i1 %579, label %580, label %567, !llvm.loop !30

580:                                              ; preds = %577
  %581 = load ptr, ptr %3, align 8, !tbaa !22, !noalias !70
  br label %582

582:                                              ; preds = %580, %562
  %583 = phi ptr [ %581, %580 ], [ %564, %562 ]
  %584 = icmp eq ptr %583, null
  br i1 %584, label %594, label %585

585:                                              ; preds = %582
  %586 = getelementptr inbounds i8, ptr %3, i64 16
  %587 = load ptr, ptr %586, align 8, !tbaa !24, !noalias !70
  %588 = ptrtoint ptr %587 to i64
  %589 = ptrtoint ptr %583 to i64
  %590 = sub i64 %588, %589
  call void @_ZdlPvm(ptr noundef nonnull %583, i64 noundef %590) #30
  br label %594

591:                                              ; preds = %548, %543, %226, %224
  %592 = phi { ptr, i32 } [ %227, %226 ], [ %225, %224 ], [ %546, %543 ], [ %546, %548 ]
  %593 = load ptr, ptr %16, align 8, !tbaa !75, !noalias !70
  call fastcc void @_ZNSt8_Rb_treeImSt4pairIKmZL8triangleRKSt6vectorIS2_IlSaIlEESaIS4_EER6BudgetE3OccESt10_Select1stISC_ESt4lessImESaISC_EE8_M_eraseEPSt13_Rb_tree_nodeISC_E(ptr noundef %593)
  call void @llvm.lifetime.end.p0(i64 48, ptr nonnull %4) #26, !noalias !70
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #26
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #26, !noalias !70
  br label %656

594:                                              ; preds = %585, %582
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #26, !noalias !70
  %595 = load ptr, ptr %7, align 8, !tbaa !22, !noalias !64
  %596 = getelementptr inbounds i8, ptr %7, i64 8
  %597 = load ptr, ptr %596, align 8, !tbaa !25, !noalias !64
  %598 = icmp eq ptr %595, %597
  br i1 %598, label %614, label %599

599:                                              ; preds = %594, %609
  %600 = phi ptr [ %610, %609 ], [ %595, %594 ]
  %601 = load ptr, ptr %600, align 8, !tbaa !27
  %602 = icmp eq ptr %601, null
  br i1 %602, label %609, label %603

603:                                              ; preds = %599
  %604 = getelementptr inbounds i8, ptr %600, i64 16
  %605 = load ptr, ptr %604, align 8, !tbaa !29
  %606 = ptrtoint ptr %605 to i64
  %607 = ptrtoint ptr %601 to i64
  %608 = sub i64 %606, %607
  call void @_ZdlPvm(ptr noundef nonnull %601, i64 noundef %608) #30
  br label %609

609:                                              ; preds = %603, %599
  %610 = getelementptr inbounds i8, ptr %600, i64 24
  %611 = icmp eq ptr %610, %597
  br i1 %611, label %612, label %599, !llvm.loop !30

612:                                              ; preds = %609
  %613 = load ptr, ptr %7, align 8, !tbaa !22, !noalias !64
  br label %614

614:                                              ; preds = %612, %594
  %615 = phi ptr [ %613, %612 ], [ %595, %594 ]
  %616 = icmp eq ptr %615, null
  br i1 %616, label %623, label %617

617:                                              ; preds = %614
  %618 = getelementptr inbounds i8, ptr %7, i64 16
  %619 = load ptr, ptr %618, align 8, !tbaa !24, !noalias !64
  %620 = ptrtoint ptr %619 to i64
  %621 = ptrtoint ptr %615 to i64
  %622 = sub i64 %620, %621
  call void @_ZdlPvm(ptr noundef nonnull %615, i64 noundef %622) #30
  br label %623

623:                                              ; preds = %617, %614
  %624 = load ptr, ptr %8, align 8, !tbaa !22, !noalias !64
  %625 = getelementptr inbounds i8, ptr %8, i64 8
  %626 = load ptr, ptr %625, align 8, !tbaa !25, !noalias !64
  %627 = icmp eq ptr %624, %626
  br i1 %627, label %643, label %628

628:                                              ; preds = %623, %638
  %629 = phi ptr [ %639, %638 ], [ %624, %623 ]
  %630 = load ptr, ptr %629, align 8, !tbaa !27
  %631 = icmp eq ptr %630, null
  br i1 %631, label %638, label %632

632:                                              ; preds = %628
  %633 = getelementptr inbounds i8, ptr %629, i64 16
  %634 = load ptr, ptr %633, align 8, !tbaa !29
  %635 = ptrtoint ptr %634 to i64
  %636 = ptrtoint ptr %630 to i64
  %637 = sub i64 %635, %636
  call void @_ZdlPvm(ptr noundef nonnull %630, i64 noundef %637) #30
  br label %638

638:                                              ; preds = %632, %628
  %639 = getelementptr inbounds i8, ptr %629, i64 24
  %640 = icmp eq ptr %639, %626
  br i1 %640, label %641, label %628, !llvm.loop !30

641:                                              ; preds = %638
  %642 = load ptr, ptr %8, align 8, !tbaa !22, !noalias !64
  br label %643

643:                                              ; preds = %641, %623
  %644 = phi ptr [ %642, %641 ], [ %624, %623 ]
  %645 = icmp eq ptr %644, null
  br i1 %645, label %662, label %646

646:                                              ; preds = %643
  %647 = getelementptr inbounds i8, ptr %8, i64 16
  %648 = load ptr, ptr %647, align 8, !tbaa !24, !noalias !64
  %649 = ptrtoint ptr %648 to i64
  %650 = ptrtoint ptr %644 to i64
  %651 = sub i64 %649, %650
  call void @_ZdlPvm(ptr noundef nonnull %644, i64 noundef %651) #30
  br label %662

652:                                              ; preds = %2
  %653 = landingpad { ptr, i32 }
          cleanup
  br label %660

654:                                              ; preds = %13
  %655 = landingpad { ptr, i32 }
          cleanup
  br label %656

656:                                              ; preds = %654, %591
  %657 = phi { ptr, i32 } [ %655, %654 ], [ %592, %591 ]
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %7) #26
  br label %660

658:                                              ; preds = %746, %660
  %659 = phi { ptr, i32 } [ %661, %660 ], [ %747, %746 ]
  resume { ptr, i32 } %659

660:                                              ; preds = %656, %652
  %661 = phi { ptr, i32 } [ %657, %656 ], [ %653, %652 ]
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %8) #26
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %8) #26, !noalias !64
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %7) #26, !noalias !64
  br label %658

662:                                              ; preds = %643, %646
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %8) #26, !noalias !64
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %7) #26, !noalias !64
  call void @llvm.lifetime.start.p0(i64 88, ptr nonnull %10) #26
  %663 = load i64, ptr %0, align 8, !tbaa !42
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %10, i8 0, i64 24, i1 false)
  %664 = getelementptr inbounds i8, ptr %10, i64 32
  store i32 0, ptr %664, align 8, !tbaa !71
  %665 = getelementptr inbounds i8, ptr %10, i64 40
  store ptr null, ptr %665, align 8, !tbaa !75
  %666 = getelementptr inbounds i8, ptr %10, i64 48
  store ptr %664, ptr %666, align 8, !tbaa !76
  %667 = getelementptr inbounds i8, ptr %10, i64 56
  store ptr %664, ptr %667, align 8, !tbaa !77
  %668 = getelementptr inbounds i8, ptr %10, i64 64
  store i64 0, ptr %668, align 8, !tbaa !78
  %669 = getelementptr inbounds i8, ptr %10, i64 72
  store ptr %1, ptr %669, align 8, !tbaa !19
  %670 = getelementptr inbounds i8, ptr %10, i64 80
  store i64 %663, ptr %670, align 8, !tbaa !89
  %671 = invoke noundef zeroext i1 @_ZN5Arena6decideERKSt6vectorIS0_IlSaIlEESaIS2_EE(ptr noundef nonnull align 8 dereferenceable(88) %10, ptr noundef nonnull align 8 dereferenceable(24) %9)
          to label %672 unwind label %682

672:                                              ; preds = %662
  call void @llvm.lifetime.start.p0(i64 88, ptr nonnull %11) #26
  %673 = load i64, ptr %0, align 8, !tbaa !42
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %11, i8 0, i64 24, i1 false)
  %674 = getelementptr inbounds i8, ptr %11, i64 32
  store i32 0, ptr %674, align 8, !tbaa !71
  %675 = getelementptr inbounds i8, ptr %11, i64 40
  store ptr null, ptr %675, align 8, !tbaa !75
  %676 = getelementptr inbounds i8, ptr %11, i64 48
  store ptr %674, ptr %676, align 8, !tbaa !76
  %677 = getelementptr inbounds i8, ptr %11, i64 56
  store ptr %674, ptr %677, align 8, !tbaa !77
  %678 = getelementptr inbounds i8, ptr %11, i64 64
  store i64 0, ptr %678, align 8, !tbaa !78
  %679 = getelementptr inbounds i8, ptr %11, i64 72
  store ptr %1, ptr %679, align 8, !tbaa !19
  %680 = getelementptr inbounds i8, ptr %11, i64 80
  store i64 %673, ptr %680, align 8, !tbaa !89
  %681 = invoke noundef zeroext i1 @_ZN5Arena6decideERKSt6vectorIS0_IlSaIlEESaIS2_EE(ptr noundef nonnull align 8 dereferenceable(88) %11, ptr noundef nonnull align 8 dereferenceable(24) %12)
          to label %686 unwind label %684

682:                                              ; preds = %662
  %683 = landingpad { ptr, i32 }
          cleanup
  br label %746

684:                                              ; preds = %672
  %685 = landingpad { ptr, i32 }
          cleanup
  call void @_ZN5ArenaD2Ev(ptr noundef nonnull align 8 dereferenceable(88) %11) #26
  call void @llvm.lifetime.end.p0(i64 88, ptr nonnull %11) #26
  br label %746

686:                                              ; preds = %672
  %687 = getelementptr inbounds i8, ptr %11, i64 24
  %688 = load ptr, ptr %675, align 8, !tbaa !75
  invoke void @_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE8_M_eraseEPSt13_Rb_tree_nodeIS3_E(ptr noundef nonnull align 8 dereferenceable(48) %687, ptr noundef %688)
          to label %692 unwind label %689

689:                                              ; preds = %686
  %690 = landingpad { ptr, i32 }
          catch ptr null
  %691 = extractvalue { ptr, i32 } %690, 0
  call void @__clang_call_terminate(ptr %691) #33
  unreachable

692:                                              ; preds = %686
  %693 = load ptr, ptr %11, align 8, !tbaa !100
  %694 = icmp eq ptr %693, null
  br i1 %694, label %701, label %695

695:                                              ; preds = %692
  %696 = getelementptr inbounds i8, ptr %11, i64 16
  %697 = load ptr, ptr %696, align 8, !tbaa !101
  %698 = ptrtoint ptr %697 to i64
  %699 = ptrtoint ptr %693 to i64
  %700 = sub i64 %698, %699
  call void @_ZdlPvm(ptr noundef nonnull %693, i64 noundef %700) #30
  br label %701

701:                                              ; preds = %692, %695
  call void @llvm.lifetime.end.p0(i64 88, ptr nonnull %11) #26
  %702 = getelementptr inbounds i8, ptr %10, i64 24
  %703 = load ptr, ptr %665, align 8, !tbaa !75
  invoke void @_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE8_M_eraseEPSt13_Rb_tree_nodeIS3_E(ptr noundef nonnull align 8 dereferenceable(48) %702, ptr noundef %703)
          to label %707 unwind label %704

704:                                              ; preds = %701
  %705 = landingpad { ptr, i32 }
          catch ptr null
  %706 = extractvalue { ptr, i32 } %705, 0
  call void @__clang_call_terminate(ptr %706) #33
  unreachable

707:                                              ; preds = %701
  %708 = load ptr, ptr %10, align 8, !tbaa !100
  %709 = icmp eq ptr %708, null
  br i1 %709, label %716, label %710

710:                                              ; preds = %707
  %711 = getelementptr inbounds i8, ptr %10, i64 16
  %712 = load ptr, ptr %711, align 8, !tbaa !101
  %713 = ptrtoint ptr %712 to i64
  %714 = ptrtoint ptr %708 to i64
  %715 = sub i64 %713, %714
  call void @_ZdlPvm(ptr noundef nonnull %708, i64 noundef %715) #30
  br label %716

716:                                              ; preds = %707, %710
  call void @llvm.lifetime.end.p0(i64 88, ptr nonnull %10) #26
  %717 = load ptr, ptr %9, align 8, !tbaa !22
  %718 = getelementptr inbounds i8, ptr %9, i64 8
  %719 = load ptr, ptr %718, align 8, !tbaa !25
  %720 = icmp eq ptr %717, %719
  br i1 %720, label %736, label %721

721:                                              ; preds = %716, %731
  %722 = phi ptr [ %732, %731 ], [ %717, %716 ]
  %723 = load ptr, ptr %722, align 8, !tbaa !27
  %724 = icmp eq ptr %723, null
  br i1 %724, label %731, label %725

725:                                              ; preds = %721
  %726 = getelementptr inbounds i8, ptr %722, i64 16
  %727 = load ptr, ptr %726, align 8, !tbaa !29
  %728 = ptrtoint ptr %727 to i64
  %729 = ptrtoint ptr %723 to i64
  %730 = sub i64 %728, %729
  call void @_ZdlPvm(ptr noundef nonnull %723, i64 noundef %730) #30
  br label %731

731:                                              ; preds = %725, %721
  %732 = getelementptr inbounds i8, ptr %722, i64 24
  %733 = icmp eq ptr %732, %719
  br i1 %733, label %734, label %721, !llvm.loop !30

734:                                              ; preds = %731
  %735 = load ptr, ptr %9, align 8, !tbaa !22
  br label %736

736:                                              ; preds = %734, %716
  %737 = phi ptr [ %735, %734 ], [ %717, %716 ]
  %738 = icmp eq ptr %737, null
  br i1 %738, label %745, label %739

739:                                              ; preds = %736
  %740 = getelementptr inbounds i8, ptr %9, i64 16
  %741 = load ptr, ptr %740, align 8, !tbaa !24
  %742 = ptrtoint ptr %741 to i64
  %743 = ptrtoint ptr %737 to i64
  %744 = sub i64 %742, %743
  call void @_ZdlPvm(ptr noundef nonnull %737, i64 noundef %744) #30
  br label %745

745:                                              ; preds = %736, %739
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %9) #26
  ret i1 %681

746:                                              ; preds = %684, %682
  %747 = phi { ptr, i32 } [ %685, %684 ], [ %683, %682 ]
  call void @_ZN5ArenaD2Ev(ptr noundef nonnull align 8 dereferenceable(88) %10) #26
  call void @llvm.lifetime.end.p0(i64 88, ptr nonnull %10) #26
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %9) #26
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %9) #26
  br label %658
}

; Function Attrs: nofree nosync nounwind memory(none)
declare i32 @llvm.eh.typeid.for.p0(ptr) #7

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

; Function Attrs: inlinehint mustprogress uwtable
declare noundef nonnull align 8 dereferenceable(8) ptr @_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c(ptr noundef nonnull align 8 dereferenceable(8), i8 noundef signext) local_unnamed_addr #2

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #8 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #26
  tail call void @_ZSt9terminatev() #33
  unreachable
}

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @native_var(i64 noundef %0) local_unnamed_addr #9 {
  %2 = tail call noundef i64 @llvm.abs.i64(i64 %0, i1 true)
  ret i64 %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @native_eq(i32 noundef %0, i64 noundef %1, i64 noundef %2, i32 noundef %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #9 {
  %7 = icmp eq i32 %0, %3
  %8 = icmp eq i64 %1, %4
  %9 = and i1 %7, %8
  %10 = icmp eq i64 %2, %5
  %11 = and i1 %9, %10
  ret i1 %11
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @native_lt(i32 noundef %0, i64 noundef %1, i64 noundef %2, i32 noundef %3, i64 noundef %4, i64 noundef %5) local_unnamed_addr #9 personality ptr @__gxx_personality_v0 {
  %7 = icmp ult i32 %0, %3
  br i1 %7, label %16, label %8

8:                                                ; preds = %6
  %9 = icmp ult i32 %3, %0
  br i1 %9, label %16, label %10

10:                                               ; preds = %8
  %11 = icmp ult i64 %1, %4
  br i1 %11, label %16, label %12

12:                                               ; preds = %10
  %13 = icmp uge i64 %4, %1
  %14 = icmp ult i64 %2, %5
  %15 = and i1 %13, %14
  br label %16

16:                                               ; preds = %12, %6, %8, %10
  %17 = phi i1 [ true, %6 ], [ false, %8 ], [ true, %10 ], [ %15, %12 ]
  ret i1 %17
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @native_valid(ptr nocapture noundef readonly %0, i32 noundef %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) local_unnamed_addr #10 {
  switch i32 %1, label %22 [
    i32 0, label %6
    i32 1, label %10
    i32 2, label %18
    i32 3, label %18
  ]

6:                                                ; preds = %5
  %7 = icmp ult i64 %2, 2
  %8 = icmp eq i64 %3, 0
  %9 = and i1 %7, %8
  br label %22

10:                                               ; preds = %5
  %11 = getelementptr inbounds i8, ptr %0, i64 80
  %12 = load i64, ptr %11, align 8
  %13 = freeze i64 %12
  %14 = add i64 %2, -1
  %15 = icmp ult i64 %14, %13
  %16 = icmp ult i64 %3, 2
  %17 = and i1 %16, %15
  br label %22

18:                                               ; preds = %5, %5
  %19 = icmp ult i64 %2, %4
  %20 = icmp ult i64 %3, %4
  %21 = and i1 %19, %20
  br label %22

22:                                               ; preds = %10, %5, %6, %18
  %23 = phi i1 [ %21, %18 ], [ %9, %6 ], [ false, %5 ], [ %17, %10 ]
  ret i1 %23
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local void @_ZNSt6vectorIS_IlSaIlEESaIS1_EEC2ERKS3_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %3 = getelementptr inbounds i8, ptr %1, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !25
  %5 = load ptr, ptr %1, align 8, !tbaa !22
  %6 = ptrtoint ptr %4 to i64
  %7 = ptrtoint ptr %5 to i64
  %8 = sub i64 %6, %7
  %9 = sdiv exact i64 %8, 24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  %10 = icmp eq ptr %4, %5
  br i1 %10, label %16, label %11

11:                                               ; preds = %2
  %12 = icmp ugt i64 %9, 384307168202282325
  br i1 %12, label %13, label %14, !prof !26

13:                                               ; preds = %11
  tail call void @_ZSt28__throw_bad_array_new_lengthv() #29
  unreachable

14:                                               ; preds = %11
  %15 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %8) #28
  br label %16

16:                                               ; preds = %14, %2
  %17 = phi ptr [ null, %2 ], [ %15, %14 ]
  store ptr %17, ptr %0, align 8, !tbaa !22
  %18 = getelementptr inbounds i8, ptr %0, i64 8
  store ptr %17, ptr %18, align 8, !tbaa !25
  %19 = getelementptr inbounds %"class.std::vector.13", ptr %17, i64 %9
  %20 = getelementptr inbounds i8, ptr %0, i64 16
  store ptr %19, ptr %20, align 8, !tbaa !24
  %21 = load ptr, ptr %1, align 8, !tbaa !19
  %22 = load ptr, ptr %3, align 8, !tbaa !19
  %23 = invoke noundef ptr @_ZSt16__do_uninit_copyIN9__gnu_cxx17__normal_iteratorIPKSt6vectorIlSaIlEES2_IS4_SaIS4_EEEEPS4_ET0_T_SC_SB_(ptr %21, ptr %22, ptr noundef %17)
          to label %24 unwind label %25

24:                                               ; preds = %16
  store ptr %23, ptr %18, align 8, !tbaa !25
  ret void

25:                                               ; preds = %16
  %26 = landingpad { ptr, i32 }
          cleanup
  %27 = load ptr, ptr %0, align 8, !tbaa !22
  %28 = icmp eq ptr %27, null
  br i1 %28, label %34, label %29

29:                                               ; preds = %25
  %30 = load ptr, ptr %20, align 8, !tbaa !24
  %31 = ptrtoint ptr %30 to i64
  %32 = ptrtoint ptr %27 to i64
  %33 = sub i64 %31, %32
  tail call void @_ZdlPvm(ptr noundef nonnull %27, i64 noundef %33) #30
  br label %34

34:                                               ; preds = %29, %25
  resume { ptr, i32 } %26
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #11 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = load ptr, ptr %0, align 8, !tbaa !22
  %3 = getelementptr inbounds i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !25
  %5 = icmp eq ptr %2, %4
  br i1 %5, label %21, label %6

6:                                                ; preds = %1, %16
  %7 = phi ptr [ %17, %16 ], [ %2, %1 ]
  %8 = load ptr, ptr %7, align 8, !tbaa !27
  %9 = icmp eq ptr %8, null
  br i1 %9, label %16, label %10

10:                                               ; preds = %6
  %11 = getelementptr inbounds i8, ptr %7, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !29
  %13 = ptrtoint ptr %12 to i64
  %14 = ptrtoint ptr %8 to i64
  %15 = sub i64 %13, %14
  tail call void @_ZdlPvm(ptr noundef nonnull %8, i64 noundef %15) #30
  br label %16

16:                                               ; preds = %10, %6
  %17 = getelementptr inbounds i8, ptr %7, i64 24
  %18 = icmp eq ptr %17, %4
  br i1 %18, label %19, label %6, !llvm.loop !30

19:                                               ; preds = %16
  %20 = load ptr, ptr %0, align 8, !tbaa !22
  br label %21

21:                                               ; preds = %19, %1
  %22 = phi ptr [ %20, %19 ], [ %2, %1 ]
  %23 = icmp eq ptr %22, null
  br i1 %23, label %30, label %24

24:                                               ; preds = %21
  %25 = getelementptr inbounds i8, ptr %0, i64 16
  %26 = load ptr, ptr %25, align 8, !tbaa !24
  %27 = ptrtoint ptr %26 to i64
  %28 = ptrtoint ptr %22 to i64
  %29 = sub i64 %27, %28
  tail call void @_ZdlPvm(ptr noundef nonnull %22, i64 noundef %29) #30
  br label %30

30:                                               ; preds = %21, %24
  ret void
}

; Function Attrs: inlinehint mustprogress uwtable
define internal fastcc void @"_ZZL8selfTestvENK3$_0clESt6vectorIS0_IlSaIlEESaIS2_EE"(ptr nocapture noundef nonnull readonly align 8 dereferenceable(16) %0, ptr nocapture noundef %1) unnamed_addr #2 align 2 personality ptr @__gxx_personality_v0 {
  %3 = alloca %struct.Input, align 8
  %4 = alloca %struct.Budget, align 8
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %3) #26
  %5 = load ptr, ptr %0, align 8, !tbaa !102
  %6 = load i64, ptr %5, align 8, !tbaa !20
  store i64 %6, ptr %3, align 8, !tbaa !42
  %7 = getelementptr inbounds i8, ptr %3, i64 8
  %8 = load <2 x ptr>, ptr %1, align 8, !tbaa !19
  store <2 x ptr> %8, ptr %7, align 8, !tbaa !19
  %9 = getelementptr inbounds i8, ptr %3, i64 24
  %10 = getelementptr inbounds i8, ptr %1, i64 16
  %11 = load ptr, ptr %10, align 8, !tbaa !24
  store ptr %11, ptr %9, align 8, !tbaa !24
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %1, i8 0, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(i64 40, ptr nonnull %4) #26
  %12 = getelementptr inbounds i8, ptr %4, i64 24
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(17) %4, i8 0, i64 16, i1 false)
  %13 = tail call i64 @_ZNSt6chrono3_V212steady_clock3nowEv() #26
  store i64 %13, ptr %12, align 8
  %14 = getelementptr inbounds i8, ptr %4, i64 32
  store i64 0, ptr %14, align 8, !tbaa !5
  %15 = getelementptr inbounds i8, ptr %4, i64 16
  store i8 1, ptr %15, align 8, !tbaa !36
  %16 = invoke fastcc noundef zeroext i1 @_ZL5solveRK5InputR6Budget(ptr noundef nonnull align 8 dereferenceable(32) %3, ptr noundef nonnull align 8 dereferenceable(40) %4)
          to label %17 unwind label %58

17:                                               ; preds = %2
  %18 = getelementptr inbounds i8, ptr %3, i64 16
  %19 = load i64, ptr %3, align 8, !tbaa !42
  %20 = load ptr, ptr %7, align 8, !tbaa !19
  %21 = load ptr, ptr %18, align 8, !tbaa !19
  %22 = icmp eq ptr %20, %21
  br i1 %22, label %53, label %27

23:                                               ; preds = %38, %32
  %24 = add i64 %28, 1
  %25 = lshr i64 %24, %19
  %26 = icmp eq i64 %25, 0
  br i1 %26, label %27, label %54, !llvm.loop !104

27:                                               ; preds = %17, %23
  %28 = phi i64 [ %24, %23 ], [ 0, %17 ]
  br label %32

29:                                               ; preds = %38
  %30 = getelementptr inbounds i8, ptr %33, i64 24
  %31 = icmp eq ptr %30, %21
  br i1 %31, label %53, label %32

32:                                               ; preds = %27, %29
  %33 = phi ptr [ %30, %29 ], [ %20, %27 ]
  %34 = load ptr, ptr %33, align 8, !tbaa !19
  %35 = getelementptr inbounds i8, ptr %33, i64 8
  %36 = load ptr, ptr %35, align 8, !tbaa !19
  %37 = icmp eq ptr %34, %36
  br i1 %37, label %23, label %39

38:                                               ; preds = %39
  br i1 %50, label %29, label %23

39:                                               ; preds = %32, %39
  %40 = phi i1 [ %50, %39 ], [ false, %32 ]
  %41 = phi ptr [ %51, %39 ], [ %34, %32 ]
  %42 = load i64, ptr %41, align 8, !tbaa !20
  %43 = call noundef i64 @llvm.abs.i64(i64 %42, i1 true)
  %44 = add nsw i64 %43, -1
  %45 = shl nuw i64 1, %44
  %46 = and i64 %45, %28
  %47 = icmp ne i64 %46, 0
  %48 = icmp slt i64 %42, 1
  %49 = xor i1 %48, %47
  %50 = or i1 %40, %49
  %51 = getelementptr inbounds i8, ptr %41, i64 8
  %52 = icmp eq ptr %51, %36
  br i1 %52, label %38, label %39

53:                                               ; preds = %29, %17
  br i1 %16, label %62, label %55

54:                                               ; preds = %23
  br i1 %16, label %55, label %62

55:                                               ; preds = %53, %54
  %56 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %56, ptr noundef nonnull @.str.23)
          to label %57 unwind label %60

57:                                               ; preds = %55
  invoke void @__cxa_throw(ptr nonnull %56, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
          to label %93 unwind label %58

58:                                               ; preds = %57, %2
  %59 = landingpad { ptr, i32 }
          cleanup
  br label %91

60:                                               ; preds = %55
  %61 = landingpad { ptr, i32 }
          cleanup
  call void @__cxa_free_exception(ptr %56) #26
  br label %91

62:                                               ; preds = %53, %54
  %63 = getelementptr inbounds i8, ptr %0, i64 8
  %64 = load ptr, ptr %63, align 8, !tbaa !105
  %65 = load i64, ptr %64, align 8, !tbaa !20
  %66 = add i64 %65, 1
  store i64 %66, ptr %64, align 8, !tbaa !20
  call void @llvm.lifetime.end.p0(i64 40, ptr nonnull %4) #26
  br i1 %22, label %82, label %67

67:                                               ; preds = %62, %77
  %68 = phi ptr [ %78, %77 ], [ %20, %62 ]
  %69 = load ptr, ptr %68, align 8, !tbaa !27
  %70 = icmp eq ptr %69, null
  br i1 %70, label %77, label %71

71:                                               ; preds = %67
  %72 = getelementptr inbounds i8, ptr %68, i64 16
  %73 = load ptr, ptr %72, align 8, !tbaa !29
  %74 = ptrtoint ptr %73 to i64
  %75 = ptrtoint ptr %69 to i64
  %76 = sub i64 %74, %75
  call void @_ZdlPvm(ptr noundef nonnull %69, i64 noundef %76) #30
  br label %77

77:                                               ; preds = %71, %67
  %78 = getelementptr inbounds i8, ptr %68, i64 24
  %79 = icmp eq ptr %78, %21
  br i1 %79, label %80, label %67, !llvm.loop !30

80:                                               ; preds = %77
  %81 = load ptr, ptr %7, align 8, !tbaa !22
  br label %82

82:                                               ; preds = %80, %62
  %83 = phi ptr [ %81, %80 ], [ %20, %62 ]
  %84 = icmp eq ptr %83, null
  br i1 %84, label %90, label %85

85:                                               ; preds = %82
  %86 = load ptr, ptr %9, align 8, !tbaa !24
  %87 = ptrtoint ptr %86 to i64
  %88 = ptrtoint ptr %83 to i64
  %89 = sub i64 %87, %88
  call void @_ZdlPvm(ptr noundef nonnull %83, i64 noundef %89) #30
  br label %90

90:                                               ; preds = %82, %85
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %3) #26
  ret void

91:                                               ; preds = %60, %58
  %92 = phi { ptr, i32 } [ %59, %58 ], [ %61, %60 ]
  call void @llvm.lifetime.end.p0(i64 40, ptr nonnull %4) #26
  call void @_ZN5InputD2Ev(ptr noundef nonnull align 8 dereferenceable(32) %3) #26
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %3) #26
  resume { ptr, i32 } %92

93:                                               ; preds = %57
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #12

; Function Attrs: cold noreturn
declare void @_ZSt20__throw_length_errorPKc(ptr noundef) local_unnamed_addr #13

; Function Attrs: noreturn
declare void @_ZSt28__throw_bad_array_new_lengthv() local_unnamed_addr #14

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #15

; Function Attrs: inlinehint mustprogress uwtable
define linkonce_odr dso_local void @_ZSt8_DestroyIPSt6vectorIlSaIlEEEvT_S4_(ptr noundef %0, ptr noundef %1) local_unnamed_addr #2 comdat personality ptr @__gxx_personality_v0 {
  %3 = icmp eq ptr %0, %1
  br i1 %3, label %17, label %4

4:                                                ; preds = %2, %14
  %5 = phi ptr [ %15, %14 ], [ %0, %2 ]
  %6 = load ptr, ptr %5, align 8, !tbaa !27
  %7 = icmp eq ptr %6, null
  br i1 %7, label %14, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds i8, ptr %5, i64 16
  %10 = load ptr, ptr %9, align 8, !tbaa !29
  %11 = ptrtoint ptr %10 to i64
  %12 = ptrtoint ptr %6 to i64
  %13 = sub i64 %11, %12
  tail call void @_ZdlPvm(ptr noundef nonnull %6, i64 noundef %13) #30
  br label %14

14:                                               ; preds = %8, %4
  %15 = getelementptr inbounds i8, ptr %5, i64 24
  %16 = icmp eq ptr %15, %1
  br i1 %16, label %17, label %4, !llvm.loop !30

17:                                               ; preds = %14, %2
  ret void
}

declare void @__cxa_rethrow() local_unnamed_addr

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPvm(ptr noundef, i64 noundef) local_unnamed_addr #16

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef ptr @_ZSt16__do_uninit_copyIN9__gnu_cxx17__normal_iteratorIPKSt6vectorIlSaIlEES2_IS4_SaIS4_EEEEPS4_ET0_T_SC_SB_(ptr %0, ptr %1, ptr noundef %2) local_unnamed_addr #0 comdat personality ptr @__gxx_personality_v0 {
  %4 = icmp eq ptr %0, %1
  br i1 %4, label %52, label %5

5:                                                ; preds = %3, %38
  %6 = phi ptr [ %41, %38 ], [ %2, %3 ]
  %7 = phi ptr [ %40, %38 ], [ %0, %3 ]
  %8 = getelementptr inbounds i8, ptr %7, i64 8
  %9 = load ptr, ptr %8, align 8, !tbaa !33
  %10 = load ptr, ptr %7, align 8, !tbaa !27
  %11 = ptrtoint ptr %9 to i64
  %12 = ptrtoint ptr %10 to i64
  %13 = sub i64 %11, %12
  %14 = ashr exact i64 %13, 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  %15 = icmp eq ptr %9, %10
  br i1 %15, label %22, label %16

16:                                               ; preds = %5
  %17 = icmp ugt i64 %14, 1152921504606846975
  br i1 %17, label %18, label %20, !prof !26

18:                                               ; preds = %16
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %19 unwind label %45

19:                                               ; preds = %18
  unreachable

20:                                               ; preds = %16
  %21 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %13) #28
          to label %22 unwind label %43

22:                                               ; preds = %20, %5
  %23 = phi ptr [ null, %5 ], [ %21, %20 ]
  store ptr %23, ptr %6, align 8, !tbaa !27
  %24 = getelementptr inbounds i8, ptr %6, i64 8
  store ptr %23, ptr %24, align 8, !tbaa !33
  %25 = getelementptr inbounds i64, ptr %23, i64 %14
  %26 = getelementptr inbounds i8, ptr %6, i64 16
  store ptr %25, ptr %26, align 8, !tbaa !29
  %27 = load ptr, ptr %7, align 8, !tbaa !19
  %28 = load ptr, ptr %8, align 8, !tbaa !19
  %29 = ptrtoint ptr %28 to i64
  %30 = ptrtoint ptr %27 to i64
  %31 = sub i64 %29, %30
  %32 = icmp sgt i64 %31, 8
  br i1 %32, label %33, label %34, !prof !34

33:                                               ; preds = %22
  tail call void @llvm.memmove.p0.p0.i64(ptr align 8 %23, ptr align 8 %27, i64 %31, i1 false)
  br label %38

34:                                               ; preds = %22
  %35 = icmp eq i64 %31, 8
  br i1 %35, label %36, label %38

36:                                               ; preds = %34
  %37 = load i64, ptr %27, align 8, !tbaa !20
  store i64 %37, ptr %23, align 8, !tbaa !20
  br label %38

38:                                               ; preds = %36, %34, %33
  %39 = getelementptr inbounds i8, ptr %23, i64 %31
  store ptr %39, ptr %24, align 8, !tbaa !33
  %40 = getelementptr inbounds i8, ptr %7, i64 24
  %41 = getelementptr inbounds i8, ptr %6, i64 24
  %42 = icmp eq ptr %40, %1
  br i1 %42, label %52, label %5, !llvm.loop !106

43:                                               ; preds = %20
  %44 = landingpad { ptr, i32 }
          catch ptr null
  br label %47

45:                                               ; preds = %18
  %46 = landingpad { ptr, i32 }
          catch ptr null
  br label %47

47:                                               ; preds = %45, %43
  %48 = phi { ptr, i32 } [ %44, %43 ], [ %46, %45 ]
  %49 = extractvalue { ptr, i32 } %48, 0
  %50 = tail call ptr @__cxa_begin_catch(ptr %49) #26
  invoke void @_ZSt8_DestroyIPSt6vectorIlSaIlEEEvT_S4_(ptr noundef %2, ptr noundef nonnull %6)
          to label %51 unwind label %54

51:                                               ; preds = %47
  invoke void @__cxa_rethrow() #29
          to label %60 unwind label %54

52:                                               ; preds = %38, %3
  %53 = phi ptr [ %2, %3 ], [ %41, %38 ]
  ret ptr %53

54:                                               ; preds = %51, %47
  %55 = landingpad { ptr, i32 }
          cleanup
  invoke void @__cxa_end_catch()
          to label %56 unwind label %57

56:                                               ; preds = %54
  resume { ptr, i32 } %55

57:                                               ; preds = %54
  %58 = landingpad { ptr, i32 }
          catch ptr null
  %59 = extractvalue { ptr, i32 } %58, 0
  tail call void @__clang_call_terminate(ptr %59) #33
  unreachable

60:                                               ; preds = %51
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr nocapture writeonly, ptr nocapture readonly, i64, i1 immarg) #6

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJRKS1_EEEvDpOT_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %3 = getelementptr inbounds i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !25
  %5 = load ptr, ptr %0, align 8, !tbaa !22
  %6 = ptrtoint ptr %4 to i64
  %7 = ptrtoint ptr %5 to i64
  %8 = sub i64 %6, %7
  %9 = icmp eq i64 %8, 9223372036854775800
  br i1 %9, label %10, label %11

10:                                               ; preds = %2
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJRKS1_EEEvDpOT_.cold.1() #31
  unreachable

11:                                               ; preds = %2
  %12 = sdiv exact i64 %8, 24
  %13 = tail call i64 @llvm.umax.i64(i64 %12, i64 1)
  %14 = add nsw i64 %13, %12
  %15 = icmp ult i64 %14, %12
  %16 = tail call i64 @llvm.umin.i64(i64 %14, i64 384307168202282325)
  %17 = select i1 %15, i64 384307168202282325, i64 %16
  %18 = icmp ne i64 %17, 0
  tail call void @llvm.assume(i1 %18)
  %19 = mul nuw nsw i64 %17, 24
  %20 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %19) #28
  %21 = getelementptr inbounds i8, ptr %20, i64 %8
  %22 = getelementptr inbounds i8, ptr %1, i64 8
  %23 = load ptr, ptr %22, align 8, !tbaa !33
  %24 = load ptr, ptr %1, align 8, !tbaa !27
  %25 = ptrtoint ptr %23 to i64
  %26 = ptrtoint ptr %24 to i64
  %27 = sub i64 %25, %26
  %28 = ashr exact i64 %27, 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %21, i8 0, i64 24, i1 false)
  %29 = icmp eq ptr %23, %24
  br i1 %29, label %36, label %30

30:                                               ; preds = %11
  %31 = icmp ugt i64 %28, 1152921504606846975
  br i1 %31, label %32, label %34, !prof !26

32:                                               ; preds = %30
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %33 unwind label %71

33:                                               ; preds = %32
  unreachable

34:                                               ; preds = %30
  %35 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %27) #28
          to label %36 unwind label %71

36:                                               ; preds = %34, %11
  %37 = phi ptr [ null, %11 ], [ %35, %34 ]
  store ptr %37, ptr %21, align 8, !tbaa !27
  %38 = getelementptr inbounds i8, ptr %21, i64 8
  store ptr %37, ptr %38, align 8, !tbaa !33
  %39 = getelementptr inbounds i64, ptr %37, i64 %28
  %40 = getelementptr inbounds i8, ptr %21, i64 16
  store ptr %39, ptr %40, align 8, !tbaa !29
  %41 = icmp sgt i64 %27, 8
  br i1 %41, label %42, label %43, !prof !34

42:                                               ; preds = %36
  tail call void @llvm.memmove.p0.p0.i64(ptr align 8 %37, ptr align 8 %24, i64 %27, i1 false)
  br label %47

43:                                               ; preds = %36
  %44 = icmp eq i64 %27, 8
  br i1 %44, label %45, label %47

45:                                               ; preds = %43
  %46 = load i64, ptr %24, align 8, !tbaa !20
  store i64 %46, ptr %37, align 8, !tbaa !20
  br label %47

47:                                               ; preds = %45, %43, %42
  %48 = getelementptr inbounds i8, ptr %37, i64 %27
  store ptr %48, ptr %38, align 8, !tbaa !33
  %49 = icmp eq ptr %5, %4
  br i1 %49, label %60, label %50

50:                                               ; preds = %47, %50
  %51 = phi ptr [ %58, %50 ], [ %20, %47 ]
  %52 = phi ptr [ %57, %50 ], [ %5, %47 ]
  tail call void @llvm.experimental.noalias.scope.decl(metadata !107)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !110)
  %53 = load <2 x ptr>, ptr %52, align 8, !tbaa !19, !alias.scope !110, !noalias !107
  store <2 x ptr> %53, ptr %51, align 8, !tbaa !19, !alias.scope !107, !noalias !110
  %54 = getelementptr inbounds i8, ptr %51, i64 16
  %55 = getelementptr inbounds i8, ptr %52, i64 16
  %56 = load ptr, ptr %55, align 8, !tbaa !29, !alias.scope !110, !noalias !107
  store ptr %56, ptr %54, align 8, !tbaa !29, !alias.scope !107, !noalias !110
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %52, i8 0, i64 24, i1 false), !alias.scope !110, !noalias !107
  %57 = getelementptr inbounds i8, ptr %52, i64 24
  %58 = getelementptr inbounds i8, ptr %51, i64 24
  %59 = icmp eq ptr %57, %4
  br i1 %59, label %60, label %50, !llvm.loop !112

60:                                               ; preds = %50, %47
  %61 = phi ptr [ %20, %47 ], [ %58, %50 ]
  %62 = getelementptr inbounds i8, ptr %0, i64 16
  %63 = icmp eq ptr %5, null
  br i1 %63, label %68, label %64

64:                                               ; preds = %60
  %65 = load ptr, ptr %62, align 8, !tbaa !24
  %66 = ptrtoint ptr %65 to i64
  %67 = sub i64 %66, %7
  tail call void @_ZdlPvm(ptr noundef nonnull %5, i64 noundef %67) #30
  br label %68

68:                                               ; preds = %60, %64
  %69 = getelementptr inbounds i8, ptr %61, i64 24
  store ptr %20, ptr %0, align 8, !tbaa !22
  store ptr %69, ptr %3, align 8, !tbaa !25
  %70 = getelementptr inbounds %"class.std::vector.13", ptr %20, i64 %17
  store ptr %70, ptr %62, align 8, !tbaa !24
  ret void

71:                                               ; preds = %34, %32
  %72 = landingpad { ptr, i32 }
          cleanup
  tail call void @_ZdlPvm(ptr noundef nonnull %20, i64 noundef %19) #30
  resume { ptr, i32 } %72
}

declare void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #3

; Function Attrs: nounwind
declare void @_ZNSt11logic_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #4

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef ptr @_ZSt16__do_uninit_copyIPKSt6vectorIlSaIlEEPS2_ET0_T_S7_S6_(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 comdat personality ptr @__gxx_personality_v0 {
  %4 = icmp eq ptr %0, %1
  br i1 %4, label %52, label %5

5:                                                ; preds = %3, %38
  %6 = phi ptr [ %41, %38 ], [ %2, %3 ]
  %7 = phi ptr [ %40, %38 ], [ %0, %3 ]
  %8 = getelementptr inbounds i8, ptr %7, i64 8
  %9 = load ptr, ptr %8, align 8, !tbaa !33
  %10 = load ptr, ptr %7, align 8, !tbaa !27
  %11 = ptrtoint ptr %9 to i64
  %12 = ptrtoint ptr %10 to i64
  %13 = sub i64 %11, %12
  %14 = ashr exact i64 %13, 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, i8 0, i64 24, i1 false)
  %15 = icmp eq ptr %9, %10
  br i1 %15, label %22, label %16

16:                                               ; preds = %5
  %17 = icmp ugt i64 %14, 1152921504606846975
  br i1 %17, label %18, label %20, !prof !26

18:                                               ; preds = %16
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %19 unwind label %45

19:                                               ; preds = %18
  unreachable

20:                                               ; preds = %16
  %21 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %13) #28
          to label %22 unwind label %43

22:                                               ; preds = %20, %5
  %23 = phi ptr [ null, %5 ], [ %21, %20 ]
  store ptr %23, ptr %6, align 8, !tbaa !27
  %24 = getelementptr inbounds i8, ptr %6, i64 8
  store ptr %23, ptr %24, align 8, !tbaa !33
  %25 = getelementptr inbounds i64, ptr %23, i64 %14
  %26 = getelementptr inbounds i8, ptr %6, i64 16
  store ptr %25, ptr %26, align 8, !tbaa !29
  %27 = load ptr, ptr %7, align 8, !tbaa !19
  %28 = load ptr, ptr %8, align 8, !tbaa !19
  %29 = ptrtoint ptr %28 to i64
  %30 = ptrtoint ptr %27 to i64
  %31 = sub i64 %29, %30
  %32 = icmp sgt i64 %31, 8
  br i1 %32, label %33, label %34, !prof !34

33:                                               ; preds = %22
  tail call void @llvm.memmove.p0.p0.i64(ptr align 8 %23, ptr align 8 %27, i64 %31, i1 false)
  br label %38

34:                                               ; preds = %22
  %35 = icmp eq i64 %31, 8
  br i1 %35, label %36, label %38

36:                                               ; preds = %34
  %37 = load i64, ptr %27, align 8, !tbaa !20
  store i64 %37, ptr %23, align 8, !tbaa !20
  br label %38

38:                                               ; preds = %36, %34, %33
  %39 = getelementptr inbounds i8, ptr %23, i64 %31
  store ptr %39, ptr %24, align 8, !tbaa !33
  %40 = getelementptr inbounds i8, ptr %7, i64 24
  %41 = getelementptr inbounds i8, ptr %6, i64 24
  %42 = icmp eq ptr %40, %1
  br i1 %42, label %52, label %5, !llvm.loop !113

43:                                               ; preds = %20
  %44 = landingpad { ptr, i32 }
          catch ptr null
  br label %47

45:                                               ; preds = %18
  %46 = landingpad { ptr, i32 }
          catch ptr null
  br label %47

47:                                               ; preds = %45, %43
  %48 = phi { ptr, i32 } [ %44, %43 ], [ %46, %45 ]
  %49 = extractvalue { ptr, i32 } %48, 0
  %50 = tail call ptr @__cxa_begin_catch(ptr %49) #26
  invoke void @_ZSt8_DestroyIPSt6vectorIlSaIlEEEvT_S4_(ptr noundef %2, ptr noundef nonnull %6)
          to label %51 unwind label %54

51:                                               ; preds = %47
  invoke void @__cxa_rethrow() #29
          to label %60 unwind label %54

52:                                               ; preds = %38, %3
  %53 = phi ptr [ %2, %3 ], [ %41, %38 ]
  ret ptr %53

54:                                               ; preds = %51, %47
  %55 = landingpad { ptr, i32 }
          cleanup
  invoke void @__cxa_end_catch()
          to label %56 unwind label %57

56:                                               ; preds = %54
  resume { ptr, i32 } %55

57:                                               ; preds = %54
  %58 = landingpad { ptr, i32 }
          catch ptr null
  %59 = extractvalue { ptr, i32 } %58, 0
  tail call void @__clang_call_terminate(ptr %59) #33
  unreachable

60:                                               ; preds = %51
  unreachable
}

declare noundef nonnull align 8 dereferenceable(8) ptr @_ZNSo9_M_insertImEERSoT_(ptr noundef nonnull align 8 dereferenceable(8), i64 noundef) local_unnamed_addr #3

; Function Attrs: nounwind
declare i64 @__isoc23_strtoull(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: cold noreturn
declare void @_ZSt24__throw_invalid_argumentPKc(ptr noundef) local_unnamed_addr #13

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none)
declare ptr @__errno_location() local_unnamed_addr #17

; Function Attrs: cold noreturn
declare void @_ZSt20__throw_out_of_rangePKc(ptr noundef) local_unnamed_addr #13

; Function Attrs: mustprogress uwtable
declare void @_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode(ptr noundef nonnull align 8 dereferenceable(120), ptr noundef nonnull align 8 dereferenceable(32), i32 noundef) unnamed_addr #0 align 2

declare noundef nonnull align 8 dereferenceable(16) ptr @_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(32)) local_unnamed_addr #3

; Function Attrs: mustprogress nounwind uwtable
declare void @_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev(ptr noundef nonnull align 8 dereferenceable(120)) unnamed_addr #11 align 2

declare noundef nonnull align 8 dereferenceable(16) ptr @_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(32), i8 noundef signext) local_unnamed_addr #3

; Function Attrs: cold noreturn
declare void @_ZSt16__throw_bad_castv() local_unnamed_addr #13

declare void @_ZNKSt5ctypeIcE13_M_widen_initEv(ptr noundef nonnull align 8 dereferenceable(570)) local_unnamed_addr #3

; Function Attrs: nounwind
declare void @_ZNSt8ios_baseD2Ev(ptr noundef nonnull align 8 dereferenceable(216)) unnamed_addr #4

; Function Attrs: cold noreturn
declare void @_ZSt19__throw_logic_errorPKc(ptr noundef) local_unnamed_addr #13

declare noundef ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm(ptr noundef nonnull align 8 dereferenceable(32), ptr noundef nonnull align 8 dereferenceable(8), i64 noundef) local_unnamed_addr #3

; Function Attrs: nounwind
declare void @_ZNSt6localeD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #4

declare noundef nonnull align 8 dereferenceable(16) ptr @_ZNSi10_M_extractIlEERSiRT_(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(8)) local_unnamed_addr #3

; Function Attrs: nounwind
declare i64 @__isoc23_strtoll(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJS1_EEEvDpOT_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %3 = getelementptr inbounds i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8, !tbaa !25
  %5 = load ptr, ptr %0, align 8, !tbaa !22
  %6 = ptrtoint ptr %4 to i64
  %7 = ptrtoint ptr %5 to i64
  %8 = sub i64 %6, %7
  %9 = icmp eq i64 %8, 9223372036854775800
  br i1 %9, label %10, label %11

10:                                               ; preds = %2
  call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJS1_EEEvDpOT_.cold.1() #31
  unreachable

11:                                               ; preds = %2
  %12 = sdiv exact i64 %8, 24
  %13 = tail call i64 @llvm.umax.i64(i64 %12, i64 1)
  %14 = add nsw i64 %13, %12
  %15 = icmp ult i64 %14, %12
  %16 = tail call i64 @llvm.umin.i64(i64 %14, i64 384307168202282325)
  %17 = select i1 %15, i64 384307168202282325, i64 %16
  %18 = icmp ne i64 %17, 0
  tail call void @llvm.assume(i1 %18)
  %19 = mul nuw nsw i64 %17, 24
  %20 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %19) #28
  %21 = getelementptr inbounds i8, ptr %20, i64 %8
  %22 = load <2 x ptr>, ptr %1, align 8, !tbaa !19
  store <2 x ptr> %22, ptr %21, align 8, !tbaa !19
  %23 = getelementptr inbounds i8, ptr %21, i64 16
  %24 = getelementptr inbounds i8, ptr %1, i64 16
  %25 = load ptr, ptr %24, align 8, !tbaa !29
  store ptr %25, ptr %23, align 8, !tbaa !29
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %1, i8 0, i64 24, i1 false)
  %26 = icmp eq ptr %5, %4
  br i1 %26, label %37, label %27

27:                                               ; preds = %11, %27
  %28 = phi ptr [ %35, %27 ], [ %20, %11 ]
  %29 = phi ptr [ %34, %27 ], [ %5, %11 ]
  tail call void @llvm.experimental.noalias.scope.decl(metadata !114)
  tail call void @llvm.experimental.noalias.scope.decl(metadata !117)
  %30 = load <2 x ptr>, ptr %29, align 8, !tbaa !19, !alias.scope !117, !noalias !114
  store <2 x ptr> %30, ptr %28, align 8, !tbaa !19, !alias.scope !114, !noalias !117
  %31 = getelementptr inbounds i8, ptr %28, i64 16
  %32 = getelementptr inbounds i8, ptr %29, i64 16
  %33 = load ptr, ptr %32, align 8, !tbaa !29, !alias.scope !117, !noalias !114
  store ptr %33, ptr %31, align 8, !tbaa !29, !alias.scope !114, !noalias !117
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %29, i8 0, i64 24, i1 false), !alias.scope !117, !noalias !114
  %34 = getelementptr inbounds i8, ptr %29, i64 24
  %35 = getelementptr inbounds i8, ptr %28, i64 24
  %36 = icmp eq ptr %34, %4
  br i1 %36, label %37, label %27, !llvm.loop !112

37:                                               ; preds = %27, %11
  %38 = phi ptr [ %20, %11 ], [ %35, %27 ]
  %39 = getelementptr inbounds i8, ptr %0, i64 16
  %40 = icmp eq ptr %5, null
  br i1 %40, label %45, label %41

41:                                               ; preds = %37
  %42 = load ptr, ptr %39, align 8, !tbaa !24
  %43 = ptrtoint ptr %42 to i64
  %44 = sub i64 %43, %7
  tail call void @_ZdlPvm(ptr noundef nonnull %5, i64 noundef %44) #30
  br label %45

45:                                               ; preds = %37, %41
  %46 = getelementptr inbounds i8, ptr %38, i64 24
  store ptr %20, ptr %0, align 8, !tbaa !22
  store ptr %46, ptr %3, align 8, !tbaa !25
  %47 = getelementptr inbounds %"class.std::vector.13", ptr %20, i64 %17
  store ptr %47, ptr %39, align 8, !tbaa !24
  ret void
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef zeroext i1 @_ZN5Arena6decideERKSt6vectorIS0_IlSaIlEESaIS2_EE(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #0 comdat align 2 {
  %3 = tail call noundef i64 @_ZN5Arena5buildERKSt6vectorIS0_IlSaIlEESaIS2_EE(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef nonnull align 8 dereferenceable(24) %1)
  %4 = tail call noundef i64 @_ZN5Arena7rewriteEmmbb(ptr noundef nonnull align 8 dereferenceable(88) %0, i64 noundef %3, i64 noundef 0, i1 noundef zeroext false, i1 noundef zeroext false)
  %5 = getelementptr inbounds i8, ptr %0, i64 72
  %6 = load ptr, ptr %5, align 8, !tbaa !119
  %7 = getelementptr inbounds i8, ptr %6, i64 16
  %8 = load i8, ptr %7, align 8, !tbaa !36, !range !120, !noundef !121
  %9 = trunc nuw i8 %8 to i1
  br i1 %9, label %10, label %11

10:                                               ; preds = %2
  tail call void @_ZNK5Arena14checkInvariantEv(ptr noundef nonnull align 8 dereferenceable(88) %0)
  br label %11

11:                                               ; preds = %10, %2
  %12 = getelementptr inbounds i8, ptr %0, i64 80
  %13 = load i64, ptr %12, align 8, !tbaa !89
  %14 = icmp eq i64 %13, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %29, %11
  %16 = phi i64 [ %4, %11 ], [ %23, %29 ]
  tail call void @_ZNK5Arena14checkInvariantEv(ptr noundef nonnull align 8 dereferenceable(88) %0)
  %17 = tail call noundef zeroext i1 @_ZN5Arena8evaluateEmPKSt6vectorIhSaIhEE(ptr noundef nonnull align 8 dereferenceable(88) %0, i64 noundef %16, ptr noundef null)
  ret i1 %17

18:                                               ; preds = %11, %29
  %19 = phi i64 [ %30, %29 ], [ 1, %11 ]
  %20 = phi i64 [ %23, %29 ], [ %4, %11 ]
  %21 = tail call noundef i64 @_ZN5Arena7rewriteEmmbb(ptr noundef nonnull align 8 dereferenceable(88) %0, i64 noundef %20, i64 noundef %19, i1 noundef zeroext false, i1 noundef zeroext true)
  %22 = tail call noundef i64 @_ZN5Arena7rewriteEmmbb(ptr noundef nonnull align 8 dereferenceable(88) %0, i64 noundef %20, i64 noundef %19, i1 noundef zeroext true, i1 noundef zeroext true)
  %23 = tail call noundef i64 @_ZN5Arena10compressedEjmm(ptr noundef nonnull align 8 dereferenceable(88) %0, i32 noundef 3, i64 noundef %21, i64 noundef %22)
  %24 = load ptr, ptr %5, align 8, !tbaa !119
  %25 = getelementptr inbounds i8, ptr %24, i64 16
  %26 = load i8, ptr %25, align 8, !tbaa !36, !range !120, !noundef !121
  %27 = trunc nuw i8 %26 to i1
  br i1 %27, label %28, label %29

28:                                               ; preds = %18
  tail call void @_ZNK5Arena14checkInvariantEv(ptr noundef nonnull align 8 dereferenceable(88) %0)
  br label %29

29:                                               ; preds = %18, %28
  %30 = add i64 %19, 1
  %31 = load i64, ptr %12, align 8, !tbaa !89
  %32 = icmp ugt i64 %30, %31
  br i1 %32, label %15, label %18, !llvm.loop !122
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN5ArenaD2Ev(ptr noundef nonnull align 8 dereferenceable(88) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = getelementptr inbounds i8, ptr %0, i64 24
  %3 = getelementptr inbounds i8, ptr %0, i64 40
  %4 = load ptr, ptr %3, align 8, !tbaa !75
  invoke void @_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE8_M_eraseEPSt13_Rb_tree_nodeIS3_E(ptr noundef nonnull align 8 dereferenceable(48) %2, ptr noundef %4)
          to label %8 unwind label %5

5:                                                ; preds = %1
  %6 = landingpad { ptr, i32 }
          catch ptr null
  %7 = extractvalue { ptr, i32 } %6, 0
  tail call void @__clang_call_terminate(ptr %7) #33
  unreachable

8:                                                ; preds = %1
  %9 = load ptr, ptr %0, align 8, !tbaa !100
  %10 = icmp eq ptr %9, null
  br i1 %10, label %17, label %11

11:                                               ; preds = %8
  %12 = getelementptr inbounds i8, ptr %0, i64 16
  %13 = load ptr, ptr %12, align 8, !tbaa !101
  %14 = ptrtoint ptr %13 to i64
  %15 = ptrtoint ptr %9 to i64
  %16 = sub i64 %14, %15
  tail call void @_ZdlPvm(ptr noundef nonnull %9, i64 noundef %16) #30
  br label %17

17:                                               ; preds = %8, %11
  ret void
}

; Function Attrs: mustprogress uwtable
define internal fastcc void @_ZL10pairReduceRKSt6vectorIS_IlSaIlEESaIS1_EEbR6Budget(ptr dead_on_unwind noalias writable sret(%"class.std::vector") align 8 %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i1 noundef zeroext %2, ptr noundef nonnull align 8 dereferenceable(40) %3) unnamed_addr #0 personality ptr @__gxx_personality_v0 {
  %5 = alloca %"class.std::vector", align 8
  %6 = load ptr, ptr %1, align 8, !tbaa !19
  %7 = getelementptr inbounds i8, ptr %1, i64 8
  %8 = load ptr, ptr %7, align 8, !tbaa !19
  %9 = icmp eq ptr %6, %8
  br i1 %9, label %286, label %10

10:                                               ; preds = %4, %282
  %11 = phi ptr [ %283, %282 ], [ %6, %4 ]
  %12 = load ptr, ptr %1, align 8, !tbaa !19
  %13 = load ptr, ptr %7, align 8, !tbaa !19
  %14 = icmp eq ptr %12, %13
  br i1 %14, label %282, label %15

15:                                               ; preds = %10
  %16 = getelementptr inbounds i8, ptr %11, i64 8
  br label %17

17:                                               ; preds = %15, %279
  %18 = phi ptr [ %12, %15 ], [ %280, %279 ]
  tail call void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %3)
  %19 = load ptr, ptr %11, align 8, !tbaa !19
  %20 = load ptr, ptr %16, align 8, !tbaa !19
  %21 = icmp eq ptr %19, %20
  br i1 %21, label %279, label %22

22:                                               ; preds = %17
  %23 = getelementptr inbounds i8, ptr %18, i64 8
  br label %24

24:                                               ; preds = %22, %276
  %25 = phi ptr [ %19, %22 ], [ %277, %276 ]
  %26 = load i64, ptr %25, align 8, !tbaa !20
  %27 = icmp slt i64 %26, 1
  br i1 %27, label %276, label %28

28:                                               ; preds = %24
  %29 = sub nsw i64 0, %26
  %30 = load ptr, ptr %18, align 8, !tbaa !19
  %31 = load ptr, ptr %23, align 8, !tbaa !19
  %32 = ptrtoint ptr %31 to i64
  %33 = ptrtoint ptr %30 to i64
  %34 = sub i64 %32, %33
  %35 = ashr i64 %34, 5
  %36 = icmp sgt i64 %35, 0
  br i1 %36, label %37, label %64

37:                                               ; preds = %28
  %38 = and i64 %34, -32
  %39 = getelementptr i8, ptr %30, i64 %38
  br label %40

40:                                               ; preds = %57, %37
  %41 = phi i64 [ %35, %37 ], [ %59, %57 ]
  %42 = phi ptr [ %30, %37 ], [ %58, %57 ]
  %43 = load i64, ptr %42, align 8, !tbaa !20
  %44 = icmp eq i64 %43, %29
  br i1 %44, label %90, label %45

45:                                               ; preds = %40
  %46 = getelementptr inbounds i8, ptr %42, i64 8
  %47 = load i64, ptr %46, align 8, !tbaa !20
  %48 = icmp eq i64 %47, %29
  br i1 %48, label %84, label %49

49:                                               ; preds = %45
  %50 = getelementptr inbounds i8, ptr %42, i64 16
  %51 = load i64, ptr %50, align 8, !tbaa !20
  %52 = icmp eq i64 %51, %29
  br i1 %52, label %86, label %53

53:                                               ; preds = %49
  %54 = getelementptr inbounds i8, ptr %42, i64 24
  %55 = load i64, ptr %54, align 8, !tbaa !20
  %56 = icmp eq i64 %55, %29
  br i1 %56, label %88, label %57

57:                                               ; preds = %53
  %58 = getelementptr inbounds i8, ptr %42, i64 32
  %59 = add nsw i64 %41, -1
  %60 = icmp sgt i64 %41, 1
  br i1 %60, label %40, label %61, !llvm.loop !123

61:                                               ; preds = %57
  %62 = ptrtoint ptr %39 to i64
  %63 = sub i64 %32, %62
  br label %64

64:                                               ; preds = %61, %28
  %65 = phi i64 [ %63, %61 ], [ %34, %28 ]
  %66 = phi ptr [ %39, %61 ], [ %30, %28 ]
  %67 = ashr exact i64 %65, 3
  switch i64 %67, label %276 [
    i64 3, label %68
    i64 2, label %73
    i64 1, label %79
  ]

68:                                               ; preds = %64
  %69 = load i64, ptr %66, align 8, !tbaa !20
  %70 = icmp eq i64 %69, %29
  br i1 %70, label %90, label %71

71:                                               ; preds = %68
  %72 = getelementptr inbounds i8, ptr %66, i64 8
  br label %73

73:                                               ; preds = %71, %64
  %74 = phi ptr [ %72, %71 ], [ %66, %64 ]
  %75 = load i64, ptr %74, align 8, !tbaa !20
  %76 = icmp eq i64 %75, %29
  br i1 %76, label %90, label %77

77:                                               ; preds = %73
  %78 = getelementptr inbounds i8, ptr %74, i64 8
  br label %79

79:                                               ; preds = %77, %64
  %80 = phi ptr [ %78, %77 ], [ %66, %64 ]
  %81 = load i64, ptr %80, align 8, !tbaa !20
  %82 = icmp eq i64 %81, %29
  %83 = select i1 %82, ptr %80, ptr %31
  br label %90

84:                                               ; preds = %45
  %85 = getelementptr inbounds i8, ptr %42, i64 8
  br label %90

86:                                               ; preds = %49
  %87 = getelementptr inbounds i8, ptr %42, i64 16
  br label %90

88:                                               ; preds = %53
  %89 = getelementptr inbounds i8, ptr %42, i64 24
  br label %90

90:                                               ; preds = %40, %84, %86, %88, %68, %73, %79
  %91 = phi ptr [ %66, %68 ], [ %74, %73 ], [ %83, %79 ], [ %85, %84 ], [ %87, %86 ], [ %89, %88 ], [ %42, %40 ]
  %92 = icmp eq ptr %91, %31
  br i1 %92, label %276, label %93

93:                                               ; preds = %90
  %94 = load ptr, ptr %11, align 8, !tbaa !19
  %95 = load ptr, ptr %16, align 8, !tbaa !19
  %96 = icmp eq ptr %94, %95
  br i1 %96, label %276, label %99

97:                                               ; preds = %179
  %98 = icmp eq i64 %180, 0
  br i1 %98, label %276, label %183

99:                                               ; preds = %93, %179
  %100 = phi i64 [ %180, %179 ], [ 0, %93 ]
  %101 = phi ptr [ %181, %179 ], [ %94, %93 ]
  %102 = load i64, ptr %101, align 8, !tbaa !20
  tail call void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %3)
  %103 = tail call noundef i64 @llvm.abs.i64(i64 %102, i1 true)
  %104 = icmp eq i64 %103, %26
  br i1 %104, label %179, label %105

105:                                              ; preds = %99
  br i1 %2, label %106, label %108

106:                                              ; preds = %105
  %107 = icmp slt i64 %102, 0
  br i1 %107, label %110, label %179

108:                                              ; preds = %105
  %109 = icmp sgt i64 %102, 0
  br i1 %109, label %110, label %179

110:                                              ; preds = %108, %106
  %111 = sub nsw i64 0, %102
  %112 = load ptr, ptr %18, align 8, !tbaa !19
  %113 = load ptr, ptr %23, align 8, !tbaa !19
  %114 = ptrtoint ptr %113 to i64
  %115 = ptrtoint ptr %112 to i64
  %116 = sub i64 %114, %115
  %117 = ashr i64 %116, 5
  %118 = icmp sgt i64 %117, 0
  br i1 %118, label %119, label %146

119:                                              ; preds = %110
  %120 = and i64 %116, -32
  %121 = getelementptr i8, ptr %112, i64 %120
  br label %122

122:                                              ; preds = %139, %119
  %123 = phi i64 [ %117, %119 ], [ %141, %139 ]
  %124 = phi ptr [ %112, %119 ], [ %140, %139 ]
  %125 = load i64, ptr %124, align 8, !tbaa !20
  %126 = icmp eq i64 %125, %111
  br i1 %126, label %172, label %127

127:                                              ; preds = %122
  %128 = getelementptr inbounds i8, ptr %124, i64 8
  %129 = load i64, ptr %128, align 8, !tbaa !20
  %130 = icmp eq i64 %129, %111
  br i1 %130, label %166, label %131

131:                                              ; preds = %127
  %132 = getelementptr inbounds i8, ptr %124, i64 16
  %133 = load i64, ptr %132, align 8, !tbaa !20
  %134 = icmp eq i64 %133, %111
  br i1 %134, label %168, label %135

135:                                              ; preds = %131
  %136 = getelementptr inbounds i8, ptr %124, i64 24
  %137 = load i64, ptr %136, align 8, !tbaa !20
  %138 = icmp eq i64 %137, %111
  br i1 %138, label %170, label %139

139:                                              ; preds = %135
  %140 = getelementptr inbounds i8, ptr %124, i64 32
  %141 = add nsw i64 %123, -1
  %142 = icmp sgt i64 %123, 1
  br i1 %142, label %122, label %143, !llvm.loop !123

143:                                              ; preds = %139
  %144 = ptrtoint ptr %121 to i64
  %145 = sub i64 %114, %144
  br label %146

146:                                              ; preds = %143, %110
  %147 = phi i64 [ %145, %143 ], [ %116, %110 ]
  %148 = phi ptr [ %121, %143 ], [ %112, %110 ]
  %149 = ashr exact i64 %147, 3
  switch i64 %149, label %179 [
    i64 3, label %150
    i64 2, label %155
    i64 1, label %161
  ]

150:                                              ; preds = %146
  %151 = load i64, ptr %148, align 8, !tbaa !20
  %152 = icmp eq i64 %151, %111
  br i1 %152, label %172, label %153

153:                                              ; preds = %150
  %154 = getelementptr inbounds i8, ptr %148, i64 8
  br label %155

155:                                              ; preds = %153, %146
  %156 = phi ptr [ %154, %153 ], [ %148, %146 ]
  %157 = load i64, ptr %156, align 8, !tbaa !20
  %158 = icmp eq i64 %157, %111
  br i1 %158, label %172, label %159

159:                                              ; preds = %155
  %160 = getelementptr inbounds i8, ptr %156, i64 8
  br label %161

161:                                              ; preds = %159, %146
  %162 = phi ptr [ %160, %159 ], [ %148, %146 ]
  %163 = load i64, ptr %162, align 8, !tbaa !20
  %164 = icmp eq i64 %163, %111
  %165 = select i1 %164, ptr %162, ptr %113
  br label %172

166:                                              ; preds = %127
  %167 = getelementptr inbounds i8, ptr %124, i64 8
  br label %172

168:                                              ; preds = %131
  %169 = getelementptr inbounds i8, ptr %124, i64 16
  br label %172

170:                                              ; preds = %135
  %171 = getelementptr inbounds i8, ptr %124, i64 24
  br label %172

172:                                              ; preds = %122, %166, %168, %170, %150, %155, %161
  %173 = phi ptr [ %148, %150 ], [ %156, %155 ], [ %165, %161 ], [ %167, %166 ], [ %169, %168 ], [ %171, %170 ], [ %124, %122 ]
  %174 = icmp eq ptr %173, %113
  br i1 %174, label %179, label %175

175:                                              ; preds = %172
  %176 = add nsw i64 %100, -1
  %177 = icmp ult i64 %176, %103
  %178 = select i1 %177, i64 %100, i64 %103
  br label %179

179:                                              ; preds = %175, %146, %172, %108, %106, %99
  %180 = phi i64 [ %100, %172 ], [ %100, %106 ], [ %100, %108 ], [ %100, %99 ], [ %100, %146 ], [ %178, %175 ]
  %181 = getelementptr inbounds i8, ptr %101, i64 8
  %182 = icmp eq ptr %181, %95
  br i1 %182, label %97, label %99

183:                                              ; preds = %97
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5) #26
  %184 = load ptr, ptr %7, align 8, !tbaa !25
  %185 = load ptr, ptr %1, align 8, !tbaa !22
  %186 = ptrtoint ptr %184 to i64
  %187 = ptrtoint ptr %185 to i64
  %188 = sub i64 %186, %187
  %189 = sdiv exact i64 %188, 24
  %190 = icmp eq ptr %184, %185
  br i1 %190, label %196, label %191

191:                                              ; preds = %183
  %192 = icmp ugt i64 %189, 384307168202282325
  br i1 %192, label %193, label %194, !prof !26

193:                                              ; preds = %191
  tail call void @_ZSt28__throw_bad_array_new_lengthv() #29
  unreachable

194:                                              ; preds = %191
  %195 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %188) #28
  br label %196

196:                                              ; preds = %194, %183
  %197 = phi ptr [ null, %183 ], [ %195, %194 ]
  store ptr %197, ptr %5, align 8, !tbaa !22
  %198 = getelementptr inbounds %"class.std::vector.13", ptr %197, i64 %189
  %199 = getelementptr inbounds i8, ptr %5, i64 16
  store ptr %198, ptr %199, align 8, !tbaa !24
  %200 = invoke noundef ptr @_ZSt16__do_uninit_copyIN9__gnu_cxx17__normal_iteratorIPKSt6vectorIlSaIlEES2_IS4_SaIS4_EEEEPS4_ET0_T_SC_SB_(ptr %185, ptr %184, ptr noundef %197)
          to label %207 unwind label %201

201:                                              ; preds = %196
  %202 = landingpad { ptr, i32 }
          cleanup
  %203 = icmp eq ptr %197, null
  br i1 %203, label %205, label %204

204:                                              ; preds = %201
  tail call void @_ZdlPvm(ptr noundef nonnull %197, i64 noundef %188) #30
  br label %205

205:                                              ; preds = %201, %204, %275
  %206 = phi { ptr, i32 } [ %258, %275 ], [ %202, %204 ], [ %202, %201 ]
  resume { ptr, i32 } %206

207:                                              ; preds = %196
  %208 = getelementptr inbounds i8, ptr %5, i64 8
  store ptr %200, ptr %208, align 8, !tbaa !25
  %209 = icmp eq ptr %197, %200
  br i1 %209, label %212, label %210

210:                                              ; preds = %207
  %211 = sub nsw i64 0, %180
  br label %213

212:                                              ; preds = %219, %207
  invoke fastcc void @_ZL5cleanRKSt6vectorIS_IlSaIlEESaIS1_EER6Budget(ptr dead_on_unwind writable sret(%"class.std::vector") align 8 %0, ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(40) %3)
          to label %238 unwind label %255

213:                                              ; preds = %210, %219
  %214 = phi ptr [ %197, %210 ], [ %220, %219 ]
  %215 = load ptr, ptr %214, align 8, !tbaa !19
  %216 = getelementptr inbounds i8, ptr %214, i64 8
  %217 = load ptr, ptr %216, align 8, !tbaa !19
  %218 = icmp eq ptr %215, %217
  br i1 %218, label %219, label %222

219:                                              ; preds = %235, %213
  %220 = getelementptr inbounds i8, ptr %214, i64 24
  %221 = icmp eq ptr %220, %200
  br i1 %221, label %212, label %213

222:                                              ; preds = %213, %235
  %223 = phi ptr [ %236, %235 ], [ %215, %213 ]
  invoke void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %3)
          to label %224 unwind label %233

224:                                              ; preds = %222
  %225 = load i64, ptr %223, align 8, !tbaa !20
  %226 = tail call noundef i64 @llvm.abs.i64(i64 %225, i1 true)
  %227 = icmp eq i64 %226, %26
  br i1 %227, label %228, label %235

228:                                              ; preds = %224
  %229 = icmp sgt i64 %225, 0
  %230 = select i1 %229, i64 %180, i64 %211
  %231 = sub nsw i64 0, %230
  %232 = select i1 %2, i64 %230, i64 %231
  store i64 %232, ptr %223, align 8, !tbaa !20
  br label %235

233:                                              ; preds = %222
  %234 = landingpad { ptr, i32 }
          cleanup
  br label %257

235:                                              ; preds = %228, %224
  %236 = getelementptr inbounds i8, ptr %223, i64 8
  %237 = icmp eq ptr %236, %217
  br i1 %237, label %219, label %222

238:                                              ; preds = %212
  br i1 %209, label %252, label %239

239:                                              ; preds = %238, %249
  %240 = phi ptr [ %250, %249 ], [ %197, %238 ]
  %241 = load ptr, ptr %240, align 8, !tbaa !27
  %242 = icmp eq ptr %241, null
  br i1 %242, label %249, label %243

243:                                              ; preds = %239
  %244 = getelementptr inbounds i8, ptr %240, i64 16
  %245 = load ptr, ptr %244, align 8, !tbaa !29
  %246 = ptrtoint ptr %245 to i64
  %247 = ptrtoint ptr %241 to i64
  %248 = sub i64 %246, %247
  tail call void @_ZdlPvm(ptr noundef nonnull %241, i64 noundef %248) #30
  br label %249

249:                                              ; preds = %243, %239
  %250 = getelementptr inbounds i8, ptr %240, i64 24
  %251 = icmp eq ptr %250, %200
  br i1 %251, label %252, label %239, !llvm.loop !30

252:                                              ; preds = %249, %238
  %253 = icmp eq ptr %197, null
  br i1 %253, label %285, label %254

254:                                              ; preds = %252
  tail call void @_ZdlPvm(ptr noundef nonnull %197, i64 noundef %188) #30
  br label %285

255:                                              ; preds = %212
  %256 = landingpad { ptr, i32 }
          cleanup
  br label %257

257:                                              ; preds = %255, %233
  %258 = phi { ptr, i32 } [ %234, %233 ], [ %256, %255 ]
  br i1 %209, label %272, label %259

259:                                              ; preds = %257, %269
  %260 = phi ptr [ %270, %269 ], [ %197, %257 ]
  %261 = load ptr, ptr %260, align 8, !tbaa !27
  %262 = icmp eq ptr %261, null
  br i1 %262, label %269, label %263

263:                                              ; preds = %259
  %264 = getelementptr inbounds i8, ptr %260, i64 16
  %265 = load ptr, ptr %264, align 8, !tbaa !29
  %266 = ptrtoint ptr %265 to i64
  %267 = ptrtoint ptr %261 to i64
  %268 = sub i64 %266, %267
  tail call void @_ZdlPvm(ptr noundef nonnull %261, i64 noundef %268) #30
  br label %269

269:                                              ; preds = %263, %259
  %270 = getelementptr inbounds i8, ptr %260, i64 24
  %271 = icmp eq ptr %270, %200
  br i1 %271, label %272, label %259, !llvm.loop !30

272:                                              ; preds = %269, %257
  %273 = icmp eq ptr %197, null
  br i1 %273, label %275, label %274

274:                                              ; preds = %272
  tail call void @_ZdlPvm(ptr noundef nonnull %197, i64 noundef %188) #30
  br label %275

275:                                              ; preds = %272, %274
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #26
  br label %205

276:                                              ; preds = %93, %64, %90, %24, %97
  %277 = getelementptr inbounds i8, ptr %25, i64 8
  %278 = icmp eq ptr %277, %20
  br i1 %278, label %279, label %24

279:                                              ; preds = %276, %17
  %280 = getelementptr inbounds i8, ptr %18, i64 24
  %281 = icmp eq ptr %280, %13
  br i1 %281, label %282, label %17

282:                                              ; preds = %279, %10
  %283 = getelementptr inbounds i8, ptr %11, i64 24
  %284 = icmp eq ptr %283, %8
  br i1 %284, label %286, label %10

285:                                              ; preds = %254, %252
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5) #26
  br label %287

286:                                              ; preds = %282, %4
  tail call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EEC2ERKS3_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %1)
  br label %287

287:                                              ; preds = %285, %286
  ret void
}

; Function Attrs: mustprogress uwtable
define internal fastcc void @_ZL5cleanRKSt6vectorIS_IlSaIlEESaIS1_EER6Budget(ptr dead_on_unwind noalias writable sret(%"class.std::vector") align 8 %0, ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(40) %2) unnamed_addr #0 personality ptr @__gxx_personality_v0 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %0, i8 0, i64 24, i1 false)
  %4 = load ptr, ptr %1, align 8, !tbaa !19
  %5 = getelementptr inbounds i8, ptr %1, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !19
  %7 = icmp eq ptr %4, %6
  br i1 %7, label %11, label %8

8:                                                ; preds = %3
  %9 = getelementptr inbounds i8, ptr %0, i64 8
  %10 = getelementptr inbounds i8, ptr %0, i64 16
  br label %12

11:                                               ; preds = %134, %3
  ret void

12:                                               ; preds = %8, %134
  %13 = phi ptr [ %4, %8 ], [ %135, %134 ]
  %14 = load ptr, ptr %13, align 8, !tbaa !19
  %15 = getelementptr inbounds i8, ptr %13, i64 8
  %16 = load ptr, ptr %15, align 8, !tbaa !19
  %17 = icmp eq ptr %14, %16
  br i1 %17, label %91, label %18

18:                                               ; preds = %12, %88
  %19 = phi ptr [ %89, %88 ], [ %14, %12 ]
  %20 = load i64, ptr %19, align 8, !tbaa !20
  invoke void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %2)
          to label %21 unwind label %86

21:                                               ; preds = %18
  %22 = sub nsw i64 0, %20
  %23 = load ptr, ptr %13, align 8, !tbaa !19
  %24 = load ptr, ptr %15, align 8, !tbaa !19
  %25 = ptrtoint ptr %24 to i64
  %26 = ptrtoint ptr %23 to i64
  %27 = sub i64 %25, %26
  %28 = ashr i64 %27, 5
  %29 = icmp sgt i64 %28, 0
  br i1 %29, label %30, label %57

30:                                               ; preds = %21
  %31 = and i64 %27, -32
  %32 = getelementptr i8, ptr %23, i64 %31
  br label %33

33:                                               ; preds = %50, %30
  %34 = phi i64 [ %28, %30 ], [ %52, %50 ]
  %35 = phi ptr [ %23, %30 ], [ %51, %50 ]
  %36 = load i64, ptr %35, align 8, !tbaa !20
  %37 = icmp eq i64 %36, %22
  br i1 %37, label %83, label %38

38:                                               ; preds = %33
  %39 = getelementptr inbounds i8, ptr %35, i64 8
  %40 = load i64, ptr %39, align 8, !tbaa !20
  %41 = icmp eq i64 %40, %22
  br i1 %41, label %81, label %42

42:                                               ; preds = %38
  %43 = getelementptr inbounds i8, ptr %35, i64 16
  %44 = load i64, ptr %43, align 8, !tbaa !20
  %45 = icmp eq i64 %44, %22
  br i1 %45, label %79, label %46

46:                                               ; preds = %42
  %47 = getelementptr inbounds i8, ptr %35, i64 24
  %48 = load i64, ptr %47, align 8, !tbaa !20
  %49 = icmp eq i64 %48, %22
  br i1 %49, label %77, label %50

50:                                               ; preds = %46
  %51 = getelementptr inbounds i8, ptr %35, i64 32
  %52 = add nsw i64 %34, -1
  %53 = icmp sgt i64 %34, 1
  br i1 %53, label %33, label %54, !llvm.loop !123

54:                                               ; preds = %50
  %55 = ptrtoint ptr %32 to i64
  %56 = sub i64 %25, %55
  br label %57

57:                                               ; preds = %54, %21
  %58 = phi i64 [ %56, %54 ], [ %27, %21 ]
  %59 = phi ptr [ %32, %54 ], [ %23, %21 ]
  %60 = ashr exact i64 %58, 3
  switch i64 %60, label %88 [
    i64 3, label %61
    i64 2, label %66
    i64 1, label %72
  ]

61:                                               ; preds = %57
  %62 = load i64, ptr %59, align 8, !tbaa !20
  %63 = icmp eq i64 %62, %22
  br i1 %63, label %83, label %64

64:                                               ; preds = %61
  %65 = getelementptr inbounds i8, ptr %59, i64 8
  br label %66

66:                                               ; preds = %64, %57
  %67 = phi ptr [ %65, %64 ], [ %59, %57 ]
  %68 = load i64, ptr %67, align 8, !tbaa !20
  %69 = icmp eq i64 %68, %22
  br i1 %69, label %83, label %70

70:                                               ; preds = %66
  %71 = getelementptr inbounds i8, ptr %67, i64 8
  br label %72

72:                                               ; preds = %70, %57
  %73 = phi ptr [ %71, %70 ], [ %59, %57 ]
  %74 = load i64, ptr %73, align 8, !tbaa !20
  %75 = icmp eq i64 %74, %22
  %76 = select i1 %75, ptr %73, ptr %24
  br label %83

77:                                               ; preds = %46
  %78 = getelementptr inbounds i8, ptr %35, i64 24
  br label %83

79:                                               ; preds = %42
  %80 = getelementptr inbounds i8, ptr %35, i64 16
  br label %83

81:                                               ; preds = %38
  %82 = getelementptr inbounds i8, ptr %35, i64 8
  br label %83

83:                                               ; preds = %33, %77, %79, %81, %72, %66, %61
  %84 = phi ptr [ %59, %61 ], [ %67, %66 ], [ %76, %72 ], [ %78, %77 ], [ %80, %79 ], [ %82, %81 ], [ %35, %33 ]
  %85 = icmp eq ptr %84, %24
  br i1 %85, label %88, label %134

86:                                               ; preds = %18
  %87 = landingpad { ptr, i32 }
          cleanup
  br label %137

88:                                               ; preds = %57, %83
  %89 = getelementptr inbounds i8, ptr %19, i64 8
  %90 = icmp eq ptr %89, %16
  br i1 %90, label %91, label %18

91:                                               ; preds = %88, %12
  %92 = phi ptr [ %14, %12 ], [ %23, %88 ]
  %93 = phi ptr [ %14, %12 ], [ %24, %88 ]
  %94 = load ptr, ptr %9, align 8, !tbaa !25
  %95 = load ptr, ptr %10, align 8, !tbaa !24
  %96 = icmp eq ptr %94, %95
  br i1 %96, label %129, label %97

97:                                               ; preds = %91
  %98 = ptrtoint ptr %93 to i64
  %99 = ptrtoint ptr %92 to i64
  %100 = sub i64 %98, %99
  %101 = ashr exact i64 %100, 3
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %94, i8 0, i64 24, i1 false)
  %102 = icmp eq ptr %93, %92
  br i1 %102, label %109, label %103

103:                                              ; preds = %97
  %104 = icmp ugt i64 %101, 1152921504606846975
  br i1 %104, label %105, label %107, !prof !26

105:                                              ; preds = %103
  invoke void @_ZSt28__throw_bad_array_new_lengthv() #29
          to label %106 unwind label %132

106:                                              ; preds = %105
  unreachable

107:                                              ; preds = %103
  %108 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %100) #28
          to label %109 unwind label %130

109:                                              ; preds = %107, %97
  %110 = phi ptr [ null, %97 ], [ %108, %107 ]
  store ptr %110, ptr %94, align 8, !tbaa !27
  %111 = getelementptr inbounds i8, ptr %94, i64 8
  store ptr %110, ptr %111, align 8, !tbaa !33
  %112 = getelementptr inbounds i64, ptr %110, i64 %101
  %113 = getelementptr inbounds i8, ptr %94, i64 16
  store ptr %112, ptr %113, align 8, !tbaa !29
  %114 = load ptr, ptr %13, align 8, !tbaa !19
  %115 = load ptr, ptr %15, align 8, !tbaa !19
  %116 = ptrtoint ptr %115 to i64
  %117 = ptrtoint ptr %114 to i64
  %118 = sub i64 %116, %117
  %119 = icmp sgt i64 %118, 8
  br i1 %119, label %120, label %121, !prof !34

120:                                              ; preds = %109
  tail call void @llvm.memmove.p0.p0.i64(ptr align 8 %110, ptr align 8 %114, i64 %118, i1 false)
  br label %125

121:                                              ; preds = %109
  %122 = icmp eq i64 %118, 8
  br i1 %122, label %123, label %125

123:                                              ; preds = %121
  %124 = load i64, ptr %114, align 8, !tbaa !20
  store i64 %124, ptr %110, align 8, !tbaa !20
  br label %125

125:                                              ; preds = %123, %121, %120
  %126 = getelementptr inbounds i8, ptr %110, i64 %118
  store ptr %126, ptr %111, align 8, !tbaa !33
  %127 = load ptr, ptr %9, align 8, !tbaa !25
  %128 = getelementptr inbounds i8, ptr %127, i64 24
  store ptr %128, ptr %9, align 8, !tbaa !25
  br label %134

129:                                              ; preds = %91
  invoke void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJRKS1_EEEvDpOT_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(24) %13)
          to label %134 unwind label %130

130:                                              ; preds = %107, %129
  %131 = landingpad { ptr, i32 }
          cleanup
  br label %137

132:                                              ; preds = %105
  %133 = landingpad { ptr, i32 }
          cleanup
  br label %137

134:                                              ; preds = %83, %125, %129
  %135 = getelementptr inbounds i8, ptr %13, i64 24
  %136 = icmp eq ptr %135, %6
  br i1 %136, label %11, label %12

137:                                              ; preds = %130, %132, %86
  %138 = phi { ptr, i32 } [ %87, %86 ], [ %131, %130 ], [ %133, %132 ]
  tail call void @_ZNSt6vectorIS_IlSaIlEESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) #26
  resume { ptr, i32 } %138
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %0) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = getelementptr inbounds i8, ptr %0, i64 32
  %3 = load i64, ptr %2, align 8, !tbaa !5
  %4 = add i64 %3, 1
  store i64 %4, ptr %2, align 8, !tbaa !5
  %5 = and i64 %4, 1023
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %26

7:                                                ; preds = %1
  %8 = getelementptr inbounds i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8, !tbaa !40
  %10 = icmp eq i64 %9, 0
  br i1 %10, label %26, label %11

11:                                               ; preds = %7
  %12 = tail call i64 @_ZNSt6chrono3_V212steady_clock3nowEv() #26
  %13 = getelementptr inbounds i8, ptr %0, i64 24
  %14 = load i64, ptr %13, align 8, !tbaa !20
  %15 = sub nsw i64 %12, %14
  %16 = sitofp i64 %15 to double
  %17 = fdiv double %16, 1.000000e+06
  %18 = load i64, ptr %8, align 8, !tbaa !40
  %19 = uitofp i64 %18 to double
  %20 = fcmp ult double %17, %19
  br i1 %20, label %26, label %21

21:                                               ; preds = %11
  %22 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZN5LimitCI2St13runtime_errorEPKc(ptr noundef nonnull align 8 dereferenceable(16) %22, ptr noundef nonnull @.str.37)
          to label %23 unwind label %24

23:                                               ; preds = %21
  tail call void @__cxa_throw(ptr nonnull %22, ptr nonnull @_ZTI5Limit, ptr nonnull @_ZNSt13runtime_errorD2Ev) #29
  unreachable

24:                                               ; preds = %21
  %25 = landingpad { ptr, i32 }
          cleanup
  tail call void @__cxa_free_exception(ptr %22) #26
  resume { ptr, i32 } %25

26:                                               ; preds = %7, %1, %11
  ret void
}

; Function Attrs: inlinehint mustprogress uwtable
define linkonce_odr dso_local void @_ZN5LimitCI2St13runtime_errorEPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #2 comdat align 2 {
  tail call void @_ZNSt13runtime_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1)
  store ptr getelementptr inbounds inrange(-16, 24) (i8, ptr @_ZTV5Limit, i64 16), ptr %0, align 8, !tbaa !47
  ret void
}

; Function Attrs: nounwind
declare void @_ZNSt13runtime_errorD2Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #4

declare void @_ZNSt13runtime_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #3

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN5LimitD0Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  tail call void @_ZNSt13runtime_errorD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) #26
  tail call void @_ZdlPvm(ptr noundef nonnull %0, i64 noundef 16) #30
  ret void
}

; Function Attrs: nounwind
declare noundef ptr @_ZNKSt13runtime_error4whatEv(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(read)
declare noundef ptr @_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(ptr noundef) local_unnamed_addr #18

; Function Attrs: nounwind
declare void @_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_(i1 noundef zeroext, ptr noundef, ptr noundef, ptr noundef nonnull align 8 dereferenceable(32)) local_unnamed_addr #4

; Function Attrs: mustprogress nofree nounwind willreturn memory(read)
declare noundef ptr @_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base(ptr noundef) local_unnamed_addr #18

; Function Attrs: mustprogress nounwind uwtable
define internal fastcc void @_ZNSt8_Rb_treeImSt4pairIKmZL8triangleRKSt6vectorIS2_IlSaIlEESaIS4_EER6BudgetE3OccESt10_Select1stISC_ESt4lessImESaISC_EE8_M_eraseEPSt13_Rb_tree_nodeISC_E(ptr noundef %0) unnamed_addr #11 align 2 personality ptr @__gxx_personality_v0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %10, label %3

3:                                                ; preds = %1, %3
  %4 = phi ptr [ %8, %3 ], [ %0, %1 ]
  %5 = getelementptr inbounds i8, ptr %4, i64 24
  %6 = load ptr, ptr %5, align 8, !tbaa !85
  tail call fastcc void @_ZNSt8_Rb_treeImSt4pairIKmZL8triangleRKSt6vectorIS2_IlSaIlEESaIS4_EER6BudgetE3OccESt10_Select1stISC_ESt4lessImESaISC_EE8_M_eraseEPSt13_Rb_tree_nodeISC_E(ptr noundef %6)
  %7 = getelementptr inbounds i8, ptr %4, i64 16
  %8 = load ptr, ptr %7, align 8, !tbaa !124
  tail call void @_ZdlPvm(ptr noundef nonnull %4, i64 noundef 72) #30
  %9 = icmp eq ptr %8, null
  br i1 %9, label %10, label %3, !llvm.loop !125

10:                                               ; preds = %3, %1
  ret void
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i64 @_ZN5Arena5buildERKSt6vectorIS0_IlSaIlEESaIS2_EE(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef nonnull align 8 dereferenceable(24) %1) local_unnamed_addr #0 comdat align 2 {
  %3 = alloca %struct.Key, align 8
  %4 = alloca %struct.Key, align 8
  %5 = alloca %struct.Key, align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5)
  store i32 0, ptr %5, align 8, !tbaa !126
  %6 = getelementptr inbounds i8, ptr %5, i64 8
  store i64 1, ptr %6, align 8, !tbaa !128
  %7 = getelementptr inbounds i8, ptr %5, i64 16
  store i64 0, ptr %7, align 8, !tbaa !129
  %8 = tail call noundef i64 @_ZN5Arena6internE3Key(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef nonnull byval(%struct.Key) align 8 %5)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5)
  %9 = getelementptr inbounds i8, ptr %1, i64 8
  %10 = load ptr, ptr %9, align 8, !tbaa !19, !noalias !130
  %11 = load ptr, ptr %1, align 8, !tbaa !19, !noalias !133
  %12 = icmp eq ptr %10, %11
  br i1 %12, label %17, label %13

13:                                               ; preds = %2
  %14 = getelementptr inbounds i8, ptr %4, i64 8
  %15 = getelementptr inbounds i8, ptr %3, i64 8
  %16 = getelementptr inbounds i8, ptr %3, i64 16
  br label %19

17:                                               ; preds = %28, %2
  %18 = phi i64 [ %8, %2 ], [ %30, %28 ]
  ret i64 %18

19:                                               ; preds = %13, %28
  %20 = phi i64 [ %8, %13 ], [ %30, %28 ]
  %21 = phi ptr [ %10, %13 ], [ %23, %28 ]
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %4)
  store i32 0, ptr %4, align 8, !tbaa !126
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %14, i8 0, i64 16, i1 false)
  %22 = tail call noundef i64 @_ZN5Arena6internE3Key(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef nonnull byval(%struct.Key) align 8 %4)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %4)
  %23 = getelementptr inbounds i8, ptr %21, i64 -24
  %24 = getelementptr inbounds i8, ptr %21, i64 -16
  %25 = load ptr, ptr %24, align 8, !tbaa !19, !noalias !136
  %26 = load ptr, ptr %23, align 8, !tbaa !19, !noalias !139
  %27 = icmp eq ptr %25, %26
  br i1 %27, label %28, label %33

28:                                               ; preds = %33, %19
  %29 = phi i64 [ %22, %19 ], [ %42, %33 ]
  %30 = tail call noundef i64 @_ZN5Arena5smartEjmm(ptr noundef nonnull align 8 dereferenceable(88) %0, i32 noundef 2, i64 noundef %29, i64 noundef %20)
  %31 = load ptr, ptr %1, align 8, !tbaa !19, !noalias !133
  %32 = icmp eq ptr %23, %31
  br i1 %32, label %17, label %19, !llvm.loop !142

33:                                               ; preds = %19, %33
  %34 = phi i64 [ %42, %33 ], [ %22, %19 ]
  %35 = phi ptr [ %36, %33 ], [ %25, %19 ]
  %36 = getelementptr inbounds i8, ptr %35, i64 -8
  %37 = load i64, ptr %36, align 8, !tbaa !20
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3)
  store i32 1, ptr %3, align 8, !tbaa !126
  %38 = tail call noundef i64 @llvm.abs.i64(i64 %37, i1 true)
  store i64 %38, ptr %15, align 8, !tbaa !128
  %39 = icmp sgt i64 %37, 0
  %40 = zext i1 %39 to i64
  store i64 %40, ptr %16, align 8, !tbaa !129
  %41 = tail call noundef i64 @_ZN5Arena6internE3Key(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef nonnull byval(%struct.Key) align 8 %3)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3)
  %42 = tail call noundef i64 @_ZN5Arena5smartEjmm(ptr noundef nonnull align 8 dereferenceable(88) %0, i32 noundef 3, i64 noundef %41, i64 noundef %34)
  %43 = load ptr, ptr %23, align 8, !tbaa !19, !noalias !139
  %44 = icmp eq ptr %36, %43
  br i1 %44, label %28, label %33, !llvm.loop !143
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local void @_ZNK5Arena14checkInvariantEv(ptr noundef nonnull align 8 dereferenceable(88) %0) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = getelementptr inbounds i8, ptr %0, i64 64
  %3 = load i64, ptr %2, align 8, !tbaa !78
  %4 = getelementptr inbounds i8, ptr %0, i64 8
  %5 = load ptr, ptr %4, align 8, !tbaa !144
  %6 = load ptr, ptr %0, align 8, !tbaa !100
  %7 = ptrtoint ptr %5 to i64
  %8 = ptrtoint ptr %6 to i64
  %9 = sub i64 %7, %8
  %10 = sdiv exact i64 %9, 24
  %11 = icmp eq i64 %3, %10
  br i1 %11, label %12, label %23

12:                                               ; preds = %1
  %13 = icmp eq ptr %5, %6
  br i1 %13, label %34, label %14

14:                                               ; preds = %12
  %15 = getelementptr inbounds i8, ptr %0, i64 80
  %16 = load i64, ptr %15, align 8
  %17 = freeze i64 %16
  %18 = getelementptr inbounds i8, ptr %0, i64 40
  %19 = load ptr, ptr %18, align 8
  %20 = getelementptr inbounds i8, ptr %0, i64 32
  %21 = icmp eq ptr %19, null
  %22 = tail call i64 @llvm.umax.i64(i64 %3, i64 1)
  br label %35

23:                                               ; preds = %1
  %24 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %24, ptr noundef nonnull @.str.40)
          to label %25 unwind label %29

25:                                               ; preds = %23
  tail call void @__cxa_throw(ptr nonnull %24, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
  unreachable

26:                                               ; preds = %112, %59, %29
  %27 = phi ptr [ %110, %112 ], [ %57, %59 ], [ %24, %29 ]
  %28 = phi { ptr, i32 } [ %113, %112 ], [ %60, %59 ], [ %30, %29 ]
  tail call void @__cxa_free_exception(ptr %27) #26
  resume { ptr, i32 } %28

29:                                               ; preds = %23
  %30 = landingpad { ptr, i32 }
          cleanup
  br label %26

31:                                               ; preds = %105
  %32 = add nuw i64 %36, 1
  %33 = icmp eq i64 %32, %22
  br i1 %33, label %34, label %35, !llvm.loop !145

34:                                               ; preds = %31, %12
  ret void

35:                                               ; preds = %14, %31
  %36 = phi i64 [ 0, %14 ], [ %32, %31 ]
  %37 = getelementptr inbounds %struct.Key, ptr %6, i64 %36
  %38 = load i32, ptr %37, align 8, !tbaa !37
  %39 = getelementptr inbounds i8, ptr %37, i64 8
  %40 = load i64, ptr %39, align 8, !tbaa !20
  %41 = getelementptr inbounds i8, ptr %37, i64 16
  %42 = load i64, ptr %41, align 8, !tbaa !20
  switch i32 %38, label %56 [
    i32 0, label %43
    i32 1, label %47
    i32 2, label %52
    i32 3, label %52
  ]

43:                                               ; preds = %35
  %44 = icmp ult i64 %40, 2
  %45 = icmp eq i64 %42, 0
  %46 = select i1 %44, i1 %45, i1 false
  br i1 %46, label %61, label %56

47:                                               ; preds = %35
  %48 = add i64 %40, -1
  %49 = icmp ult i64 %48, %17
  %50 = icmp ult i64 %42, 2
  %51 = select i1 %49, i1 %50, i1 false
  br i1 %51, label %61, label %56

52:                                               ; preds = %35, %35
  %53 = icmp ult i64 %40, %36
  %54 = icmp ult i64 %42, %36
  %55 = select i1 %53, i1 %54, i1 false
  br i1 %55, label %61, label %56

56:                                               ; preds = %35, %47, %43, %52
  %57 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %57, ptr noundef nonnull @.str.40)
          to label %58 unwind label %59

58:                                               ; preds = %56
  tail call void @__cxa_throw(ptr nonnull %57, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
  unreachable

59:                                               ; preds = %56
  %60 = landingpad { ptr, i32 }
          cleanup
  br label %26

61:                                               ; preds = %47, %43, %52
  br i1 %21, label %109, label %62

62:                                               ; preds = %61, %81
  %63 = phi ptr [ %85, %81 ], [ %19, %61 ]
  %64 = phi ptr [ %83, %81 ], [ %20, %61 ]
  %65 = getelementptr inbounds i8, ptr %63, i64 32
  %66 = getelementptr inbounds i8, ptr %63, i64 40
  %67 = getelementptr inbounds i8, ptr %63, i64 48
  %68 = load i32, ptr %65, align 4, !tbaa !37
  %69 = icmp ult i32 %68, %38
  br i1 %69, label %80, label %70

70:                                               ; preds = %62
  %71 = icmp ult i32 %38, %68
  br i1 %71, label %81, label %72

72:                                               ; preds = %70
  %73 = load i64, ptr %66, align 8, !tbaa !20
  %74 = icmp ult i64 %73, %40
  br i1 %74, label %80, label %75

75:                                               ; preds = %72
  %76 = icmp ult i64 %40, %73
  br i1 %76, label %81, label %77

77:                                               ; preds = %75
  %78 = load i64, ptr %67, align 8, !tbaa !20
  %79 = icmp ult i64 %78, %42
  br i1 %79, label %80, label %81

80:                                               ; preds = %77, %72, %62
  br label %81

81:                                               ; preds = %80, %77, %75, %70
  %82 = phi i64 [ 24, %80 ], [ 16, %75 ], [ 16, %70 ], [ 16, %77 ]
  %83 = phi ptr [ %64, %80 ], [ %63, %75 ], [ %63, %70 ], [ %63, %77 ]
  %84 = getelementptr inbounds i8, ptr %63, i64 %82
  %85 = load ptr, ptr %84, align 8, !tbaa !19
  %86 = icmp eq ptr %85, null
  br i1 %86, label %87, label %62, !llvm.loop !146

87:                                               ; preds = %81
  %88 = icmp eq ptr %83, %20
  br i1 %88, label %109, label %89

89:                                               ; preds = %87
  %90 = getelementptr inbounds i8, ptr %83, i64 32
  %91 = getelementptr inbounds i8, ptr %83, i64 40
  %92 = getelementptr inbounds i8, ptr %83, i64 48
  %93 = load i32, ptr %90, align 4, !tbaa !37
  %94 = icmp ult i32 %38, %93
  br i1 %94, label %109, label %95

95:                                               ; preds = %89
  %96 = icmp ult i32 %93, %38
  br i1 %96, label %105, label %97

97:                                               ; preds = %95
  %98 = load i64, ptr %91, align 8, !tbaa !20
  %99 = icmp ult i64 %40, %98
  br i1 %99, label %109, label %100

100:                                              ; preds = %97
  %101 = icmp ult i64 %98, %40
  br i1 %101, label %105, label %102

102:                                              ; preds = %100
  %103 = load i64, ptr %92, align 8, !tbaa !20
  %104 = icmp ult i64 %42, %103
  br i1 %104, label %109, label %105

105:                                              ; preds = %100, %95, %102
  %106 = getelementptr inbounds i8, ptr %83, i64 56
  %107 = load i64, ptr %106, align 8, !tbaa !147
  %108 = icmp eq i64 %107, %36
  br i1 %108, label %31, label %109

109:                                              ; preds = %97, %89, %61, %87, %102, %105
  %110 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %110, ptr noundef nonnull @.str.40)
          to label %111 unwind label %112

111:                                              ; preds = %109
  tail call void @__cxa_throw(ptr nonnull %110, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
  unreachable

112:                                              ; preds = %109
  %113 = landingpad { ptr, i32 }
          cleanup
  br label %26
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef zeroext i1 @_ZN5Arena8evaluateEmPKSt6vectorIhSaIhEE(ptr noundef nonnull align 8 dereferenceable(88) %0, i64 noundef %1, ptr noundef %2) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = add i64 %1, 1
  %5 = icmp slt i64 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  call void @_ZN5Arena8evaluateEmPKSt6vectorIhSaIhEE.cold.1() #31
  unreachable

7:                                                ; preds = %3
  %8 = icmp eq i64 %4, 0
  br i1 %8, label %15, label %9

9:                                                ; preds = %7
  %10 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %4) #28
  %11 = getelementptr i8, ptr %10, i64 %4
  store i8 0, ptr %10, align 1, !tbaa !18
  %12 = icmp eq i64 %1, 0
  br i1 %12, label %15, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds i8, ptr %10, i64 1
  tail call void @llvm.memset.p0.i64(ptr nonnull align 1 %14, i8 0, i64 %1, i1 false)
  br label %15

15:                                               ; preds = %13, %9, %7
  %16 = phi ptr [ %11, %9 ], [ %11, %13 ], [ null, %7 ]
  %17 = phi ptr [ %10, %9 ], [ %10, %13 ], [ null, %7 ]
  %18 = getelementptr inbounds i8, ptr %0, i64 72
  %19 = icmp eq ptr %2, null
  %20 = getelementptr inbounds i8, ptr %2, i64 8
  br label %28

21:                                               ; preds = %89
  %22 = getelementptr inbounds i8, ptr %17, i64 %1
  %23 = load i8, ptr %22, align 1, !tbaa !18
  %24 = icmp ne i8 %23, 0
  %25 = ptrtoint ptr %16 to i64
  %26 = ptrtoint ptr %17 to i64
  %27 = sub i64 %25, %26
  tail call void @_ZdlPvm(ptr noundef nonnull %17, i64 noundef %27) #30
  ret i1 %24

28:                                               ; preds = %15, %89
  %29 = phi i64 [ 0, %15 ], [ %92, %89 ]
  %30 = load ptr, ptr %18, align 8, !tbaa !119
  invoke void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %30)
          to label %31 unwind label %39

31:                                               ; preds = %28
  %32 = load ptr, ptr %0, align 8, !tbaa !100
  %33 = getelementptr inbounds %struct.Key, ptr %32, i64 %29
  %34 = load i32, ptr %33, align 8, !tbaa !37
  %35 = getelementptr inbounds i8, ptr %33, i64 8
  %36 = load i64, ptr %35, align 8, !tbaa !20
  %37 = getelementptr inbounds i8, ptr %33, i64 16
  %38 = load i64, ptr %37, align 8, !tbaa !20
  switch i32 %34, label %84 [
    i32 0, label %41
    i32 1, label %43
    i32 2, label %66
    i32 3, label %75
  ]

39:                                               ; preds = %28
  %40 = landingpad { ptr, i32 }
          cleanup
  br label %94

41:                                               ; preds = %31
  %42 = trunc i64 %36 to i8
  br label %89

43:                                               ; preds = %31
  br i1 %19, label %58, label %44

44:                                               ; preds = %43
  %45 = load ptr, ptr %20, align 8, !tbaa !149
  %46 = load ptr, ptr %2, align 8, !tbaa !151
  %47 = ptrtoint ptr %45 to i64
  %48 = ptrtoint ptr %46 to i64
  %49 = sub i64 %47, %48
  %50 = icmp ugt i64 %49, %36
  br i1 %50, label %53, label %51

51:                                               ; preds = %44
  invoke void (ptr, ...) @_ZSt24__throw_out_of_range_fmtPKcz(ptr noundef nonnull @.str.38, i64 noundef %36, i64 noundef %49) #27
          to label %52 unwind label %64

52:                                               ; preds = %51
  unreachable

53:                                               ; preds = %44
  %54 = getelementptr inbounds i8, ptr %46, i64 %36
  %55 = load i8, ptr %54, align 1, !tbaa !18
  %56 = icmp ne i8 %55, 0
  %57 = zext i1 %56 to i32
  br label %58

58:                                               ; preds = %43, %53
  %59 = phi i32 [ %57, %53 ], [ 0, %43 ]
  %60 = icmp ne i64 %38, 0
  %61 = zext i1 %60 to i32
  %62 = icmp eq i32 %59, %61
  %63 = zext i1 %62 to i8
  br label %89

64:                                               ; preds = %51, %86
  %65 = landingpad { ptr, i32 }
          cleanup
  br label %94

66:                                               ; preds = %31
  %67 = getelementptr inbounds i8, ptr %17, i64 %36
  %68 = load i8, ptr %67, align 1, !tbaa !18
  %69 = icmp eq i8 %68, 0
  br i1 %69, label %89, label %70

70:                                               ; preds = %66
  %71 = getelementptr inbounds i8, ptr %17, i64 %38
  %72 = load i8, ptr %71, align 1, !tbaa !18
  %73 = icmp ne i8 %72, 0
  %74 = zext i1 %73 to i8
  br label %89

75:                                               ; preds = %31
  %76 = getelementptr inbounds i8, ptr %17, i64 %36
  %77 = load i8, ptr %76, align 1, !tbaa !18
  %78 = icmp eq i8 %77, 0
  br i1 %78, label %79, label %89

79:                                               ; preds = %75
  %80 = getelementptr inbounds i8, ptr %17, i64 %38
  %81 = load i8, ptr %80, align 1, !tbaa !18
  %82 = icmp ne i8 %81, 0
  %83 = zext i1 %82 to i8
  br label %89

84:                                               ; preds = %31
  %85 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %85, ptr noundef nonnull @.str.41)
          to label %86 unwind label %87

86:                                               ; preds = %84
  invoke void @__cxa_throw(ptr nonnull %85, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
          to label %102 unwind label %64

87:                                               ; preds = %84
  %88 = landingpad { ptr, i32 }
          cleanup
  tail call void @__cxa_free_exception(ptr %85) #26
  br label %94

89:                                               ; preds = %75, %79, %66, %70, %58, %41
  %90 = phi i8 [ %63, %58 ], [ %42, %41 ], [ 0, %66 ], [ %74, %70 ], [ 1, %75 ], [ %83, %79 ]
  %91 = getelementptr inbounds i8, ptr %17, i64 %29
  store i8 %90, ptr %91, align 1, !tbaa !18
  %92 = add i64 %29, 1
  %93 = icmp ugt i64 %92, %1
  br i1 %93, label %21, label %28, !llvm.loop !152

94:                                               ; preds = %64, %87, %39
  %95 = phi { ptr, i32 } [ %40, %39 ], [ %65, %64 ], [ %88, %87 ]
  %96 = icmp eq ptr %17, null
  br i1 %96, label %101, label %97

97:                                               ; preds = %94
  %98 = ptrtoint ptr %16 to i64
  %99 = ptrtoint ptr %17 to i64
  %100 = sub i64 %98, %99
  tail call void @_ZdlPvm(ptr noundef nonnull %17, i64 noundef %100) #30
  br label %101

101:                                              ; preds = %97, %94
  resume { ptr, i32 } %95

102:                                              ; preds = %86
  unreachable
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i64 @_ZN5Arena7rewriteEmmbb(ptr noundef nonnull align 8 dereferenceable(88) %0, i64 noundef %1, i64 noundef %2, i1 noundef zeroext %3, i1 noundef zeroext %4) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %6 = alloca %struct.Key, align 8
  %7 = tail call noalias noundef nonnull dereferenceable(24) ptr @_Znwm(i64 noundef 24) #28
  %8 = getelementptr inbounds i8, ptr %7, i64 24
  store i64 %1, ptr %7, align 8, !tbaa !20
  %9 = getelementptr inbounds i8, ptr %7, i64 8
  store i64 0, ptr %9, align 8, !tbaa !20
  %10 = getelementptr inbounds i8, ptr %7, i64 16
  store i32 0, ptr %10, align 8, !tbaa !37
  %11 = getelementptr inbounds i8, ptr %0, i64 72
  %12 = getelementptr inbounds i8, ptr %0, i64 8
  %13 = getelementptr inbounds i8, ptr %6, i64 8
  %14 = getelementptr inbounds i8, ptr %6, i64 16
  br label %15

15:                                               ; preds = %5, %144
  %16 = phi i64 [ 0, %5 ], [ %148, %144 ]
  %17 = phi ptr [ %7, %5 ], [ %147, %144 ]
  %18 = phi ptr [ %8, %5 ], [ %146, %144 ]
  %19 = phi ptr [ %8, %5 ], [ %145, %144 ]
  %20 = load ptr, ptr %11, align 8, !tbaa !119
  invoke void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %20)
          to label %21 unwind label %52

21:                                               ; preds = %15
  %22 = getelementptr inbounds i8, ptr %18, i64 -24
  %23 = load i64, ptr %22, align 8, !tbaa !153
  %24 = load ptr, ptr %12, align 8, !tbaa !144
  %25 = load ptr, ptr %0, align 8, !tbaa !100
  %26 = ptrtoint ptr %24 to i64
  %27 = ptrtoint ptr %25 to i64
  %28 = sub i64 %26, %27
  %29 = sdiv exact i64 %28, 24
  %30 = icmp ugt i64 %29, %23
  br i1 %30, label %33, label %31

31:                                               ; preds = %21
  invoke void (ptr, ...) @_ZSt24__throw_out_of_range_fmtPKcz(ptr noundef nonnull @.str.38, i64 noundef %23, i64 noundef %29) #27
          to label %32 unwind label %56

32:                                               ; preds = %31
  unreachable

33:                                               ; preds = %21
  %34 = getelementptr inbounds %struct.Key, ptr %25, i64 %23
  %35 = load i32, ptr %34, align 8, !tbaa !37
  %36 = getelementptr inbounds i8, ptr %34, i64 8
  %37 = load i64, ptr %36, align 8, !tbaa !20
  %38 = getelementptr inbounds i8, ptr %34, i64 16
  %39 = load i64, ptr %38, align 8, !tbaa !20
  %40 = icmp ult i32 %35, 2
  br i1 %40, label %41, label %58

41:                                               ; preds = %33
  %42 = icmp eq i32 %35, 1
  %43 = and i1 %42, %4
  %44 = icmp eq i64 %37, %2
  %45 = select i1 %43, i1 %44, i1 false
  br i1 %45, label %46, label %144

46:                                               ; preds = %41
  %47 = icmp eq i64 %39, 0
  %48 = xor i1 %47, %3
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %6)
  store i32 0, ptr %6, align 8, !tbaa !126
  %49 = zext i1 %48 to i64
  store i64 %49, ptr %13, align 8, !tbaa !128
  store i64 0, ptr %14, align 8, !tbaa !129
  %50 = invoke noundef i64 @_ZN5Arena6internE3Key(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef nonnull byval(%struct.Key) align 8 %6)
          to label %51 unwind label %54

51:                                               ; preds = %46
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %6)
  br label %144

52:                                               ; preds = %15
  %53 = landingpad { ptr, i32 }
          cleanup
  br label %154

54:                                               ; preds = %140, %46
  %55 = landingpad { ptr, i32 }
          cleanup
  br label %154

56:                                               ; preds = %31
  %57 = landingpad { ptr, i32 }
          cleanup
  br label %154

58:                                               ; preds = %33
  %59 = getelementptr inbounds i8, ptr %18, i64 -8
  %60 = load i32, ptr %59, align 8, !tbaa !155
  switch i32 %60, label %140 [
    i32 0, label %61
    i32 1, label %100
  ]

61:                                               ; preds = %58
  store i32 1, ptr %59, align 8, !tbaa !155
  %62 = icmp eq ptr %18, %19
  br i1 %62, label %67, label %63

63:                                               ; preds = %61
  store i64 %37, ptr %18, align 8, !tbaa !20
  %64 = getelementptr inbounds i8, ptr %18, i64 8
  store i64 0, ptr %64, align 8, !tbaa !20
  %65 = getelementptr inbounds i8, ptr %18, i64 16
  store i32 0, ptr %65, align 8, !tbaa !37
  %66 = getelementptr inbounds i8, ptr %18, i64 24
  br label %144

67:                                               ; preds = %61
  %68 = ptrtoint ptr %18 to i64
  %69 = ptrtoint ptr %17 to i64
  %70 = sub i64 %68, %69
  %71 = icmp eq i64 %70, 9223372036854775800
  br i1 %71, label %72, label %74

72:                                               ; preds = %67
  invoke void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.22) #27
          to label %73 unwind label %98

73:                                               ; preds = %72
  unreachable

74:                                               ; preds = %67
  %75 = sdiv exact i64 %70, 24
  %76 = tail call i64 @llvm.umax.i64(i64 %75, i64 1)
  %77 = add nsw i64 %76, %75
  %78 = icmp ult i64 %77, %75
  %79 = tail call i64 @llvm.umin.i64(i64 %77, i64 384307168202282325)
  %80 = select i1 %78, i64 384307168202282325, i64 %79
  %81 = icmp ne i64 %80, 0
  tail call void @llvm.assume(i1 %81)
  %82 = mul nuw nsw i64 %80, 24
  %83 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %82) #28
          to label %84 unwind label %96

84:                                               ; preds = %74
  %85 = getelementptr inbounds i8, ptr %83, i64 %70
  store i64 %37, ptr %85, align 8, !tbaa !20
  %86 = getelementptr inbounds i8, ptr %85, i64 8
  store i64 0, ptr %86, align 8, !tbaa !20
  %87 = getelementptr inbounds i8, ptr %85, i64 16
  store i32 0, ptr %87, align 8, !tbaa !37
  %88 = icmp sgt i64 %70, 0
  br i1 %88, label %89, label %90

89:                                               ; preds = %84
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %83, ptr align 8 %17, i64 %70, i1 false)
  br label %90

90:                                               ; preds = %89, %84
  %91 = icmp eq ptr %17, null
  br i1 %91, label %93, label %92

92:                                               ; preds = %90
  tail call void @_ZdlPvm(ptr noundef nonnull %17, i64 noundef %70) #30
  br label %93

93:                                               ; preds = %92, %90
  %94 = getelementptr inbounds i8, ptr %85, i64 24
  %95 = getelementptr inbounds %struct.Frame, ptr %83, i64 %80
  br label %144

96:                                               ; preds = %74
  %97 = landingpad { ptr, i32 }
          cleanup
  br label %154

98:                                               ; preds = %72
  %99 = landingpad { ptr, i32 }
          cleanup
  br label %154

100:                                              ; preds = %58
  %101 = getelementptr inbounds i8, ptr %18, i64 -16
  store i64 %16, ptr %101, align 8, !tbaa !156
  store i32 2, ptr %59, align 8, !tbaa !155
  %102 = icmp eq ptr %18, %19
  br i1 %102, label %107, label %103

103:                                              ; preds = %100
  store i64 %39, ptr %18, align 8, !tbaa !20
  %104 = getelementptr inbounds i8, ptr %18, i64 8
  store i64 0, ptr %104, align 8, !tbaa !20
  %105 = getelementptr inbounds i8, ptr %18, i64 16
  store i32 0, ptr %105, align 8, !tbaa !37
  %106 = getelementptr inbounds i8, ptr %18, i64 24
  br label %144

107:                                              ; preds = %100
  %108 = ptrtoint ptr %18 to i64
  %109 = ptrtoint ptr %17 to i64
  %110 = sub i64 %108, %109
  %111 = icmp eq i64 %110, 9223372036854775800
  br i1 %111, label %112, label %114

112:                                              ; preds = %107
  invoke void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.22) #27
          to label %113 unwind label %138

113:                                              ; preds = %112
  unreachable

114:                                              ; preds = %107
  %115 = sdiv exact i64 %110, 24
  %116 = tail call i64 @llvm.umax.i64(i64 %115, i64 1)
  %117 = add nsw i64 %116, %115
  %118 = icmp ult i64 %117, %115
  %119 = tail call i64 @llvm.umin.i64(i64 %117, i64 384307168202282325)
  %120 = select i1 %118, i64 384307168202282325, i64 %119
  %121 = icmp ne i64 %120, 0
  tail call void @llvm.assume(i1 %121)
  %122 = mul nuw nsw i64 %120, 24
  %123 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %122) #28
          to label %124 unwind label %136

124:                                              ; preds = %114
  %125 = getelementptr inbounds i8, ptr %123, i64 %110
  store i64 %39, ptr %125, align 8, !tbaa !20
  %126 = getelementptr inbounds i8, ptr %125, i64 8
  store i64 0, ptr %126, align 8, !tbaa !20
  %127 = getelementptr inbounds i8, ptr %125, i64 16
  store i32 0, ptr %127, align 8, !tbaa !37
  %128 = icmp sgt i64 %110, 0
  br i1 %128, label %129, label %130

129:                                              ; preds = %124
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %123, ptr align 8 %17, i64 %110, i1 false)
  br label %130

130:                                              ; preds = %129, %124
  %131 = icmp eq ptr %17, null
  br i1 %131, label %133, label %132

132:                                              ; preds = %130
  tail call void @_ZdlPvm(ptr noundef nonnull %17, i64 noundef %110) #30
  br label %133

133:                                              ; preds = %132, %130
  %134 = getelementptr inbounds i8, ptr %125, i64 24
  %135 = getelementptr inbounds %struct.Frame, ptr %123, i64 %120
  br label %144

136:                                              ; preds = %114
  %137 = landingpad { ptr, i32 }
          cleanup
  br label %154

138:                                              ; preds = %112
  %139 = landingpad { ptr, i32 }
          cleanup
  br label %154

140:                                              ; preds = %58
  %141 = getelementptr inbounds i8, ptr %18, i64 -16
  %142 = load i64, ptr %141, align 8, !tbaa !156
  %143 = invoke noundef i64 @_ZN5Arena10compressedEjmm(ptr noundef nonnull align 8 dereferenceable(88) %0, i32 noundef %35, i64 noundef %142, i64 noundef %16)
          to label %144 unwind label %54

144:                                              ; preds = %140, %103, %133, %63, %93, %51, %41
  %145 = phi ptr [ %19, %41 ], [ %19, %51 ], [ %95, %93 ], [ %19, %63 ], [ %135, %133 ], [ %19, %103 ], [ %19, %140 ]
  %146 = phi ptr [ %22, %41 ], [ %22, %51 ], [ %94, %93 ], [ %66, %63 ], [ %134, %133 ], [ %106, %103 ], [ %22, %140 ]
  %147 = phi ptr [ %17, %41 ], [ %17, %51 ], [ %83, %93 ], [ %17, %63 ], [ %123, %133 ], [ %17, %103 ], [ %17, %140 ]
  %148 = phi i64 [ %23, %41 ], [ %50, %51 ], [ %16, %93 ], [ %16, %63 ], [ %16, %133 ], [ %16, %103 ], [ %143, %140 ]
  %149 = icmp eq ptr %147, %146
  br i1 %149, label %150, label %15, !llvm.loop !157

150:                                              ; preds = %144
  %151 = ptrtoint ptr %145 to i64
  %152 = ptrtoint ptr %146 to i64
  %153 = sub i64 %151, %152
  tail call void @_ZdlPvm(ptr noundef nonnull %147, i64 noundef %153) #30
  ret i64 %148

154:                                              ; preds = %136, %138, %96, %98, %54, %56, %52
  %155 = phi ptr [ %19, %52 ], [ %19, %54 ], [ %19, %56 ], [ %18, %96 ], [ %18, %98 ], [ %18, %136 ], [ %18, %138 ]
  %156 = phi { ptr, i32 } [ %53, %52 ], [ %55, %54 ], [ %57, %56 ], [ %97, %96 ], [ %99, %98 ], [ %137, %136 ], [ %139, %138 ]
  %157 = icmp eq ptr %17, null
  br i1 %157, label %162, label %158

158:                                              ; preds = %154
  %159 = ptrtoint ptr %155 to i64
  %160 = ptrtoint ptr %17 to i64
  %161 = sub i64 %159, %160
  tail call void @_ZdlPvm(ptr noundef nonnull %17, i64 noundef %161) #30
  br label %162

162:                                              ; preds = %158, %154
  resume { ptr, i32 } %156
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i64 @_ZN5Arena10compressedEjmm(ptr noundef nonnull align 8 dereferenceable(88) %0, i32 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #0 comdat align 2 {
  %5 = alloca %struct.Key, align 8
  %6 = getelementptr inbounds i8, ptr %0, i64 72
  %7 = load ptr, ptr %6, align 8, !tbaa !119
  tail call void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %7)
  %8 = icmp eq i64 %2, %3
  br i1 %8, label %50, label %9

9:                                                ; preds = %4
  %10 = getelementptr inbounds i8, ptr %0, i64 8
  %11 = load ptr, ptr %10, align 8, !tbaa !144
  %12 = load ptr, ptr %0, align 8, !tbaa !100
  %13 = ptrtoint ptr %11 to i64
  %14 = ptrtoint ptr %12 to i64
  %15 = sub i64 %13, %14
  %16 = sdiv exact i64 %15, 24
  %17 = icmp ugt i64 %16, %2
  br i1 %17, label %19, label %18

18:                                               ; preds = %9
  tail call void (ptr, ...) @_ZSt24__throw_out_of_range_fmtPKcz(ptr noundef nonnull @.str.38, i64 noundef %2, i64 noundef %16) #27
  unreachable

19:                                               ; preds = %9
  %20 = icmp ugt i64 %16, %3
  br i1 %20, label %22, label %21

21:                                               ; preds = %19
  tail call void (ptr, ...) @_ZSt24__throw_out_of_range_fmtPKcz(ptr noundef nonnull @.str.38, i64 noundef %3, i64 noundef %16) #27
  unreachable

22:                                               ; preds = %19
  %23 = getelementptr inbounds %struct.Key, ptr %12, i64 %2
  %24 = getelementptr inbounds i8, ptr %23, i64 16
  %25 = load i64, ptr %24, align 8, !tbaa !20
  %26 = getelementptr inbounds i8, ptr %23, i64 8
  %27 = load i64, ptr %26, align 8, !tbaa !20
  %28 = load i32, ptr %23, align 8, !tbaa !37
  %29 = getelementptr inbounds %struct.Key, ptr %12, i64 %3
  %30 = load i32, ptr %29, align 8, !tbaa !37
  %31 = getelementptr inbounds i8, ptr %29, i64 16
  %32 = load i64, ptr %31, align 8, !tbaa !20
  %33 = icmp ne i32 %28, 1
  %34 = icmp ne i32 %30, 1
  %35 = select i1 %33, i1 true, i1 %34
  %36 = getelementptr inbounds i8, ptr %29, i64 8
  %37 = load i64, ptr %36, align 8
  %38 = icmp ne i64 %27, %37
  %39 = select i1 %35, i1 true, i1 %38
  %40 = icmp eq i64 %25, %32
  %41 = select i1 %39, i1 true, i1 %40
  br i1 %41, label %48, label %42

42:                                               ; preds = %22
  %43 = icmp eq i32 %1, 3
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %5)
  store i32 0, ptr %5, align 8, !tbaa !126
  %44 = getelementptr inbounds i8, ptr %5, i64 8
  %45 = zext i1 %43 to i64
  store i64 %45, ptr %44, align 8, !tbaa !128
  %46 = getelementptr inbounds i8, ptr %5, i64 16
  store i64 0, ptr %46, align 8, !tbaa !129
  %47 = tail call noundef i64 @_ZN5Arena6internE3Key(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef nonnull byval(%struct.Key) align 8 %5)
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %5)
  br label %50

48:                                               ; preds = %22
  %49 = tail call noundef i64 @_ZN5Arena5smartEjmm(ptr noundef nonnull align 8 dereferenceable(88) %0, i32 noundef %1, i64 noundef %2, i64 noundef %3)
  br label %50

50:                                               ; preds = %42, %48, %4
  %51 = phi i64 [ %2, %4 ], [ %47, %42 ], [ %49, %48 ]
  ret i64 %51
}

; Function Attrs: cold noreturn
declare void @_ZSt24__throw_out_of_range_fmtPKcz(ptr noundef, ...) local_unnamed_addr #13

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i64 @_ZN5Arena6internE3Key(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef byval(%struct.Key) align 8 %1) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %3 = alloca i64, align 8
  %4 = getelementptr inbounds i8, ptr %0, i64 72
  %5 = load ptr, ptr %4, align 8, !tbaa !119
  tail call void @_ZN6Budget5checkEv(ptr noundef nonnull align 8 dereferenceable(40) %5)
  %6 = load i32, ptr %1, align 8, !tbaa !37
  %7 = getelementptr inbounds i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8, !tbaa !20
  %9 = getelementptr inbounds i8, ptr %1, i64 16
  %10 = load i64, ptr %9, align 8, !tbaa !20
  %11 = getelementptr inbounds i8, ptr %0, i64 8
  %12 = load ptr, ptr %11, align 8, !tbaa !144
  %13 = load ptr, ptr %0, align 8, !tbaa !100
  %14 = ptrtoint ptr %12 to i64
  %15 = ptrtoint ptr %13 to i64
  %16 = sub i64 %14, %15
  %17 = freeze i64 %16
  %18 = sdiv i64 %17, 24
  switch i32 %6, label %35 [
    i32 0, label %19
    i32 1, label %23
    i32 2, label %31
    i32 3, label %31
  ]

19:                                               ; preds = %2
  %20 = icmp ult i64 %8, 2
  %21 = icmp eq i64 %10, 0
  %22 = select i1 %20, i1 %21, i1 false
  br i1 %22, label %42, label %35

23:                                               ; preds = %2
  %24 = getelementptr inbounds i8, ptr %0, i64 80
  %25 = load i64, ptr %24, align 8
  %26 = freeze i64 %25
  %27 = add i64 %8, -1
  %28 = icmp ult i64 %27, %26
  %29 = icmp ult i64 %10, 2
  %30 = select i1 %28, i1 %29, i1 false
  br i1 %30, label %42, label %35

31:                                               ; preds = %2, %2
  %32 = icmp ult i64 %8, %18
  %33 = icmp ult i64 %10, %18
  %34 = select i1 %32, i1 %33, i1 false
  br i1 %34, label %42, label %35

35:                                               ; preds = %2, %23, %19, %31
  %36 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %36, ptr noundef nonnull @.str.40)
          to label %37 unwind label %40

37:                                               ; preds = %35
  tail call void @__cxa_throw(ptr nonnull %36, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
  unreachable

38:                                               ; preds = %129, %244, %231, %119, %50, %40
  %39 = phi { ptr, i32 } [ %41, %40 ], [ %51, %50 ], [ %120, %119 ], [ %232, %231 ], [ %130, %129 ], [ %243, %244 ]
  resume { ptr, i32 } %39

40:                                               ; preds = %35
  %41 = landingpad { ptr, i32 }
          cleanup
  tail call void @__cxa_free_exception(ptr %36) #26
  br label %38

42:                                               ; preds = %23, %19, %31
  %43 = getelementptr inbounds i8, ptr %0, i64 24
  %44 = getelementptr inbounds i8, ptr %0, i64 64
  %45 = load i64, ptr %44, align 8, !tbaa !78
  %46 = icmp eq i64 %45, %18
  br i1 %46, label %52, label %47

47:                                               ; preds = %42
  %48 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %48, ptr noundef nonnull @.str.40)
          to label %49 unwind label %50

49:                                               ; preds = %47
  tail call void @__cxa_throw(ptr nonnull %48, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
  unreachable

50:                                               ; preds = %47
  %51 = landingpad { ptr, i32 }
          cleanup
  tail call void @__cxa_free_exception(ptr %48) #26
  br label %38

52:                                               ; preds = %42
  %53 = getelementptr inbounds i8, ptr %0, i64 40
  %54 = load ptr, ptr %53, align 8, !tbaa !75
  %55 = getelementptr inbounds i8, ptr %0, i64 32
  %56 = icmp eq ptr %54, null
  br i1 %56, label %121, label %57

57:                                               ; preds = %52, %76
  %58 = phi ptr [ %80, %76 ], [ %54, %52 ]
  %59 = phi ptr [ %78, %76 ], [ %55, %52 ]
  %60 = getelementptr inbounds i8, ptr %58, i64 32
  %61 = getelementptr inbounds i8, ptr %58, i64 40
  %62 = getelementptr inbounds i8, ptr %58, i64 48
  %63 = load i32, ptr %60, align 4, !tbaa !37
  %64 = icmp ult i32 %63, %6
  br i1 %64, label %75, label %65

65:                                               ; preds = %57
  %66 = icmp ult i32 %6, %63
  br i1 %66, label %76, label %67

67:                                               ; preds = %65
  %68 = load i64, ptr %61, align 8, !tbaa !20
  %69 = icmp ult i64 %68, %8
  br i1 %69, label %75, label %70

70:                                               ; preds = %67
  %71 = icmp ult i64 %8, %68
  br i1 %71, label %76, label %72

72:                                               ; preds = %70
  %73 = load i64, ptr %62, align 8, !tbaa !20
  %74 = icmp ult i64 %73, %10
  br i1 %74, label %75, label %76

75:                                               ; preds = %72, %67, %57
  br label %76

76:                                               ; preds = %75, %72, %70, %65
  %77 = phi i64 [ 24, %75 ], [ 16, %70 ], [ 16, %65 ], [ 16, %72 ]
  %78 = phi ptr [ %59, %75 ], [ %58, %70 ], [ %58, %65 ], [ %58, %72 ]
  %79 = getelementptr inbounds i8, ptr %58, i64 %77
  %80 = load ptr, ptr %79, align 8, !tbaa !19
  %81 = icmp eq ptr %80, null
  br i1 %81, label %82, label %57, !llvm.loop !158

82:                                               ; preds = %76
  %83 = icmp eq ptr %78, %55
  br i1 %83, label %121, label %84

84:                                               ; preds = %82
  %85 = getelementptr inbounds i8, ptr %78, i64 32
  %86 = getelementptr inbounds i8, ptr %78, i64 40
  %87 = getelementptr inbounds i8, ptr %78, i64 48
  %88 = load i32, ptr %85, align 4, !tbaa !37
  %89 = icmp ult i32 %6, %88
  br i1 %89, label %121, label %90

90:                                               ; preds = %84
  %91 = icmp ult i32 %88, %6
  br i1 %91, label %100, label %92

92:                                               ; preds = %90
  %93 = load i64, ptr %86, align 8, !tbaa !20
  %94 = icmp ult i64 %8, %93
  br i1 %94, label %121, label %95

95:                                               ; preds = %92
  %96 = icmp ult i64 %93, %8
  br i1 %96, label %100, label %97

97:                                               ; preds = %95
  %98 = load i64, ptr %87, align 8, !tbaa !20
  %99 = icmp ult i64 %10, %98
  br i1 %99, label %121, label %100

100:                                              ; preds = %95, %90, %97
  %101 = getelementptr inbounds i8, ptr %78, i64 56
  %102 = load i64, ptr %101, align 8, !tbaa !147
  %103 = icmp ult i64 %102, %18
  br i1 %103, label %104, label %116

104:                                              ; preds = %100
  %105 = getelementptr inbounds %struct.Key, ptr %13, i64 %102
  %106 = load i32, ptr %105, align 8, !tbaa !126
  %107 = icmp eq i32 %106, %6
  br i1 %107, label %108, label %116

108:                                              ; preds = %104
  %109 = getelementptr inbounds i8, ptr %105, i64 8
  %110 = load i64, ptr %109, align 8, !tbaa !128
  %111 = icmp eq i64 %110, %8
  br i1 %111, label %112, label %116

112:                                              ; preds = %108
  %113 = getelementptr inbounds i8, ptr %105, i64 16
  %114 = load i64, ptr %113, align 8, !tbaa !129
  %115 = icmp eq i64 %114, %10
  br i1 %115, label %245, label %116

116:                                              ; preds = %104, %108, %100, %112
  %117 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %117, ptr noundef nonnull @.str.40)
          to label %118 unwind label %119

118:                                              ; preds = %116
  tail call void @__cxa_throw(ptr nonnull %117, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
  unreachable

119:                                              ; preds = %116
  %120 = landingpad { ptr, i32 }
          cleanup
  tail call void @__cxa_free_exception(ptr %117) #26
  br label %38

121:                                              ; preds = %92, %84, %52, %82, %97
  %122 = load ptr, ptr %4, align 8, !tbaa !119
  %123 = load i64, ptr %122, align 8, !tbaa !39
  %124 = add i64 %123, -1
  %125 = icmp ult i64 %124, %18
  br i1 %125, label %126, label %131

126:                                              ; preds = %121
  %127 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZN5LimitCI2St13runtime_errorEPKc(ptr noundef nonnull align 8 dereferenceable(16) %127, ptr noundef nonnull @.str.39)
          to label %128 unwind label %129

128:                                              ; preds = %126
  tail call void @__cxa_throw(ptr nonnull %127, ptr nonnull @_ZTI5Limit, ptr nonnull @_ZNSt13runtime_errorD2Ev) #29
  unreachable

129:                                              ; preds = %126
  %130 = landingpad { ptr, i32 }
          cleanup
  tail call void @__cxa_free_exception(ptr %127) #26
  br label %38

131:                                              ; preds = %121
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %3) #26
  store i64 %18, ptr %3, align 8, !tbaa !20
  %132 = getelementptr inbounds i8, ptr %0, i64 16
  %133 = load ptr, ptr %132, align 8, !tbaa !101
  %134 = icmp eq ptr %12, %133
  br i1 %134, label %138, label %135

135:                                              ; preds = %131
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %12, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 24, i1 false), !tbaa.struct !159
  %136 = load ptr, ptr %11, align 8, !tbaa !144
  %137 = getelementptr inbounds i8, ptr %136, i64 24
  store ptr %137, ptr %11, align 8, !tbaa !144
  br label %159

138:                                              ; preds = %131
  %139 = icmp eq i64 %17, 9223372036854775800
  br i1 %139, label %140, label %141

140:                                              ; preds = %138
  call void @_ZN5Arena6internE3Key.cold.1() #31
  unreachable

141:                                              ; preds = %138
  %142 = tail call i64 @llvm.umax.i64(i64 %18, i64 1)
  %143 = add nsw i64 %142, %18
  %144 = icmp ult i64 %143, %18
  %145 = tail call i64 @llvm.umin.i64(i64 %143, i64 384307168202282325)
  %146 = select i1 %144, i64 384307168202282325, i64 %145
  %147 = icmp ne i64 %146, 0
  tail call void @llvm.assume(i1 %147)
  %148 = mul nuw nsw i64 %146, 24
  %149 = tail call noalias noundef nonnull ptr @_Znwm(i64 noundef %148) #28
  %150 = getelementptr inbounds i8, ptr %149, i64 %17
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %150, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 24, i1 false), !tbaa.struct !159
  %151 = icmp sgt i64 %17, 0
  br i1 %151, label %152, label %153

152:                                              ; preds = %141
  tail call void @llvm.memcpy.p0.p0.i64(ptr nonnull align 8 %149, ptr align 8 %13, i64 %17, i1 false)
  br label %153

153:                                              ; preds = %152, %141
  %154 = icmp eq ptr %13, null
  br i1 %154, label %156, label %155

155:                                              ; preds = %153
  tail call void @_ZdlPvm(ptr noundef nonnull %13, i64 noundef %17) #30
  br label %156

156:                                              ; preds = %155, %153
  %157 = getelementptr inbounds i8, ptr %150, i64 24
  store ptr %149, ptr %0, align 8, !tbaa !100
  store ptr %157, ptr %11, align 8, !tbaa !144
  %158 = getelementptr inbounds %struct.Key, ptr %149, i64 %146
  store ptr %158, ptr %132, align 8, !tbaa !101
  br label %159

159:                                              ; preds = %135, %156
  %160 = load ptr, ptr %53, align 8, !tbaa !75
  %161 = icmp eq ptr %160, null
  br i1 %161, label %205, label %162

162:                                              ; preds = %159, %181
  %163 = phi ptr [ %185, %181 ], [ %160, %159 ]
  %164 = phi ptr [ %183, %181 ], [ %55, %159 ]
  %165 = getelementptr inbounds i8, ptr %163, i64 32
  %166 = getelementptr inbounds i8, ptr %163, i64 40
  %167 = getelementptr inbounds i8, ptr %163, i64 48
  %168 = load i32, ptr %165, align 4, !tbaa !37
  %169 = icmp ult i32 %168, %6
  br i1 %169, label %180, label %170

170:                                              ; preds = %162
  %171 = icmp ult i32 %6, %168
  br i1 %171, label %181, label %172

172:                                              ; preds = %170
  %173 = load i64, ptr %166, align 8, !tbaa !20
  %174 = icmp ult i64 %173, %8
  br i1 %174, label %180, label %175

175:                                              ; preds = %172
  %176 = icmp ult i64 %8, %173
  br i1 %176, label %181, label %177

177:                                              ; preds = %175
  %178 = load i64, ptr %167, align 8, !tbaa !20
  %179 = icmp ult i64 %178, %10
  br i1 %179, label %180, label %181

180:                                              ; preds = %177, %172, %162
  br label %181

181:                                              ; preds = %180, %177, %175, %170
  %182 = phi i64 [ 24, %180 ], [ 16, %175 ], [ 16, %170 ], [ 16, %177 ]
  %183 = phi ptr [ %164, %180 ], [ %163, %175 ], [ %163, %170 ], [ %163, %177 ]
  %184 = getelementptr inbounds i8, ptr %163, i64 %182
  %185 = load ptr, ptr %184, align 8, !tbaa !19
  %186 = icmp eq ptr %185, null
  br i1 %186, label %187, label %162, !llvm.loop !158

187:                                              ; preds = %181
  %188 = icmp eq ptr %183, %55
  br i1 %188, label %205, label %189

189:                                              ; preds = %187
  %190 = getelementptr inbounds i8, ptr %183, i64 32
  %191 = getelementptr inbounds i8, ptr %183, i64 40
  %192 = getelementptr inbounds i8, ptr %183, i64 48
  %193 = load i32, ptr %190, align 4, !tbaa !37
  %194 = icmp ult i32 %6, %193
  br i1 %194, label %205, label %195

195:                                              ; preds = %189
  %196 = icmp ult i32 %193, %6
  br i1 %196, label %213, label %197

197:                                              ; preds = %195
  %198 = load i64, ptr %191, align 8, !tbaa !20
  %199 = icmp ult i64 %8, %198
  br i1 %199, label %205, label %200

200:                                              ; preds = %197
  %201 = icmp ult i64 %198, %8
  br i1 %201, label %213, label %202

202:                                              ; preds = %200
  %203 = load i64, ptr %192, align 8, !tbaa !20
  %204 = icmp ult i64 %10, %203
  br i1 %204, label %205, label %213

205:                                              ; preds = %202, %197, %189, %187, %159
  %206 = phi ptr [ %183, %202 ], [ %183, %187 ], [ %55, %159 ], [ %183, %189 ], [ %183, %197 ]
  %207 = invoke ptr @_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE22_M_emplace_hint_uniqueIJRS0_RmEEESt17_Rb_tree_iteratorIS3_ESt23_Rb_tree_const_iteratorIS3_EDpOT_(ptr noundef nonnull align 8 dereferenceable(48) %43, ptr %206, ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(8) %3)
          to label %208 unwind label %234

208:                                              ; preds = %205
  %209 = getelementptr inbounds i8, ptr %207, i64 56
  %210 = load i64, ptr %209, align 8, !tbaa !147
  %211 = load i64, ptr %3, align 8, !tbaa !20
  %212 = icmp eq i64 %210, %211
  br i1 %212, label %219, label %213

213:                                              ; preds = %200, %195, %202, %208
  %214 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %214, ptr noundef nonnull @.str.40)
          to label %215 unwind label %217

215:                                              ; preds = %213
  invoke void @__cxa_throw(ptr nonnull %214, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
          to label %216 unwind label %234

216:                                              ; preds = %215
  unreachable

217:                                              ; preds = %213
  %218 = landingpad { ptr, i32 }
          catch ptr null
  call void @__cxa_free_exception(ptr %214) #26
  br label %236

219:                                              ; preds = %208
  %220 = load i64, ptr %44, align 8, !tbaa !78
  %221 = load ptr, ptr %11, align 8, !tbaa !144
  %222 = load ptr, ptr %0, align 8, !tbaa !100
  %223 = ptrtoint ptr %221 to i64
  %224 = ptrtoint ptr %222 to i64
  %225 = sub i64 %223, %224
  %226 = sdiv exact i64 %225, 24
  %227 = icmp eq i64 %220, %226
  br i1 %227, label %233, label %228

228:                                              ; preds = %219
  %229 = call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %229, ptr noundef nonnull @.str.40)
          to label %230 unwind label %231

230:                                              ; preds = %228
  call void @__cxa_throw(ptr nonnull %229, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
  unreachable

231:                                              ; preds = %228
  %232 = landingpad { ptr, i32 }
          cleanup
  call void @__cxa_free_exception(ptr %229) #26
  br label %38

233:                                              ; preds = %219
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #26
  br label %245

234:                                              ; preds = %215, %205
  %235 = landingpad { ptr, i32 }
          catch ptr null
  br label %236

236:                                              ; preds = %217, %234
  %237 = phi { ptr, i32 } [ %235, %234 ], [ %218, %217 ]
  %238 = extractvalue { ptr, i32 } %237, 0
  %239 = call ptr @__cxa_begin_catch(ptr %238) #26
  %240 = load ptr, ptr %11, align 8, !tbaa !144
  %241 = getelementptr inbounds i8, ptr %240, i64 -24
  store ptr %241, ptr %11, align 8, !tbaa !144
  invoke void @__cxa_rethrow() #29
          to label %250 unwind label %242

242:                                              ; preds = %236
  %243 = landingpad { ptr, i32 }
          cleanup
  invoke void @__cxa_end_catch()
          to label %244 unwind label %247

244:                                              ; preds = %242
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #26
  br label %38

245:                                              ; preds = %112, %233
  %246 = phi i64 [ %210, %233 ], [ %102, %112 ]
  ret i64 %246

247:                                              ; preds = %242
  %248 = landingpad { ptr, i32 }
          catch ptr null
  %249 = extractvalue { ptr, i32 } %248, 0
  call void @__clang_call_terminate(ptr %249) #33
  unreachable

250:                                              ; preds = %236
  unreachable
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local ptr @_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE22_M_emplace_hint_uniqueIJRS0_RmEEESt17_Rb_tree_iteratorIS3_ESt23_Rb_tree_const_iteratorIS3_EDpOT_(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr %1, ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(8) %3) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %5 = tail call noalias noundef nonnull dereferenceable(64) ptr @_Znwm(i64 noundef 64) #28
  %6 = getelementptr inbounds i8, ptr %5, i64 32
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 8 dereferenceable(24) %2, i64 24, i1 false), !tbaa.struct !159
  %7 = getelementptr inbounds i8, ptr %5, i64 56
  %8 = load i64, ptr %3, align 8, !tbaa !20
  store i64 %8, ptr %7, align 8, !tbaa !147
  %9 = invoke { ptr, ptr } @_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS3_ERS2_(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr %1, ptr noundef nonnull align 8 dereferenceable(24) %6)
          to label %10 unwind label %45

10:                                               ; preds = %4
  %11 = extractvalue { ptr, ptr } %9, 0
  %12 = extractvalue { ptr, ptr } %9, 1
  %13 = icmp eq ptr %12, null
  br i1 %13, label %47, label %14

14:                                               ; preds = %10
  %15 = icmp ne ptr %11, null
  %16 = getelementptr inbounds i8, ptr %0, i64 8
  %17 = icmp eq ptr %16, %12
  %18 = select i1 %15, i1 true, i1 %17
  br i1 %18, label %40, label %19

19:                                               ; preds = %14
  %20 = getelementptr inbounds i8, ptr %12, i64 32
  %21 = getelementptr inbounds i8, ptr %5, i64 40
  %22 = getelementptr inbounds i8, ptr %5, i64 48
  %23 = getelementptr inbounds i8, ptr %12, i64 40
  %24 = getelementptr inbounds i8, ptr %12, i64 48
  %25 = load i32, ptr %6, align 4, !tbaa !37
  %26 = load i32, ptr %20, align 4, !tbaa !37
  %27 = icmp ult i32 %25, %26
  br i1 %27, label %40, label %28

28:                                               ; preds = %19
  %29 = icmp ult i32 %26, %25
  br i1 %29, label %40, label %30

30:                                               ; preds = %28
  %31 = load i64, ptr %21, align 8, !tbaa !20
  %32 = load i64, ptr %23, align 8, !tbaa !20
  %33 = icmp ult i64 %31, %32
  br i1 %33, label %40, label %34

34:                                               ; preds = %30
  %35 = icmp ult i64 %32, %31
  br i1 %35, label %40, label %36

36:                                               ; preds = %34
  %37 = load i64, ptr %22, align 8, !tbaa !20
  %38 = load i64, ptr %24, align 8, !tbaa !20
  %39 = icmp ult i64 %37, %38
  br label %40

40:                                               ; preds = %14, %19, %28, %30, %34, %36
  %41 = phi i1 [ true, %14 ], [ true, %19 ], [ false, %28 ], [ true, %30 ], [ false, %34 ], [ %39, %36 ]
  tail call void @_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_(i1 noundef zeroext %41, ptr noundef nonnull %5, ptr noundef nonnull %12, ptr noundef nonnull align 8 dereferenceable(32) %16) #26
  %42 = getelementptr inbounds i8, ptr %0, i64 40
  %43 = load i64, ptr %42, align 8, !tbaa !78
  %44 = add i64 %43, 1
  store i64 %44, ptr %42, align 8, !tbaa !78
  br label %48

45:                                               ; preds = %4
  %46 = landingpad { ptr, i32 }
          cleanup
  tail call void @_ZdlPvm(ptr noundef nonnull %5, i64 noundef 64) #30
  resume { ptr, i32 } %46

47:                                               ; preds = %10
  tail call void @_ZdlPvm(ptr noundef nonnull %5, i64 noundef 64) #30
  br label %48

48:                                               ; preds = %40, %47
  %49 = phi ptr [ %5, %40 ], [ %11, %47 ]
  ret ptr %49
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local { ptr, ptr } @_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS3_ERS2_(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr %1, ptr noundef nonnull align 8 dereferenceable(24) %2) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = getelementptr inbounds i8, ptr %0, i64 8
  %5 = icmp eq ptr %4, %1
  br i1 %5, label %6, label %103

6:                                                ; preds = %3
  %7 = getelementptr inbounds i8, ptr %0, i64 40
  %8 = load i64, ptr %7, align 8, !tbaa !78
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %33, label %10

10:                                               ; preds = %6
  %11 = getelementptr inbounds i8, ptr %0, i64 32
  %12 = load ptr, ptr %11, align 8, !tbaa !19
  %13 = getelementptr inbounds i8, ptr %12, i64 32
  %14 = getelementptr inbounds i8, ptr %12, i64 40
  %15 = getelementptr inbounds i8, ptr %12, i64 48
  %16 = getelementptr inbounds i8, ptr %2, i64 8
  %17 = getelementptr inbounds i8, ptr %2, i64 16
  %18 = load i32, ptr %13, align 4, !tbaa !37
  %19 = load i32, ptr %2, align 8, !tbaa !37
  %20 = icmp ult i32 %18, %19
  br i1 %20, label %316, label %21

21:                                               ; preds = %10
  %22 = icmp ult i32 %19, %18
  br i1 %22, label %33, label %23

23:                                               ; preds = %21
  %24 = load i64, ptr %14, align 8, !tbaa !20
  %25 = load i64, ptr %16, align 8, !tbaa !20
  %26 = icmp ult i64 %24, %25
  br i1 %26, label %316, label %27

27:                                               ; preds = %23
  %28 = icmp ult i64 %25, %24
  br i1 %28, label %33, label %29

29:                                               ; preds = %27
  %30 = load i64, ptr %15, align 8, !tbaa !20
  %31 = load i64, ptr %17, align 8, !tbaa !20
  %32 = icmp ult i64 %30, %31
  br i1 %32, label %316, label %33

33:                                               ; preds = %27, %21, %29, %6
  %34 = getelementptr inbounds i8, ptr %0, i64 16
  %35 = load ptr, ptr %34, align 8, !tbaa !19
  %36 = icmp eq ptr %35, null
  br i1 %36, label %70, label %37

37:                                               ; preds = %33
  %38 = getelementptr inbounds i8, ptr %2, i64 8
  %39 = getelementptr inbounds i8, ptr %2, i64 16
  %40 = load i32, ptr %2, align 8, !tbaa !37
  %41 = load i64, ptr %38, align 8
  %42 = load i64, ptr %39, align 8
  br label %43

43:                                               ; preds = %64, %37
  %44 = phi ptr [ %35, %37 ], [ %65, %64 ]
  %45 = getelementptr inbounds i8, ptr %44, i64 32
  %46 = getelementptr inbounds i8, ptr %44, i64 40
  %47 = getelementptr inbounds i8, ptr %44, i64 48
  %48 = load i32, ptr %45, align 4, !tbaa !37
  %49 = icmp ult i32 %40, %48
  br i1 %49, label %60, label %50

50:                                               ; preds = %43
  %51 = icmp ult i32 %48, %40
  br i1 %51, label %66, label %52

52:                                               ; preds = %50
  %53 = load i64, ptr %46, align 8, !tbaa !20
  %54 = icmp ult i64 %41, %53
  br i1 %54, label %60, label %55

55:                                               ; preds = %52
  %56 = icmp ult i64 %53, %41
  br i1 %56, label %66, label %57

57:                                               ; preds = %55
  %58 = load i64, ptr %47, align 8, !tbaa !20
  %59 = icmp ult i64 %42, %58
  br i1 %59, label %60, label %66

60:                                               ; preds = %57, %52, %43
  %61 = getelementptr inbounds i8, ptr %44, i64 16
  %62 = load ptr, ptr %61, align 8, !tbaa !19
  %63 = icmp eq ptr %62, null
  br i1 %63, label %70, label %64

64:                                               ; preds = %60, %66
  %65 = phi ptr [ %62, %60 ], [ %68, %66 ]
  br label %43, !llvm.loop !160

66:                                               ; preds = %50, %55, %57
  %67 = getelementptr inbounds i8, ptr %44, i64 24
  %68 = load ptr, ptr %67, align 8, !tbaa !19
  %69 = icmp eq ptr %68, null
  br i1 %69, label %80, label %64

70:                                               ; preds = %60, %33
  %71 = phi ptr [ %4, %33 ], [ %44, %60 ]
  %72 = getelementptr inbounds i8, ptr %0, i64 24
  %73 = load ptr, ptr %72, align 8, !tbaa !76
  %74 = icmp eq ptr %71, %73
  br i1 %74, label %316, label %75

75:                                               ; preds = %70
  %76 = tail call noundef ptr @_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(ptr noundef nonnull %71) #34
  %77 = getelementptr inbounds i8, ptr %76, i64 32
  %78 = load i32, ptr %77, align 4, !tbaa !37
  %79 = load i32, ptr %2, align 8, !tbaa !37
  br label %80

80:                                               ; preds = %66, %75
  %81 = phi i32 [ %79, %75 ], [ %40, %66 ]
  %82 = phi i32 [ %78, %75 ], [ %48, %66 ]
  %83 = phi ptr [ %71, %75 ], [ %44, %66 ]
  %84 = phi ptr [ %76, %75 ], [ %44, %66 ]
  %85 = getelementptr inbounds i8, ptr %84, i64 40
  %86 = getelementptr inbounds i8, ptr %84, i64 48
  %87 = getelementptr inbounds i8, ptr %2, i64 8
  %88 = getelementptr inbounds i8, ptr %2, i64 16
  %89 = icmp ult i32 %82, %81
  br i1 %89, label %316, label %90

90:                                               ; preds = %80
  %91 = icmp ult i32 %81, %82
  br i1 %91, label %102, label %92

92:                                               ; preds = %90
  %93 = load i64, ptr %85, align 8, !tbaa !20
  %94 = load i64, ptr %87, align 8, !tbaa !20
  %95 = icmp ult i64 %93, %94
  br i1 %95, label %316, label %96

96:                                               ; preds = %92
  %97 = icmp ult i64 %94, %93
  br i1 %97, label %102, label %98

98:                                               ; preds = %96
  %99 = load i64, ptr %86, align 8, !tbaa !20
  %100 = load i64, ptr %88, align 8, !tbaa !20
  %101 = icmp ult i64 %99, %100
  br i1 %101, label %316, label %102

102:                                              ; preds = %98, %96, %90
  br label %316

103:                                              ; preds = %3
  %104 = getelementptr inbounds i8, ptr %1, i64 32
  %105 = getelementptr inbounds i8, ptr %2, i64 8
  %106 = getelementptr inbounds i8, ptr %2, i64 16
  %107 = getelementptr inbounds i8, ptr %1, i64 40
  %108 = getelementptr inbounds i8, ptr %1, i64 48
  %109 = load i32, ptr %2, align 8, !tbaa !37
  %110 = load i32, ptr %104, align 4, !tbaa !37
  %111 = icmp ult i32 %109, %110
  br i1 %111, label %124, label %112

112:                                              ; preds = %103
  %113 = icmp ult i32 %110, %109
  br i1 %113, label %224, label %114

114:                                              ; preds = %112
  %115 = load i64, ptr %105, align 8, !tbaa !20
  %116 = load i64, ptr %107, align 8, !tbaa !20
  %117 = icmp ult i64 %115, %116
  br i1 %117, label %124, label %118

118:                                              ; preds = %114
  %119 = icmp ult i64 %116, %115
  br i1 %119, label %214, label %120

120:                                              ; preds = %118
  %121 = load i64, ptr %106, align 8, !tbaa !20
  %122 = load i64, ptr %108, align 8, !tbaa !20
  %123 = icmp ult i64 %121, %122
  br i1 %123, label %124, label %214

124:                                              ; preds = %114, %103, %120
  %125 = getelementptr inbounds i8, ptr %0, i64 24
  %126 = load ptr, ptr %125, align 8, !tbaa !19
  %127 = icmp eq ptr %126, %1
  br i1 %127, label %316, label %128

128:                                              ; preds = %124
  %129 = tail call noundef ptr @_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(ptr noundef nonnull %1) #34
  %130 = getelementptr inbounds i8, ptr %129, i64 32
  %131 = getelementptr inbounds i8, ptr %129, i64 40
  %132 = getelementptr inbounds i8, ptr %129, i64 48
  %133 = load i32, ptr %130, align 4, !tbaa !37
  %134 = icmp ult i32 %133, %109
  br i1 %134, label %147, label %135

135:                                              ; preds = %128
  %136 = icmp ult i32 %109, %133
  br i1 %136, label %153, label %137

137:                                              ; preds = %135
  %138 = load i64, ptr %131, align 8, !tbaa !20
  %139 = load i64, ptr %105, align 8, !tbaa !20
  %140 = icmp ult i64 %138, %139
  br i1 %140, label %147, label %141

141:                                              ; preds = %137
  %142 = icmp ult i64 %139, %138
  br i1 %142, label %153, label %143

143:                                              ; preds = %141
  %144 = load i64, ptr %132, align 8, !tbaa !20
  %145 = load i64, ptr %106, align 8, !tbaa !20
  %146 = icmp ult i64 %144, %145
  br i1 %146, label %147, label %153

147:                                              ; preds = %137, %128, %143
  %148 = getelementptr inbounds i8, ptr %129, i64 24
  %149 = load ptr, ptr %148, align 8, !tbaa !85
  %150 = icmp eq ptr %149, null
  %151 = select i1 %150, ptr null, ptr %1
  %152 = select i1 %150, ptr %129, ptr %1
  br label %316

153:                                              ; preds = %141, %135, %143
  %154 = getelementptr inbounds i8, ptr %0, i64 16
  %155 = load ptr, ptr %154, align 8, !tbaa !19
  %156 = icmp eq ptr %155, null
  br i1 %156, label %187, label %157

157:                                              ; preds = %153
  %158 = load i64, ptr %105, align 8
  %159 = load i64, ptr %106, align 8
  br label %160

160:                                              ; preds = %181, %157
  %161 = phi ptr [ %155, %157 ], [ %182, %181 ]
  %162 = getelementptr inbounds i8, ptr %161, i64 32
  %163 = getelementptr inbounds i8, ptr %161, i64 40
  %164 = getelementptr inbounds i8, ptr %161, i64 48
  %165 = load i32, ptr %162, align 4, !tbaa !37
  %166 = icmp ult i32 %109, %165
  br i1 %166, label %177, label %167

167:                                              ; preds = %160
  %168 = icmp ult i32 %165, %109
  br i1 %168, label %183, label %169

169:                                              ; preds = %167
  %170 = load i64, ptr %163, align 8, !tbaa !20
  %171 = icmp ult i64 %158, %170
  br i1 %171, label %177, label %172

172:                                              ; preds = %169
  %173 = icmp ult i64 %170, %158
  br i1 %173, label %183, label %174

174:                                              ; preds = %172
  %175 = load i64, ptr %164, align 8, !tbaa !20
  %176 = icmp ult i64 %159, %175
  br i1 %176, label %177, label %183

177:                                              ; preds = %174, %169, %160
  %178 = getelementptr inbounds i8, ptr %161, i64 16
  %179 = load ptr, ptr %178, align 8, !tbaa !19
  %180 = icmp eq ptr %179, null
  br i1 %180, label %187, label %181

181:                                              ; preds = %177, %183
  %182 = phi ptr [ %179, %177 ], [ %185, %183 ]
  br label %160, !llvm.loop !160

183:                                              ; preds = %167, %172, %174
  %184 = getelementptr inbounds i8, ptr %161, i64 24
  %185 = load ptr, ptr %184, align 8, !tbaa !19
  %186 = icmp eq ptr %185, null
  br i1 %186, label %194, label %181

187:                                              ; preds = %177, %153
  %188 = phi ptr [ %4, %153 ], [ %161, %177 ]
  %189 = icmp eq ptr %188, %126
  br i1 %189, label %316, label %190

190:                                              ; preds = %187
  %191 = tail call noundef ptr @_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(ptr noundef nonnull %188) #34
  %192 = getelementptr inbounds i8, ptr %191, i64 32
  %193 = load i32, ptr %192, align 4, !tbaa !37
  br label %194

194:                                              ; preds = %183, %190
  %195 = phi i32 [ %193, %190 ], [ %165, %183 ]
  %196 = phi ptr [ %188, %190 ], [ %161, %183 ]
  %197 = phi ptr [ %191, %190 ], [ %161, %183 ]
  %198 = getelementptr inbounds i8, ptr %197, i64 40
  %199 = getelementptr inbounds i8, ptr %197, i64 48
  %200 = icmp ult i32 %195, %109
  br i1 %200, label %316, label %201

201:                                              ; preds = %194
  %202 = icmp ult i32 %109, %195
  br i1 %202, label %213, label %203

203:                                              ; preds = %201
  %204 = load i64, ptr %198, align 8, !tbaa !20
  %205 = load i64, ptr %105, align 8, !tbaa !20
  %206 = icmp ult i64 %204, %205
  br i1 %206, label %316, label %207

207:                                              ; preds = %203
  %208 = icmp ult i64 %205, %204
  br i1 %208, label %213, label %209

209:                                              ; preds = %207
  %210 = load i64, ptr %199, align 8, !tbaa !20
  %211 = load i64, ptr %106, align 8, !tbaa !20
  %212 = icmp ult i64 %210, %211
  br i1 %212, label %316, label %213

213:                                              ; preds = %209, %207, %201
  br label %316

214:                                              ; preds = %118, %120
  %215 = load i64, ptr %107, align 8, !tbaa !20
  %216 = load i64, ptr %105, align 8, !tbaa !20
  %217 = icmp ult i64 %215, %216
  br i1 %217, label %224, label %218

218:                                              ; preds = %214
  %219 = icmp ult i64 %216, %215
  br i1 %219, label %316, label %220

220:                                              ; preds = %218
  %221 = load i64, ptr %108, align 8, !tbaa !20
  %222 = load i64, ptr %106, align 8, !tbaa !20
  %223 = icmp ult i64 %221, %222
  br i1 %223, label %224, label %316

224:                                              ; preds = %112, %214, %220
  %225 = getelementptr inbounds i8, ptr %0, i64 32
  %226 = load ptr, ptr %225, align 8, !tbaa !19
  %227 = icmp eq ptr %226, %1
  br i1 %227, label %316, label %228

228:                                              ; preds = %224
  %229 = tail call noundef ptr @_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base(ptr noundef nonnull %1) #34
  %230 = getelementptr inbounds i8, ptr %229, i64 32
  %231 = getelementptr inbounds i8, ptr %229, i64 40
  %232 = getelementptr inbounds i8, ptr %229, i64 48
  %233 = load i32, ptr %230, align 4, !tbaa !37
  %234 = icmp ult i32 %109, %233
  br i1 %234, label %247, label %235

235:                                              ; preds = %228
  %236 = icmp ult i32 %233, %109
  br i1 %236, label %253, label %237

237:                                              ; preds = %235
  %238 = load i64, ptr %105, align 8, !tbaa !20
  %239 = load i64, ptr %231, align 8, !tbaa !20
  %240 = icmp ult i64 %238, %239
  br i1 %240, label %247, label %241

241:                                              ; preds = %237
  %242 = icmp ult i64 %239, %238
  br i1 %242, label %253, label %243

243:                                              ; preds = %241
  %244 = load i64, ptr %106, align 8, !tbaa !20
  %245 = load i64, ptr %232, align 8, !tbaa !20
  %246 = icmp ult i64 %244, %245
  br i1 %246, label %247, label %253

247:                                              ; preds = %237, %228, %243
  %248 = getelementptr inbounds i8, ptr %1, i64 24
  %249 = load ptr, ptr %248, align 8, !tbaa !85
  %250 = icmp eq ptr %249, null
  %251 = select i1 %250, ptr null, ptr %229
  %252 = select i1 %250, ptr %1, ptr %229
  br label %316

253:                                              ; preds = %241, %235, %243
  %254 = getelementptr inbounds i8, ptr %0, i64 16
  %255 = load ptr, ptr %254, align 8, !tbaa !19
  %256 = icmp eq ptr %255, null
  br i1 %256, label %287, label %257

257:                                              ; preds = %253
  %258 = load i64, ptr %105, align 8
  %259 = load i64, ptr %106, align 8
  br label %260

260:                                              ; preds = %281, %257
  %261 = phi ptr [ %255, %257 ], [ %282, %281 ]
  %262 = getelementptr inbounds i8, ptr %261, i64 32
  %263 = getelementptr inbounds i8, ptr %261, i64 40
  %264 = getelementptr inbounds i8, ptr %261, i64 48
  %265 = load i32, ptr %262, align 4, !tbaa !37
  %266 = icmp ult i32 %109, %265
  br i1 %266, label %277, label %267

267:                                              ; preds = %260
  %268 = icmp ult i32 %265, %109
  br i1 %268, label %283, label %269

269:                                              ; preds = %267
  %270 = load i64, ptr %263, align 8, !tbaa !20
  %271 = icmp ult i64 %258, %270
  br i1 %271, label %277, label %272

272:                                              ; preds = %269
  %273 = icmp ult i64 %270, %258
  br i1 %273, label %283, label %274

274:                                              ; preds = %272
  %275 = load i64, ptr %264, align 8, !tbaa !20
  %276 = icmp ult i64 %259, %275
  br i1 %276, label %277, label %283

277:                                              ; preds = %274, %269, %260
  %278 = getelementptr inbounds i8, ptr %261, i64 16
  %279 = load ptr, ptr %278, align 8, !tbaa !19
  %280 = icmp eq ptr %279, null
  br i1 %280, label %287, label %281

281:                                              ; preds = %277, %283
  %282 = phi ptr [ %279, %277 ], [ %285, %283 ]
  br label %260, !llvm.loop !160

283:                                              ; preds = %267, %272, %274
  %284 = getelementptr inbounds i8, ptr %261, i64 24
  %285 = load ptr, ptr %284, align 8, !tbaa !19
  %286 = icmp eq ptr %285, null
  br i1 %286, label %296, label %281

287:                                              ; preds = %277, %253
  %288 = phi ptr [ %4, %253 ], [ %261, %277 ]
  %289 = getelementptr inbounds i8, ptr %0, i64 24
  %290 = load ptr, ptr %289, align 8, !tbaa !76
  %291 = icmp eq ptr %288, %290
  br i1 %291, label %316, label %292

292:                                              ; preds = %287
  %293 = tail call noundef ptr @_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base(ptr noundef nonnull %288) #34
  %294 = getelementptr inbounds i8, ptr %293, i64 32
  %295 = load i32, ptr %294, align 4, !tbaa !37
  br label %296

296:                                              ; preds = %283, %292
  %297 = phi i32 [ %295, %292 ], [ %265, %283 ]
  %298 = phi ptr [ %288, %292 ], [ %261, %283 ]
  %299 = phi ptr [ %293, %292 ], [ %261, %283 ]
  %300 = getelementptr inbounds i8, ptr %299, i64 40
  %301 = getelementptr inbounds i8, ptr %299, i64 48
  %302 = icmp ult i32 %297, %109
  br i1 %302, label %316, label %303

303:                                              ; preds = %296
  %304 = icmp ult i32 %109, %297
  br i1 %304, label %315, label %305

305:                                              ; preds = %303
  %306 = load i64, ptr %300, align 8, !tbaa !20
  %307 = load i64, ptr %105, align 8, !tbaa !20
  %308 = icmp ult i64 %306, %307
  br i1 %308, label %316, label %309

309:                                              ; preds = %305
  %310 = icmp ult i64 %307, %306
  br i1 %310, label %315, label %311

311:                                              ; preds = %309
  %312 = load i64, ptr %301, align 8, !tbaa !20
  %313 = load i64, ptr %106, align 8, !tbaa !20
  %314 = icmp ult i64 %312, %313
  br i1 %314, label %316, label %315

315:                                              ; preds = %311, %309, %303
  br label %316

316:                                              ; preds = %315, %311, %305, %296, %287, %213, %209, %203, %194, %187, %102, %98, %92, %80, %70, %247, %147, %218, %23, %10, %220, %224, %124, %29
  %317 = phi ptr [ null, %29 ], [ %126, %124 ], [ null, %224 ], [ %1, %220 ], [ null, %10 ], [ null, %23 ], [ %1, %218 ], [ %151, %147 ], [ %251, %247 ], [ %84, %102 ], [ null, %70 ], [ null, %98 ], [ null, %80 ], [ null, %92 ], [ %197, %213 ], [ null, %187 ], [ null, %209 ], [ null, %194 ], [ null, %203 ], [ %299, %315 ], [ null, %287 ], [ null, %311 ], [ null, %296 ], [ null, %305 ]
  %318 = phi ptr [ %12, %29 ], [ %126, %124 ], [ %226, %224 ], [ null, %220 ], [ %12, %10 ], [ %12, %23 ], [ null, %218 ], [ %152, %147 ], [ %252, %247 ], [ null, %102 ], [ %71, %70 ], [ %83, %98 ], [ %83, %80 ], [ %83, %92 ], [ null, %213 ], [ %188, %187 ], [ %196, %209 ], [ %196, %194 ], [ %196, %203 ], [ null, %315 ], [ %288, %287 ], [ %298, %311 ], [ %298, %296 ], [ %298, %305 ]
  %319 = insertvalue { ptr, ptr } poison, ptr %317, 0
  %320 = insertvalue { ptr, ptr } %319, ptr %318, 1
  ret { ptr, ptr } %320
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i64 @_ZN5Arena5smartEjmm(ptr noundef nonnull align 8 dereferenceable(88) %0, i32 noundef %1, i64 noundef %2, i64 noundef %3) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %5 = alloca %struct.Key, align 8
  %6 = getelementptr inbounds i8, ptr %0, i64 8
  %7 = load ptr, ptr %6, align 8, !tbaa !144
  %8 = load ptr, ptr %0, align 8, !tbaa !100
  %9 = ptrtoint ptr %7 to i64
  %10 = ptrtoint ptr %8 to i64
  %11 = sub i64 %9, %10
  %12 = sdiv exact i64 %11, 24
  %13 = icmp ugt i64 %12, %2
  br i1 %13, label %15, label %14

14:                                               ; preds = %4
  tail call void (ptr, ...) @_ZSt24__throw_out_of_range_fmtPKcz(ptr noundef nonnull @.str.38, i64 noundef %2, i64 noundef %12) #27
  unreachable

15:                                               ; preds = %4
  %16 = getelementptr inbounds %struct.Key, ptr %8, i64 %2
  %17 = load i32, ptr %16, align 8, !tbaa !37
  %18 = getelementptr inbounds i8, ptr %16, i64 8
  %19 = load i64, ptr %18, align 8, !tbaa !20
  %20 = icmp ugt i64 %12, %3
  br i1 %20, label %22, label %21

21:                                               ; preds = %15
  tail call void (ptr, ...) @_ZSt24__throw_out_of_range_fmtPKcz(ptr noundef nonnull @.str.38, i64 noundef %3, i64 noundef %12) #27
  unreachable

22:                                               ; preds = %15
  %23 = getelementptr inbounds %struct.Key, ptr %8, i64 %3
  %24 = load i32, ptr %23, align 8, !tbaa !37
  %25 = getelementptr inbounds i8, ptr %23, i64 8
  %26 = load i64, ptr %25, align 8, !tbaa !20
  %27 = and i32 %1, -2
  %28 = icmp eq i32 %27, 2
  br i1 %28, label %34, label %29

29:                                               ; preds = %22
  %30 = tail call ptr @__cxa_allocate_exception(i64 16) #26
  invoke void @_ZNSt11logic_errorC1EPKc(ptr noundef nonnull align 8 dereferenceable(16) %30, ptr noundef nonnull @.str.40)
          to label %31 unwind label %32

31:                                               ; preds = %29
  tail call void @__cxa_throw(ptr nonnull %30, ptr nonnull @_ZTISt11logic_error, ptr nonnull @_ZNSt11logic_errorD1Ev) #29
  unreachable

32:                                               ; preds = %29
  %33 = landingpad { ptr, i32 }
          cleanup
  tail call void @__cxa_free_exception(ptr %30) #26
  resume { ptr, i32 } %33

34:                                               ; preds = %22
  %35 = icmp eq i32 %1, 3
  %36 = zext i1 %35 to i64
  %37 = icmp eq i32 %17, 0
  %38 = icmp eq i64 %19, %36
  %39 = select i1 %37, i1 %38, i1 false
  br i1 %39, label %51, label %40

40:                                               ; preds = %34
  %41 = icmp eq i32 %24, 0
  %42 = icmp eq i64 %26, %36
  %43 = select i1 %41, i1 %42, i1 false
  %44 = or i1 %37, %43
  %45 = or i1 %37, %41
  %46 = select i1 %44, i64 %3, i64 %2
  br i1 %45, label %51, label %47

47:                                               ; preds = %40
  store i32 %1, ptr %5, align 8, !tbaa !126
  %48 = getelementptr inbounds i8, ptr %5, i64 8
  store i64 %2, ptr %48, align 8, !tbaa !128
  %49 = getelementptr inbounds i8, ptr %5, i64 16
  store i64 %3, ptr %49, align 8, !tbaa !129
  %50 = tail call noundef i64 @_ZN5Arena6internE3Key(ptr noundef nonnull align 8 dereferenceable(88) %0, ptr noundef nonnull byval(%struct.Key) align 8 %5)
  br label %51

51:                                               ; preds = %40, %34, %47
  %52 = phi i64 [ %50, %47 ], [ %2, %34 ], [ %46, %40 ]
  ret i64 %52
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local void @_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE8_M_eraseEPSt13_Rb_tree_nodeIS3_E(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr noundef %1) local_unnamed_addr #0 comdat align 2 personality ptr @__gxx_personality_v0 {
  %3 = icmp eq ptr %1, null
  br i1 %3, label %11, label %4

4:                                                ; preds = %2, %4
  %5 = phi ptr [ %9, %4 ], [ %1, %2 ]
  %6 = getelementptr inbounds i8, ptr %5, i64 24
  %7 = load ptr, ptr %6, align 8, !tbaa !85
  tail call void @_ZNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE8_M_eraseEPSt13_Rb_tree_nodeIS3_E(ptr noundef nonnull align 8 dereferenceable(48) %0, ptr noundef %7)
  %8 = getelementptr inbounds i8, ptr %5, i64 16
  %9 = load ptr, ptr %8, align 8, !tbaa !124
  tail call void @_ZdlPvm(ptr noundef nonnull %5, i64 noundef 64) #30
  %10 = icmp eq ptr %9, null
  br i1 %10, label %11, label %4, !llvm.loop !161

11:                                               ; preds = %4, %2
  ret void
}

; Function Attrs: mustprogress nofree nounwind willreturn memory(argmem: read)
declare i64 @strlen(ptr nocapture noundef) local_unnamed_addr #19

declare noundef nonnull align 8 dereferenceable(8) ptr @_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l(ptr noundef nonnull align 8 dereferenceable(8), ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: nounwind
declare noundef i64 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE17find_first_not_ofEPKcmm(ptr noundef nonnull align 8 dereferenceable(32), ptr noundef, i64 noundef, i64 noundef) local_unnamed_addr #4

declare void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_(ptr noundef nonnull align 8 dereferenceable(32), ptr noundef nonnull align 8 dereferenceable(32)) local_unnamed_addr #3

; Function Attrs: mustprogress nounwind uwtable
declare void @_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(256), ptr noundef) unnamed_addr #11 align 2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #20

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #21

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #22

; Function Attrs: nofree nounwind willreturn memory(argmem: read)
declare i32 @bcmp(ptr nocapture, ptr nocapture, i64) local_unnamed_addr #23

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #21

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #21

; Function Attrs: cold minsize mustprogress uwtable
define internal void @_Z10mumup_mainiPPc.cold.1(ptr %0, ptr %1) #24 personality ptr @__gxx_personality_v0 {
  br label %3

3:                                                ; preds = %2, %7
  %4 = phi ptr [ %8, %7 ], [ %0, %2 ]
  %5 = load ptr, ptr %4, align 8, !tbaa !27
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %10

7:                                                ; preds = %10, %3
  %8 = getelementptr inbounds i8, ptr %4, i64 24
  %9 = icmp eq ptr %8, %1
  br i1 %9, label %16, label %3, !llvm.loop !30

10:                                               ; preds = %3
  %11 = getelementptr inbounds i8, ptr %4, i64 16
  %12 = load ptr, ptr %11, align 8, !tbaa !29
  %13 = ptrtoint ptr %12 to i64
  %14 = ptrtoint ptr %5 to i64
  %15 = sub i64 %13, %14
  call void @_ZdlPvm(ptr noundef nonnull %5, i64 noundef %15) #30
  br label %7

16:                                               ; preds = %7
  ret void
}

; Function Attrs: cold minsize mustprogress noreturn uwtable
define internal void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJRKS1_EEEvDpOT_.cold.1() #25 personality ptr @__gxx_personality_v0 {
  br label %1

1:                                                ; preds = %0
  tail call void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.22) #27
  unreachable
}

; Function Attrs: cold minsize mustprogress noreturn uwtable
define internal void @_ZNSt6vectorIS_IlSaIlEESaIS1_EE17_M_realloc_appendIJS1_EEEvDpOT_.cold.1() #25 personality ptr @__gxx_personality_v0 {
  br label %1

1:                                                ; preds = %0
  tail call void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.22) #27
  unreachable
}

; Function Attrs: cold minsize mustprogress noreturn uwtable
define internal void @_ZN5Arena8evaluateEmPKSt6vectorIhSaIhEE.cold.1() #25 personality ptr @__gxx_personality_v0 {
  br label %1

1:                                                ; preds = %0
  tail call void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.21) #27
  unreachable
}

; Function Attrs: cold minsize mustprogress noreturn uwtable
define internal void @_ZN5Arena6internE3Key.cold.1() #25 personality ptr @__gxx_personality_v0 {
  br label %1

1:                                                ; preds = %0
  tail call void @_ZSt20__throw_length_errorPKc(ptr noundef nonnull @.str.22) #27
  unreachable
}

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { inlinehint mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nofree nosync nounwind memory(none) }
attributes #8 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #13 = { cold noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #14 = { noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #15 = { nobuiltin allocsize(0) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #16 = { nobuiltin nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #17 = { mustprogress nofree nosync nounwind willreturn memory(none) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #18 = { mustprogress nofree nounwind willreturn memory(read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #19 = { mustprogress nofree nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #20 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #21 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #22 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #23 = { nofree nounwind willreturn memory(argmem: read) }
attributes #24 = { cold minsize mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #25 = { cold minsize mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #26 = { nounwind }
attributes #27 = { cold noreturn }
attributes #28 = { builtin allocsize(0) }
attributes #29 = { noreturn }
attributes #30 = { builtin nounwind }
attributes #31 = { noinline }
attributes #32 = { nounwind willreturn memory(none) }
attributes #33 = { noreturn nounwind }
attributes #34 = { nounwind willreturn memory(read) }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"clang version 17.0.0 (https://github.com/swiftlang/llvm-project.git 10999b6d034fe318f3d56c83bddb6572593a8bb0)"}
!5 = !{!6, !7, i64 32}
!6 = !{!"_ZTS6Budget", !7, i64 0, !7, i64 8, !10, i64 16, !11, i64 24, !7, i64 32}
!7 = !{!"long", !8, i64 0}
!8 = !{!"omnipotent char", !9, i64 0}
!9 = !{!"Simple C++ TBAA"}
!10 = !{!"bool", !8, i64 0}
!11 = !{!"_ZTSNSt6chrono10time_pointINS_3_V212steady_clockENS_8durationIlSt5ratioILl1ELl1000000000EEEEEE", !12, i64 0}
!12 = !{!"_ZTSNSt6chrono8durationIlSt5ratioILl1ELl1000000000EEEE", !7, i64 0}
!13 = !{!14, !15, i64 0}
!14 = !{!"_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderE", !15, i64 0}
!15 = !{!"any pointer", !8, i64 0}
!16 = !{!17, !7, i64 8}
!17 = !{!"_ZTSNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE", !14, i64 0, !7, i64 8, !8, i64 16}
!18 = !{!8, !8, i64 0}
!19 = !{!15, !15, i64 0}
!20 = !{!7, !7, i64 0}
!21 = !{!17, !15, i64 0}
!22 = !{!23, !15, i64 0}
!23 = !{!"_ZTSNSt12_Vector_baseISt6vectorIlSaIlEESaIS2_EE17_Vector_impl_dataE", !15, i64 0, !15, i64 8, !15, i64 16}
!24 = !{!23, !15, i64 16}
!25 = !{!23, !15, i64 8}
!26 = !{!"branch_weights", !"expected", i32 1, i32 2000}
!27 = !{!28, !15, i64 0}
!28 = !{!"_ZTSNSt12_Vector_baseIlSaIlEE17_Vector_impl_dataE", !15, i64 0, !15, i64 8, !15, i64 16}
!29 = !{!28, !15, i64 16}
!30 = distinct !{!30, !31}
!31 = !{!"llvm.loop.mustprogress"}
!32 = distinct !{!32, !31}
!33 = !{!28, !15, i64 8}
!34 = !{!"branch_weights", !"expected", i32 2000, i32 1}
!35 = distinct !{!35, !31}
!36 = !{!6, !10, i64 16}
!37 = !{!38, !38, i64 0}
!38 = !{!"int", !8, i64 0}
!39 = !{!6, !7, i64 0}
!40 = !{!6, !7, i64 8}
!41 = distinct !{!41, !31}
!42 = !{!43, !7, i64 0}
!43 = !{!"_ZTS5Input", !7, i64 0, !44, i64 8}
!44 = !{!"_ZTSSt6vectorIS_IlSaIlEESaIS1_EE", !45, i64 0}
!45 = !{!"_ZTSSt12_Vector_baseISt6vectorIlSaIlEESaIS2_EE", !46, i64 0}
!46 = !{!"_ZTSNSt12_Vector_baseISt6vectorIlSaIlEESaIS2_EE12_Vector_implE", !23, i64 0}
!47 = !{!48, !48, i64 0}
!48 = !{!"vtable pointer", !9, i64 0}
!49 = !{!50, !52, i64 32}
!50 = !{!"_ZTSSt8ios_base", !7, i64 8, !7, i64 16, !51, i64 24, !52, i64 28, !52, i64 32, !15, i64 40, !53, i64 48, !8, i64 64, !38, i64 192, !15, i64 200, !54, i64 208}
!51 = !{!"_ZTSSt13_Ios_Fmtflags", !8, i64 0}
!52 = !{!"_ZTSSt12_Ios_Iostate", !8, i64 0}
!53 = !{!"_ZTSNSt8ios_base6_WordsE", !15, i64 0, !7, i64 8}
!54 = !{!"_ZTSSt6locale", !15, i64 0}
!55 = !{!56, !15, i64 240}
!56 = !{!"_ZTSSt9basic_iosIcSt11char_traitsIcEE", !50, i64 0, !15, i64 216, !8, i64 224, !10, i64 225, !15, i64 232, !15, i64 240, !15, i64 248, !15, i64 256}
!57 = !{!58, !8, i64 56}
!58 = !{!"_ZTSSt5ctypeIcE", !59, i64 0, !15, i64 16, !10, i64 24, !15, i64 32, !15, i64 40, !15, i64 48, !8, i64 56, !8, i64 57, !8, i64 313, !8, i64 569}
!59 = !{!"_ZTSNSt6locale5facetE", !38, i64 8}
!60 = distinct !{!60, !31}
!61 = distinct !{!61, !31}
!62 = !{!63, !7, i64 8}
!63 = !{!"_ZTSSi", !7, i64 8}
!64 = !{!65}
!65 = distinct !{!65, !66, !"_ZL16unifiedReductionRKSt6vectorIS_IlSaIlEESaIS1_EER6Budget: argument 0"}
!66 = distinct !{!66, !"_ZL16unifiedReductionRKSt6vectorIS_IlSaIlEESaIS1_EER6Budget"}
!67 = !{!68}
!68 = distinct !{!68, !69, !"_ZL8triangleRKSt6vectorIS_IlSaIlEESaIS1_EER6Budget: argument 0"}
!69 = distinct !{!69, !"_ZL8triangleRKSt6vectorIS_IlSaIlEESaIS1_EER6Budget"}
!70 = !{!68, !65}
!71 = !{!72, !74, i64 0}
!72 = !{!"_ZTSSt15_Rb_tree_header", !73, i64 0, !7, i64 32}
!73 = !{!"_ZTSSt18_Rb_tree_node_base", !74, i64 0, !15, i64 8, !15, i64 16, !15, i64 24}
!74 = !{!"_ZTSSt14_Rb_tree_color", !8, i64 0}
!75 = !{!72, !15, i64 8}
!76 = !{!72, !15, i64 16}
!77 = !{!72, !15, i64 24}
!78 = !{!72, !7, i64 32}
!79 = distinct !{!79, !31}
!80 = distinct !{!80, !31}
!81 = !{!82, !7, i64 0}
!82 = !{!"_ZTSSt4pairIKmZL8triangleRKSt6vectorIS1_IlSaIlEESaIS3_EER6BudgetE3OccE", !7, i64 0, !83, i64 8}
!83 = !{!"_ZTSZL8triangleRKSt6vectorIS_IlSaIlEESaIS1_EER6BudgetE3Occ", !7, i64 0, !7, i64 8, !7, i64 16, !7, i64 24}
!84 = distinct !{!84, !31}
!85 = !{!73, !15, i64 24}
!86 = !{!83, !7, i64 0}
!87 = !{!83, !7, i64 8}
!88 = distinct !{!88, !31}
!89 = !{!90, !7, i64 80}
!90 = !{!"_ZTS5Arena", !91, i64 0, !95, i64 24, !15, i64 72, !7, i64 80}
!91 = !{!"_ZTSSt6vectorI3KeySaIS0_EE", !92, i64 0}
!92 = !{!"_ZTSSt12_Vector_baseI3KeySaIS0_EE", !93, i64 0}
!93 = !{!"_ZTSNSt12_Vector_baseI3KeySaIS0_EE12_Vector_implE", !94, i64 0}
!94 = !{!"_ZTSNSt12_Vector_baseI3KeySaIS0_EE17_Vector_impl_dataE", !15, i64 0, !15, i64 8, !15, i64 16}
!95 = !{!"_ZTSSt3mapI3KeymSt4lessIS0_ESaISt4pairIKS0_mEEE", !96, i64 0}
!96 = !{!"_ZTSSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE", !97, i64 0}
!97 = !{!"_ZTSNSt8_Rb_treeI3KeySt4pairIKS0_mESt10_Select1stIS3_ESt4lessIS0_ESaIS3_EE13_Rb_tree_implIS7_Lb1EEE", !98, i64 0, !72, i64 8}
!98 = !{!"_ZTSSt20_Rb_tree_key_compareISt4lessI3KeyEE", !99, i64 0}
!99 = !{!"_ZTSSt4lessI3KeyE"}
!100 = !{!94, !15, i64 0}
!101 = !{!94, !15, i64 16}
!102 = !{!103, !15, i64 0}
!103 = !{!"_ZTSZL8selfTestvE3$_0", !15, i64 0, !15, i64 8}
!104 = distinct !{!104, !31}
!105 = !{!103, !15, i64 8}
!106 = distinct !{!106, !31}
!107 = !{!108}
!108 = distinct !{!108, !109, !"_ZSt19__relocate_object_aISt6vectorIlSaIlEES2_SaIS2_EEvPT_PT0_RT1_: argument 0"}
!109 = distinct !{!109, !"_ZSt19__relocate_object_aISt6vectorIlSaIlEES2_SaIS2_EEvPT_PT0_RT1_"}
!110 = !{!111}
!111 = distinct !{!111, !109, !"_ZSt19__relocate_object_aISt6vectorIlSaIlEES2_SaIS2_EEvPT_PT0_RT1_: argument 1"}
!112 = distinct !{!112, !31}
!113 = distinct !{!113, !31}
!114 = !{!115}
!115 = distinct !{!115, !116, !"_ZSt19__relocate_object_aISt6vectorIlSaIlEES2_SaIS2_EEvPT_PT0_RT1_: argument 0"}
!116 = distinct !{!116, !"_ZSt19__relocate_object_aISt6vectorIlSaIlEES2_SaIS2_EEvPT_PT0_RT1_"}
!117 = !{!118}
!118 = distinct !{!118, !116, !"_ZSt19__relocate_object_aISt6vectorIlSaIlEES2_SaIS2_EEvPT_PT0_RT1_: argument 1"}
!119 = !{!90, !15, i64 72}
!120 = !{i8 0, i8 2}
!121 = !{}
!122 = distinct !{!122, !31}
!123 = distinct !{!123, !31}
!124 = !{!73, !15, i64 16}
!125 = distinct !{!125, !31}
!126 = !{!127, !38, i64 0}
!127 = !{!"_ZTS3Key", !38, i64 0, !7, i64 8, !7, i64 16}
!128 = !{!127, !7, i64 8}
!129 = !{!127, !7, i64 16}
!130 = !{!131}
!131 = distinct !{!131, !132, !"_ZNKSt6vectorIS_IlSaIlEESaIS1_EE6rbeginEv: argument 0"}
!132 = distinct !{!132, !"_ZNKSt6vectorIS_IlSaIlEESaIS1_EE6rbeginEv"}
!133 = !{!134}
!134 = distinct !{!134, !135, !"_ZNKSt6vectorIS_IlSaIlEESaIS1_EE4rendEv: argument 0"}
!135 = distinct !{!135, !"_ZNKSt6vectorIS_IlSaIlEESaIS1_EE4rendEv"}
!136 = !{!137}
!137 = distinct !{!137, !138, !"_ZNKSt6vectorIlSaIlEE6rbeginEv: argument 0"}
!138 = distinct !{!138, !"_ZNKSt6vectorIlSaIlEE6rbeginEv"}
!139 = !{!140}
!140 = distinct !{!140, !141, !"_ZNKSt6vectorIlSaIlEE4rendEv: argument 0"}
!141 = distinct !{!141, !"_ZNKSt6vectorIlSaIlEE4rendEv"}
!142 = distinct !{!142, !31}
!143 = distinct !{!143, !31}
!144 = !{!94, !15, i64 8}
!145 = distinct !{!145, !31}
!146 = distinct !{!146, !31}
!147 = !{!148, !7, i64 24}
!148 = !{!"_ZTSSt4pairIK3KeymE", !127, i64 0, !7, i64 24}
!149 = !{!150, !15, i64 8}
!150 = !{!"_ZTSNSt12_Vector_baseIhSaIhEE17_Vector_impl_dataE", !15, i64 0, !15, i64 8, !15, i64 16}
!151 = !{!150, !15, i64 0}
!152 = distinct !{!152, !31}
!153 = !{!154, !7, i64 0}
!154 = !{!"_ZTSZN5Arena7rewriteEmmbbE5Frame", !7, i64 0, !7, i64 8, !38, i64 16}
!155 = !{!154, !38, i64 16}
!156 = !{!154, !7, i64 8}
!157 = distinct !{!157, !31}
!158 = distinct !{!158, !31}
!159 = !{i64 0, i64 4, !37, i64 8, i64 8, !20, i64 16, i64 8, !20}
!160 = distinct !{!160, !31}
!161 = distinct !{!161, !31}
