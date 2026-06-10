// Move bytecode v6
module 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992.random {

struct Random has copy, drop, store {
	seed: u64
}

public new(Arg0: u64): Random {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: Pack[0](Random)
	2: Ret
}

public seed(Arg0: &mut Random, Arg1: u64) {
B0:
	0: CopyLoc[0](Arg0: &mut Random)
	1: ImmBorrowField[0](Random.seed: u64)
	2: ReadRef
	3: CastU128
	4: MoveLoc[1](Arg1: u64)
	5: CastU128
	6: Add
	7: LdU128(18446744073709551615)
	8: BitAnd
	9: CastU64
	10: MoveLoc[0](Arg0: &mut Random)
	11: MutBorrowField[0](Random.seed: u64)
	12: WriteRef
	13: Ret
}

public rand_n(Arg0: &mut Random, Arg1: u64): u64 {
B0:
	0: LdU128(9223372036854775783)
	1: CopyLoc[0](Arg0: &mut Random)
	2: ImmBorrowField[0](Random.seed: u64)
	3: ReadRef
	4: CastU128
	5: LdU128(999983)
	6: Add
	7: Mul
	8: LdU8(1)
	9: Shr
	10: LdU128(18446744073709551615)
	11: BitAnd
	12: CastU64
	13: CopyLoc[0](Arg0: &mut Random)
	14: MutBorrowField[0](Random.seed: u64)
	15: WriteRef
	16: MoveLoc[0](Arg0: &mut Random)
	17: ImmBorrowField[0](Random.seed: u64)
	18: ReadRef
	19: MoveLoc[1](Arg1: u64)
	20: Mod
	21: Ret
}

public rand(Arg0: &mut Random): u64 {
B0:
	0: LdU128(9223372036854775783)
	1: CopyLoc[0](Arg0: &mut Random)
	2: ImmBorrowField[0](Random.seed: u64)
	3: ReadRef
	4: CastU128
	5: Mul
	6: LdU128(999983)
	7: Add
	8: LdU8(1)
	9: Shr
	10: LdU128(18446744073709551615)
	11: BitAnd
	12: CastU64
	13: CopyLoc[0](Arg0: &mut Random)
	14: MutBorrowField[0](Random.seed: u64)
	15: WriteRef
	16: MoveLoc[0](Arg0: &mut Random)
	17: ImmBorrowField[0](Random.seed: u64)
	18: ReadRef
	19: Ret
}

public seed_rand(Arg0: &mut Random, Arg1: u64): u64 {
B0:
	0: CopyLoc[0](Arg0: &mut Random)
	1: ImmBorrowField[0](Random.seed: u64)
	2: ReadRef
	3: CastU128
	4: MoveLoc[1](Arg1: u64)
	5: CastU128
	6: Add
	7: LdU128(18446744073709551615)
	8: BitAnd
	9: CastU64
	10: CopyLoc[0](Arg0: &mut Random)
	11: MutBorrowField[0](Random.seed: u64)
	12: WriteRef
	13: LdU128(9223372036854775783)
	14: CopyLoc[0](Arg0: &mut Random)
	15: ImmBorrowField[0](Random.seed: u64)
	16: ReadRef
	17: CastU128
	18: LdU128(999983)
	19: Add
	20: Mul
	21: LdU8(1)
	22: Shr
	23: LdU128(18446744073709551615)
	24: BitAnd
	25: CastU64
	26: CopyLoc[0](Arg0: &mut Random)
	27: MutBorrowField[0](Random.seed: u64)
	28: WriteRef
	29: MoveLoc[0](Arg0: &mut Random)
	30: ImmBorrowField[0](Random.seed: u64)
	31: ReadRef
	32: Ret
}

}

