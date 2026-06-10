// Move bytecode v6
module 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992.option_u64 {

struct OptionU64 has copy, drop, store {
	is_none: bool,
	v: u64
}

public some(Arg0: u64): OptionU64 {
B0:
	0: LdFalse
	1: MoveLoc[0](Arg0: u64)
	2: Pack[0](OptionU64)
	3: Ret
}

public none(): OptionU64 {
B0:
	0: LdTrue
	1: LdU64(0)
	2: Pack[0](OptionU64)
	3: Ret
}

public borrow(Arg0: &OptionU64): u64 {
B0:
	0: CopyLoc[0](Arg0: &OptionU64)
	1: ImmBorrowField[0](OptionU64.is_none: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(10)
B2:
	6: MoveLoc[0](Arg0: &OptionU64)
	7: Pop
	8: LdConst[0](u64: 0)
	9: Abort
B3:
	10: MoveLoc[0](Arg0: &OptionU64)
	11: ImmBorrowField[1](OptionU64.v: u64)
	12: ReadRef
	13: Ret
}

public borrow_mut(Arg0: &mut OptionU64): &mut u64 {
B0:
	0: CopyLoc[0](Arg0: &mut OptionU64)
	1: ImmBorrowField[0](OptionU64.is_none: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(10)
B2:
	6: MoveLoc[0](Arg0: &mut OptionU64)
	7: Pop
	8: LdConst[0](u64: 0)
	9: Abort
B3:
	10: MoveLoc[0](Arg0: &mut OptionU64)
	11: MutBorrowField[1](OptionU64.v: u64)
	12: Ret
}

public swap_or_fill(Arg0: &mut OptionU64, Arg1: u64) {
B0:
	0: LdFalse
	1: CopyLoc[0](Arg0: &mut OptionU64)
	2: MutBorrowField[0](OptionU64.is_none: bool)
	3: WriteRef
	4: MoveLoc[1](Arg1: u64)
	5: MoveLoc[0](Arg0: &mut OptionU64)
	6: MutBorrowField[1](OptionU64.v: u64)
	7: WriteRef
	8: Ret
}

public is_some(Arg0: &OptionU64): bool {
B0:
	0: MoveLoc[0](Arg0: &OptionU64)
	1: ImmBorrowField[0](OptionU64.is_none: bool)
	2: ReadRef
	3: Not
	4: Ret
}

public is_none(Arg0: &OptionU64): bool {
B0:
	0: MoveLoc[0](Arg0: &OptionU64)
	1: ImmBorrowField[0](OptionU64.is_none: bool)
	2: ReadRef
	3: Ret
}

public contains(Arg0: &OptionU64, Arg1: u64): bool {
L2:	loc0: bool
B0:
	0: CopyLoc[0](Arg0: &OptionU64)
	1: ImmBorrowField[0](OptionU64.is_none: bool)
	2: ReadRef
	3: Not
	4: BrFalse(12)
B1:
	5: MoveLoc[0](Arg0: &OptionU64)
	6: ImmBorrowField[1](OptionU64.v: u64)
	7: ReadRef
	8: MoveLoc[1](Arg1: u64)
	9: Eq
	10: StLoc[2](loc0: bool)
	11: Branch(16)
B2:
	12: MoveLoc[0](Arg0: &OptionU64)
	13: Pop
	14: LdFalse
	15: StLoc[2](loc0: bool)
B3:
	16: MoveLoc[2](loc0: bool)
	17: Ret
}

public is_some_and_lte(Arg0: &OptionU64, Arg1: u64): bool {
L2:	loc0: bool
B0:
	0: CopyLoc[0](Arg0: &OptionU64)
	1: ImmBorrowField[0](OptionU64.is_none: bool)
	2: ReadRef
	3: Not
	4: BrFalse(12)
B1:
	5: MoveLoc[0](Arg0: &OptionU64)
	6: ImmBorrowField[1](OptionU64.v: u64)
	7: ReadRef
	8: MoveLoc[1](Arg1: u64)
	9: Le
	10: StLoc[2](loc0: bool)
	11: Branch(16)
B2:
	12: MoveLoc[0](Arg0: &OptionU64)
	13: Pop
	14: LdFalse
	15: StLoc[2](loc0: bool)
B3:
	16: MoveLoc[2](loc0: bool)
	17: Ret
}

Constants [
	0 => u64: 0
]
}

