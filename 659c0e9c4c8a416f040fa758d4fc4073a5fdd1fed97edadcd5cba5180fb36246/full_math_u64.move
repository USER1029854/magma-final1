// Move bytecode v6
module 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246.full_math_u64 {

public mul_div_floor(Arg0: u64, Arg1: u64, Arg2: u64): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: MoveLoc[1](Arg1: u64)
	2: Call full_mul(u64, u64): u128
	3: MoveLoc[2](Arg2: u64)
	4: CastU128
	5: Div
	6: CastU64
	7: Ret
}

public mul_div_round(Arg0: u64, Arg1: u64, Arg2: u64): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: MoveLoc[1](Arg1: u64)
	2: Call full_mul(u64, u64): u128
	3: CopyLoc[2](Arg2: u64)
	4: CastU128
	5: LdU8(1)
	6: Shr
	7: Add
	8: MoveLoc[2](Arg2: u64)
	9: CastU128
	10: Div
	11: CastU64
	12: Ret
}

public mul_div_ceil(Arg0: u64, Arg1: u64, Arg2: u64): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: MoveLoc[1](Arg1: u64)
	2: Call full_mul(u64, u64): u128
	3: CopyLoc[2](Arg2: u64)
	4: CastU128
	5: LdU128(1)
	6: Sub
	7: Add
	8: MoveLoc[2](Arg2: u64)
	9: CastU128
	10: Div
	11: CastU64
	12: Ret
}

public mul_shr(Arg0: u64, Arg1: u64, Arg2: u8): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: MoveLoc[1](Arg1: u64)
	2: Call full_mul(u64, u64): u128
	3: MoveLoc[2](Arg2: u8)
	4: Shr
	5: CastU64
	6: Ret
}

public mul_shl(Arg0: u64, Arg1: u64, Arg2: u8): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: MoveLoc[1](Arg1: u64)
	2: Call full_mul(u64, u64): u128
	3: MoveLoc[2](Arg2: u8)
	4: Shl
	5: CastU64
	6: Ret
}

public full_mul(Arg0: u64, Arg1: u64): u128 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: CastU128
	2: MoveLoc[1](Arg1: u64)
	3: CastU128
	4: Mul
	5: Ret
}

}

