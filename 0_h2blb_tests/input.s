	.file	"input.ll"
	.text
	.globl	load_i16x2                      // -- Begin function load_i16x2
	.p2align	2
	.type	load_i16x2,@function
load_i16x2:                             // @load_i16x2
	.cfi_startproc
// %bb.0:
	ldrh	w8, [x0]
	ldrh	w9, [x0, #2]
	ldrh	w10, [x0, #4]
	ldrh	w11, [x0, #6]
	add	w8, w9, w8
	add	w9, w11, w10
	add	w0, w8, w9
	ret
.Lfunc_end0:
	.size	load_i16x2, .Lfunc_end0-load_i16x2
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
