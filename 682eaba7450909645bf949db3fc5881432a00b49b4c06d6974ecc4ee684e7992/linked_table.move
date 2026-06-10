// Move bytecode v6
module 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992.linked_table {
use 0000000000000000000000000000000000000000000000000000000000000001::option;
use 0000000000000000000000000000000000000000000000000000000000000002::dynamic_field;
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct LinkedTable<Ty0: copy + drop + store, phantom Ty1: store> has store, key {
	id: UID,
	head: Option<Ty0>,
	tail: Option<Ty0>,
	size: u64
}

struct Node<Ty0: copy + drop + store, Ty1: store> has store {
	prev: Option<Ty0>,
	next: Option<Ty0>,
	value: Ty1
}

public new<Ty0: copy + drop + store, Ty1: store>(Arg0: &mut TxContext): LinkedTable<Ty0, Ty1> {
B0:
	0: MoveLoc[0](Arg0: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: Call option::none<Ty0>(): Option<Ty0>
	3: Call option::none<Ty0>(): Option<Ty0>
	4: LdU64(0)
	5: PackGeneric[0](LinkedTable<Ty0, Ty1>)
	6: Ret
}

public is_empty<Ty0: copy + drop + store, Ty1: store>(Arg0: &LinkedTable<Ty0, Ty1>): bool {
B0:
	0: MoveLoc[0](Arg0: &LinkedTable<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[0](LinkedTable.size: u64)
	2: ReadRef
	3: LdU64(0)
	4: Eq
	5: Ret
}

public length<Ty0: copy + drop + store, Ty1: store>(Arg0: &LinkedTable<Ty0, Ty1>): u64 {
B0:
	0: MoveLoc[0](Arg0: &LinkedTable<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[0](LinkedTable.size: u64)
	2: ReadRef
	3: Ret
}

public contains<Ty0: copy + drop + store, Ty1: store>(Arg0: &LinkedTable<Ty0, Ty1>, Arg1: Ty0): bool {
B0:
	0: MoveLoc[0](Arg0: &LinkedTable<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](LinkedTable.id: UID)
	2: MoveLoc[1](Arg1: Ty0)
	3: Call dynamic_field::exists_with_type<Ty0, Node<Ty0, Ty1>>(&UID, Ty0): bool
	4: Ret
}

public head<Ty0: copy + drop + store, Ty1: store>(Arg0: &LinkedTable<Ty0, Ty1>): Option<Ty0> {
B0:
	0: MoveLoc[0](Arg0: &LinkedTable<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](LinkedTable.head: Option<Ty0>)
	2: ReadRef
	3: Ret
}

public tail<Ty0: copy + drop + store, Ty1: store>(Arg0: &LinkedTable<Ty0, Ty1>): Option<Ty0> {
B0:
	0: MoveLoc[0](Arg0: &LinkedTable<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[3](LinkedTable.tail: Option<Ty0>)
	2: ReadRef
	3: Ret
}

public next<Ty0: copy + drop + store, Ty1: store>(Arg0: &Node<Ty0, Ty1>): Option<Ty0> {
B0:
	0: MoveLoc[0](Arg0: &Node<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	2: ReadRef
	3: Ret
}

public prev<Ty0: copy + drop + store, Ty1: store>(Arg0: &Node<Ty0, Ty1>): Option<Ty0> {
B0:
	0: MoveLoc[0](Arg0: &Node<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	2: ReadRef
	3: Ret
}

public borrow<Ty0: copy + drop + store, Ty1: store>(Arg0: &LinkedTable<Ty0, Ty1>, Arg1: Ty0): &Ty1 {
B0:
	0: MoveLoc[0](Arg0: &LinkedTable<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](LinkedTable.id: UID)
	2: MoveLoc[1](Arg1: Ty0)
	3: Call dynamic_field::borrow<Ty0, Node<Ty0, Ty1>>(&UID, Ty0): &Node<Ty0, Ty1>
	4: ImmBorrowFieldGeneric[6](Node.value: Ty1)
	5: Ret
}

public borrow_mut<Ty0: copy + drop + store, Ty1: store>(Arg0: &mut LinkedTable<Ty0, Ty1>, Arg1: Ty0): &mut Ty1 {
B0:
	0: MoveLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	1: MutBorrowFieldGeneric[1](LinkedTable.id: UID)
	2: MoveLoc[1](Arg1: Ty0)
	3: Call dynamic_field::borrow_mut<Ty0, Node<Ty0, Ty1>>(&mut UID, Ty0): &mut Node<Ty0, Ty1>
	4: MutBorrowFieldGeneric[6](Node.value: Ty1)
	5: Ret
}

public borrow_node<Ty0: copy + drop + store, Ty1: store>(Arg0: &LinkedTable<Ty0, Ty1>, Arg1: Ty0): &Node<Ty0, Ty1> {
B0:
	0: MoveLoc[0](Arg0: &LinkedTable<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](LinkedTable.id: UID)
	2: MoveLoc[1](Arg1: Ty0)
	3: Call dynamic_field::borrow<Ty0, Node<Ty0, Ty1>>(&UID, Ty0): &Node<Ty0, Ty1>
	4: Ret
}

public borrow_mut_node<Ty0: copy + drop + store, Ty1: store>(Arg0: &mut LinkedTable<Ty0, Ty1>, Arg1: Ty0): &mut Node<Ty0, Ty1> {
B0:
	0: MoveLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	1: MutBorrowFieldGeneric[1](LinkedTable.id: UID)
	2: MoveLoc[1](Arg1: Ty0)
	3: Call dynamic_field::borrow_mut<Ty0, Node<Ty0, Ty1>>(&mut UID, Ty0): &mut Node<Ty0, Ty1>
	4: Ret
}

public borrow_value<Ty0: copy + drop + store, Ty1: store>(Arg0: &Node<Ty0, Ty1>): &Ty1 {
B0:
	0: MoveLoc[0](Arg0: &Node<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[6](Node.value: Ty1)
	2: Ret
}

public borrow_mut_value<Ty0: copy + drop + store, Ty1: store>(Arg0: &mut Node<Ty0, Ty1>): &mut Ty1 {
B0:
	0: MoveLoc[0](Arg0: &mut Node<Ty0, Ty1>)
	1: MutBorrowFieldGeneric[6](Node.value: Ty1)
	2: Ret
}

public push_back<Ty0: copy + drop + store, Ty1: store>(Arg0: &mut LinkedTable<Ty0, Ty1>, Arg1: Ty0, Arg2: Ty1) {
L3:	loc0: Node<Ty0, Ty1>
B0:
	0: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[3](LinkedTable.tail: Option<Ty0>)
	2: ReadRef
	3: Call option::none<Ty0>(): Option<Ty0>
	4: MoveLoc[2](Arg2: Ty1)
	5: PackGeneric[1](Node<Ty0, Ty1>)
	6: StLoc[3](loc0: Node<Ty0, Ty1>)
	7: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	8: MutBorrowFieldGeneric[3](LinkedTable.tail: Option<Ty0>)
	9: CopyLoc[1](Arg1: Ty0)
	10: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	11: Pop
	12: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	13: ImmBorrowFieldGeneric[2](LinkedTable.head: Option<Ty0>)
	14: Call option::is_none<Ty0>(&Option<Ty0>): bool
	15: BrFalse(21)
B1:
	16: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	17: MutBorrowFieldGeneric[2](LinkedTable.head: Option<Ty0>)
	18: CopyLoc[1](Arg1: Ty0)
	19: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	20: Pop
B2:
	21: ImmBorrowLoc[3](loc0: Node<Ty0, Ty1>)
	22: ImmBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	23: Call option::is_some<Ty0>(&Option<Ty0>): bool
	24: BrFalse(35)
B3:
	25: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	26: ImmBorrowLoc[3](loc0: Node<Ty0, Ty1>)
	27: ImmBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	28: Call option::borrow<Ty0>(&Option<Ty0>): &Ty0
	29: ReadRef
	30: Call borrow_mut_node<Ty0, Ty1>(&mut LinkedTable<Ty0, Ty1>, Ty0): &mut Node<Ty0, Ty1>
	31: MutBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	32: CopyLoc[1](Arg1: Ty0)
	33: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	34: Pop
B4:
	35: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	36: MutBorrowFieldGeneric[1](LinkedTable.id: UID)
	37: MoveLoc[1](Arg1: Ty0)
	38: MoveLoc[3](loc0: Node<Ty0, Ty1>)
	39: Call dynamic_field::add<Ty0, Node<Ty0, Ty1>>(&mut UID, Ty0, Node<Ty0, Ty1>)
	40: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	41: ImmBorrowFieldGeneric[0](LinkedTable.size: u64)
	42: ReadRef
	43: LdU64(1)
	44: Add
	45: MoveLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	46: MutBorrowFieldGeneric[0](LinkedTable.size: u64)
	47: WriteRef
	48: Ret
}

public push_front<Ty0: copy + drop + store, Ty1: store>(Arg0: &mut LinkedTable<Ty0, Ty1>, Arg1: Ty0, Arg2: Ty1) {
L3:	loc0: Node<Ty0, Ty1>
B0:
	0: Call option::none<Ty0>(): Option<Ty0>
	1: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	2: ImmBorrowFieldGeneric[2](LinkedTable.head: Option<Ty0>)
	3: ReadRef
	4: MoveLoc[2](Arg2: Ty1)
	5: PackGeneric[1](Node<Ty0, Ty1>)
	6: StLoc[3](loc0: Node<Ty0, Ty1>)
	7: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	8: MutBorrowFieldGeneric[2](LinkedTable.head: Option<Ty0>)
	9: CopyLoc[1](Arg1: Ty0)
	10: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	11: Pop
	12: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	13: ImmBorrowFieldGeneric[3](LinkedTable.tail: Option<Ty0>)
	14: Call option::is_none<Ty0>(&Option<Ty0>): bool
	15: BrFalse(21)
B1:
	16: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	17: MutBorrowFieldGeneric[3](LinkedTable.tail: Option<Ty0>)
	18: CopyLoc[1](Arg1: Ty0)
	19: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	20: Pop
B2:
	21: ImmBorrowLoc[3](loc0: Node<Ty0, Ty1>)
	22: ImmBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	23: Call option::is_some<Ty0>(&Option<Ty0>): bool
	24: BrFalse(35)
B3:
	25: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	26: ImmBorrowLoc[3](loc0: Node<Ty0, Ty1>)
	27: ImmBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	28: Call option::borrow<Ty0>(&Option<Ty0>): &Ty0
	29: ReadRef
	30: Call borrow_mut_node<Ty0, Ty1>(&mut LinkedTable<Ty0, Ty1>, Ty0): &mut Node<Ty0, Ty1>
	31: MutBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	32: CopyLoc[1](Arg1: Ty0)
	33: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	34: Pop
B4:
	35: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	36: MutBorrowFieldGeneric[1](LinkedTable.id: UID)
	37: MoveLoc[1](Arg1: Ty0)
	38: MoveLoc[3](loc0: Node<Ty0, Ty1>)
	39: Call dynamic_field::add<Ty0, Node<Ty0, Ty1>>(&mut UID, Ty0, Node<Ty0, Ty1>)
	40: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	41: ImmBorrowFieldGeneric[0](LinkedTable.size: u64)
	42: ReadRef
	43: LdU64(1)
	44: Add
	45: MoveLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	46: MutBorrowFieldGeneric[0](LinkedTable.size: u64)
	47: WriteRef
	48: Ret
}

public insert_before<Ty0: copy + drop + store, Ty1: store>(Arg0: &mut LinkedTable<Ty0, Ty1>, Arg1: Ty0, Arg2: Ty0, Arg3: Ty1) {
L4:	loc0: &mut Node<Ty0, Ty1>
L5:	loc1: Node<Ty0, Ty1>
B0:
	0: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	1: CopyLoc[1](Arg1: Ty0)
	2: Call borrow_mut_node<Ty0, Ty1>(&mut LinkedTable<Ty0, Ty1>, Ty0): &mut Node<Ty0, Ty1>
	3: StLoc[4](loc0: &mut Node<Ty0, Ty1>)
	4: CopyLoc[4](loc0: &mut Node<Ty0, Ty1>)
	5: ImmBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	6: ReadRef
	7: MoveLoc[1](Arg1: Ty0)
	8: Call option::some<Ty0>(Ty0): Option<Ty0>
	9: MoveLoc[3](Arg3: Ty1)
	10: PackGeneric[1](Node<Ty0, Ty1>)
	11: StLoc[5](loc1: Node<Ty0, Ty1>)
	12: MoveLoc[4](loc0: &mut Node<Ty0, Ty1>)
	13: MutBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	14: CopyLoc[2](Arg2: Ty0)
	15: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	16: Pop
	17: ImmBorrowLoc[5](loc1: Node<Ty0, Ty1>)
	18: ImmBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	19: Call option::is_some<Ty0>(&Option<Ty0>): bool
	20: BrFalse(32)
B1:
	21: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	22: ImmBorrowLoc[5](loc1: Node<Ty0, Ty1>)
	23: ImmBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	24: Call option::borrow<Ty0>(&Option<Ty0>): &Ty0
	25: ReadRef
	26: Call borrow_mut_node<Ty0, Ty1>(&mut LinkedTable<Ty0, Ty1>, Ty0): &mut Node<Ty0, Ty1>
	27: MutBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	28: CopyLoc[2](Arg2: Ty0)
	29: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	30: Pop
	31: Branch(37)
B2:
	32: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	33: MutBorrowFieldGeneric[2](LinkedTable.head: Option<Ty0>)
	34: CopyLoc[2](Arg2: Ty0)
	35: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	36: Pop
B3:
	37: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	38: MutBorrowFieldGeneric[1](LinkedTable.id: UID)
	39: MoveLoc[2](Arg2: Ty0)
	40: MoveLoc[5](loc1: Node<Ty0, Ty1>)
	41: Call dynamic_field::add<Ty0, Node<Ty0, Ty1>>(&mut UID, Ty0, Node<Ty0, Ty1>)
	42: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	43: ImmBorrowFieldGeneric[0](LinkedTable.size: u64)
	44: ReadRef
	45: LdU64(1)
	46: Add
	47: MoveLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	48: MutBorrowFieldGeneric[0](LinkedTable.size: u64)
	49: WriteRef
	50: Ret
}

public insert_after<Ty0: copy + drop + store, Ty1: store>(Arg0: &mut LinkedTable<Ty0, Ty1>, Arg1: Ty0, Arg2: Ty0, Arg3: Ty1) {
L4:	loc0: &mut Node<Ty0, Ty1>
L5:	loc1: Node<Ty0, Ty1>
B0:
	0: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	1: CopyLoc[1](Arg1: Ty0)
	2: Call borrow_mut_node<Ty0, Ty1>(&mut LinkedTable<Ty0, Ty1>, Ty0): &mut Node<Ty0, Ty1>
	3: StLoc[4](loc0: &mut Node<Ty0, Ty1>)
	4: MoveLoc[1](Arg1: Ty0)
	5: Call option::some<Ty0>(Ty0): Option<Ty0>
	6: CopyLoc[4](loc0: &mut Node<Ty0, Ty1>)
	7: ImmBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	8: ReadRef
	9: MoveLoc[3](Arg3: Ty1)
	10: PackGeneric[1](Node<Ty0, Ty1>)
	11: StLoc[5](loc1: Node<Ty0, Ty1>)
	12: MoveLoc[4](loc0: &mut Node<Ty0, Ty1>)
	13: MutBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	14: CopyLoc[2](Arg2: Ty0)
	15: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	16: Pop
	17: ImmBorrowLoc[5](loc1: Node<Ty0, Ty1>)
	18: ImmBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	19: Call option::is_some<Ty0>(&Option<Ty0>): bool
	20: BrFalse(32)
B1:
	21: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	22: ImmBorrowLoc[5](loc1: Node<Ty0, Ty1>)
	23: ImmBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	24: Call option::borrow<Ty0>(&Option<Ty0>): &Ty0
	25: ReadRef
	26: Call borrow_mut_node<Ty0, Ty1>(&mut LinkedTable<Ty0, Ty1>, Ty0): &mut Node<Ty0, Ty1>
	27: MutBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	28: CopyLoc[2](Arg2: Ty0)
	29: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	30: Pop
	31: Branch(37)
B2:
	32: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	33: MutBorrowFieldGeneric[3](LinkedTable.tail: Option<Ty0>)
	34: CopyLoc[2](Arg2: Ty0)
	35: Call option::swap_or_fill<Ty0>(&mut Option<Ty0>, Ty0): Option<Ty0>
	36: Pop
B3:
	37: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	38: MutBorrowFieldGeneric[1](LinkedTable.id: UID)
	39: MoveLoc[2](Arg2: Ty0)
	40: MoveLoc[5](loc1: Node<Ty0, Ty1>)
	41: Call dynamic_field::add<Ty0, Node<Ty0, Ty1>>(&mut UID, Ty0, Node<Ty0, Ty1>)
	42: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	43: ImmBorrowFieldGeneric[0](LinkedTable.size: u64)
	44: ReadRef
	45: LdU64(1)
	46: Add
	47: MoveLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	48: MutBorrowFieldGeneric[0](LinkedTable.size: u64)
	49: WriteRef
	50: Ret
}

public remove<Ty0: copy + drop + store, Ty1: store>(Arg0: &mut LinkedTable<Ty0, Ty1>, Arg1: Ty0): Ty1 {
L2:	loc0: Option<Ty0>
L3:	loc1: Option<Ty0>
L4:	loc2: Ty1
B0:
	0: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	1: MutBorrowFieldGeneric[1](LinkedTable.id: UID)
	2: CopyLoc[1](Arg1: Ty0)
	3: Call dynamic_field::remove<Ty0, Node<Ty0, Ty1>>(&mut UID, Ty0): Node<Ty0, Ty1>
	4: UnpackGeneric[1](Node<Ty0, Ty1>)
	5: StLoc[4](loc2: Ty1)
	6: StLoc[2](loc0: Option<Ty0>)
	7: StLoc[3](loc1: Option<Ty0>)
	8: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	9: ImmBorrowFieldGeneric[0](LinkedTable.size: u64)
	10: ReadRef
	11: LdU64(1)
	12: Sub
	13: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	14: MutBorrowFieldGeneric[0](LinkedTable.size: u64)
	15: WriteRef
	16: ImmBorrowLoc[3](loc1: Option<Ty0>)
	17: Call option::is_some<Ty0>(&Option<Ty0>): bool
	18: BrFalse(28)
B1:
	19: CopyLoc[2](loc0: Option<Ty0>)
	20: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	21: MutBorrowFieldGeneric[1](LinkedTable.id: UID)
	22: ImmBorrowLoc[3](loc1: Option<Ty0>)
	23: Call option::borrow<Ty0>(&Option<Ty0>): &Ty0
	24: ReadRef
	25: Call dynamic_field::borrow_mut<Ty0, Node<Ty0, Ty1>>(&mut UID, Ty0): &mut Node<Ty0, Ty1>
	26: MutBorrowFieldGeneric[4](Node.next: Option<Ty0>)
	27: WriteRef
B2:
	28: ImmBorrowLoc[2](loc0: Option<Ty0>)
	29: Call option::is_some<Ty0>(&Option<Ty0>): bool
	30: BrFalse(40)
B3:
	31: CopyLoc[3](loc1: Option<Ty0>)
	32: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	33: MutBorrowFieldGeneric[1](LinkedTable.id: UID)
	34: ImmBorrowLoc[2](loc0: Option<Ty0>)
	35: Call option::borrow<Ty0>(&Option<Ty0>): &Ty0
	36: ReadRef
	37: Call dynamic_field::borrow_mut<Ty0, Node<Ty0, Ty1>>(&mut UID, Ty0): &mut Node<Ty0, Ty1>
	38: MutBorrowFieldGeneric[5](Node.prev: Option<Ty0>)
	39: WriteRef
B4:
	40: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	41: ImmBorrowFieldGeneric[2](LinkedTable.head: Option<Ty0>)
	42: Call option::borrow<Ty0>(&Option<Ty0>): &Ty0
	43: ImmBorrowLoc[1](Arg1: Ty0)
	44: Eq
	45: BrFalse(50)
B5:
	46: MoveLoc[2](loc0: Option<Ty0>)
	47: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	48: MutBorrowFieldGeneric[2](LinkedTable.head: Option<Ty0>)
	49: WriteRef
B6:
	50: CopyLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	51: ImmBorrowFieldGeneric[3](LinkedTable.tail: Option<Ty0>)
	52: Call option::borrow<Ty0>(&Option<Ty0>): &Ty0
	53: ImmBorrowLoc[1](Arg1: Ty0)
	54: Eq
	55: BrFalse(61)
B7:
	56: MoveLoc[3](loc1: Option<Ty0>)
	57: MoveLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	58: MutBorrowFieldGeneric[3](LinkedTable.tail: Option<Ty0>)
	59: WriteRef
	60: Branch(63)
B8:
	61: MoveLoc[0](Arg0: &mut LinkedTable<Ty0, Ty1>)
	62: Pop
B9:
	63: MoveLoc[4](loc2: Ty1)
	64: Ret
}

public destroy_empty<Ty0: copy + drop + store, Ty1: drop + store>(Arg0: LinkedTable<Ty0, Ty1>) {
L1:	loc0: UID
L2:	loc1: u64
B0:
	0: MoveLoc[0](Arg0: LinkedTable<Ty0, Ty1>)
	1: UnpackGeneric[0](LinkedTable<Ty0, Ty1>)
	2: StLoc[2](loc1: u64)
	3: Pop
	4: Pop
	5: StLoc[1](loc0: UID)
	6: MoveLoc[2](loc1: u64)
	7: LdU64(0)
	8: Eq
	9: BrFalse(11)
B1:
	10: Branch(13)
B2:
	11: LdConst[0](u64: 0)
	12: Abort
B3:
	13: MoveLoc[1](loc0: UID)
	14: Call object::delete(UID)
	15: Ret
}

public drop<Ty0: copy + drop + store, Ty1: store>(Arg0: LinkedTable<Ty0, Ty1>) {
B0:
	0: MoveLoc[0](Arg0: LinkedTable<Ty0, Ty1>)
	1: UnpackGeneric[0](LinkedTable<Ty0, Ty1>)
	2: Pop
	3: Pop
	4: Pop
	5: Call object::delete(UID)
	6: Ret
}

Constants [
	0 => u64: 0
]
}

