// Move bytecode v6
module 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246.i64 {

struct I64 has copy, drop, store {
	bits: u64
}

public zero(): I64 {
B0:
	0: LdU64(0)
	1: Pack[0](I64)
	2: Ret
}

public from_u64(Arg0: u64): I64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: Pack[0](I64)
	2: Ret
}

public from(Arg0: u64): I64 {
B0:
	0: CopyLoc[0](Arg0: u64)
	1: LdConst[2](u64: 9223..)
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(7)
B2:
	5: LdConst[0](u64: 0)
	6: Abort
B3:
	7: MoveLoc[0](Arg0: u64)
	8: Pack[0](I64)
	9: Ret
}

public neg_from(Arg0: u64): I64 {
L1:	loc0: I64
B0:
	0: CopyLoc[0](Arg0: u64)
	1: LdConst[1](u64: 9223..)
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(7)
B2:
	5: LdConst[0](u64: 0)
	6: Abort
B3:
	7: CopyLoc[0](Arg0: u64)
	8: LdU64(0)
	9: Eq
	10: BrFalse(15)
B4:
	11: MoveLoc[0](Arg0: u64)
	12: Pack[0](I64)
	13: StLoc[1](loc0: I64)
	14: Branch(23)
B5:
	15: MoveLoc[0](Arg0: u64)
	16: Call u64_neg(u64): u64
	17: LdU64(1)
	18: Add
	19: LdU64(9223372036854775808)
	20: BitOr
	21: Pack[0](I64)
	22: StLoc[1](loc0: I64)
B6:
	23: MoveLoc[1](loc0: I64)
	24: Ret
}

public wrapping_add(Arg0: I64, Arg1: I64): I64 {
L2:	loc0: u64
L3:	loc1: u64
L4:	loc2: u64
L5:	loc3: u64
B0:
	0: ImmBorrowLoc[0](Arg0: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I64)
	4: ImmBorrowField[0](I64.bits: u64)
	5: ReadRef
	6: Xor
	7: StLoc[5](loc3: u64)
	8: ImmBorrowLoc[0](Arg0: I64)
	9: ImmBorrowField[0](I64.bits: u64)
	10: ReadRef
	11: ImmBorrowLoc[1](Arg1: I64)
	12: ImmBorrowField[0](I64.bits: u64)
	13: ReadRef
	14: BitAnd
	15: LdU8(1)
	16: Shl
	17: StLoc[4](loc2: u64)
B1:
	18: CopyLoc[4](loc2: u64)
	19: LdU64(0)
	20: Neq
	21: BrFalse(38)
B2:
	22: Branch(23)
B3:
	23: MoveLoc[5](loc3: u64)
	24: StLoc[2](loc0: u64)
	25: MoveLoc[4](loc2: u64)
	26: StLoc[3](loc1: u64)
	27: CopyLoc[2](loc0: u64)
	28: CopyLoc[3](loc1: u64)
	29: Xor
	30: StLoc[5](loc3: u64)
	31: MoveLoc[2](loc0: u64)
	32: MoveLoc[3](loc1: u64)
	33: BitAnd
	34: LdU8(1)
	35: Shl
	36: StLoc[4](loc2: u64)
	37: Branch(18)
B4:
	38: MoveLoc[5](loc3: u64)
	39: Pack[0](I64)
	40: Ret
}

public add(Arg0: I64, Arg1: I64): I64 {
L2:	loc0: I64
B0:
	0: CopyLoc[0](Arg0: I64)
	1: CopyLoc[1](Arg1: I64)
	2: Call wrapping_add(I64, I64): I64
	3: StLoc[2](loc0: I64)
	4: CopyLoc[0](Arg0: I64)
	5: Call sign(I64): u8
	6: CopyLoc[1](Arg1: I64)
	7: Call sign(I64): u8
	8: BitAnd
	9: CopyLoc[2](loc0: I64)
	10: Call sign(I64): u8
	11: Call u8_neg(u8): u8
	12: BitAnd
	13: MoveLoc[0](Arg0: I64)
	14: Call sign(I64): u8
	15: Call u8_neg(u8): u8
	16: MoveLoc[1](Arg1: I64)
	17: Call sign(I64): u8
	18: Call u8_neg(u8): u8
	19: BitAnd
	20: CopyLoc[2](loc0: I64)
	21: Call sign(I64): u8
	22: BitAnd
	23: Add
	24: LdU8(0)
	25: Eq
	26: BrFalse(28)
B1:
	27: Branch(30)
B2:
	28: LdConst[0](u64: 0)
	29: Abort
B3:
	30: MoveLoc[2](loc0: I64)
	31: Ret
}

public wrapping_sub(Arg0: I64, Arg1: I64): I64 {
L2:	loc0: I64
B0:
	0: ImmBorrowLoc[1](Arg1: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: Call u64_neg(u64): u64
	4: Pack[0](I64)
	5: LdU64(1)
	6: Call from(u64): I64
	7: Call wrapping_add(I64, I64): I64
	8: StLoc[2](loc0: I64)
	9: MoveLoc[0](Arg0: I64)
	10: MoveLoc[2](loc0: I64)
	11: Call wrapping_add(I64, I64): I64
	12: Ret
}

public sub(Arg0: I64, Arg1: I64): I64 {
L2:	loc0: I64
B0:
	0: ImmBorrowLoc[1](Arg1: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: Call u64_neg(u64): u64
	4: Pack[0](I64)
	5: LdU64(1)
	6: Call from(u64): I64
	7: Call wrapping_add(I64, I64): I64
	8: StLoc[2](loc0: I64)
	9: MoveLoc[0](Arg0: I64)
	10: MoveLoc[2](loc0: I64)
	11: Call add(I64, I64): I64
	12: Ret
}

public mul(Arg0: I64, Arg1: I64): I64 {
L2:	loc0: u64
B0:
	0: CopyLoc[0](Arg0: I64)
	1: Call abs_u64(I64): u64
	2: CopyLoc[1](Arg1: I64)
	3: Call abs_u64(I64): u64
	4: Mul
	5: StLoc[2](loc0: u64)
	6: MoveLoc[0](Arg0: I64)
	7: Call sign(I64): u8
	8: MoveLoc[1](Arg1: I64)
	9: Call sign(I64): u8
	10: Neq
	11: BrFalse(15)
B1:
	12: MoveLoc[2](loc0: u64)
	13: Call neg_from(u64): I64
	14: Ret
B2:
	15: MoveLoc[2](loc0: u64)
	16: Call from(u64): I64
	17: Ret
}

public div(Arg0: I64, Arg1: I64): I64 {
L2:	loc0: u64
B0:
	0: CopyLoc[0](Arg0: I64)
	1: Call abs_u64(I64): u64
	2: CopyLoc[1](Arg1: I64)
	3: Call abs_u64(I64): u64
	4: Div
	5: StLoc[2](loc0: u64)
	6: MoveLoc[0](Arg0: I64)
	7: Call sign(I64): u8
	8: MoveLoc[1](Arg1: I64)
	9: Call sign(I64): u8
	10: Neq
	11: BrFalse(15)
B1:
	12: MoveLoc[2](loc0: u64)
	13: Call neg_from(u64): I64
	14: Ret
B2:
	15: MoveLoc[2](loc0: u64)
	16: Call from(u64): I64
	17: Ret
}

public abs(Arg0: I64): I64 {
L1:	loc0: I64
B0:
	0: CopyLoc[0](Arg0: I64)
	1: Call sign(I64): u8
	2: LdU8(0)
	3: Eq
	4: BrFalse(8)
B1:
	5: MoveLoc[0](Arg0: I64)
	6: StLoc[1](loc0: I64)
	7: Branch(25)
B2:
	8: ImmBorrowLoc[0](Arg0: I64)
	9: ImmBorrowField[0](I64.bits: u64)
	10: ReadRef
	11: LdConst[1](u64: 9223..)
	12: Gt
	13: BrFalse(15)
B3:
	14: Branch(17)
B4:
	15: LdConst[0](u64: 0)
	16: Abort
B5:
	17: ImmBorrowLoc[0](Arg0: I64)
	18: ImmBorrowField[0](I64.bits: u64)
	19: ReadRef
	20: LdU64(1)
	21: Sub
	22: Call u64_neg(u64): u64
	23: Pack[0](I64)
	24: StLoc[1](loc0: I64)
B6:
	25: MoveLoc[1](loc0: I64)
	26: Ret
}

public abs_u64(Arg0: I64): u64 {
L1:	loc0: u64
B0:
	0: CopyLoc[0](Arg0: I64)
	1: Call sign(I64): u8
	2: LdU8(0)
	3: Eq
	4: BrFalse(10)
B1:
	5: ImmBorrowLoc[0](Arg0: I64)
	6: ImmBorrowField[0](I64.bits: u64)
	7: ReadRef
	8: StLoc[1](loc0: u64)
	9: Branch(17)
B2:
	10: ImmBorrowLoc[0](Arg0: I64)
	11: ImmBorrowField[0](I64.bits: u64)
	12: ReadRef
	13: LdU64(1)
	14: Sub
	15: Call u64_neg(u64): u64
	16: StLoc[1](loc0: u64)
B3:
	17: MoveLoc[1](loc0: u64)
	18: Ret
}

public shl(Arg0: I64, Arg1: u8): I64 {
B0:
	0: ImmBorrowLoc[0](Arg0: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: MoveLoc[1](Arg1: u8)
	4: Shl
	5: Pack[0](I64)
	6: Ret
}

public shr(Arg0: I64, Arg1: u8): I64 {
L2:	loc0: u64
B0:
	0: CopyLoc[1](Arg1: u8)
	1: LdU8(0)
	2: Eq
	3: BrFalse(6)
B1:
	4: MoveLoc[0](Arg0: I64)
	5: Ret
B2:
	6: LdU64(18446744073709551615)
	7: LdU8(64)
	8: CopyLoc[1](Arg1: u8)
	9: Sub
	10: Shl
	11: StLoc[2](loc0: u64)
	12: CopyLoc[0](Arg0: I64)
	13: Call sign(I64): u8
	14: LdU8(1)
	15: Eq
	16: BrFalse(26)
B3:
	17: ImmBorrowLoc[0](Arg0: I64)
	18: ImmBorrowField[0](I64.bits: u64)
	19: ReadRef
	20: MoveLoc[1](Arg1: u8)
	21: Shr
	22: MoveLoc[2](loc0: u64)
	23: BitOr
	24: Pack[0](I64)
	25: Ret
B4:
	26: ImmBorrowLoc[0](Arg0: I64)
	27: ImmBorrowField[0](I64.bits: u64)
	28: ReadRef
	29: MoveLoc[1](Arg1: u8)
	30: Shr
	31: Pack[0](I64)
	32: Ret
}

public mod(Arg0: I64, Arg1: I64): I64 {
L2:	loc0: I64
B0:
	0: CopyLoc[0](Arg0: I64)
	1: Call sign(I64): u8
	2: LdU8(1)
	3: Eq
	4: BrFalse(13)
B1:
	5: MoveLoc[0](Arg0: I64)
	6: Call abs_u64(I64): u64
	7: MoveLoc[1](Arg1: I64)
	8: Call abs_u64(I64): u64
	9: Mod
	10: Call neg_from(u64): I64
	11: StLoc[2](loc0: I64)
	12: Branch(20)
B2:
	13: MoveLoc[0](Arg0: I64)
	14: Call as_u64(I64): u64
	15: MoveLoc[1](Arg1: I64)
	16: Call abs_u64(I64): u64
	17: Mod
	18: Call from(u64): I64
	19: StLoc[2](loc0: I64)
B3:
	20: MoveLoc[2](loc0: I64)
	21: Ret
}

public as_u64(Arg0: I64): u64 {
B0:
	0: ImmBorrowLoc[0](Arg0: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: Ret
}

public sign(Arg0: I64): u8 {
B0:
	0: ImmBorrowLoc[0](Arg0: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: LdU8(63)
	4: Shr
	5: CastU8
	6: Ret
}

public is_neg(Arg0: I64): bool {
B0:
	0: MoveLoc[0](Arg0: I64)
	1: Call sign(I64): u8
	2: LdU8(1)
	3: Eq
	4: Ret
}

public cmp(Arg0: I64, Arg1: I64): u8 {
B0:
	0: ImmBorrowLoc[0](Arg0: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I64)
	4: ImmBorrowField[0](I64.bits: u64)
	5: ReadRef
	6: Eq
	7: BrFalse(10)
B1:
	8: LdConst[4](u8: 1)
	9: Ret
B2:
	10: CopyLoc[0](Arg0: I64)
	11: Call sign(I64): u8
	12: CopyLoc[1](Arg1: I64)
	13: Call sign(I64): u8
	14: Gt
	15: BrFalse(18)
B3:
	16: LdConst[3](u8: 0)
	17: Ret
B4:
	18: CopyLoc[0](Arg0: I64)
	19: Call sign(I64): u8
	20: CopyLoc[1](Arg1: I64)
	21: Call sign(I64): u8
	22: Lt
	23: BrFalse(26)
B5:
	24: LdConst[5](u8: 2)
	25: Ret
B6:
	26: ImmBorrowLoc[0](Arg0: I64)
	27: ImmBorrowField[0](I64.bits: u64)
	28: ReadRef
	29: ImmBorrowLoc[1](Arg1: I64)
	30: ImmBorrowField[0](I64.bits: u64)
	31: ReadRef
	32: Gt
	33: BrFalse(36)
B7:
	34: LdConst[5](u8: 2)
	35: Ret
B8:
	36: LdConst[3](u8: 0)
	37: Ret
}

public eq(Arg0: I64, Arg1: I64): bool {
B0:
	0: ImmBorrowLoc[0](Arg0: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I64)
	4: ImmBorrowField[0](I64.bits: u64)
	5: ReadRef
	6: Eq
	7: Ret
}

public gt(Arg0: I64, Arg1: I64): bool {
B0:
	0: MoveLoc[0](Arg0: I64)
	1: MoveLoc[1](Arg1: I64)
	2: Call cmp(I64, I64): u8
	3: LdConst[5](u8: 2)
	4: Eq
	5: Ret
}

public gte(Arg0: I64, Arg1: I64): bool {
B0:
	0: MoveLoc[0](Arg0: I64)
	1: MoveLoc[1](Arg1: I64)
	2: Call cmp(I64, I64): u8
	3: LdConst[4](u8: 1)
	4: Ge
	5: Ret
}

public lt(Arg0: I64, Arg1: I64): bool {
B0:
	0: MoveLoc[0](Arg0: I64)
	1: MoveLoc[1](Arg1: I64)
	2: Call cmp(I64, I64): u8
	3: LdConst[3](u8: 0)
	4: Eq
	5: Ret
}

public lte(Arg0: I64, Arg1: I64): bool {
B0:
	0: MoveLoc[0](Arg0: I64)
	1: MoveLoc[1](Arg1: I64)
	2: Call cmp(I64, I64): u8
	3: LdConst[4](u8: 1)
	4: Le
	5: Ret
}

public or(Arg0: I64, Arg1: I64): I64 {
B0:
	0: ImmBorrowLoc[0](Arg0: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I64)
	4: ImmBorrowField[0](I64.bits: u64)
	5: ReadRef
	6: BitOr
	7: Pack[0](I64)
	8: Ret
}

public and(Arg0: I64, Arg1: I64): I64 {
B0:
	0: ImmBorrowLoc[0](Arg0: I64)
	1: ImmBorrowField[0](I64.bits: u64)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I64)
	4: ImmBorrowField[0](I64.bits: u64)
	5: ReadRef
	6: BitAnd
	7: Pack[0](I64)
	8: Ret
}

u64_neg(Arg0: u64): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: LdU64(18446744073709551615)
	2: Xor
	3: Ret
}

u8_neg(Arg0: u8): u8 {
B0:
	0: MoveLoc[0](Arg0: u8)
	1: LdU8(255)
	2: Xor
	3: Ret
}

Constants [
	0 => u64: 0
	1 => u64: 9223372036854775808
	2 => u64: 9223372036854775807
	3 => u8: 0
	4 => u8: 1
	5 => u8: 2
]
}

