// Move bytecode v7
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.utils {
use 0000000000000000000000000000000000000000000000000000000000000001::string;
use 0000000000000000000000000000000000000000000000000000000000000001::vector;

public str(Arg0: u64): String {
L1:	loc0: u8
L2:	loc1: vector<u8>
B0:
	0: CopyLoc[0](Arg0: u64)
	1: LdU64(0)
	2: Eq
	3: BrFalse(7)
B1:
	4: LdConst[0](vector<u8>: "0" ..)
	5: Call string::utf8(vector<u8>): String
	6: Ret
B2:
	7: VecPack(5, 0)
	8: StLoc[2](loc1: vector<u8>)
B3:
	9: CopyLoc[0](Arg0: u64)
	10: LdU64(0)
	11: Gt
	12: BrFalse(28)
B4:
	13: CopyLoc[0](Arg0: u64)
	14: LdU64(10)
	15: Mod
	16: CastU8
	17: StLoc[1](loc0: u8)
	18: MoveLoc[0](Arg0: u64)
	19: LdU64(10)
	20: Div
	21: StLoc[0](Arg0: u64)
	22: MutBorrowLoc[2](loc1: vector<u8>)
	23: MoveLoc[1](loc0: u8)
	24: LdU8(48)
	25: Add
	26: VecPushBack(5)
	27: Branch(9)
B5:
	28: MutBorrowLoc[2](loc1: vector<u8>)
	29: Call vector::reverse<u8>(&mut vector<u8>)
	30: MoveLoc[2](loc1: vector<u8>)
	31: Call string::utf8(vector<u8>): String
	32: Ret
}

Constants [
	0 => vector<u8>: "0" // interpreted as UTF8 string
]
}

