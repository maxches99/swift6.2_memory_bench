	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 26, 0	sdk_version 26, 2
	.globl	_main
	.p2align	2
_main:
	adrp	x8, _$s8creation10blackHoleGSivp@PAGE
	str	xzr, [x8, _$s8creation10blackHoleGSivp@PAGEOFF]
	mov	w0, #0
	ret

	.globl	_$s8creation4sinkyySiF
	.p2align	2
_$s8creation4sinkyySiF:
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	mov	x19, x0
Lloh0:
	adrp	x20, _$s8creation10blackHoleGSivp@PAGE
Lloh1:
	add	x20, x20, _$s8creation10blackHoleGSivp@PAGEOFF
	add	x1, sp, #8
	mov	x0, x20
	mov	w2, #1
	mov	x3, #0
	bl	_swift_beginAccess
	ldr	x8, [x20]
	add	x8, x8, x19
	str	x8, [x20]
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret
	.loh AdrpAdd	Lloh0, Lloh1

	.globl	_$s8creation11escapeArrayyySaySiGF
	.p2align	2
_$s8creation11escapeArrayyySaySiGF:
	.cfi_startproc
	ldr	x8, [x0, #16]
	cbz	x8, LBB2_2
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	ldr	x20, [x0, #32]
Lloh2:
	adrp	x19, _$s8creation10blackHoleGSivp@PAGE
Lloh3:
	add	x19, x19, _$s8creation10blackHoleGSivp@PAGEOFF
	add	x1, sp, #8
	mov	x0, x19
	mov	w2, #1
	mov	x3, #0
	bl	_swift_beginAccess
	ldr	x8, [x19]
	add	x8, x8, x20
	str	x8, [x19]
	ldp	x29, x30, [sp, #48]
	ldp	x20, x19, [sp, #32]
	add	sp, sp, #64
	ret
LBB2_2:
	; InlineAsm Start
	; InlineAsm End
	brk	#0x1
	.loh AdrpAdd	Lloh2, Lloh3
	.cfi_endproc

	.globl	_$s8creation15arrayLocalConstyyF
	.p2align	2
_$s8creation15arrayLocalConstyyF:
	mov	x0, #0
	b	_$s8creation4sinkyySiF

	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0
lCPI4_0:
	.quad	4
	.quad	8
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_$s8creation11arrayEscapeyySiF
	.p2align	2
_$s8creation11arrayEscapeyySiF:
	.cfi_startproc
	sub	sp, sp, #96
	stp	x20, x19, [sp, #64]
	stp	x29, x30, [sp, #80]
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh4:
	adrp	x0, _$ss23_ContiguousArrayStorageCySiGMd@PAGE
Lloh5:
	add	x0, x0, _$ss23_ContiguousArrayStorageCySiGMd@PAGEOFF
Lloh6:
	adrp	x1, _$ss23_ContiguousArrayStorageCySiGMR@PAGE
Lloh7:
	add	x1, x1, _$ss23_ContiguousArrayStorageCySiGMR@PAGEOFF
	bl	___swift_instantiateConcreteTypeFromMangledNameV2
	mov	x1, sp
	bl	_swift_initStackObject
	mov	x20, x0
Lloh8:
	adrp	x8, lCPI4_0@PAGE
Lloh9:
	ldr	q0, [x8, lCPI4_0@PAGEOFF]
	str	q0, [x0, #16]
	str	x19, [x0, #32]
	bl	_$s8creation11escapeArrayyySaySiGF
	mov	x0, x20
	bl	_swift_setDeallocating
	ldp	x29, x30, [sp, #80]
	ldp	x20, x19, [sp, #64]
	add	sp, sp, #96
	ret
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.cfi_endproc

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
	b.eq	LBB5_2
	ldr	x9, [x1]
	asr	x8, x9, #32
	add	x0, x1, w9, sxtw
	mov	x1, x8
	mov	x2, #0
	mov	x3, #0
	bl	_swift_getTypeByMangledNameInContext2
	str	x0, [x19]
LBB5_2:
	ldp	x29, x30, [sp, #16]
	ldp	x20, x19, [sp], #32
	ret

	.globl	_$s8creation13inlineRuntimeyySiF
	.p2align	2
_$s8creation13inlineRuntimeyySiF:
	lsl	x8, x0, #1
	add	x0, x8, #3
	b	_$s8creation4sinkyySiF

	.globl	_$s8creation17arrayLocalRuntimeyySiF
	.p2align	2
_$s8creation17arrayLocalRuntimeyySiF:
	b	_$s8creation13inlineRuntimeyySiF

	.globl	_$s8creation10blackHoleGSivp
.zerofill __DATA,__common,_$s8creation10blackHoleGSivp,8,3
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

	.private_extern	__swift_FORCE_LOAD_$_swiftFoundation_$_creation
	.section	__DATA,__const
	.globl	__swift_FORCE_LOAD_$_swiftFoundation_$_creation
	.weak_definition	__swift_FORCE_LOAD_$_swiftFoundation_$_creation
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftFoundation_$_creation:
	.quad	__swift_FORCE_LOAD_$_swiftFoundation

	.private_extern	__swift_FORCE_LOAD_$_swift_Builtin_float_$_creation
	.globl	__swift_FORCE_LOAD_$_swift_Builtin_float_$_creation
	.weak_definition	__swift_FORCE_LOAD_$_swift_Builtin_float_$_creation
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swift_Builtin_float_$_creation:
	.quad	__swift_FORCE_LOAD_$_swift_Builtin_float

	.private_extern	__swift_FORCE_LOAD_$_swiftObjectiveC_$_creation
	.globl	__swift_FORCE_LOAD_$_swiftObjectiveC_$_creation
	.weak_definition	__swift_FORCE_LOAD_$_swiftObjectiveC_$_creation
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftObjectiveC_$_creation:
	.quad	__swift_FORCE_LOAD_$_swiftObjectiveC

	.private_extern	__swift_FORCE_LOAD_$_swiftCoreFoundation_$_creation
	.globl	__swift_FORCE_LOAD_$_swiftCoreFoundation_$_creation
	.weak_definition	__swift_FORCE_LOAD_$_swiftCoreFoundation_$_creation
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftCoreFoundation_$_creation:
	.quad	__swift_FORCE_LOAD_$_swiftCoreFoundation

	.private_extern	__swift_FORCE_LOAD_$_swiftDispatch_$_creation
	.globl	__swift_FORCE_LOAD_$_swiftDispatch_$_creation
	.weak_definition	__swift_FORCE_LOAD_$_swiftDispatch_$_creation
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftDispatch_$_creation:
	.quad	__swift_FORCE_LOAD_$_swiftDispatch

	.private_extern	__swift_FORCE_LOAD_$_swiftXPC_$_creation
	.globl	__swift_FORCE_LOAD_$_swiftXPC_$_creation
	.weak_definition	__swift_FORCE_LOAD_$_swiftXPC_$_creation
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftXPC_$_creation:
	.quad	__swift_FORCE_LOAD_$_swiftXPC

	.private_extern	__swift_FORCE_LOAD_$_swiftIOKit_$_creation
	.globl	__swift_FORCE_LOAD_$_swiftIOKit_$_creation
	.weak_definition	__swift_FORCE_LOAD_$_swiftIOKit_$_creation
	.p2align	3, 0x0
__swift_FORCE_LOAD_$_swiftIOKit_$_creation:
	.quad	__swift_FORCE_LOAD_$_swiftIOKit

	.private_extern	___swift_reflection_version
	.section	__TEXT,__const
	.globl	___swift_reflection_version
	.weak_definition	___swift_reflection_version
	.p2align	1, 0x0
___swift_reflection_version:
	.short	3

	.no_dead_strip	l_entry_point
	.no_dead_strip	_$s8creation10blackHoleGSivp
	.no_dead_strip	_$s8creation11arrayEscapeyySiF
	.no_dead_strip	_$s8creation11escapeArrayyySaySiGF
	.no_dead_strip	_$s8creation13inlineRuntimeyySiF
	.no_dead_strip	_$s8creation15arrayLocalConstyyF
	.no_dead_strip	_$s8creation17arrayLocalRuntimeyySiF
	.no_dead_strip	_$s8creation4sinkyySiF
	.no_dead_strip	___swift_reflection_version
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftCoreFoundation_$_creation
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftDispatch_$_creation
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftFoundation_$_creation
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftIOKit_$_creation
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftObjectiveC_$_creation
	.no_dead_strip	__swift_FORCE_LOAD_$_swiftXPC_$_creation
	.no_dead_strip	__swift_FORCE_LOAD_$_swift_Builtin_float_$_creation
	.no_dead_strip	_main
	.linker_option "-lswiftFoundation"
	.linker_option "-framework", "Foundation"
	.linker_option "-lswiftCore"
	.linker_option "-lswift_DarwinFoundation3"
	.linker_option "-lswift_DarwinFoundation1"
	.linker_option "-lswift_DarwinFoundation2"
	.linker_option "-lswift_StringProcessing"
	.linker_option "-lswift_Concurrency"
	.linker_option "-lswiftSystem"
	.linker_option "-lswiftDarwin"
	.linker_option "-lswift_Builtin_float"
	.linker_option "-lswiftObservation"
	.linker_option "-lswiftObjectiveC"
	.linker_option "-lswiftCoreFoundation"
	.linker_option "-framework", "CoreFoundation"
	.linker_option "-lswiftDispatch"
	.linker_option "-framework", "Combine"
	.linker_option "-framework", "CoreServices"
	.linker_option "-framework", "Security"
	.linker_option "-lswiftXPC"
	.linker_option "-framework", "CFNetwork"
	.linker_option "-framework", "DiskArbitration"
	.linker_option "-lswiftIOKit"
	.linker_option "-framework", "IOKit"
	.linker_option "-lobjc"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	100796224

	.weak_reference __swift_FORCE_LOAD_$_swiftFoundation
	.weak_reference __swift_FORCE_LOAD_$_swift_Builtin_float
	.weak_reference __swift_FORCE_LOAD_$_swiftObjectiveC
	.weak_reference __swift_FORCE_LOAD_$_swiftCoreFoundation
	.weak_reference __swift_FORCE_LOAD_$_swiftDispatch
	.weak_reference __swift_FORCE_LOAD_$_swiftXPC
	.weak_reference __swift_FORCE_LOAD_$_swiftIOKit
.subsections_via_symbols
