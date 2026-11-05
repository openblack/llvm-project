# REQUIRES: x86
# RUN: split-file %s %t.dir
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj %t.dir/a.s -o %t.a.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj %t.dir/b.s -o %t.b.obj
# RUN: lld-link /entry:main /subsystem:console /safeseh:no /out:%t.exe %t.a.obj %t.b.obj
# RUN: llvm-objdump -s --section=.rdata %t.exe | FileCheck %s

## link.exe starts a $-grouped section at the largest alignment of its
## contributions. .rdata ends at 0x14 and the first .rdata$r contribution only
## needs 4, but the second needs 8, so the group starts at 0x18, not 0x14.

# CHECK:      Contents of section .rdata:
# CHECK-NEXT: 11111111 11111111 11111111 11111111
# CHECK-NEXT: 11111111 00000000 22222222 22000000
# CHECK-NEXT: 33333333 33333333

#--- a.s
	.text
	.globl	_main
_main:
	retl

	.section	.rdata,"dr"
	.p2align	2
	.fill	20, 1, 0x11

	.section	.rdata$r,"dr"
	.p2align	2
	.fill	5, 1, 0x22

#--- b.s
	.section	.rdata$r,"dr"
	.p2align	3
	.fill	8, 1, 0x33
