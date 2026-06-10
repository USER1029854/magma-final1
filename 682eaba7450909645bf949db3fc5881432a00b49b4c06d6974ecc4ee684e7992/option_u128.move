// Move bytecode v6
module 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992.option_u128 {

struct OptionU128 has copy, drop, store {
	is_none: bool,
	v: u128
}

public some(Arg0: u128): OptionU128 {
B0:
	0: LdFalse
	1: MoveLoc[0](Arg0: u128)
	2: Pack[0](OptionU128)
	3: Ret
}

public none(): OptionU128 {
B0:
	0: LdTrue
	1: LdU128(0)
	2: Pack[0](OptionU128)
	3: Ret
}

public borrow(Arg0: &OptionU128): u128 {
B0:
	0: CopyLoc[0](Arg0: &OptionU128)
	1: ImmBorrowField[0](OptionU128.is_none: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(10)
B2:
	6: MoveLoc[0](Arg0: &OptionU128)
	7: Pop
	8: LdConst[0](u64: 0)
	9: Abort
B3:
	10: MoveLoc[0](Arg0: &OptionU128)
	11: ImmBorrowField[1](OptionU128.v: u128)
	12: ReadRef
	13: Ret
}

public borrow_mut(Arg0: &mut OptionU128): &mut u128 {
B0:
	0: CopyLoc[0](Arg0: &mut OptionU128)
	1: ImmBorrowField[0](OptionU128.is_none: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(10)
B2:
	6: MoveLoc[0](Arg0: &mut OptionU128)
	7: Pop
	8: LdConst[0](u64: 0)
	9: Abort
B3:
	10: MoveLoc[0](Arg0: &mut OptionU128)
	11: MutBorrowField[1](OptionU128.v: u128)
	12: Ret
}

public swap_or_fill(Arg0: &mut OptionU128, Arg1: u128) {
B0:
	0: LdFalse
	1: CopyLoc[0](Arg0: &mut OptionU128)
	2: MutBorrowField[0](OptionU128.is_none: bool)
	3: WriteRef
	4: MoveLoc[1](Arg1: u128)
	5: MoveLoc[0](Arg0: &mut OptionU128)
	6: MutBorrowField[1](OptionU128.v: u128)
	7: WriteRef
	8: Ret
}

public is_some(Arg0: &OptionU128): bool {
B0:
	0: MoveLoc[0](Arg0: &OptionU128)
	1: ImmBorrowField[0](OptionU128.is_none: bool)
	2: ReadRef
	3: Not
	4: Ret
}

public is_none(Arg0: &OptionU128): bool {
B0:
	0: MoveLoc[0](Arg0: &OptionU128)
	1: ImmBorrowField[0](OptionU128.is_none: bool)
	2: ReadRef
	3: Ret
}

public contains(Arg0: &OptionU128, Arg1: u128): bool {
B0:
	0: CopyLoc[0](Arg0: &OptionU128)
	1: ImmBorrowField[0](OptionU128.is_none: bool)
	2: ReadRef
	3: BrFalse(8)
B1:
	4: MoveLoc[0](Arg0: &OptionU128)
	5: Pop
	6: LdFalse
	7: Ret
B2:
	8: MoveLoc[0](Arg0: &OptionU128)
	9: ImmBorrowField[1](OptionU128.v: u128)
	10: ReadRef
	11: MoveLoc[1](Arg1: u128)
	12: Eq
	13: Ret
}

public is_some_and_eq(Arg0: &OptionU128, Arg1: u128): bool {
L2:	loc0: bool
B0:
	0: CopyLoc[0](Arg0: &OptionU128)
	1: ImmBorrowField[0](OptionU128.is_none: bool)
	2: ReadRef
	3: Not
	4: BrFalse(12)
B1:
	5: MoveLoc[0](Arg0: &OptionU128)
	6: ImmBorrowField[1](OptionU128.v: u128)
	7: ReadRef
	8: MoveLoc[1](Arg1: u128)
	9: Eq
	10: StLoc[2](loc0: bool)
	11: Branch(16)
B2:
	12: MoveLoc[0](Arg0: &OptionU128)
	13: Pop
	14: LdFalse
	15: StLoc[2](loc0: bool)
B3:
	16: MoveLoc[2](loc0: bool)
	17: Ret
}

public is_some_and_lte(Arg0: &OptionU128, Arg1: u128): bool {
L2:	loc0: bool
B0:
	0: CopyLoc[0](Arg0: &OptionU128)
	1: ImmBorrowField[0](OptionU128.is_none: bool)
	2: ReadRef
	3: Not
	4: BrFalse(12)
B1:
	5: MoveLoc[0](Arg0: &OptionU128)
	6: ImmBorrowField[1](OptionU128.v: u128)
	7: ReadRef
	8: MoveLoc[1](Arg1: u128)
	9: Le
	10: StLoc[2](loc0: bool)
	11: Branch(16)
B2:
	12: MoveLoc[0](Arg0: &OptionU128)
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

