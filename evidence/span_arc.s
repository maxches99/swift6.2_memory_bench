	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 26, 0	sdk_version 26, 2
	.globl	_main
	.p2align	2
_main:
	mov	w0, #0
	ret

	.globl	_$s8span_arc3BoxC1vSivg
	.p2align	2
_$s8span_arc3BoxC1vSivg:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	add	x0, x20, #16
	add	x1, sp, #8
	mov	x2, #0
	mov	x3, #0
	bl	_swift_beginAccess
	ldr	x0, [x20, #16]
	ldp	x29, x30, [sp, #32]
	add	sp, sp, #48
	ret

	.globl	_$s8span_arc3BoxC1vSivs
	.p2align	2
_$s8span_arc3BoxC1vSivs:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
	add	x0, x20, #16
	add	x1, sp, #8
	mov	w2, #1
	mov	x3, #0
	bl	_swift_beginAccess
	str	x19, [x20, #16]
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret

	.globl	_$s8span_arc3BoxC1vSivM
	.p2align	2
_$s8span_arc3BoxC1vSivM:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
	mov	x1, x0
	add	x0, x20, #16
	mov	w2, #33
	mov	x3, #0
	bl	_swift_beginAccess
Lloh0:
	adrp	x0, _$s8span_arc3BoxC1vSivM.resume.0@PAGE
Lloh1:
	add	x0, x0, _$s8span_arc3BoxC1vSivM.resume.0@PAGEOFF
	add	x1, x20, #16
	ldp	x29, x30, [sp], #16
	ret
	.loh AdrpAdd	Lloh0, Lloh1

	.p2align	2
_$s8span_arc3BoxC1vSivM.resume.0:
	b	_swift_endAccess

	.globl	_$s8span_arc3BoxCyACSicfC
	.p2align	2
_$s8span_arc3BoxCyACSicfC:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	mov	x0, x20
	mov	w1, #24
	mov	w2, #7
	bl	_swift_allocObject
	str	x19, [x0, #16]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

	.globl	_$s8span_arc3BoxCyACSicfc
	.p2align	2
_$s8span_arc3BoxCyACSicfc:
	str	x0, [x20, #16]
	mov	x0, x20
	ret

	.globl	_$s8span_arc3BoxCfd
	.p2align	2
_$s8span_arc3BoxCfd:
	mov	x0, x20
	ret

	.globl	_$s8span_arc3BoxCfD
	.p2align	2
_$s8span_arc3BoxCfD:
	mov	x0, x20
	mov	w1, #24
	mov	w2, #7
	b	_swift_deallocClassInstance

	.globl	_$s8span_arc8sumArrayySiSayAA3BoxCGF
	.p2align	2
_$s8span_arc8sumArrayySiSayAA3BoxCGF:
	.cfi_startproc
	sub	sp, sp, #96
	stp	x24, x23, [sp, #32]
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x21, x0
	lsr	x8, x0, #62
	cbnz	x8, LBB9_12
	and	x8, x21, #0xffffffffffffff8
	ldr	x19, [x8, #16]
	cbz	x19, LBB9_13
LBB9_2:
	cmp	x19, #1
	b.lt	LBB9_15
	tst	x21, #0xc000000000000001
	b.eq	LBB9_7
	mov	x20, #0
	mov	x22, #0
LBB9_5:
	mov	x0, x22
	mov	x1, x21
	bl	_$ss12_ArrayBufferV19_getElementSlowPathyyXlSiFyXl_Ts5
	mov	x23, x0
	add	x0, x0, #16
	add	x1, sp, #8
	mov	x2, #0
	mov	x3, #0
	bl	_swift_beginAccess
	ldr	x24, [x23, #16]
	mov	x0, x23
	bl	_swift_unknownObjectRelease
	adds	x20, x20, x24
	b.vs	LBB9_10
	add	x22, x22, #1
	cmp	x19, x22
	b.ne	LBB9_5
	b	LBB9_14
LBB9_7:
	mov	x20, #0
	add	x21, x21, #32
LBB9_8:
	ldr	x22, [x21]
	add	x0, x22, #16
	add	x1, sp, #8
	mov	x2, #0
	mov	x3, #0
	bl	_swift_beginAccess
	ldr	x8, [x22, #16]
	adds	x20, x20, x8
	b.vs	LBB9_11
	add	x21, x21, #8
	subs	x19, x19, #1
	b.ne	LBB9_8
	b	LBB9_14
LBB9_10:
	; InlineAsm Start
	; InlineAsm End
	brk	#0x1
LBB9_11:
	; InlineAsm Start
	; InlineAsm End
	brk	#0x1
LBB9_12:
	and	x8, x21, #0xffffffffffffff8
	cmp	x21, #0
	csel	x0, x8, x21, ge
	bl	_$ss18_CocoaArrayWrapperV8endIndexSivg
	mov	x19, x0
	cbnz	x19, LBB9_2
LBB9_13:
	mov	x20, #0
LBB9_14:
	mov	x0, x20
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x24, x23, [sp, #32]
	add	sp, sp, #96
	ret
LBB9_15:
	; InlineAsm Start
	; InlineAsm End
	brk	#0x1
	.cfi_endproc

	.globl	_$s8span_arc7sumSpanySis0D0VyAA3BoxCGF
	.p2align	2
_$s8span_arc7sumSpanySis0D0VyAA3BoxCGF:
	.cfi_startproc
	sub	sp, sp, #80
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	tbnz	x1, #63, LBB10_8
	mov	x19, x1
	cbz	x1, LBB10_5
	mov	x20, x0
	mov	x21, #0
LBB10_3:
	ldr	x22, [x20]
	add	x0, x22, #16
	add	x1, sp, #8
	mov	x2, #0
	mov	x3, #0
	bl	_swift_beginAccess
	ldr	x8, [x22, #16]
	adds	x21, x21, x8
	b.vs	LBB10_7
	add	x20, x20, #8
	subs	x19, x19, #1
	b.ne	LBB10_3
	b	LBB10_6
LBB10_5:
	mov	x21, #0
LBB10_6:
	mov	x0, x21
	ldp	x29, x30, [sp, #64]
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	add	sp, sp, #80
	ret
LBB10_7:
	; InlineAsm Start
	; InlineAsm End
	brk	#0x1
LBB10_8:
	; InlineAsm Start
	; InlineAsm End
	brk	#0x1
	.cfi_endproc

	.globl	_$s8span_arc11sumArrayIntySiSaySiGF
	.p2align	2
_$s8span_arc11sumArrayIntySiSaySiGF:
	.cfi_startproc
	ldr	x9, [x0, #16]
	cbz	x9, LBB11_5
	mov	x8, x0
	mov	x0, #0
	add	x8, x8, #32
LBB11_2:
	ldr	x10, [x8], #8
	adds	x0, x0, x10
	b.vs	LBB11_6
	subs	x9, x9, #1
	b.ne	LBB11_2
	ret
LBB11_5:
	mov	x0, #0
	ret
LBB11_6:
	; InlineAsm Start
	; InlineAsm End
	brk	#0x1
	.cfi_endproc

	.globl	_$s8span_arc10sumSpanIntySis0D0VySiGF
	.p2align	2
_$s8span_arc10sumSpanIntySis0D0VySiGF:
	.cfi_startproc
	tbnz	x1, #63, LBB12_6
	mov	x8, #0
	cbz	x1, LBB12_4
LBB12_2:
	ldr	x9, [x0], #8
	adds	x8, x8, x9
	b.vs	LBB12_5
	subs	x1, x1, #1
	b.ne	LBB12_2
LBB12_4:
	mov	x0, x8
	ret
LBB12_5:
	; InlineAsm Start
	; InlineAsm End
	brk	#0x1
LBB12_6:
	; InlineAsm Start
	; InlineAsm End
	brk	#0x1
	.cfi_endproc

	.globl	_$s8span_arc3BoxCMa
	.p2align	2
_$s8span_arc3BoxCMa:
	stp	x29, x30, [sp, #-16]!
	mov	x29, sp
Lloh2:
	adrp	x0, _$s8span_arc3BoxCMf@PAGE+24
Lloh3:
	add	x0, x0, _$s8span_arc3BoxCMf@PAGEOFF+24
	bl	_objc_opt_self
	mov	x1, #0
	ldp	x29, x30, [sp], #16
	ret
	.loh AdrpAdd	Lloh2, Lloh3

	.section	__TEXT,__const
	.globl	_$s8span_arc3BoxC1vSivpMV
	.p2align	2, 0x0
_$s8span_arc3BoxC1vSivpMV:
	.space	4

	.section	__TEXT,__swift5_entry,regular,no_dead_strip
	.p2align	2, 0x0
l_entry_point:
	.long	_main-l_entry_point
	.long	0

	.section	__TEXT,__const
	.globl	_$s8span_arc3BoxC1vSivpWvd
	.p2align	3, 0x0
_$s8span_arc3BoxC1vSivpWvd:
	.quad	16

	.section	__DATA,__data
	.globl	_$s8span_arc3BoxCMm
	.p2align	3, 0x0
_$s8span_arc3BoxCMm:
	.quad	_OBJC_METACLASS_$__TtCs12_SwiftObject
	.quad	_OBJC_METACLASS_$__TtCs12_SwiftObject
	.quad	__objc_empty_cache
	.quad	0
	.quad	__METACLASS_DATA__TtC8span_arc3Box

	.section	__TEXT,__cstring,cstring_literals
	.p2align	4, 0x0
l_.str.17._TtC8span_arc3Box:
	.asciz	"_TtC8span_arc3Box"

	.section	__DATA,__objc_const
	.p2align	3, 0x0
__METACLASS_DATA__TtC8span_arc3Box:
	.long	129
	.long	40
	.long	40
	.long	0
	.quad	0
	.quad	l_.str.17._TtC8span_arc3Box
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__TEXT,__cstring,cstring_literals
l_.str.1.v:
	.asciz	"v"

l_.str.0.:
	.space	1

	.section	__DATA,__objc_const
	.p2align	3, 0x0
__IVARS__TtC8span_arc3Box:
	.long	32
	.long	1
	.quad	_$s8span_arc3BoxC1vSivpWvd
	.quad	l_.str.1.v
	.quad	l_.str.0.
	.long	3
	.long	8

	.p2align	3, 0x0
__DATA__TtC8span_arc3Box:
	.long	128
	.long	16
	.long	24
	.long	0
	.quad	0
	.quad	l_.str.17._TtC8span_arc3Box
	.quad	0
	.quad	0
	.quad	__IVARS__TtC8span_arc3Box
	.quad	0
	.quad	0

	.section	__TEXT,__const
l_.str.8.span_arc:
	.asciz	"span_arc"

	.private_extern	_$s8span_arcMXM
	.section	__TEXT,__constg_swiftt
	.globl	_$s8span_arcMXM
	.weak_definition	_$s8span_arcMXM
	.p2align	2, 0x0
_$s8span_arcMXM:
	.long	0
	.long	0
	.long	(l_.str.8.span_arc-_$s8span_arcMXM)-8

	.section	__TEXT,__const
l_.str.3.Box:
	.asciz	"Box"

	.section	__TEXT,__constg_swiftt
	.globl	_$s8span_arc3BoxCMn
	.p2align	2, 0x0
_$s8span_arc3BoxCMn:
	.long	2147483728
	.long	(_$s8span_arcMXM-_$s8span_arc3BoxCMn)-4
	.long	(l_.str.3.Box-_$s8span_arc3BoxCMn)-8
	.long	(_$s8span_arc3BoxCMa-_$s8span_arc3BoxCMn)-12
	.long	(_$s8span_arc3BoxCMF-_$s8span_arc3BoxCMn)-16
	.long	0
	.long	3
	.long	12
	.long	2
	.long	1
	.long	10
	.long	11
	.long	1
	.long	1
	.long	(_$s8span_arc3BoxCyACSicfC-_$s8span_arc3BoxCMn)-56

	.section	__DATA,__data
	.p2align	3, 0x0
_$s8span_arc3BoxCMf:
	.quad	0
	.quad	_$s8span_arc3BoxCfD
	.quad	_$sBoWV
	.quad	_$s8span_arc3BoxCMm
	.quad	_OBJC_CLASS_$__TtCs12_SwiftObject
	.quad	__objc_empty_cache
	.quad	0
	.quad	__DATA__TtC8span_arc3Box+2
	.long	2
	.long	0
	.long	24
	.short	7
	.short	0
	.long	120
	.long	24
	.quad	_$s8span_arc3BoxCMn
	.quad	0
	.quad	16
	.quad	_$s8span_arc3BoxCyACSicfC

	.private_extern	"_symbolic _____ 8span_arc3BoxC"
	.section	__TEXT,__swift5_typeref
	.globl	"_symbolic _____ 8span_arc3BoxC"
	.weak_definition	"_symbolic _____ 8span_arc3BoxC"
	.p2align	1, 0x0
"_symbolic _____ 8span_arc3BoxC":
	.byte	1
	.long	(_$s8span_arc3BoxCMn-"_symbolic _____ 8span_arc3BoxC")-1
	.byte	0

	.private_extern	"_symbolic Si"
	.globl	"_symbolic Si"
	.weak_definition	"_symbolic Si"
	.p2align	1, 0x0
"_symbolic Si":
	.ascii	"Si"
	.byte	0

	.section	__TEXT,__swift5_reflstr
l___unnamed_1:
	.asciz	"v"

	.section	__TEXT,__swift5_fieldmd
	.p2align	2, 0x0
_$s8span_arc3BoxCMF:
	.long	"_symbolic _____ 8span_arc3BoxC"-_$s8span_arc3BoxCMF
	.long	0
	.short	1
	.short	12
	.long	1
	.long	2
	.long	("_symbolic Si"-_$s8span_arc3BoxCMF)-20
	.long	(l___unnamed_1-_$s8span_arc3BoxCMF)-24

	.section	__TEXT,__swift5_types
	.p2align	2, 0x0
l_$s8span_arc3BoxCHn:
	.long	_$s8span_arc3BoxCMn-l_$s8span_arc3BoxCHn

	.private_extern	___swift_reflection_version
	.section	__TEXT,__const
	.globl	___swift_reflection_version
	.weak_definition	___swift_reflection_version
	.p2align	1, 0x0
___swift_reflection_version:
	.short	3

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0
_objc_classes_$s8span_arc3BoxCN:
	.quad	_$s8span_arc3BoxCN

	.no_dead_strip	l_entry_point
	.no_dead_strip	_$s8span_arc10sumSpanIntySis0D0VySiGF
	.no_dead_strip	_$s8span_arc11sumArrayIntySiSaySiGF
	.no_dead_strip	_$s8span_arc3BoxC1vSivM
	.no_dead_strip	_$s8span_arc3BoxC1vSivg
	.no_dead_strip	_$s8span_arc3BoxC1vSivpMV
	.no_dead_strip	_$s8span_arc3BoxC1vSivpWvd
	.no_dead_strip	_$s8span_arc3BoxC1vSivs
	.no_dead_strip	l_$s8span_arc3BoxCHn
	.no_dead_strip	_$s8span_arc3BoxCMF
	.no_dead_strip	_$s8span_arc3BoxCMa
	.no_dead_strip	_$s8span_arc3BoxCMm
	.no_dead_strip	_$s8span_arc3BoxCMn
	.no_dead_strip	_$s8span_arc3BoxCN
	.no_dead_strip	_$s8span_arc3BoxCfD
	.no_dead_strip	_$s8span_arc3BoxCfd
	.no_dead_strip	_$s8span_arc3BoxCyACSicfC
	.no_dead_strip	_$s8span_arc3BoxCyACSicfCTq
	.no_dead_strip	_$s8span_arc3BoxCyACSicfc
	.no_dead_strip	_$s8span_arc7sumSpanySis0D0VyAA3BoxCGF
	.no_dead_strip	_$s8span_arc8sumArrayySiSayAA3BoxCGF
	.no_dead_strip	___swift_reflection_version
	.no_dead_strip	_main
	.no_dead_strip	_objc_classes_$s8span_arc3BoxCN
	.linker_option "-lswift_Concurrency"
	.linker_option "-lswiftCore"
	.linker_option "-lswift_StringProcessing"
	.linker_option "-lobjc"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	100796224

	.globl	_$s8span_arc3BoxCyACSicfCTq
	.alt_entry	_$s8span_arc3BoxCyACSicfCTq
.set _$s8span_arc3BoxCyACSicfCTq, _$s8span_arc3BoxCMn+52
	.globl	_$s8span_arc3BoxCN
	.alt_entry	_$s8span_arc3BoxCN
.set _$s8span_arc3BoxCN, _$s8span_arc3BoxCMf+24
.subsections_via_symbols
