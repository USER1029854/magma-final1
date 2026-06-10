// Move bytecode v6
module 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246.i32 {

struct I32 has copy, drop, store {
	bits: u32
}

public zero(): I32 {
B0:
	0: LdU32(0)
	1: Pack[0](I32)
	2: Ret
}

public from_u32(Arg0: u32): I32 {
B0:
	0: MoveLoc[0](Arg0: u32)
	1: Pack[0](I32)
	2: Ret
}

public from(Arg0: u32): I32 {
B0:
	0: CopyLoc[0](Arg0: u32)
	1: LdConst[2](u32: 2147..)
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(7)
B2:
	5: LdConst[0](u64: 0)
	6: Abort
B3:
	7: MoveLoc[0](Arg0: u32)
	8: Pack[0](I32)
	9: Ret
}

public neg_from(Arg0: u32): I32 {
L1:	loc0: I32
B0:
	0: CopyLoc[0](Arg0: u32)
	1: LdConst[1](u32: 2147..)
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(7)
B2:
	5: LdConst[0](u64: 0)
	6: Abort
B3:
	7: CopyLoc[0](Arg0: u32)
	8: LdU32(0)
	9: Eq
	10: BrFalse(15)
B4:
	11: MoveLoc[0](Arg0: u32)
	12: Pack[0](I32)
	13: StLoc[1](loc0: I32)
	14: Branch(23)
B5:
	15: MoveLoc[0](Arg0: u32)
	16: Call u32_neg(u32): u32
	17: LdU32(1)
	18: Add
	19: LdU32(2147483648)
	20: BitOr
	21: Pack[0](I32)
	22: StLoc[1](loc0: I32)
B6:
	23: MoveLoc[1](loc0: I32)
	24: Ret
}

public wrapping_add(Arg0: I32, Arg1: I32): I32 {
L2:	loc0: u32
L3:	loc1: u32
L4:	loc2: u32
L5:	loc3: u32
B0:
	0: ImmBorrowLoc[0](Arg0: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I32)
	4: ImmBorrowField[0](I32.bits: u32)
	5: ReadRef
	6: Xor
	7: StLoc[5](loc3: u32)
	8: ImmBorrowLoc[0](Arg0: I32)
	9: ImmBorrowField[0](I32.bits: u32)
	10: ReadRef
	11: ImmBorrowLoc[1](Arg1: I32)
	12: ImmBorrowField[0](I32.bits: u32)
	13: ReadRef
	14: BitAnd
	15: LdU8(1)
	16: Shl
	17: StLoc[4](loc2: u32)
B1:
	18: CopyLoc[4](loc2: u32)
	19: LdU32(0)
	20: Neq
	21: BrFalse(38)
B2:
	22: Branch(23)
B3:
	23: MoveLoc[5](loc3: u32)
	24: StLoc[2](loc0: u32)
	25: MoveLoc[4](loc2: u32)
	26: StLoc[3](loc1: u32)
	27: CopyLoc[2](loc0: u32)
	28: CopyLoc[3](loc1: u32)
	29: Xor
	30: StLoc[5](loc3: u32)
	31: MoveLoc[2](loc0: u32)
	32: MoveLoc[3](loc1: u32)
	33: BitAnd
	34: LdU8(1)
	35: Shl
	36: StLoc[4](loc2: u32)
	37: Branch(18)
B4:
	38: MoveLoc[5](loc3: u32)
	39: Pack[0](I32)
	40: Ret
}

public add(Arg0: I32, Arg1: I32): I32 {
L2:	loc0: I32
B0:
	0: CopyLoc[0](Arg0: I32)
	1: CopyLoc[1](Arg1: I32)
	2: Call wrapping_add(I32, I32): I32
	3: StLoc[2](loc0: I32)
	4: CopyLoc[0](Arg0: I32)
	5: Call sign(I32): u8
	6: CopyLoc[1](Arg1: I32)
	7: Call sign(I32): u8
	8: BitAnd
	9: CopyLoc[2](loc0: I32)
	10: Call sign(I32): u8
	11: Call u8_neg(u8): u8
	12: BitAnd
	13: MoveLoc[0](Arg0: I32)
	14: Call sign(I32): u8
	15: Call u8_neg(u8): u8
	16: MoveLoc[1](Arg1: I32)
	17: Call sign(I32): u8
	18: Call u8_neg(u8): u8
	19: BitAnd
	20: CopyLoc[2](loc0: I32)
	21: Call sign(I32): u8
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
	30: MoveLoc[2](loc0: I32)
	31: Ret
}

public wrapping_sub(Arg0: I32, Arg1: I32): I32 {
L2:	loc0: I32
B0:
	0: ImmBorrowLoc[1](Arg1: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: Call u32_neg(u32): u32
	4: Pack[0](I32)
	5: LdU32(1)
	6: Call from(u32): I32
	7: Call wrapping_add(I32, I32): I32
	8: StLoc[2](loc0: I32)
	9: MoveLoc[0](Arg0: I32)
	10: MoveLoc[2](loc0: I32)
	11: Call wrapping_add(I32, I32): I32
	12: Ret
}

public sub(Arg0: I32, Arg1: I32): I32 {
L2:	loc0: I32
B0:
	0: ImmBorrowLoc[1](Arg1: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: Call u32_neg(u32): u32
	4: Pack[0](I32)
	5: LdU32(1)
	6: Call from(u32): I32
	7: Call wrapping_add(I32, I32): I32
	8: StLoc[2](loc0: I32)
	9: MoveLoc[0](Arg0: I32)
	10: MoveLoc[2](loc0: I32)
	11: Call add(I32, I32): I32
	12: Ret
}

public mul(Arg0: I32, Arg1: I32): I32 {
L2:	loc0: u32
B0:
	0: CopyLoc[0](Arg0: I32)
	1: Call abs_u32(I32): u32
	2: CopyLoc[1](Arg1: I32)
	3: Call abs_u32(I32): u32
	4: Mul
	5: StLoc[2](loc0: u32)
	6: MoveLoc[0](Arg0: I32)
	7: Call sign(I32): u8
	8: MoveLoc[1](Arg1: I32)
	9: Call sign(I32): u8
	10: Neq
	11: BrFalse(15)
B1:
	12: MoveLoc[2](loc0: u32)
	13: Call neg_from(u32): I32
	14: Ret
B2:
	15: MoveLoc[2](loc0: u32)
	16: Call from(u32): I32
	17: Ret
}

public div(Arg0: I32, Arg1: I32): I32 {
L2:	loc0: u32
B0:
	0: CopyLoc[0](Arg0: I32)
	1: Call abs_u32(I32): u32
	2: CopyLoc[1](Arg1: I32)
	3: Call abs_u32(I32): u32
	4: Div
	5: StLoc[2](loc0: u32)
	6: MoveLoc[0](Arg0: I32)
	7: Call sign(I32): u8
	8: MoveLoc[1](Arg1: I32)
	9: Call sign(I32): u8
	10: Neq
	11: BrFalse(15)
B1:
	12: MoveLoc[2](loc0: u32)
	13: Call neg_from(u32): I32
	14: Ret
B2:
	15: MoveLoc[2](loc0: u32)
	16: Call from(u32): I32
	17: Ret
}

public abs(Arg0: I32): I32 {
L1:	loc0: I32
B0:
	0: CopyLoc[0](Arg0: I32)
	1: Call sign(I32): u8
	2: LdU8(0)
	3: Eq
	4: BrFalse(8)
B1:
	5: MoveLoc[0](Arg0: I32)
	6: StLoc[1](loc0: I32)
	7: Branch(25)
B2:
	8: ImmBorrowLoc[0](Arg0: I32)
	9: ImmBorrowField[0](I32.bits: u32)
	10: ReadRef
	11: LdConst[1](u32: 2147..)
	12: Gt
	13: BrFalse(15)
B3:
	14: Branch(17)
B4:
	15: LdConst[0](u64: 0)
	16: Abort
B5:
	17: ImmBorrowLoc[0](Arg0: I32)
	18: ImmBorrowField[0](I32.bits: u32)
	19: ReadRef
	20: LdU32(1)
	21: Sub
	22: Call u32_neg(u32): u32
	23: Pack[0](I32)
	24: StLoc[1](loc0: I32)
B6:
	25: MoveLoc[1](loc0: I32)
	26: Ret
}

public abs_u32(Arg0: I32): u32 {
L1:	loc0: u32
B0:
	0: CopyLoc[0](Arg0: I32)
	1: Call sign(I32): u8
	2: LdU8(0)
	3: Eq
	4: BrFalse(10)
B1:
	5: ImmBorrowLoc[0](Arg0: I32)
	6: ImmBorrowField[0](I32.bits: u32)
	7: ReadRef
	8: StLoc[1](loc0: u32)
	9: Branch(17)
B2:
	10: ImmBorrowLoc[0](Arg0: I32)
	11: ImmBorrowField[0](I32.bits: u32)
	12: ReadRef
	13: LdU32(1)
	14: Sub
	15: Call u32_neg(u32): u32
	16: StLoc[1](loc0: u32)
B3:
	17: MoveLoc[1](loc0: u32)
	18: Ret
}

public shl(Arg0: I32, Arg1: u8): I32 {
B0:
	0: ImmBorrowLoc[0](Arg0: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: MoveLoc[1](Arg1: u8)
	4: Shl
	5: Pack[0](I32)
	6: Ret
}

public shr(Arg0: I32, Arg1: u8): I32 {
L2:	loc0: u32
B0:
	0: CopyLoc[1](Arg1: u8)
	1: LdU8(0)
	2: Eq
	3: BrFalse(6)
B1:
	4: MoveLoc[0](Arg0: I32)
	5: Ret
B2:
	6: LdU32(4294967295)
	7: LdU8(32)
	8: CopyLoc[1](Arg1: u8)
	9: Sub
	10: Shl
	11: StLoc[2](loc0: u32)
	12: CopyLoc[0](Arg0: I32)
	13: Call sign(I32): u8
	14: LdU8(1)
	15: Eq
	16: BrFalse(26)
B3:
	17: ImmBorrowLoc[0](Arg0: I32)
	18: ImmBorrowField[0](I32.bits: u32)
	19: ReadRef
	20: MoveLoc[1](Arg1: u8)
	21: Shr
	22: MoveLoc[2](loc0: u32)
	23: BitOr
	24: Pack[0](I32)
	25: Ret
B4:
	26: ImmBorrowLoc[0](Arg0: I32)
	27: ImmBorrowField[0](I32.bits: u32)
	28: ReadRef
	29: MoveLoc[1](Arg1: u8)
	30: Shr
	31: Pack[0](I32)
	32: Ret
}

public mod(Arg0: I32, Arg1: I32): I32 {
L2:	loc0: I32
B0:
	0: CopyLoc[0](Arg0: I32)
	1: Call sign(I32): u8
	2: LdU8(1)
	3: Eq
	4: BrFalse(13)
B1:
	5: MoveLoc[0](Arg0: I32)
	6: Call abs_u32(I32): u32
	7: MoveLoc[1](Arg1: I32)
	8: Call abs_u32(I32): u32
	9: Mod
	10: Call neg_from(u32): I32
	11: StLoc[2](loc0: I32)
	12: Branch(20)
B2:
	13: MoveLoc[0](Arg0: I32)
	14: Call as_u32(I32): u32
	15: MoveLoc[1](Arg1: I32)
	16: Call abs_u32(I32): u32
	17: Mod
	18: Call from(u32): I32
	19: StLoc[2](loc0: I32)
B3:
	20: MoveLoc[2](loc0: I32)
	21: Ret
}

public as_u32(Arg0: I32): u32 {
B0:
	0: ImmBorrowLoc[0](Arg0: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: Ret
}

public sign(Arg0: I32): u8 {
B0:
	0: ImmBorrowLoc[0](Arg0: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: LdU8(31)
	4: Shr
	5: CastU8
	6: Ret
}

public is_neg(Arg0: I32): bool {
B0:
	0: MoveLoc[0](Arg0: I32)
	1: Call sign(I32): u8
	2: LdU8(1)
	3: Eq
	4: Ret
}

public cmp(Arg0: I32, Arg1: I32): u8 {
B0:
	0: ImmBorrowLoc[0](Arg0: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I32)
	4: ImmBorrowField[0](I32.bits: u32)
	5: ReadRef
	6: Eq
	7: BrFalse(10)
B1:
	8: LdConst[4](u8: 1)
	9: Ret
B2:
	10: CopyLoc[0](Arg0: I32)
	11: Call sign(I32): u8
	12: CopyLoc[1](Arg1: I32)
	13: Call sign(I32): u8
	14: Gt
	15: BrFalse(18)
B3:
	16: LdConst[3](u8: 0)
	17: Ret
B4:
	18: CopyLoc[0](Arg0: I32)
	19: Call sign(I32): u8
	20: CopyLoc[1](Arg1: I32)
	21: Call sign(I32): u8
	22: Lt
	23: BrFalse(26)
B5:
	24: LdConst[5](u8: 2)
	25: Ret
B6:
	26: ImmBorrowLoc[0](Arg0: I32)
	27: ImmBorrowField[0](I32.bits: u32)
	28: ReadRef
	29: ImmBorrowLoc[1](Arg1: I32)
	30: ImmBorrowField[0](I32.bits: u32)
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

public eq(Arg0: I32, Arg1: I32): bool {
B0:
	0: ImmBorrowLoc[0](Arg0: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I32)
	4: ImmBorrowField[0](I32.bits: u32)
	5: ReadRef
	6: Eq
	7: Ret
}

public gt(Arg0: I32, Arg1: I32): bool {
B0:
	0: MoveLoc[0](Arg0: I32)
	1: MoveLoc[1](Arg1: I32)
	2: Call cmp(I32, I32): u8
	3: LdConst[5](u8: 2)
	4: Eq
	5: Ret
}

public gte(Arg0: I32, Arg1: I32): bool {
B0:
	0: MoveLoc[0](Arg0: I32)
	1: MoveLoc[1](Arg1: I32)
	2: Call cmp(I32, I32): u8
	3: LdConst[4](u8: 1)
	4: Ge
	5: Ret
}

public lt(Arg0: I32, Arg1: I32): bool {
B0:
	0: MoveLoc[0](Arg0: I32)
	1: MoveLoc[1](Arg1: I32)
	2: Call cmp(I32, I32): u8
	3: LdConst[3](u8: 0)
	4: Eq
	5: Ret
}

public lte(Arg0: I32, Arg1: I32): bool {
B0:
	0: MoveLoc[0](Arg0: I32)
	1: MoveLoc[1](Arg1: I32)
	2: Call cmp(I32, I32): u8
	3: LdConst[4](u8: 1)
	4: Le
	5: Ret
}

public or(Arg0: I32, Arg1: I32): I32 {
B0:
	0: ImmBorrowLoc[0](Arg0: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I32)
	4: ImmBorrowField[0](I32.bits: u32)
	5: ReadRef
	6: BitOr
	7: Pack[0](I32)
	8: Ret
}

public and(Arg0: I32, Arg1: I32): I32 {
B0:
	0: ImmBorrowLoc[0](Arg0: I32)
	1: ImmBorrowField[0](I32.bits: u32)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I32)
	4: ImmBorrowField[0](I32.bits: u32)
	5: ReadRef
	6: BitAnd
	7: Pack[0](I32)
	8: Ret
}

u32_neg(Arg0: u32): u32 {
B0:
	0: MoveLoc[0](Arg0: u32)
	1: LdU32(4294967295)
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
	1 => u32: 2147483648
	2 => u32: 2147483647
	3 => u8: 0
	4 => u8: 1
	5 => u8: 2
]
}

