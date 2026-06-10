// Move bytecode v6
module 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246.math_u256 {

public div_mod(Arg0: u256, Arg1: u256): u256 * u256 {
L2:	loc0: u256
L3:	loc1: u256
B0:
	0: CopyLoc[0](Arg0: u256)
	1: CopyLoc[1](Arg1: u256)
	2: Div
	3: StLoc[2](loc0: u256)
	4: MoveLoc[0](Arg0: u256)
	5: CopyLoc[2](loc0: u256)
	6: MoveLoc[1](Arg1: u256)
	7: Mul
	8: Sub
	9: StLoc[3](loc1: u256)
	10: MoveLoc[2](loc0: u256)
	11: MoveLoc[3](loc1: u256)
	12: Ret
}

public shlw(Arg0: u256): u256 {
B0:
	0: MoveLoc[0](Arg0: u256)
	1: LdU8(64)
	2: Shl
	3: Ret
}

public shrw(Arg0: u256): u256 {
B0:
	0: MoveLoc[0](Arg0: u256)
	1: LdU8(64)
	2: Shr
	3: Ret
}

public checked_shlw(Arg0: u256): u256 * bool {
L1:	loc0: u256
L2:	loc1: bool
B0:
	0: CopyLoc[0](Arg0: u256)
	1: LdU256(115792089237316195417293883273301227089434195242432897623355228563449095127040)
	2: Gt
	3: BrFalse(9)
B1:
	4: LdU256(0)
	5: LdTrue
	6: StLoc[2](loc1: bool)
	7: StLoc[1](loc0: u256)
	8: Branch(15)
B2:
	9: MoveLoc[0](Arg0: u256)
	10: LdU8(64)
	11: Shl
	12: LdFalse
	13: StLoc[2](loc1: bool)
	14: StLoc[1](loc0: u256)
B3:
	15: MoveLoc[1](loc0: u256)
	16: MoveLoc[2](loc1: bool)
	17: Ret
}

public div_round(Arg0: u256, Arg1: u256, Arg2: bool): u256 {
L3:	loc0: bool
L4:	loc1: u256
L5:	loc2: u256
B0:
	0: CopyLoc[0](Arg0: u256)
	1: CopyLoc[1](Arg1: u256)
	2: Div
	3: StLoc[5](loc2: u256)
	4: MoveLoc[2](Arg2: bool)
	5: BrFalse(13)
B1:
	6: CopyLoc[5](loc2: u256)
	7: MoveLoc[1](Arg1: u256)
	8: Mul
	9: MoveLoc[0](Arg0: u256)
	10: Neq
	11: StLoc[3](loc0: bool)
	12: Branch(15)
B2:
	13: LdFalse
	14: StLoc[3](loc0: bool)
B3:
	15: MoveLoc[3](loc0: bool)
	16: BrFalse(22)
B4:
	17: MoveLoc[5](loc2: u256)
	18: LdU256(1)
	19: Add
	20: StLoc[4](loc1: u256)
	21: Branch(24)
B5:
	22: MoveLoc[5](loc2: u256)
	23: StLoc[4](loc1: u256)
B6:
	24: MoveLoc[4](loc1: u256)
	25: Ret
}

public add_check(Arg0: u256, Arg1: u256): bool {
B0:
	0: LdConst[0](u256: 1157..)
	1: MoveLoc[0](Arg0: u256)
	2: Sub
	3: MoveLoc[1](Arg1: u256)
	4: Ge
	5: Ret
}

Constants [
	0 => u256: 115792089237316195423570985008687907853269984665640564039457584007913129639935
]
}

