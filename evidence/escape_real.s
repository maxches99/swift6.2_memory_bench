	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 26, 0	sdk_version 26, 2
	.globl	_main
	.p2align	2
_main:
	adrp	x8, _$s11escape_real11globalStoreSaySiGvp@PAGE
Lloh0:
	adrp	x9, __swiftEmptyArrayStorage@GOTPAGE
Lloh1:
	ldr	x9, [x9, __swiftEmptyArrayStorage@GOTPAGEOFF]
	str	x9, [x8, _$s11escape_real11globalStoreSaySiGvp@PAGEOFF]
	mov	w0, #0
	ret
	.loh AdrpLdrGot	Lloh0, Lloh1

	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0
lCPI1_0:
	.quad	4
	.quad	8
lCPI1_1:
	.quad	1
	.quad	2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_$s11escape_real17arrayTrulyEscapesyySiF
	.p2align	2
_$s11escape_real17arrayTrulyEscapesyySiF:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
Lloh2:
	adrp	x0, _$ss23_ContiguousArrayStorageCySiGMd@PAGE
Lloh3:
	add	x0, x0, _$ss23_ContiguousArrayStorageCySiGMd@PAGEOFF
Lloh4:
	adrp	x1, _$ss23_ContiguousArrayStorageCySiGMR@PAGE
Lloh5:
	add	x1, x1, _$ss23_ContiguousArrayStorageCySiGMR@PAGEOFF
	bl	___swift_instantiateConcreteTypeFromMangledNameV2
	mov	w1, #64
	mov	w2, #7
	bl	_swift_allocObject
	mov	x20, x0
Lloh6:
	adrp	x8, lCPI1_0@PAGE
Lloh7:
	ldr	q0, [x8, lCPI1_0@PAGEOFF]
	str	q0, [x0, #16]
	str	x19, [x0, #32]
	dup.2d	v0, x19
Lloh8:
	adrp	x8, lCPI1_1@PAGE
Lloh9:
	ldr	q1, [x8, lCPI1_1@PAGEOFF]
	add.2d	v0, v0, v1
	stur	q0, [x0, #40]
	add	x8, x19, #3
	str	x8, [x0, #56]
Lloh10:
	adrp	x19, _$s11escape_real11globalStoreSaySiGvp@PAGE
Lloh11:
	add	x19, x19, _$s11escape_real11globalStoreSaySiGvp@PAGEOFF
	add	x1, sp, #8
	mov	x0, x19
	mov	w2, #1
	mov	x3, #0
	bl	_swift_beginAccess
	ldr	x0, [x19]
	str	x20, [x19]
	bl	_swift_bridgeObjectRelease
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdrp	Lloh6, Lloh8
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh2, Lloh3

	.private_extern	___swift_instantiateConcreteTypeFromMangledNameV2
	.globl	___swift_instantiateConcreteTypeFromMangledNameV2
	.weak_def_can_be_hidden	___swift_instantiateConcreteTypeFromMangledNameV2
	.p2align	2
___swift_instantiateConcreteTypeFromMangledNameV2:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
	ldr	x0, [x0]
	and	x8, x0, #0x1
	cmp	x0, #0
	ccmp	x8, #0, #0, ne
	b.eq	LBB2_2
	ldr	x9, [x1]
	asr	x8, x9, #32
	add	x0, x1, w9, sxtw
	mov	x1, x8
	mov	x2, #0
	mov	x3, #0
	bl	_swift_getTypeByMangledNameInContext2
	str	x0, [x19]
LBB2_2:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0
lCPI3_0:
	.quad	4
	.quad	8
lCPI3_1:
	.quad	1
	.quad	2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_$s11escape_real13arrayReturnedySaySiGSiF
	.p2align	2
_$s11escape_real13arrayReturnedySaySiGSiF:
	stp	x20, x19, [sp, #-32]!
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	mov	x19, x0
Lloh12:
	adrp	x0, _$ss23_ContiguousArrayStorageCySiGMd@PAGE
Lloh13:
	add	x0, x0, _$ss23_ContiguousArrayStorageCySiGMd@PAGEOFF
Lloh14:
	adrp	x1, _$ss23_ContiguousArrayStorageCySiGMR@PAGE
Lloh15:
	add	x1, x1, _$ss23_ContiguousArrayStorageCySiGMR@PAGEOFF
	bl	___swift_instantiateConcreteTypeFromMangledNameV2
	mov	w1, #64
	mov	w2, #7
	bl	_swift_allocObject
Lloh16:
	adrp	x8, lCPI3_0@PAGE
Lloh17:
	ldr	q0, [x8, lCPI3_0@PAGEOFF]
	str	q0, [x0, #16]
	str	x19, [x0, #32]
	dup.2d	v0, x19
Lloh18:
	adrp	x8, lCPI3_1@PAGE
Lloh19:
	ldr	q1, [x8, lCPI3_1@PAGEOFF]
	add.2d	v0, v0, v1
	stur	q0, [x0, #40]
	add	x8, x19, #3
	str	x8, [x0, #56]
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpAdrp	Lloh16, Lloh18
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpAdd	Lloh14, Lloh15
	.loh AdrpAdd	Lloh12, Lloh13

	.globl	_$s11escape_real11globalStoreSaySiGvp
.zerofill __DATA,__common,_$s11escape_real11globalStoreSaySiGvp,8,3
	.private_extern	"_symbolic _____ySiG s23_ContiguousArrayStorageC"
	.section	__TEXT,__swift5_typeref
	.globl	"_symbolic _____ySiG s23_ContiguousArrayStorageC"
	.weak_definition	"_symbolic _____ySiG s23_ContiguousArrayStorageC"
	.p2align	1, 0x0
"_symbolic _____ySiG s23_ContiguousArrayStorageC":
	.byte	2
Ltmp0:
	.long	_$ss23_ContiguousArrayStorageCMn@GOT-Ltmp0
	.ascii	"ySiG"
	.byte	0

	.private_extern	_$ss23_ContiguousArrayStorageCySiGMd
	.section	__DATA,__data
	.globl	_$ss23_ContiguousArrayStorageCySiGMd
	.weak_definition	_$ss23_ContiguousArrayStorageCySiGMd
	.p2align	3, 0x0
_$ss23_ContiguousArrayStorageCySiGMd:
	.space	8

	.private_extern	_$ss23_ContiguousArrayStorageCySiGMR
	.section	__TEXT,__const
	.globl	_$ss23_ContiguousArrayStorageCySiGMR
	.weak_definition	_$ss23_ContiguousArrayStorageCySiGMR
	.p2align	3, 0x0
_$ss23_ContiguousArrayStorageCySiGMR:
	.long	"_symbolic _____ySiG s23_ContiguousArrayStorageC"-_$ss23_ContiguousArrayStorageCySiGMR
	.long	9

	.section	__TEXT,__swift5_entry,regular,no_dead_strip
	.p2align	2, 0x0
l_entry_point:
	.long	_main-l_entry_point
	.long	0

	.private_extern	___swift_reflection_version
	.section	__TEXT,__const
	.globl	___swift_reflection_version
	.weak_definition	___swift_reflection_version
	.p2align	1, 0x0
___swift_reflection_version:
	.short	3

	.no_dead_strip	l_entry_point
	.no_dead_strip	_$s11escape_real11globalStoreSaySiGvp
	.no_dead_strip	_$s11escape_real13arrayReturnedySaySiGSiF
	.no_dead_strip	_$s11escape_real17arrayTrulyEscapesyySiF
	.no_dead_strip	___swift_reflection_version
	.no_dead_strip	_main
	.linker_option "-lswift_Concurrency"
	.linker_option "-lswiftCore"
	.linker_option "-lswift_StringProcessing"
	.linker_option "-lobjc"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	100796224

.subsections_via_symbols
