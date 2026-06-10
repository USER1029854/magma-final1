// Move bytecode v6
module 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246.full_math_u128 {

public mul_div_floor(Arg0: u128, Arg1: u128, Arg2: u128): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: MoveLoc[1](Arg1: u128)
	2: Call full_mul(u128, u128): u256
	3: MoveLoc[2](Arg2: u128)
	4: CastU256
	5: Div
	6: CastU128
	7: Ret
}

public mul_div_round(Arg0: u128, Arg1: u128, Arg2: u128): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: MoveLoc[1](Arg1: u128)
	2: Call full_mul(u128, u128): u256
	3: CopyLoc[2](Arg2: u128)
	4: CastU256
	5: LdU8(1)
	6: Shr
	7: Add
	8: MoveLoc[2](Arg2: u128)
	9: CastU256
	10: Div
	11: CastU128
	12: Ret
}

public mul_div_ceil(Arg0: u128, Arg1: u128, Arg2: u128): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: MoveLoc[1](Arg1: u128)
	2: Call full_mul(u128, u128): u256
	3: CopyLoc[2](Arg2: u128)
	4: CastU256
	5: LdU256(1)
	6: Sub
	7: Add
	8: MoveLoc[2](Arg2: u128)
	9: CastU256
	10: Div
	11: CastU128
	12: Ret
}

public mul_shr(Arg0: u128, Arg1: u128, Arg2: u8): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: MoveLoc[1](Arg1: u128)
	2: Call full_mul(u128, u128): u256
	3: MoveLoc[2](Arg2: u8)
	4: Shr
	5: CastU128
	6: Ret
}

public mul_shl(Arg0: u128, Arg1: u128, Arg2: u8): u128 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: MoveLoc[1](Arg1: u128)
	2: Call full_mul(u128, u128): u256
	3: MoveLoc[2](Arg2: u8)
	4: Shl
	5: CastU128
	6: Ret
}

public full_mul(Arg0: u128, Arg1: u128): u256 {
B0:
	0: MoveLoc[0](Arg0: u128)
	1: CastU256
	2: MoveLoc[1](Arg1: u128)
	3: CastU256
	4: Mul
	5: Ret
}

}

