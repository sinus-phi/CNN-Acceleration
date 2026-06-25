; ModuleID = 'C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/hw/sobel_hls/hls/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%struct.pixel_t = type { i8, i8, i8, i8 }

; Function Attrs: noinline
define void @apatb_hls_sobel_ir(i32 %W, i32 %H, %struct.pixel_t* noalias nocapture nonnull readonly "maxi" %img_in, i8* noalias nocapture nonnull "maxi" %img_out) local_unnamed_addr #0 {
entry:
  %0 = bitcast %struct.pixel_t* %img_in to [16384 x %struct.pixel_t]*
  %1 = call i8* @malloc(i64 65536)
  %img_in_copy = bitcast i8* %1 to [16384 x i32]*
  %2 = bitcast i8* %img_out to [16384 x i8]*
  %3 = call i8* @malloc(i64 16384)
  %img_out_copy = bitcast i8* %3 to [16384 x i8]*
  call fastcc void @copy_in([16384 x %struct.pixel_t]* nonnull %0, [16384 x i32]* %img_in_copy, [16384 x i8]* nonnull %2, [16384 x i8]* %img_out_copy)
  call void @apatb_hls_sobel_hw(i32 %W, i32 %H, [16384 x i32]* %img_in_copy, [16384 x i8]* %img_out_copy)
  call void @copy_back([16384 x %struct.pixel_t]* %0, [16384 x i32]* %img_in_copy, [16384 x i8]* %2, [16384 x i8]* %img_out_copy)
  call void @free(i8* %1)
  tail call void @free(i8* %3)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_in([16384 x %struct.pixel_t]* readonly, [16384 x i32]*, [16384 x i8]* readonly, [16384 x i8]*) unnamed_addr #1 {
entry:
  call fastcc void @onebyonecpy_hls.p0a16384struct.pixel_t([16384 x i32]* %1, [16384 x %struct.pixel_t]* %0)
  call fastcc void @onebyonecpy_hls.p0a16384i8([16384 x i8]* %3, [16384 x i8]* %2)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @onebyonecpy_hls.p0a16384struct.pixel_t([16384 x i32]* %dst, [16384 x %struct.pixel_t]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [16384 x i32]* %dst, null
  %1 = icmp eq [16384 x %struct.pixel_t]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @arraycpy_hls.p0a16384struct.pixel_t([16384 x i32]* nonnull %dst, [16384 x %struct.pixel_t]* nonnull %src, i64 16384)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a16384struct.pixel_t([16384 x i32]* %dst, [16384 x %struct.pixel_t]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [16384 x %struct.pixel_t]* %src, null
  %1 = icmp eq [16384 x i32]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond9 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond9, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx10 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.01 = getelementptr [16384 x %struct.pixel_t], [16384 x %struct.pixel_t]* %src, i64 0, i64 %for.loop.idx10, i32 0
  %3 = getelementptr [16384 x i32], [16384 x i32]* %dst, i64 0, i64 %for.loop.idx10
  %4 = load i8, i8* %src.addr.01, align 1
  %5 = load i32, i32* %3, align 1
  %6 = zext i8 %4 to i32
  %7 = and i32 %5, -256
  %.partset3 = or i32 %7, %6
  store i32 %.partset3, i32* %3, align 1
  %src.addr.13 = getelementptr [16384 x %struct.pixel_t], [16384 x %struct.pixel_t]* %src, i64 0, i64 %for.loop.idx10, i32 1
  %8 = load i8, i8* %src.addr.13, align 1
  %9 = zext i8 %8 to i32
  %10 = shl i32 %9, 8
  %11 = and i32 %.partset3, -65281
  %.partset2 = or i32 %11, %10
  store i32 %.partset2, i32* %3, align 1
  %src.addr.25 = getelementptr [16384 x %struct.pixel_t], [16384 x %struct.pixel_t]* %src, i64 0, i64 %for.loop.idx10, i32 2
  %12 = load i8, i8* %src.addr.25, align 1
  %13 = zext i8 %12 to i32
  %14 = shl i32 %13, 16
  %15 = and i32 %.partset2, -16711681
  %.partset1 = or i32 %15, %14
  store i32 %.partset1, i32* %3, align 1
  %src.addr.37 = getelementptr [16384 x %struct.pixel_t], [16384 x %struct.pixel_t]* %src, i64 0, i64 %for.loop.idx10, i32 3
  %16 = load i8, i8* %src.addr.37, align 1
  %17 = zext i8 %16 to i32
  %18 = shl i32 %17, 24
  %19 = and i32 %.partset1, 16777215
  %.partset = or i32 %19, %18
  store i32 %.partset, i32* %3, align 1
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx10, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @onebyonecpy_hls.p0a16384i8([16384 x i8]* %dst, [16384 x i8]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [16384 x i8]* %dst, null
  %1 = icmp eq [16384 x i8]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @arraycpy_hls.p0a16384i8([16384 x i8]* nonnull %dst, [16384 x i8]* nonnull %src, i64 16384)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a16384i8([16384 x i8]* %dst, [16384 x i8]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [16384 x i8]* %src, null
  %1 = icmp eq [16384 x i8]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %dst.addr = getelementptr [16384 x i8], [16384 x i8]* %dst, i64 0, i64 %for.loop.idx2
  %src.addr = getelementptr [16384 x i8], [16384 x i8]* %src, i64 0, i64 %for.loop.idx2
  %3 = load i8, i8* %src.addr, align 1
  store i8 %3, i8* %dst.addr, align 1
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_out([16384 x %struct.pixel_t]*, [16384 x i32]* readonly, [16384 x i8]*, [16384 x i8]* readonly) unnamed_addr #4 {
entry:
  call fastcc void @onebyonecpy_hls.p0a16384struct.pixel_t.13([16384 x %struct.pixel_t]* %0, [16384 x i32]* %1)
  call fastcc void @onebyonecpy_hls.p0a16384i8([16384 x i8]* %2, [16384 x i8]* %3)
  ret void
}

declare i8* @malloc(i64) local_unnamed_addr

declare void @free(i8*) local_unnamed_addr

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @onebyonecpy_hls.p0a16384struct.pixel_t.13([16384 x %struct.pixel_t]* %dst, [16384 x i32]* readonly %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [16384 x %struct.pixel_t]* %dst, null
  %1 = icmp eq [16384 x i32]* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @arraycpy_hls.p0a16384struct.pixel_t.16([16384 x %struct.pixel_t]* nonnull %dst, [16384 x i32]* nonnull %src, i64 16384)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @arraycpy_hls.p0a16384struct.pixel_t.16([16384 x %struct.pixel_t]* %dst, [16384 x i32]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [16384 x i32]* %src, null
  %1 = icmp eq [16384 x %struct.pixel_t]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond9 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond9, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx10 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %3 = getelementptr [16384 x i32], [16384 x i32]* %src, i64 0, i64 %for.loop.idx10
  %dst.addr.02 = getelementptr [16384 x %struct.pixel_t], [16384 x %struct.pixel_t]* %dst, i64 0, i64 %for.loop.idx10, i32 0
  %4 = load i32, i32* %3, align 1
  %.partselect3 = trunc i32 %4 to i8
  store i8 %.partselect3, i8* %dst.addr.02, align 1
  %dst.addr.14 = getelementptr [16384 x %struct.pixel_t], [16384 x %struct.pixel_t]* %dst, i64 0, i64 %for.loop.idx10, i32 1
  %5 = load i32, i32* %3, align 1
  %6 = lshr i32 %5, 8
  %.partselect2 = trunc i32 %6 to i8
  store i8 %.partselect2, i8* %dst.addr.14, align 1
  %dst.addr.26 = getelementptr [16384 x %struct.pixel_t], [16384 x %struct.pixel_t]* %dst, i64 0, i64 %for.loop.idx10, i32 2
  %7 = load i32, i32* %3, align 1
  %8 = lshr i32 %7, 16
  %.partselect1 = trunc i32 %8 to i8
  store i8 %.partselect1, i8* %dst.addr.26, align 1
  %dst.addr.38 = getelementptr [16384 x %struct.pixel_t], [16384 x %struct.pixel_t]* %dst, i64 0, i64 %for.loop.idx10, i32 3
  %9 = load i32, i32* %3, align 1
  %10 = lshr i32 %9, 24
  %.partselect = trunc i32 %10 to i8
  store i8 %.partselect, i8* %dst.addr.38, align 1
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx10, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

declare void @apatb_hls_sobel_hw(i32, i32, [16384 x i32]*, [16384 x i8]*)

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_back([16384 x %struct.pixel_t]*, [16384 x i32]* readonly, [16384 x i8]*, [16384 x i8]* readonly) unnamed_addr #4 {
entry:
  call fastcc void @onebyonecpy_hls.p0a16384i8([16384 x i8]* %2, [16384 x i8]* %3)
  ret void
}

declare void @hls_sobel_hw_stub(i32, i32, %struct.pixel_t* noalias nocapture nonnull readonly, i8* noalias nocapture nonnull)

define void @hls_sobel_hw_stub_wrapper(i32, i32, [16384 x i32]*, [16384 x i8]*) #5 {
entry:
  %4 = call i8* @malloc(i64 65536)
  %5 = bitcast i8* %4 to [16384 x %struct.pixel_t]*
  call void @copy_out([16384 x %struct.pixel_t]* %5, [16384 x i32]* %2, [16384 x i8]* null, [16384 x i8]* %3)
  %6 = bitcast [16384 x %struct.pixel_t]* %5 to %struct.pixel_t*
  %7 = bitcast [16384 x i8]* %3 to i8*
  call void @hls_sobel_hw_stub(i32 %0, i32 %1, %struct.pixel_t* %6, i8* %7)
  call void @copy_in([16384 x %struct.pixel_t]* %5, [16384 x i32]* %2, [16384 x i8]* null, [16384 x i8]* %3)
  call void @free(i8* %4)
  ret void
}

attributes #0 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #1 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyin" }
attributes #2 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #3 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="arraycpy_hls" }
attributes #4 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyout" }
attributes #5 = { "fpga.wrapper.func"="stub" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1}
!llvm.module.flags = !{!2, !3, !4}
!blackbox_cfg = !{!5}

!0 = !{!"AMD/Xilinx clang version 16.0.6"}
!1 = !{!"clang version 7.0.0 "}
!2 = !{i32 2, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{}
