

// -----// IR Dump Before TileAndBindSubBlock (hivm-bind-sub-block) //----- //
module attributes {dlti.target_system_spec = #dlti.target_system_spec<"NPU" : #hacc.target_device_spec<#dlti.dl_entry<"AI_CORE_COUNT", 28 : i32>, #dlti.dl_entry<"CUBE_CORE_COUNT", 28 : i32>, #dlti.dl_entry<"VECTOR_CORE_COUNT", 56 : i32>, #dlti.dl_entry<"UB_SIZE", 2031616 : i32>, #dlti.dl_entry<"L1_SIZE", 4194304 : i32>, #dlti.dl_entry<"L0A_SIZE", 524288 : i32>, #dlti.dl_entry<"L0B_SIZE", 524288 : i32>, #dlti.dl_entry<"L0C_SIZE", 2097152 : i32>, #dlti.dl_entry<"UB_ALIGN_SIZE", 256 : i32>, #dlti.dl_entry<"L1_ALIGN_SIZE", 256 : i32>, #dlti.dl_entry<"L0C_ALIGN_SIZE", 4096 : i32>, #dlti.dl_entry<"MINIMAL_D_CACHE_SIZE", 262144 : i32>, #dlti.dl_entry<"MAXIMUM_D_CACHE_SIZE", 983040 : i32>, #dlti.dl_entry<"ARCH", "dav-c310">>>, hacc.target = #hacc.target<"Ascend950PR_957c">, hivm.module_core_type = #hivm.module_core_type<MIX>} {
  func.func @_fwd_diag_kernel_mix_aic(%arg0: memref<?xi8> {hacc.arg_type = #hacc.arg_type<sync_block_lock>}, %arg1: memref<?xi8> {hacc.arg_type = #hacc.arg_type<workspace>}, %arg2: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 0 : i32}, %arg3: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 0 : i32}, %arg4: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 0 : i32}, %arg5: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 1 : i32}, %arg6: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 0 : i32}, %arg7: i32, %arg8: i32, %arg9: i32, %arg10: i32, %arg11: i32) attributes {SyncBlockLockArgIdx = 0 : i64, WorkspaceArgIdx = 1 : i64, func_dyn_memref_args = dense<[true, true, true, true, true, true, true, false, false, false, false, false]> : vector<12xi1>, hacc.entry, hacc.function_kind = #hacc.function_kind<DEVICE>, hivm.func_core_type = #hivm.func_core_type<AIC>, hivm.part_of_mix, hivm.vf_mode = #hivm.vf_mode<SIMD>, mix_mode = "mix", parallel_mode = "simd"} {
    %c64 = arith.constant 64 : index
    %c1_i32 = arith.constant 1 : i32
    %true = arith.constant true
    %c2048 = arith.constant 2048 : index
    %c32 = arith.constant 32 : index
    %c0 = arith.constant 0 : index
    %c2048_i32 = arith.constant 2048 : i32
    %c16384_i32 = arith.constant 16384 : i32
    %c0_i32 = arith.constant 0 : i32
    %c64_i32 = arith.constant 64 : i32
    %c256_i32 = arith.constant 256 : i32
    %c32_i32 = arith.constant 32 : i32
    %cst = arith.constant 0.000000e+00 : f32
    hivm.hir.set_ctrl false at ctrl[60]
    hivm.hir.set_ctrl true at ctrl[48]
    %0 = arith.muli %arg9, %arg10 : i32
    %1 = arith.muli %0, %arg11 : i32
    annotation.mark %1 {logical_block_num} : i32
    %2 = hivm.hir.get_block_idx -> i64
    %3 = arith.trunci %2 : i64 to i32
    %4 = arith.divsi %3, %arg11 : i32
    %5 = arith.remsi %4, %arg10 : i32
    %6 = arith.muli %arg11, %arg10 : i32
    %7 = arith.divsi %3, %6 : i32
    %8 = arith.remsi %7, %arg9 : i32
    %9 = tensor.empty() : tensor<32x32xf32>
    %10 = arith.divsi %8, %arg8 : i32
    %11 = arith.remsi %8, %arg8 : i32
    %12 = arith.muli %10, %arg7 : i32
    %13 = arith.muli %12, %c64_i32 : i32
    %14 = arith.muli %11, %c256_i32 : i32
    %15 = arith.muli %11, %c16384_i32 : i32
    %16 = arith.muli %5, %c2048_i32 : i32
    %17 = arith.index_cast %13 : i32 to index
    %18 = arith.index_cast %15 : i32 to index
    %19 = arith.addi %17, %18 : index
    %20 = arith.index_cast %16 : i32 to index
    %21 = arith.addi %19, %20 : index
    hivm.hir.sync_block_set[<CUBE>, <PIPE_MTE1>, <PIPE_S>] flag = 0
    hivm.hir.sync_block_set[<CUBE>, <PIPE_MTE1>, <PIPE_S>] flag = 3
    %reinterpret_cast = memref.reinterpret_cast %arg2 to offset: [%21], sizes: [32, 64], strides: [64, 1] : memref<?xf32> to memref<32x64xf32, strided<[64, 1], offset: ?>>
    %22 = arith.extsi %13 : i32 to i64
    %23 = arith.extsi %15 : i32 to i64
    %24 = arith.addi %22, %23 : i64
    %reinterpret_cast_0 = memref.reinterpret_cast %arg5 to offset: [%21], sizes: [32, 64], strides: [64, 1] : memref<?xf32> to memref<32x64xf32, strided<[64, 1], offset: ?>>
    %25 = arith.muli %5, %c32_i32 : i32
    %alloc = memref.alloc() : memref<32x64xf32>
    %26 = arith.index_cast %14 : i32 to index
    %27 = arith.index_cast %25 : i32 to index
    %28 = arith.addi %27, %c32 : index
    %29 = arith.addi %27, %26 : index
    %30 = arith.addi %28, %26 : index
    %31 = arith.index_cast %arg7 : i32 to index
    %32 = arith.maxsi %29, %31 : index
    %33 = arith.minsi %30, %32 : index
    %34 = arith.subi %33, %29 : index
    %35 = arith.cmpi slt, %34, %c32 : index
    %subview = memref.subview %reinterpret_cast[0, 0] [%34, 64] [1, 1] : memref<32x64xf32, strided<[64, 1], offset: ?>> to memref<?x64xf32, strided<[64, 1], offset: ?>>
    %subview_1 = memref.subview %alloc[0, 0] [%34, 64] [1, 1] : memref<32x64xf32> to memref<?x64xf32, strided<[64, 1]>>
    hivm.hir.load ins(%subview : memref<?x64xf32, strided<[64, 1], offset: ?>>) outs(%subview_1 : memref<?x64xf32, strided<[64, 1]>>) pad_mode = <PadValue> pad_value = %cst : f32 left_padding_num = %c0 : index init_out_buffer = true init_condition = %35 : i1 eviction_policy = <EvictFirst>
    %36 = bufferization.to_tensor %alloc restrict writable : memref<32x64xf32>
    %37 = arith.addi %5, %c1_i32 : i32
    %38 = arith.index_cast %24 : i64 to index
    %39 = tensor.empty() : tensor<32x64xf32>
    %40:3 = scf.for %arg12 = %c0_i32 to %37 step %c1_i32 iter_args(%arg13 = %39, %arg14 = %38, %arg15 = %38) -> (tensor<32x64xf32>, index, index)  : i32 {
      %reinterpret_cast_3 = memref.reinterpret_cast %arg4 to offset: [%arg15], sizes: [32, 64], strides: [64, 1] : memref<?xf32> to memref<32x64xf32, strided<[64, 1], offset: ?>>
      %41 = arith.muli %arg12, %c32_i32 : i32
      %alloc_4 = memref.alloc() : memref<64x32xf32, #hivm.address_space<ub>>
      annotation.mark %alloc_4 {effects = ["write", "read"], hivm.tightly_coupled_buffer = #hivm.tightly_coupled_buffer<0>} : memref<64x32xf32, #hivm.address_space<ub>>
      %memspacecast = memref.memory_space_cast %alloc_4 : memref<64x32xf32, #hivm.address_space<ub>> to memref<64x32xf32>
      %42 = arith.index_cast %41 : i32 to index
      %43 = arith.addi %42, %c32 : index
      %44 = arith.addi %42, %26 : index
      %45 = arith.addi %43, %26 : index
      %46 = arith.maxsi %44, %31 : index
      %47 = arith.minsi %45, %46 : index
      %48 = arith.subi %47, %44 : index
      %49 = arith.cmpi slt, %48, %c32 : index
      annotation.mark %memspacecast {MayImplicitTransposeWithLastAxis} : memref<64x32xf32>
      %50 = bufferization.to_tensor %memspacecast restrict writable : memref<64x32xf32>
      annotation.mark %50 {MayImplicitTransposeWithLastAxis} : tensor<64x32xf32>
      %alloc_5 = memref.alloc() : memref<32x64xf32>
      %subview_6 = memref.subview %reinterpret_cast_3[0, 0] [%48, 64] [1, 1] : memref<32x64xf32, strided<[64, 1], offset: ?>> to memref<?x64xf32, strided<[64, 1], offset: ?>>
      %subview_7 = memref.subview %alloc_5[0, 0] [%48, 64] [1, 1] : memref<32x64xf32> to memref<?x64xf32, strided<[64, 1]>>
      hivm.hir.load ins(%subview_6 : memref<?x64xf32, strided<[64, 1], offset: ?>>) outs(%subview_7 : memref<?x64xf32, strided<[64, 1]>>) pad_mode = <PadValue> pad_value = %cst : f32 left_padding_num = %c0 : index init_out_buffer = true init_condition = %49 : i1 eviction_policy = <EvictFirst>
      %51 = bufferization.to_tensor %alloc_5 restrict writable : memref<32x64xf32>
      %52 = tensor.empty() : tensor<32x32xf32>
      %expanded = tensor.expand_shape %50 [[0], [1, 2]] output_shape [64, 4, 8] : tensor<64x32xf32> into tensor<64x4x8xf32>
      annotation.mark %expanded {tiling_dim_mapping = {"1" = 1 : index}} : tensor<64x4x8xf32>
      %53 = tensor.empty() : tensor<4x64x8xf32>
      %expanded_8 = tensor.expand_shape %53 [[0], [1, 2], [3]] output_shape [4, 4, 16, 8] : tensor<4x64x8xf32> into tensor<4x4x16x8xf32>
      annotation.mark %expanded_8 {tiling_dim_mapping = {"1" = 1 : index}} : tensor<4x4x16x8xf32>
      %alloc_9 = memref.alloc() : memref<4x4x16x8xf32, #hivm.address_space<cbuf>>
      annotation.mark %alloc_9 {effects = ["write", "read"], hivm.tightly_coupled_buffer = #hivm.tightly_coupled_buffer<1>} : memref<4x4x16x8xf32, #hivm.address_space<cbuf>>
      %memspacecast_10 = memref.memory_space_cast %alloc_9 : memref<4x4x16x8xf32, #hivm.address_space<cbuf>> to memref<4x4x16x8xf32>
      %54 = bufferization.to_tensor %memspacecast_10 restrict writable : memref<4x4x16x8xf32>
      hivm.hir.sync_block_wait[<CUBE>, <PIPE_MTE3>, <PIPE_S>] flag = 1
      %55 = hivm.hir.mmadL1 {already_set_real_mkn, fixpipe_already_inserted = true} ins(%36, %54, %true, %c32, %c64, %c32 : tensor<32x64xf32>, tensor<4x4x16x8xf32>, i1, index, index, index) outs(%52 : tensor<32x32xf32>) -> tensor<32x32xf32>
      hivm.hir.sync_block_set[<CUBE>, <PIPE_MTE1>, <PIPE_S>] flag = 0
      %alloc_11 = memref.alloc() : memref<32x32xf32, #hivm.address_space<ub>>
      annotation.mark %alloc_11 {effects = ["write", "read"], hivm.tightly_coupled_buffer = #hivm.tightly_coupled_buffer<2>} : memref<32x32xf32, #hivm.address_space<ub>>
      hivm.hir.sync_block_wait[<CUBE>, <PIPE_V>, <PIPE_S>] flag = 2
      hivm.hir.fixpipe {dma_mode = #hivm.dma_mode<nz2nd>} ins(%55 : tensor<32x32xf32>) outs(%alloc_11 : memref<32x32xf32, #hivm.address_space<ub>>)
      hivm.hir.sync_block_set[<CUBE>, <PIPE_FIX>, <PIPE_S>] flag = 1
      %56 = arith.cmpi eq, %arg12, %c0_i32 : i32
      %expanded_12 = tensor.expand_shape %9 [[0], [1, 2]] output_shape [32, 4, 8] : tensor<32x32xf32> into tensor<32x4x8xf32>
      annotation.mark %expanded_12 {tiling_dim_mapping = {"1" = 1 : index}} : tensor<32x4x8xf32>
      %57 = tensor.empty() : tensor<4x32x8xf32>
      %expanded_13 = tensor.expand_shape %57 [[0], [1, 2], [3]] output_shape [4, 2, 16, 8] : tensor<4x32x8xf32> into tensor<4x2x16x8xf32>
      annotation.mark %expanded_13 {tiling_dim_mapping = {"1" = 1 : index}} : tensor<4x2x16x8xf32>
      %alloc_14 = memref.alloc() : memref<4x2x16x8xf32, #hivm.address_space<cbuf>>
      annotation.mark %alloc_14 {effects = ["write", "read"], hivm.tightly_coupled_buffer = #hivm.tightly_coupled_buffer<3>} : memref<4x2x16x8xf32, #hivm.address_space<cbuf>>
      %memspacecast_15 = memref.memory_space_cast %alloc_14 : memref<4x2x16x8xf32, #hivm.address_space<cbuf>> to memref<4x2x16x8xf32>
      %58 = bufferization.to_tensor %memspacecast_15 restrict writable : memref<4x2x16x8xf32>
      hivm.hir.sync_block_wait[<CUBE>, <PIPE_MTE3>, <PIPE_S>] flag = 1
      %59 = hivm.hir.mmadL1 {already_set_real_mkn, fixpipe_already_inserted = true} ins(%58, %51, %56, %c32, %c32, %c64 : tensor<4x2x16x8xf32>, tensor<32x64xf32>, i1, index, index, index) outs(%arg13 : tensor<32x64xf32>) -> tensor<32x64xf32>
      hivm.hir.sync_block_set[<CUBE>, <PIPE_MTE1>, <PIPE_S>] flag = 3
      %60 = arith.addi %arg14, %c2048 : index
      %61 = arith.addi %arg15, %c2048 : index
      scf.yield %59, %60, %61 : tensor<32x64xf32>, index, index
    }
    %extracted_slice = tensor.extract_slice %40#0[0, 0] [%34, 64] [1, 1] : tensor<32x64xf32> to tensor<?x64xf32>
    %subview_2 = memref.subview %reinterpret_cast_0[0, 0] [%34, 64] [1, 1] : memref<32x64xf32, strided<[64, 1], offset: ?>> to memref<?x64xf32, strided<[64, 1], offset: ?>>
    hivm.hir.fixpipe {dma_mode = #hivm.dma_mode<nz2nd>} ins(%extracted_slice : tensor<?x64xf32>) outs(%subview_2 : memref<?x64xf32, strided<[64, 1], offset: ?>>)
    hivm.hir.sync_block_wait[<CUBE>, <PIPE_V>, <PIPE_S>] flag = 2
    return
  }
  func.func @_fwd_diag_kernel_mix_aiv(%arg0: memref<?xi8> {hacc.arg_type = #hacc.arg_type<sync_block_lock>}, %arg1: memref<?xi8> {hacc.arg_type = #hacc.arg_type<workspace>}, %arg2: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 0 : i32}, %arg3: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 0 : i32}, %arg4: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 0 : i32}, %arg5: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 1 : i32}, %arg6: memref<?xf32> {tt.divisibility = 16 : i32, tt.tensor_kind = 0 : i32}, %arg7: i32, %arg8: i32, %arg9: i32, %arg10: i32, %arg11: i32) attributes {SyncBlockLockArgIdx = 0 : i64, WorkspaceArgIdx = 1 : i64, func_dyn_memref_args = dense<[true, true, true, true, true, true, true, false, false, false, false, false]> : vector<12xi1>, hacc.entry, hacc.function_kind = #hacc.function_kind<DEVICE>, hivm.func_core_type = #hivm.func_core_type<AIV>, hivm.part_of_mix, hivm.vf_mode = #hivm.vf_mode<SIMD>, mix_mode = "mix", parallel_mode = "simd"} {
    %c1_i32 = arith.constant 1 : i32
    %cst = arith.constant -1.000000e+00 : f32
    %c1 = arith.constant 1 : index
    %c2048 = arith.constant 2048 : index
    %c32 = arith.constant 32 : index
    %c0 = arith.constant 0 : index
    %c16384_i32 = arith.constant 16384 : i32
    %cst_0 = arith.constant 0xFF800000 : f32
    %c0_i32 = arith.constant 0 : i32
    %c4_i32 = arith.constant 4 : i32
    %c64_i32 = arith.constant 64 : i32
    %c256_i32 = arith.constant 256 : i32
    %c32_i32 = arith.constant 32 : i32
    %cst_1 = arith.constant 0.000000e+00 : f32
    hivm.hir.set_ctrl false at ctrl[60]
    hivm.hir.set_ctrl true at ctrl[48]
    %0 = arith.muli %arg9, %arg10 : i32
    %1 = arith.muli %0, %arg11 : i32
    annotation.mark %1 {logical_block_num} : i32
    %2 = hivm.hir.get_block_idx -> i64
    %3 = arith.trunci %2 : i64 to i32
    %4 = arith.divsi %3, %arg11 : i32
    %5 = arith.remsi %4, %arg10 : i32
    %6 = arith.muli %arg11, %arg10 : i32
    %7 = arith.divsi %3, %6 : i32
    %8 = arith.remsi %7, %arg9 : i32
    %9 = tensor.empty() : tensor<32x32xi32>
    %10 = tensor.empty() : tensor<32x32xf32>
    %11 = arith.divsi %8, %arg8 : i32
    %12 = arith.remsi %8, %arg8 : i32
    %13 = arith.remsi %11, %c4_i32 : i32
    %14 = arith.muli %11, %arg7 : i32
    %15 = arith.muli %14, %c64_i32 : i32
    %16 = arith.muli %12, %c256_i32 : i32
    %17 = arith.muli %12, %c16384_i32 : i32
    %18 = tensor.empty() : tensor<32xi32>
    hivm.hir.sync_block_set[<VECTOR>, <PIPE_V>, <PIPE_S>] flag = 2
    %19 = hivm.hir.varange offset[%c0] strides[%c1] outs(%18 : tensor<32xi32>) -> tensor<32xi32>
    %20 = arith.extsi %15 : i32 to i64
    %21 = arith.extsi %17 : i32 to i64
    %22 = arith.addi %20, %21 : i64
    %23 = arith.index_cast %13 : i32 to index
    %reinterpret_cast = memref.reinterpret_cast %arg6 to offset: [%23], sizes: [1], strides: [1] : memref<?xf32> to memref<1xf32, strided<[1], offset: ?>>
    %24 = memref.load %reinterpret_cast[%c0] : memref<1xf32, strided<[1], offset: ?>>
    %25 = arith.muli %5, %c32_i32 : i32
    %26 = hivm.hir.vadd ins(%19, %25 : tensor<32xi32>, i32) outs(%18 : tensor<32xi32>) -> tensor<32xi32>
    %27 = arith.index_cast %16 : i32 to index
    %28 = arith.index_cast %arg7 : i32 to index
    %29 = arith.addi %5, %c1_i32 : i32
    %expanded = tensor.expand_shape %26 [[0, 1]] output_shape [32, 1] : tensor<32xi32> into tensor<32x1xi32>
    %30 = arith.index_cast %22 : i64 to index
    %31:2 = scf.for %arg12 = %c0_i32 to %29 step %c1_i32 iter_args(%arg13 = %30, %arg14 = %30) -> (index, index)  : i32 {
      %reinterpret_cast_2 = memref.reinterpret_cast %arg3 to offset: [%arg13], sizes: [64, 32], strides: [1, 64] : memref<?xf32> to memref<64x32xf32, strided<[1, 64], offset: ?>>
      %32 = arith.muli %arg12, %c32_i32 : i32
      %33 = hivm.hir.vadd ins(%19, %32 : tensor<32xi32>, i32) outs(%18 : tensor<32xi32>) -> tensor<32xi32>
      %expanded_3 = tensor.expand_shape %33 [[0, 1]] output_shape [1, 32] : tensor<32xi32> into tensor<1x32xi32>
    // %34 = hivm.hir.vbrc ins(%expanded_3 : tensor<1x32xi32>) outs(%9 : tensor<32x32xi32>) broadcast_dims = [0] -> tensor<32x32xi32>
      %34 = hivm.hir.vsub ins(%expanded, %expanded_3 : tensor<32x1xi32>, tensor<1x32xi32>) outs(%9 : tensor<32x32xi32>) broadcast = [0, 1] -> tensor<32x32xi32>
      %35 = hivm.hir.vcast ins(%34 : tensor<32x32xi32>) outs(%10 : tensor<32x32xf32>) -> tensor<32x32xf32>
      %36 = hivm.hir.vmul ins(%35, %24 : tensor<32x32xf32>, f32) outs(%10 : tensor<32x32xf32>) -> tensor<32x32xf32>
      %37 = tensor.empty() : tensor<32x32xi1>
      %38 = hivm.hir.vcmp ins(%34, %c0_i32 : tensor<32x32xi32>, i32) outs(%37 : tensor<32x32xi1>) compare_mode = <ge> -> tensor<32x32xi1>
      %39 = hivm.hir.vmul ins(%36, %cst : tensor<32x32xf32>, f32) outs(%10 : tensor<32x32xf32>) -> tensor<32x32xf32>
      %40 = hivm.hir.vsel ins(%38, %39, %cst_0 : tensor<32x32xi1>, tensor<32x32xf32>, f32) outs(%10 : tensor<32x32xf32>) -> tensor<32x32xf32>
      %41 = hivm.hir.vexp ins(%40 : tensor<32x32xf32>) outs(%10 : tensor<32x32xf32>) -> tensor<32x32xf32>
      %alloc = memref.alloc() : memref<64x32xf32, #hivm.address_space<ub>>
      annotation.mark %alloc {effects = ["write", "read"], hivm.tightly_coupled_buffer = #hivm.tightly_coupled_buffer<0>} : memref<64x32xf32, #hivm.address_space<ub>>
      %memspacecast = memref.memory_space_cast %alloc : memref<64x32xf32, #hivm.address_space<ub>> to memref<64x32xf32>
      %42 = arith.index_cast %32 : i32 to index
      %43 = arith.addi %42, %c32 : index
      %44 = arith.addi %42, %27 : index
      %45 = arith.addi %43, %27 : index
      %46 = arith.maxsi %44, %28 : index
      %47 = arith.minsi %45, %46 : index
      %48 = arith.subi %47, %44 : index
      %49 = arith.cmpi slt, %48, %c32 : index
      %subview = memref.subview %reinterpret_cast_2[0, 0] [64, %48] [1, 1] : memref<64x32xf32, strided<[1, 64], offset: ?>> to memref<64x?xf32, strided<[1, 64], offset: ?>>
      %subview_4 = memref.subview %memspacecast[0, 0] [64, %48] [1, 1] : memref<64x32xf32> to memref<64x?xf32, strided<[32, 1]>>
      hivm.hir.load ins(%subview : memref<64x?xf32, strided<[1, 64], offset: ?>>) outs(%subview_4 : memref<64x?xf32, strided<[32, 1]>>) pad_mode = <PadValue> pad_value = %cst_1 : f32 left_padding_num = %c0 : index init_out_buffer = true init_condition = %49 : i1 eviction_policy = <EvictFirst>
      annotation.mark %memspacecast {MayImplicitTransposeWithLastAxis} : memref<64x32xf32>
      %50 = bufferization.to_tensor %memspacecast restrict writable : memref<64x32xf32>
      annotation.mark %50 {MayImplicitTransposeWithLastAxis} : tensor<64x32xf32>
      %expanded_5 = tensor.expand_shape %50 [[0], [1, 2]] output_shape [64, 4, 8] : tensor<64x32xf32> into tensor<64x4x8xf32>
      annotation.mark %expanded_5 {tiling_dim_mapping = {"1" = 1 : index}} : tensor<64x4x8xf32>
      %51 = tensor.empty() : tensor<4x64x8xf32>
      %52 = hivm.hir.vtranspose ins(%expanded_5 : tensor<64x4x8xf32>) outs(%51 : tensor<4x64x8xf32>) permutation = [1, 0, 2] -> tensor<4x64x8xf32>
      %expanded_6 = tensor.expand_shape %52 [[0], [1, 2], [3]] output_shape [4, 4, 16, 8] : tensor<4x64x8xf32> into tensor<4x4x16x8xf32>
      annotation.mark %expanded_6 {tiling_dim_mapping = {"1" = 1 : index}} : tensor<4x4x16x8xf32>
      %alloc_7 = memref.alloc() : memref<4x4x16x8xf32, #hivm.address_space<cbuf>>
      annotation.mark %alloc_7 {effects = ["write", "read"], hivm.tightly_coupled_buffer = #hivm.tightly_coupled_buffer<1>} : memref<4x4x16x8xf32, #hivm.address_space<cbuf>>
      %memspacecast_8 = memref.memory_space_cast %alloc_7 : memref<4x4x16x8xf32, #hivm.address_space<cbuf>> to memref<4x4x16x8xf32>
      hivm.hir.sync_block_wait[<VECTOR>, <PIPE_MTE1>, <PIPE_S>] flag = 0
      hivm.hir.copy ins(%expanded_6 : tensor<4x4x16x8xf32>) outs(%memspacecast_8 : memref<4x4x16x8xf32>)
      hivm.hir.sync_block_set[<VECTOR>, <PIPE_MTE3>, <PIPE_S>] flag = 1
      %alloc_9 = memref.alloc() : memref<32x32xf32, #hivm.address_space<ub>>
      annotation.mark %alloc_9 {effects = ["write", "read"], hivm.tightly_coupled_buffer = #hivm.tightly_coupled_buffer<2>} : memref<32x32xf32, #hivm.address_space<ub>>
      %memspacecast_10 = memref.memory_space_cast %alloc_9 : memref<32x32xf32, #hivm.address_space<ub>> to memref<32x32xf32>
      %53 = bufferization.to_tensor %memspacecast_10 restrict writable : memref<32x32xf32>
      hivm.hir.sync_block_wait[<VECTOR>, <PIPE_FIX>, <PIPE_S>] flag = 1
      %54 = hivm.hir.vmul ins(%53, %41 : tensor<32x32xf32>, tensor<32x32xf32>) outs(%10 : tensor<32x32xf32>) -> tensor<32x32xf32>
      hivm.hir.sync_block_set[<VECTOR>, <PIPE_V>, <PIPE_S>] flag = 2
      %expanded_11 = tensor.expand_shape %54 [[0], [1, 2]] output_shape [32, 4, 8] : tensor<32x32xf32> into tensor<32x4x8xf32>
      annotation.mark %expanded_11 {tiling_dim_mapping = {"1" = 1 : index}} : tensor<32x4x8xf32>
      %55 = tensor.empty() : tensor<4x32x8xf32>
      %56 = hivm.hir.vtranspose ins(%expanded_11 : tensor<32x4x8xf32>) outs(%55 : tensor<4x32x8xf32>) permutation = [1, 0, 2] -> tensor<4x32x8xf32>
      %expanded_12 = tensor.expand_shape %56 [[0], [1, 2], [3]] output_shape [4, 2, 16, 8] : tensor<4x32x8xf32> into tensor<4x2x16x8xf32>
      annotation.mark %expanded_12 {tiling_dim_mapping = {"1" = 1 : index}} : tensor<4x2x16x8xf32>
      %alloc_13 = memref.alloc() : memref<4x2x16x8xf32, #hivm.address_space<cbuf>>
      annotation.mark %alloc_13 {effects = ["write", "read"], hivm.tightly_coupled_buffer = #hivm.tightly_coupled_buffer<3>} : memref<4x2x16x8xf32, #hivm.address_space<cbuf>>
      %memspacecast_14 = memref.memory_space_cast %alloc_13 : memref<4x2x16x8xf32, #hivm.address_space<cbuf>> to memref<4x2x16x8xf32>
      hivm.hir.sync_block_wait[<VECTOR>, <PIPE_MTE1>, <PIPE_S>] flag = 3
      hivm.hir.copy ins(%expanded_12 : tensor<4x2x16x8xf32>) outs(%memspacecast_14 : memref<4x2x16x8xf32>)
      hivm.hir.sync_block_set[<VECTOR>, <PIPE_MTE3>, <PIPE_S>] flag = 1
      %57 = arith.addi %arg13, %c2048 : index
      %58 = arith.addi %arg14, %c2048 : index
      scf.yield %57, %58 : index, index
    }
    hivm.hir.sync_block_wait[<VECTOR>, <PIPE_MTE1>, <PIPE_S>] flag = 0
    hivm.hir.sync_block_wait[<VECTOR>, <PIPE_MTE1>, <PIPE_S>] flag = 3
    return
  }
}
