// Move bytecode v6
module 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246.i128 {
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i32;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i64;

struct I128 has copy, drop, store {
	bits: u128
}

public zero(): I128 {
B0:
	0: LdU128(0)
	1: Pack[0](I128)
	2: Ret
}

public from(Arg0: u128): I128 {
B0:
	0: CopyLoc[0](Arg0: u128)
	1: LdConst[2](u128: 1701..)
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(7)
B2:
	5: LdConst[0](u64: 0)
	6: Abort
B3:
	7: MoveLoc[0](Arg0: u128)
	8: Pack[0](I128)
	9: Ret
}

public neg_from(Arg0: u128): I128 {
L1:	loc0: I128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: LdConst[1](u128: 1701..)
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(7)
B2:
	5: LdConst[0](u64: 0)
	6: Abort
B3:
	7: CopyLoc[0](Arg0: u128)
	8: LdU128(0)
	9: Eq
	10: BrFalse(15)
B4:
	11: MoveLoc[0](Arg0: u128)
	12: Pack[0](I128)
	13: StLoc[1](loc0: I128)
	14: Branch(23)
B5:
	15: MoveLoc[0](Arg0: u128)
	16: Call u128_neg(u128): u128
	17: LdU128(1)
	18: Add
	19: LdU128(170141183460469231731687303715884105728)
	20: BitOr
	21: Pack[0](I128)
	22: StLoc[1](loc0: I128)
B6:
	23: MoveLoc[1](loc0: I128)
	24: Ret
}

public neg(Arg0: I128): I128 {
L1:	loc0: I128
B0:
	0: CopyLoc[0](Arg0: I128)
	1: Call is_neg(I128): bool
	2: BrFalse(7)
B1:
	3: MoveLoc[0](Arg0: I128)
	4: Call abs(I128): I128
	5: StLoc[1](loc0: I128)
	6: Branch(12)
B2:
	7: ImmBorrowLoc[0](Arg0: I128)
	8: ImmBorrowField[0](I128.bits: u128)
	9: ReadRef
	10: Call neg_from(u128): I128
	11: StLoc[1](loc0: I128)
B3:
	12: MoveLoc[1](loc0: I128)
	13: Ret
}

public wrapping_add(Arg0: I128, Arg1: I128): I128 {
L2:	loc0: u128
L3:	loc1: u128
L4:	loc2: u128
L5:	loc3: u128
B0:
	0: ImmBorrowLoc[0](Arg0: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I128)
	4: ImmBorrowField[0](I128.bits: u128)
	5: ReadRef
	6: Xor
	7: StLoc[5](loc3: u128)
	8: ImmBorrowLoc[0](Arg0: I128)
	9: ImmBorrowField[0](I128.bits: u128)
	10: ReadRef
	11: ImmBorrowLoc[1](Arg1: I128)
	12: ImmBorrowField[0](I128.bits: u128)
	13: ReadRef
	14: BitAnd
	15: LdU8(1)
	16: Shl
	17: StLoc[4](loc2: u128)
B1:
	18: CopyLoc[4](loc2: u128)
	19: LdU128(0)
	20: Neq
	21: BrFalse(38)
B2:
	22: Branch(23)
B3:
	23: MoveLoc[5](loc3: u128)
	24: StLoc[2](loc0: u128)
	25: MoveLoc[4](loc2: u128)
	26: StLoc[3](loc1: u128)
	27: CopyLoc[2](loc0: u128)
	28: CopyLoc[3](loc1: u128)
	29: Xor
	30: StLoc[5](loc3: u128)
	31: MoveLoc[2](loc0: u128)
	32: MoveLoc[3](loc1: u128)
	33: BitAnd
	34: LdU8(1)
	35: Shl
	36: StLoc[4](loc2: u128)
	37: Branch(18)
B4:
	38: MoveLoc[5](loc3: u128)
	39: Pack[0](I128)
	40: Ret
}

public add(Arg0: I128, Arg1: I128): I128 {
L2:	loc0: I128
B0:
	0: CopyLoc[0](Arg0: I128)
	1: CopyLoc[1](Arg1: I128)
	2: Call wrapping_add(I128, I128): I128
	3: StLoc[2](loc0: I128)
	4: CopyLoc[0](Arg0: I128)
	5: Call sign(I128): u8
	6: CopyLoc[1](Arg1: I128)
	7: Call sign(I128): u8
	8: BitAnd
	9: CopyLoc[2](loc0: I128)
	10: Call sign(I128): u8
	11: Call u8_neg(u8): u8
	12: BitAnd
	13: MoveLoc[0](Arg0: I128)
	14: Call sign(I128): u8
	15: Call u8_neg(u8): u8
	16: MoveLoc[1](Arg1: I128)
	17: Call sign(I128): u8
	18: Call u8_neg(u8): u8
	19: BitAnd
	20: CopyLoc[2](loc0: I128)
	21: Call sign(I128): u8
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
	30: MoveLoc[2](loc0: I128)
	31: Ret
}

public overflowing_add(Arg0: I128, Arg1: I128): I128 * bool {
L2:	loc0: u8
L3:	loc1: I128
B0:
	0: CopyLoc[0](Arg0: I128)
	1: CopyLoc[1](Arg1: I128)
	2: Call wrapping_add(I128, I128): I128
	3: StLoc[3](loc1: I128)
	4: CopyLoc[0](Arg0: I128)
	5: Call sign(I128): u8
	6: CopyLoc[1](Arg1: I128)
	7: Call sign(I128): u8
	8: BitAnd
	9: CopyLoc[3](loc1: I128)
	10: Call sign(I128): u8
	11: Call u8_neg(u8): u8
	12: BitAnd
	13: MoveLoc[0](Arg0: I128)
	14: Call sign(I128): u8
	15: Call u8_neg(u8): u8
	16: MoveLoc[1](Arg1: I128)
	17: Call sign(I128): u8
	18: Call u8_neg(u8): u8
	19: BitAnd
	20: CopyLoc[3](loc1: I128)
	21: Call sign(I128): u8
	22: BitAnd
	23: Add
	24: StLoc[2](loc0: u8)
	25: MoveLoc[3](loc1: I128)
	26: MoveLoc[2](loc0: u8)
	27: LdU8(0)
	28: Neq
	29: Ret
}

public wrapping_sub(Arg0: I128, Arg1: I128): I128 {
L2:	loc0: I128
B0:
	0: ImmBorrowLoc[1](Arg1: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: Call u128_neg(u128): u128
	4: Pack[0](I128)
	5: LdU128(1)
	6: Call from(u128): I128
	7: Call wrapping_add(I128, I128): I128
	8: StLoc[2](loc0: I128)
	9: MoveLoc[0](Arg0: I128)
	10: MoveLoc[2](loc0: I128)
	11: Call wrapping_add(I128, I128): I128
	12: Ret
}

public sub(Arg0: I128, Arg1: I128): I128 {
L2:	loc0: I128
B0:
	0: ImmBorrowLoc[1](Arg1: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: Call u128_neg(u128): u128
	4: Pack[0](I128)
	5: LdU128(1)
	6: Call from(u128): I128
	7: Call wrapping_add(I128, I128): I128
	8: StLoc[2](loc0: I128)
	9: MoveLoc[0](Arg0: I128)
	10: MoveLoc[2](loc0: I128)
	11: Call add(I128, I128): I128
	12: Ret
}

public overflowing_sub(Arg0: I128, Arg1: I128): I128 * bool {
L2:	loc0: u8
L3:	loc1: I128
L4:	loc2: I128
B0:
	0: ImmBorrowLoc[1](Arg1: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: Call u128_neg(u128): u128
	4: Pack[0](I128)
	5: LdU128(1)
	6: Call from(u128): I128
	7: Call wrapping_add(I128, I128): I128
	8: StLoc[3](loc1: I128)
	9: CopyLoc[0](Arg0: I128)
	10: CopyLoc[3](loc1: I128)
	11: Call wrapping_add(I128, I128): I128
	12: StLoc[4](loc2: I128)
	13: CopyLoc[0](Arg0: I128)
	14: Call sign(I128): u8
	15: CopyLoc[3](loc1: I128)
	16: Call sign(I128): u8
	17: BitAnd
	18: CopyLoc[4](loc2: I128)
	19: Call sign(I128): u8
	20: Call u8_neg(u8): u8
	21: BitAnd
	22: MoveLoc[0](Arg0: I128)
	23: Call sign(I128): u8
	24: Call u8_neg(u8): u8
	25: MoveLoc[3](loc1: I128)
	26: Call sign(I128): u8
	27: Call u8_neg(u8): u8
	28: BitAnd
	29: CopyLoc[4](loc2: I128)
	30: Call sign(I128): u8
	31: BitAnd
	32: Add
	33: StLoc[2](loc0: u8)
	34: MoveLoc[4](loc2: I128)
	35: MoveLoc[2](loc0: u8)
	36: LdU8(0)
	37: Neq
	38: Ret
}

public mul(Arg0: I128, Arg1: I128): I128 {
L2:	loc0: u128
B0:
	0: CopyLoc[0](Arg0: I128)
	1: Call abs_u128(I128): u128
	2: CopyLoc[1](Arg1: I128)
	3: Call abs_u128(I128): u128
	4: Mul
	5: StLoc[2](loc0: u128)
	6: MoveLoc[0](Arg0: I128)
	7: Call sign(I128): u8
	8: MoveLoc[1](Arg1: I128)
	9: Call sign(I128): u8
	10: Neq
	11: BrFalse(15)
B1:
	12: MoveLoc[2](loc0: u128)
	13: Call neg_from(u128): I128
	14: Ret
B2:
	15: MoveLoc[2](loc0: u128)
	16: Call from(u128): I128
	17: Ret
}

public div(Arg0: I128, Arg1: I128): I128 {
L2:	loc0: u128
B0:
	0: CopyLoc[0](Arg0: I128)
	1: Call abs_u128(I128): u128
	2: CopyLoc[1](Arg1: I128)
	3: Call abs_u128(I128): u128
	4: Div
	5: StLoc[2](loc0: u128)
	6: MoveLoc[0](Arg0: I128)
	7: Call sign(I128): u8
	8: MoveLoc[1](Arg1: I128)
	9: Call sign(I128): u8
	10: Neq
	11: BrFalse(15)
B1:
	12: MoveLoc[2](loc0: u128)
	13: Call neg_from(u128): I128
	14: Ret
B2:
	15: MoveLoc[2](loc0: u128)
	16: Call from(u128): I128
	17: Ret
}

public abs(Arg0: I128): I128 {
L1:	loc0: I128
B0:
	0: CopyLoc[0](Arg0: I128)
	1: Call sign(I128): u8
	2: LdU8(0)
	3: Eq
	4: BrFalse(8)
B1:
	5: MoveLoc[0](Arg0: I128)
	6: StLoc[1](loc0: I128)
	7: Branch(25)
B2:
	8: ImmBorrowLoc[0](Arg0: I128)
	9: ImmBorrowField[0](I128.bits: u128)
	10: ReadRef
	11: LdConst[1](u128: 1701..)
	12: Gt
	13: BrFalse(15)
B3:
	14: Branch(17)
B4:
	15: LdConst[0](u64: 0)
	16: Abort
B5:
	17: ImmBorrowLoc[0](Arg0: I128)
	18: ImmBorrowField[0](I128.bits: u128)
	19: ReadRef
	20: LdU128(1)
	21: Sub
	22: Call u128_neg(u128): u128
	23: Pack[0](I128)
	24: StLoc[1](loc0: I128)
B6:
	25: MoveLoc[1](loc0: I128)
	26: Ret
}

public abs_u128(Arg0: I128): u128 {
L1:	loc0: u128
B0:
	0: CopyLoc[0](Arg0: I128)
	1: Call sign(I128): u8
	2: LdU8(0)
	3: Eq
	4: BrFalse(10)
B1:
	5: ImmBorrowLoc[0](Arg0: I128)
	6: ImmBorrowField[0](I128.bits: u128)
	7: ReadRef
	8: StLoc[1](loc0: u128)
	9: Branch(17)
B2:
	10: ImmBorrowLoc[0](Arg0: I128)
	11: ImmBorrowField[0](I128.bits: u128)
	12: ReadRef
	13: LdU128(1)
	14: Sub
	15: Call u128_neg(u128): u128
	16: StLoc[1](loc0: u128)
B3:
	17: MoveLoc[1](loc0: u128)
	18: Ret
}

public shl(Arg0: I128, Arg1: u8): I128 {
B0:
	0: ImmBorrowLoc[0](Arg0: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: MoveLoc[1](Arg1: u8)
	4: Shl
	5: Pack[0](I128)
	6: Ret
}

public shr(Arg0: I128, Arg1: u8): I128 {
L2:	loc0: u128
B0:
	0: CopyLoc[1](Arg1: u8)
	1: LdU8(0)
	2: Eq
	3: BrFalse(6)
B1:
	4: MoveLoc[0](Arg0: I128)
	5: Ret
B2:
	6: LdU128(340282366920938463463374607431768211455)
	7: LdU8(128)
	8: CopyLoc[1](Arg1: u8)
	9: Sub
	10: Shl
	11: StLoc[2](loc0: u128)
	12: CopyLoc[0](Arg0: I128)
	13: Call sign(I128): u8
	14: LdU8(1)
	15: Eq
	16: BrFalse(26)
B3:
	17: ImmBorrowLoc[0](Arg0: I128)
	18: ImmBorrowField[0](I128.bits: u128)
	19: ReadRef
	20: MoveLoc[1](Arg1: u8)
	21: Shr
	22: MoveLoc[2](loc0: u128)
	23: BitOr
	24: Pack[0](I128)
	25: Ret
B4:
	26: ImmBorrowLoc[0](Arg0: I128)
	27: ImmBorrowField[0](I128.bits: u128)
	28: ReadRef
	29: MoveLoc[1](Arg1: u8)
	30: Shr
	31: Pack[0](I128)
	32: Ret
}

public as_u128(Arg0: I128): u128 {
B0:
	0: ImmBorrowLoc[0](Arg0: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: Ret
}

public as_i64(Arg0: I128): I64 {
B0:
	0: CopyLoc[0](Arg0: I128)
	1: Call is_neg(I128): bool
	2: BrFalse(8)
B1:
	3: MoveLoc[0](Arg0: I128)
	4: Call abs_u128(I128): u128
	5: CastU64
	6: Call i64::neg_from(u64): I64
	7: Ret
B2:
	8: MoveLoc[0](Arg0: I128)
	9: Call abs_u128(I128): u128
	10: CastU64
	11: Call i64::from(u64): I64
	12: Ret
}

public as_i32(Arg0: I128): I32 {
B0:
	0: CopyLoc[0](Arg0: I128)
	1: Call is_neg(I128): bool
	2: BrFalse(8)
B1:
	3: MoveLoc[0](Arg0: I128)
	4: Call abs_u128(I128): u128
	5: CastU32
	6: Call i32::neg_from(u32): I32
	7: Ret
B2:
	8: MoveLoc[0](Arg0: I128)
	9: Call abs_u128(I128): u128
	10: CastU32
	11: Call i32::from(u32): I32
	12: Ret
}

public sign(Arg0: I128): u8 {
B0:
	0: ImmBorrowLoc[0](Arg0: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: LdU8(127)
	4: Shr
	5: CastU8
	6: Ret
}

public is_neg(Arg0: I128): bool {
B0:
	0: MoveLoc[0](Arg0: I128)
	1: Call sign(I128): u8
	2: LdU8(1)
	3: Eq
	4: Ret
}

public cmp(Arg0: I128, Arg1: I128): u8 {
B0:
	0: ImmBorrowLoc[0](Arg0: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I128)
	4: ImmBorrowField[0](I128.bits: u128)
	5: ReadRef
	6: Eq
	7: BrFalse(10)
B1:
	8: LdConst[4](u8: 1)
	9: Ret
B2:
	10: CopyLoc[0](Arg0: I128)
	11: Call sign(I128): u8
	12: CopyLoc[1](Arg1: I128)
	13: Call sign(I128): u8
	14: Gt
	15: BrFalse(18)
B3:
	16: LdConst[3](u8: 0)
	17: Ret
B4:
	18: CopyLoc[0](Arg0: I128)
	19: Call sign(I128): u8
	20: CopyLoc[1](Arg1: I128)
	21: Call sign(I128): u8
	22: Lt
	23: BrFalse(26)
B5:
	24: LdConst[5](u8: 2)
	25: Ret
B6:
	26: ImmBorrowLoc[0](Arg0: I128)
	27: ImmBorrowField[0](I128.bits: u128)
	28: ReadRef
	29: ImmBorrowLoc[1](Arg1: I128)
	30: ImmBorrowField[0](I128.bits: u128)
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

public eq(Arg0: I128, Arg1: I128): bool {
B0:
	0: ImmBorrowLoc[0](Arg0: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I128)
	4: ImmBorrowField[0](I128.bits: u128)
	5: ReadRef
	6: Eq
	7: Ret
}

public gt(Arg0: I128, Arg1: I128): bool {
B0:
	0: MoveLoc[0](Arg0: I128)
	1: MoveLoc[1](Arg1: I128)
	2: Call cmp(I128, I128): u8
	3: LdConst[5](u8: 2)
	4: Eq
	5: Ret
}

public gte(Arg0: I128, Arg1: I128): bool {
B0:
	0: MoveLoc[0](Arg0: I128)
	1: MoveLoc[1](Arg1: I128)
	2: Call cmp(I128, I128): u8
	3: LdConst[4](u8: 1)
	4: Ge
	5: Ret
}

public lt(Arg0: I128, Arg1: I128): bool {
B0:
	0: MoveLoc[0](Arg0: I128)
	1: MoveLoc[1](Arg1: I128)
	2: Call cmp(I128, I128): u8
	3: LdConst[3](u8: 0)
	4: Eq
	5: Ret
}

public lte(Arg0: I128, Arg1: I128): bool {
B0:
	0: MoveLoc[0](Arg0: I128)
	1: MoveLoc[1](Arg1: I128)
	2: Call cmp(I128, I128): u8
	3: LdConst[4](u8: 1)
	4: Le
	5: Ret
}

public or(Arg0: I128, Arg1: I128): I128 {
B0:
	0: ImmBorrowLoc[0](Arg0: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I128)
	4: ImmBorrowField[0](I128.bits: u128)
	5: ReadRef
	6: BitOr
	7: Pack[0](I128)
	8: Ret
}

public and(Arg0: I128, Arg1: I128): I128 {
B0:
	0: ImmBorrowLoc[0](Arg0: I128)
	1: ImmBorrowField[0](I128.bits: u128)
	2: ReadRef
	3: ImmBorrowLoc[1](Arg1: I128)
	4: ImmBorrowField[0](I128.bits: u128)
	5: ReadRef
	6: BitAnd
	7: Pack[0](I128)
	8: Ret
}

u128_neg(Arg0: u128): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: LdU128(340282366920938463463374607431768211455)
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
	1 => u128: 170141183460469231731687303715884105728
	2 => u128: 170141183460469231731687303715884105727
	3 => u8: 0
	4 => u8: 1
	5 => u8: 2
]
}

