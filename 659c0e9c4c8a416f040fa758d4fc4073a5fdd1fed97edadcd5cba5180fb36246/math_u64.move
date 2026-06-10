// Move bytecode v6
module 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246.math_u64 {

public wrapping_add(Arg0: u64, Arg1: u64): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: MoveLoc[1](Arg1: u64)
	2: Call overflowing_add(u64, u64): u64 * bool
	3: Pop
	4: Ret
}

public overflowing_add(Arg0: u64, Arg1: u64): u64 * bool {
L2:	loc0: u64
L3:	loc1: bool
L4:	loc2: u128
B0:
	0: MoveLoc[0](Arg0: u64)
	1: CastU128
	2: MoveLoc[1](Arg1: u64)
	3: CastU128
	4: Add
	5: StLoc[4](loc2: u128)
	6: CopyLoc[4](loc2: u128)
	7: LdConst[0](u64: 1844..)
	8: CastU128
	9: Gt
	10: BrFalse(19)
B1:
	11: MoveLoc[4](loc2: u128)
	12: LdConst[2](u128: 1844..)
	13: BitAnd
	14: CastU64
	15: LdTrue
	16: StLoc[3](loc1: bool)
	17: StLoc[2](loc0: u64)
	18: Branch(24)
B2:
	19: MoveLoc[4](loc2: u128)
	20: CastU64
	21: LdFalse
	22: StLoc[3](loc1: bool)
	23: StLoc[2](loc0: u64)
B3:
	24: MoveLoc[2](loc0: u64)
	25: MoveLoc[3](loc1: bool)
	26: Ret
}

public wrapping_sub(Arg0: u64, Arg1: u64): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: MoveLoc[1](Arg1: u64)
	2: Call overflowing_sub(u64, u64): u64 * bool
	3: Pop
	4: Ret
}

public overflowing_sub(Arg0: u64, Arg1: u64): u64 * bool {
L2:	loc0: u64
L3:	loc1: bool
B0:
	0: CopyLoc[0](Arg0: u64)
	1: CopyLoc[1](Arg1: u64)
	2: Ge
	3: BrFalse(11)
B1:
	4: MoveLoc[0](Arg0: u64)
	5: MoveLoc[1](Arg1: u64)
	6: Sub
	7: LdFalse
	8: StLoc[3](loc1: bool)
	9: StLoc[2](loc0: u64)
	10: Branch(21)
B2:
	11: LdConst[0](u64: 1844..)
	12: MoveLoc[1](Arg1: u64)
	13: Sub
	14: MoveLoc[0](Arg0: u64)
	15: Add
	16: LdU64(1)
	17: Add
	18: LdTrue
	19: StLoc[3](loc1: bool)
	20: StLoc[2](loc0: u64)
B3:
	21: MoveLoc[2](loc0: u64)
	22: MoveLoc[3](loc1: bool)
	23: Ret
}

public wrapping_mul(Arg0: u64, Arg1: u64): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: MoveLoc[1](Arg1: u64)
	2: Call overflowing_mul(u64, u64): u64 * bool
	3: Pop
	4: Ret
}

public overflowing_mul(Arg0: u64, Arg1: u64): u64 * bool {
L2:	loc0: u128
B0:
	0: MoveLoc[0](Arg0: u64)
	1: CastU128
	2: MoveLoc[1](Arg1: u64)
	3: CastU128
	4: Mul
	5: StLoc[2](loc0: u128)
	6: CopyLoc[2](loc0: u128)
	7: LdConst[2](u128: 1844..)
	8: BitAnd
	9: CastU64
	10: MoveLoc[2](loc0: u128)
	11: LdConst[1](u128: 3402..)
	12: BitAnd
	13: LdU128(0)
	14: Gt
	15: Ret
}

public carry_add(Arg0: u64, Arg1: u64, Arg2: u64): u64 * u64 {
L3:	loc0: u64
L4:	loc1: u64
L5:	loc2: u128
B0:
	0: CopyLoc[2](Arg2: u64)
	1: LdU64(1)
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(7)
B2:
	5: LdU64(0)
	6: Abort
B3:
	7: MoveLoc[0](Arg0: u64)
	8: CastU128
	9: MoveLoc[1](Arg1: u64)
	10: CastU128
	11: Add
	12: MoveLoc[2](Arg2: u64)
	13: CastU128
	14: Add
	15: StLoc[5](loc2: u128)
	16: CopyLoc[5](loc2: u128)
	17: LdConst[2](u128: 1844..)
	18: Gt
	19: BrFalse(28)
B4:
	20: MoveLoc[5](loc2: u128)
	21: LdConst[2](u128: 1844..)
	22: BitAnd
	23: CastU64
	24: LdU64(1)
	25: StLoc[4](loc1: u64)
	26: StLoc[3](loc0: u64)
	27: Branch(33)
B5:
	28: MoveLoc[5](loc2: u128)
	29: CastU64
	30: LdU64(0)
	31: StLoc[4](loc1: u64)
	32: StLoc[3](loc0: u64)
B6:
	33: MoveLoc[3](loc0: u64)
	34: MoveLoc[4](loc1: u64)
	35: Ret
}

public add_check(Arg0: u64, Arg1: u64): bool {
B0:
	0: LdConst[0](u64: 1844..)
	1: MoveLoc[0](Arg0: u64)
	2: Sub
	3: MoveLoc[1](Arg1: u64)
	4: Ge
	5: Ret
}

Constants [
	0 => u64: 18446744073709551615
	1 => u128: 340282366920938463444927863358058659840
	2 => u128: 18446744073709551615
]
}

