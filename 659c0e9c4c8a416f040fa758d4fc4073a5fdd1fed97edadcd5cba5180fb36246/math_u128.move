// Move bytecode v6
module 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246.math_u128 {

public wrapping_add(Arg0: u128, Arg1: u128): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: MoveLoc[1](Arg1: u128)
	2: Call overflowing_add(u128, u128): u128 * bool
	3: Pop
	4: Ret
}

public overflowing_add(Arg0: u128, Arg1: u128): u128 * bool {
L2:	loc0: u128
L3:	loc1: bool
L4:	loc2: u256
B0:
	0: MoveLoc[0](Arg0: u128)
	1: CastU256
	2: MoveLoc[1](Arg1: u128)
	3: CastU256
	4: Add
	5: StLoc[4](loc2: u256)
	6: CopyLoc[4](loc2: u256)
	7: LdConst[0](u128: 3402..)
	8: CastU256
	9: Gt
	10: BrFalse(19)
B1:
	11: MoveLoc[4](loc2: u256)
	12: LdConst[3](u256: 3402..)
	13: BitAnd
	14: CastU128
	15: LdTrue
	16: StLoc[3](loc1: bool)
	17: StLoc[2](loc0: u128)
	18: Branch(24)
B2:
	19: MoveLoc[4](loc2: u256)
	20: CastU128
	21: LdFalse
	22: StLoc[3](loc1: bool)
	23: StLoc[2](loc0: u128)
B3:
	24: MoveLoc[2](loc0: u128)
	25: MoveLoc[3](loc1: bool)
	26: Ret
}

public wrapping_sub(Arg0: u128, Arg1: u128): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: MoveLoc[1](Arg1: u128)
	2: Call overflowing_sub(u128, u128): u128 * bool
	3: Pop
	4: Ret
}

public overflowing_sub(Arg0: u128, Arg1: u128): u128 * bool {
L2:	loc0: u128
L3:	loc1: bool
B0:
	0: CopyLoc[0](Arg0: u128)
	1: CopyLoc[1](Arg1: u128)
	2: Ge
	3: BrFalse(11)
B1:
	4: MoveLoc[0](Arg0: u128)
	5: MoveLoc[1](Arg1: u128)
	6: Sub
	7: LdFalse
	8: StLoc[3](loc1: bool)
	9: StLoc[2](loc0: u128)
	10: Branch(21)
B2:
	11: LdConst[0](u128: 3402..)
	12: MoveLoc[1](Arg1: u128)
	13: Sub
	14: MoveLoc[0](Arg0: u128)
	15: Add
	16: LdU128(1)
	17: Add
	18: LdTrue
	19: StLoc[3](loc1: bool)
	20: StLoc[2](loc0: u128)
B3:
	21: MoveLoc[2](loc0: u128)
	22: MoveLoc[3](loc1: bool)
	23: Ret
}

public wrapping_mul(Arg0: u128, Arg1: u128): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: MoveLoc[1](Arg1: u128)
	2: Call overflowing_mul(u128, u128): u128 * bool
	3: Pop
	4: Ret
}

public overflowing_mul(Arg0: u128, Arg1: u128): u128 * bool {
L2:	loc0: u128
L3:	loc1: bool
L4:	loc2: u128
L5:	loc3: u128
B0:
	0: MoveLoc[0](Arg0: u128)
	1: MoveLoc[1](Arg1: u128)
	2: Call full_mul(u128, u128): u128 * u128
	3: StLoc[5](loc3: u128)
	4: StLoc[4](loc2: u128)
	5: MoveLoc[5](loc3: u128)
	6: LdU128(0)
	7: Gt
	8: BrFalse(14)
B1:
	9: MoveLoc[4](loc2: u128)
	10: LdTrue
	11: StLoc[3](loc1: bool)
	12: StLoc[2](loc0: u128)
	13: Branch(18)
B2:
	14: MoveLoc[4](loc2: u128)
	15: LdFalse
	16: StLoc[3](loc1: bool)
	17: StLoc[2](loc0: u128)
B3:
	18: MoveLoc[2](loc0: u128)
	19: MoveLoc[3](loc1: bool)
	20: Ret
}

public full_mul(Arg0: u128, Arg1: u128): u128 * u128 {
L2:	loc0: u128
L3:	loc1: u256
B0:
	0: MoveLoc[0](Arg0: u128)
	1: CastU256
	2: MoveLoc[1](Arg1: u128)
	3: CastU256
	4: Mul
	5: StLoc[3](loc1: u256)
	6: CopyLoc[3](loc1: u256)
	7: LdU256(115792089237316195423570985008687907852929702298719625575994209400481361428480)
	8: BitAnd
	9: LdU8(128)
	10: Shr
	11: CastU128
	12: StLoc[2](loc0: u128)
	13: MoveLoc[3](loc1: u256)
	14: LdU256(340282366920938463463374607431768211455)
	15: BitAnd
	16: CastU128
	17: MoveLoc[2](loc0: u128)
	18: Ret
}

public hi(Arg0: u128): u64 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: LdConst[1](u128: 3402..)
	2: BitAnd
	3: LdU8(64)
	4: Shr
	5: CastU64
	6: Ret
}

public lo(Arg0: u128): u64 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: LdConst[2](u128: 1844..)
	2: BitAnd
	3: CastU64
	4: Ret
}

public hi_u128(Arg0: u128): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: LdConst[1](u128: 3402..)
	2: BitAnd
	3: LdU8(64)
	4: Shr
	5: Ret
}

public lo_u128(Arg0: u128): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: LdConst[2](u128: 1844..)
	2: BitAnd
	3: Ret
}

public from_lo_hi(Arg0: u64, Arg1: u64): u128 {
B0:
	0: MoveLoc[1](Arg1: u64)
	1: CastU128
	2: LdU8(64)
	3: Shl
	4: MoveLoc[0](Arg0: u64)
	5: CastU128
	6: Add
	7: Ret
}

public checked_div_round(Arg0: u128, Arg1: u128, Arg2: bool): u128 {
L3:	loc0: bool
L4:	loc1: u128
L5:	loc2: u128
B0:
	0: CopyLoc[1](Arg1: u128)
	1: LdU128(0)
	2: Eq
	3: BrFalse(6)
B1:
	4: LdConst[4](u64: 1)
	5: Abort
B2:
	6: CopyLoc[0](Arg0: u128)
	7: CopyLoc[1](Arg1: u128)
	8: Div
	9: StLoc[4](loc1: u128)
	10: MoveLoc[0](Arg0: u128)
	11: MoveLoc[1](Arg1: u128)
	12: Mod
	13: StLoc[5](loc2: u128)
	14: MoveLoc[2](Arg2: bool)
	15: BrFalse(21)
B3:
	16: MoveLoc[5](loc2: u128)
	17: LdU128(0)
	18: Gt
	19: StLoc[3](loc0: bool)
	20: Branch(23)
B4:
	21: LdFalse
	22: StLoc[3](loc0: bool)
B5:
	23: MoveLoc[3](loc0: bool)
	24: BrFalse(29)
B6:
	25: MoveLoc[4](loc1: u128)
	26: LdU128(1)
	27: Add
	28: Ret
B7:
	29: MoveLoc[4](loc1: u128)
	30: Ret
}

public max(Arg0: u128, Arg1: u128): u128 {
L2:	loc0: u128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: CopyLoc[1](Arg1: u128)
	2: Gt
	3: BrFalse(7)
B1:
	4: MoveLoc[0](Arg0: u128)
	5: StLoc[2](loc0: u128)
	6: Branch(9)
B2:
	7: MoveLoc[1](Arg1: u128)
	8: StLoc[2](loc0: u128)
B3:
	9: MoveLoc[2](loc0: u128)
	10: Ret
}

public min(Arg0: u128, Arg1: u128): u128 {
L2:	loc0: u128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: CopyLoc[1](Arg1: u128)
	2: Lt
	3: BrFalse(7)
B1:
	4: MoveLoc[0](Arg0: u128)
	5: StLoc[2](loc0: u128)
	6: Branch(9)
B2:
	7: MoveLoc[1](Arg1: u128)
	8: StLoc[2](loc0: u128)
B3:
	9: MoveLoc[2](loc0: u128)
	10: Ret
}

public add_check(Arg0: u128, Arg1: u128): bool {
B0:
	0: LdConst[0](u128: 3402..)
	1: MoveLoc[0](Arg0: u128)
	2: Sub
	3: MoveLoc[1](Arg1: u128)
	4: Ge
	5: Ret
}

Constants [
	0 => u128: 340282366920938463463374607431768211455
	1 => u128: 340282366920938463444927863358058659840
	2 => u128: 18446744073709551615
	3 => u256: 340282366920938463463374607431768211455
	4 => u64: 1
]
}

