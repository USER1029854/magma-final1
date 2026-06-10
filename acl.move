// Move bytecode v7
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.acl {
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::linked_table;
use 0000000000000000000000000000000000000000000000000000000000000001::option;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct ACL has store {
	permissions: LinkedTable<address, u128>
}

struct Member has copy, drop, store {
	address: address,
	permission: u128
}

public new(Arg0: &mut TxContext): ACL {
B0:
	0: MoveLoc[0](Arg0: &mut TxContext)
	1: Call linked_table::new<address, u128>(&mut TxContext): LinkedTable<address, u128>
	2: Pack[0](ACL)
	3: Ret
}

public add_role(Arg0: &mut ACL, Arg1: address, Arg2: u8) {
L3:	loc0: &mut u128
B0:
	0: CopyLoc[2](Arg2: u8)
	1: LdU8(128)
	2: Lt
	3: BrFalse(5)
B1:
	4: Branch(9)
B2:
	5: MoveLoc[0](Arg0: &mut ACL)
	6: Pop
	7: LdConst[0](u64: 1)
	8: Abort
B3:
	9: CopyLoc[0](Arg0: &mut ACL)
	10: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	11: CopyLoc[1](Arg1: address)
	12: Call linked_table::contains<address, u128>(&LinkedTable<address, u128>, address): bool
	13: BrFalse(28)
B4:
	14: MoveLoc[0](Arg0: &mut ACL)
	15: MutBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	16: MoveLoc[1](Arg1: address)
	17: Call linked_table::borrow_mut<address, u128>(&mut LinkedTable<address, u128>, address): &mut u128
	18: StLoc[3](loc0: &mut u128)
	19: CopyLoc[3](loc0: &mut u128)
	20: ReadRef
	21: LdU128(1)
	22: MoveLoc[2](Arg2: u8)
	23: Shl
	24: BitOr
	25: MoveLoc[3](loc0: &mut u128)
	26: WriteRef
	27: Branch(35)
B5:
	28: MoveLoc[0](Arg0: &mut ACL)
	29: MutBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	30: MoveLoc[1](Arg1: address)
	31: LdU128(1)
	32: MoveLoc[2](Arg2: u8)
	33: Shl
	34: Call linked_table::push_back<address, u128>(&mut LinkedTable<address, u128>, address, u128)
B6:
	35: Ret
}

public get_members(Arg0: &ACL): vector<Member> {
L1:	loc0: address
L2:	loc1: Option<address>
L3:	loc2: &Node<address, u128>
L4:	loc3: vector<Member>
B0:
	0: VecPack(20, 0)
	1: StLoc[4](loc3: vector<Member>)
	2: CopyLoc[0](Arg0: &ACL)
	3: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	4: Call linked_table::head<address, u128>(&LinkedTable<address, u128>): Option<address>
	5: StLoc[2](loc1: Option<address>)
B1:
	6: ImmBorrowLoc[2](loc1: Option<address>)
	7: Call option::is_some<address>(&Option<address>): bool
	8: BrFalse(30)
B2:
	9: Branch(10)
B3:
	10: ImmBorrowLoc[2](loc1: Option<address>)
	11: Call option::borrow<address>(&Option<address>): &address
	12: ReadRef
	13: StLoc[1](loc0: address)
	14: CopyLoc[0](Arg0: &ACL)
	15: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	16: CopyLoc[1](loc0: address)
	17: Call linked_table::borrow_node<address, u128>(&LinkedTable<address, u128>, address): &Node<address, u128>
	18: StLoc[3](loc2: &Node<address, u128>)
	19: MutBorrowLoc[4](loc3: vector<Member>)
	20: MoveLoc[1](loc0: address)
	21: CopyLoc[3](loc2: &Node<address, u128>)
	22: Call linked_table::borrow_value<address, u128>(&Node<address, u128>): &u128
	23: ReadRef
	24: Pack[1](Member)
	25: VecPushBack(20)
	26: MoveLoc[3](loc2: &Node<address, u128>)
	27: Call linked_table::next<address, u128>(&Node<address, u128>): Option<address>
	28: StLoc[2](loc1: Option<address>)
	29: Branch(6)
B4:
	30: MoveLoc[0](Arg0: &ACL)
	31: Pop
	32: MoveLoc[4](loc3: vector<Member>)
	33: Ret
}

public get_permission(Arg0: &ACL, Arg1: address): u128 {
L2:	loc0: u128
B0:
	0: CopyLoc[0](Arg0: &ACL)
	1: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	2: CopyLoc[1](Arg1: address)
	3: Call linked_table::contains<address, u128>(&LinkedTable<address, u128>, address): bool
	4: Not
	5: BrFalse(11)
B1:
	6: MoveLoc[0](Arg0: &ACL)
	7: Pop
	8: LdU128(0)
	9: StLoc[2](loc0: u128)
	10: Branch(17)
B2:
	11: MoveLoc[0](Arg0: &ACL)
	12: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	13: MoveLoc[1](Arg1: address)
	14: Call linked_table::borrow<address, u128>(&LinkedTable<address, u128>, address): &u128
	15: ReadRef
	16: StLoc[2](loc0: u128)
B3:
	17: MoveLoc[2](loc0: u128)
	18: Ret
}

public has_role(Arg0: &ACL, Arg1: address, Arg2: u8): bool {
L3:	loc0: bool
B0:
	0: CopyLoc[2](Arg2: u8)
	1: LdU8(128)
	2: Lt
	3: BrFalse(5)
B1:
	4: Branch(9)
B2:
	5: MoveLoc[0](Arg0: &ACL)
	6: Pop
	7: LdConst[0](u64: 1)
	8: Abort
B3:
	9: CopyLoc[0](Arg0: &ACL)
	10: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	11: CopyLoc[1](Arg1: address)
	12: Call linked_table::contains<address, u128>(&LinkedTable<address, u128>, address): bool
	13: BrFalse(27)
B4:
	14: MoveLoc[0](Arg0: &ACL)
	15: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	16: MoveLoc[1](Arg1: address)
	17: Call linked_table::borrow<address, u128>(&LinkedTable<address, u128>, address): &u128
	18: ReadRef
	19: LdU128(1)
	20: MoveLoc[2](Arg2: u8)
	21: Shl
	22: BitAnd
	23: LdU128(0)
	24: Gt
	25: StLoc[3](loc0: bool)
	26: Branch(31)
B5:
	27: MoveLoc[0](Arg0: &ACL)
	28: Pop
	29: LdFalse
	30: StLoc[3](loc0: bool)
B6:
	31: MoveLoc[3](loc0: bool)
	32: Ret
}

public remove_member(Arg0: &mut ACL, Arg1: address) {
B0:
	0: CopyLoc[0](Arg0: &mut ACL)
	1: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	2: CopyLoc[1](Arg1: address)
	3: Call linked_table::contains<address, u128>(&LinkedTable<address, u128>, address): bool
	4: BrFalse(11)
B1:
	5: MoveLoc[0](Arg0: &mut ACL)
	6: MutBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	7: MoveLoc[1](Arg1: address)
	8: Call linked_table::remove<address, u128>(&mut LinkedTable<address, u128>, address): u128
	9: Pop
	10: Branch(13)
B2:
	11: MoveLoc[0](Arg0: &mut ACL)
	12: Pop
B3:
	13: Ret
}

public remove_role(Arg0: &mut ACL, Arg1: address, Arg2: u8) {
L3:	loc0: &mut u128
B0:
	0: CopyLoc[2](Arg2: u8)
	1: LdU8(128)
	2: Lt
	3: BrFalse(5)
B1:
	4: Branch(9)
B2:
	5: MoveLoc[0](Arg0: &mut ACL)
	6: Pop
	7: LdConst[0](u64: 1)
	8: Abort
B3:
	9: CopyLoc[0](Arg0: &mut ACL)
	10: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	11: CopyLoc[1](Arg1: address)
	12: Call linked_table::contains<address, u128>(&LinkedTable<address, u128>, address): bool
	13: BrFalse(40)
B4:
	14: MoveLoc[0](Arg0: &mut ACL)
	15: MutBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	16: MoveLoc[1](Arg1: address)
	17: Call linked_table::borrow_mut<address, u128>(&mut LinkedTable<address, u128>, address): &mut u128
	18: StLoc[3](loc0: &mut u128)
	19: CopyLoc[3](loc0: &mut u128)
	20: ReadRef
	21: LdU128(1)
	22: CopyLoc[2](Arg2: u8)
	23: Shl
	24: BitAnd
	25: LdU128(0)
	26: Gt
	27: BrFalse(37)
B5:
	28: CopyLoc[3](loc0: &mut u128)
	29: ReadRef
	30: LdU128(1)
	31: MoveLoc[2](Arg2: u8)
	32: Shl
	33: Sub
	34: MoveLoc[3](loc0: &mut u128)
	35: WriteRef
	36: Branch(42)
B6:
	37: MoveLoc[3](loc0: &mut u128)
	38: Pop
	39: Branch(42)
B7:
	40: MoveLoc[0](Arg0: &mut ACL)
	41: Pop
B8:
	42: Ret
}

public set_roles(Arg0: &mut ACL, Arg1: address, Arg2: u128) {
B0:
	0: CopyLoc[0](Arg0: &mut ACL)
	1: ImmBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	2: CopyLoc[1](Arg1: address)
	3: Call linked_table::contains<address, u128>(&LinkedTable<address, u128>, address): bool
	4: BrFalse(12)
B1:
	5: MoveLoc[2](Arg2: u128)
	6: MoveLoc[0](Arg0: &mut ACL)
	7: MutBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	8: MoveLoc[1](Arg1: address)
	9: Call linked_table::borrow_mut<address, u128>(&mut LinkedTable<address, u128>, address): &mut u128
	10: WriteRef
	11: Branch(17)
B2:
	12: MoveLoc[0](Arg0: &mut ACL)
	13: MutBorrowField[0](ACL.permissions: LinkedTable<address, u128>)
	14: MoveLoc[1](Arg1: address)
	15: MoveLoc[2](Arg2: u128)
	16: Call linked_table::push_back<address, u128>(&mut LinkedTable<address, u128>, address, u128)
B3:
	17: Ret
}

Constants [
	0 => u64: 1
]
}

