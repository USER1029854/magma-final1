// Move bytecode v6
module 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992.skip_list_u128 {
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u128;
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::random;
use 0000000000000000000000000000000000000000000000000000000000000001::vector;
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::table;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct SkipList<Ty0: store> has store, key {
	id: UID,
	head: vector<OptionU128>,
	tail: OptionU128,
	level: u64,
	max_level: u64,
	list_p: u64,
	random: Random,
	inner: Table<u128, SkipListNode<Ty0>>
}

struct SkipListNode<Ty0: store> has store {
	score: u128,
	nexts: vector<OptionU128>,
	prev: OptionU128,
	value: Ty0
}

struct Item has drop, store {
	n: u64,
	score: u64,
	finded: OptionU128
}

public new<Ty0: store>(Arg0: u64, Arg1: u64, Arg2: u64, Arg3: &mut TxContext): SkipList<Ty0> {
B0:
	0: CopyLoc[3](Arg3: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: VecPack(5, 0)
	3: Call option_u128::none(): OptionU128
	4: LdU64(0)
	5: MoveLoc[0](Arg0: u64)
	6: MoveLoc[1](Arg1: u64)
	7: MoveLoc[2](Arg2: u64)
	8: Call random::new(u64): Random
	9: MoveLoc[3](Arg3: &mut TxContext)
	10: Call table::new<u128, SkipListNode<Ty0>>(&mut TxContext): Table<u128, SkipListNode<Ty0>>
	11: PackGeneric[0](SkipList<Ty0>)
	12: Ret
}

public length<Ty0: store>(Arg0: &SkipList<Ty0>): u64 {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	2: Call table::length<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>): u64
	3: Ret
}

public is_empty<Ty0: store>(Arg0: &SkipList<Ty0>): bool {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	2: Call table::length<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>): u64
	3: LdU64(0)
	4: Eq
	5: Ret
}

public head<Ty0: store>(Arg0: &SkipList<Ty0>): OptionU128 {
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: Call is_empty<Ty0>(&SkipList<Ty0>): bool
	2: BrFalse(7)
B1:
	3: MoveLoc[0](Arg0: &SkipList<Ty0>)
	4: Pop
	5: Call option_u128::none(): OptionU128
	6: Ret
B2:
	7: MoveLoc[0](Arg0: &SkipList<Ty0>)
	8: ImmBorrowFieldGeneric[1](SkipList.head: vector<OptionU128>)
	9: LdU64(0)
	10: VecImmBorrow(5)
	11: ReadRef
	12: Ret
}

public tail<Ty0: store>(Arg0: &SkipList<Ty0>): OptionU128 {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[2](SkipList.tail: OptionU128)
	2: ReadRef
	3: Ret
}

public destroy_empty<Ty0: drop + store>(Arg0: SkipList<Ty0>) {
L1:	loc0: UID
L2:	loc1: Table<u128, SkipListNode<Ty0>>
B0:
	0: MoveLoc[0](Arg0: SkipList<Ty0>)
	1: UnpackGeneric[0](SkipList<Ty0>)
	2: StLoc[2](loc1: Table<u128, SkipListNode<Ty0>>)
	3: Pop
	4: Pop
	5: Pop
	6: Pop
	7: Pop
	8: Pop
	9: StLoc[1](loc0: UID)
	10: ImmBorrowLoc[2](loc1: Table<u128, SkipListNode<Ty0>>)
	11: Call table::length<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>): u64
	12: LdU64(0)
	13: Eq
	14: BrFalse(16)
B1:
	15: Branch(18)
B2:
	16: LdConst[2](u64: 3)
	17: Abort
B3:
	18: MoveLoc[2](loc1: Table<u128, SkipListNode<Ty0>>)
	19: Call table::destroy_empty<u128, SkipListNode<Ty0>>(Table<u128, SkipListNode<Ty0>>)
	20: MoveLoc[1](loc0: UID)
	21: Call object::delete(UID)
	22: Ret
}

public contains<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u128): bool {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	2: MoveLoc[1](Arg1: u128)
	3: Call table::contains<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>, u128): bool
	4: Ret
}

public borrow<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u128): &Ty0 {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	2: MoveLoc[1](Arg1: u128)
	3: Call table::borrow<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>, u128): &SkipListNode<Ty0>
	4: ImmBorrowFieldGeneric[3](SkipListNode.value: Ty0)
	5: Ret
}

public borrow_mut<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u128): &mut Ty0 {
B0:
	0: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	1: MutBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	2: MoveLoc[1](Arg1: u128)
	3: Call table::borrow_mut<u128, SkipListNode<Ty0>>(&mut Table<u128, SkipListNode<Ty0>>, u128): &mut SkipListNode<Ty0>
	4: MutBorrowFieldGeneric[3](SkipListNode.value: Ty0)
	5: Ret
}

public borrow_node<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u128): &SkipListNode<Ty0> {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	2: MoveLoc[1](Arg1: u128)
	3: Call table::borrow<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>, u128): &SkipListNode<Ty0>
	4: Ret
}

public borrow_mut_node<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u128): &mut SkipListNode<Ty0> {
B0:
	0: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	1: MutBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	2: MoveLoc[1](Arg1: u128)
	3: Call table::borrow_mut<u128, SkipListNode<Ty0>>(&mut Table<u128, SkipListNode<Ty0>>, u128): &mut SkipListNode<Ty0>
	4: Ret
}

public metadata<Ty0: store>(Arg0: &SkipList<Ty0>): vector<OptionU128> * OptionU128 * u64 * u64 * u64 * u64 {
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[1](SkipList.head: vector<OptionU128>)
	2: ReadRef
	3: CopyLoc[0](Arg0: &SkipList<Ty0>)
	4: ImmBorrowFieldGeneric[2](SkipList.tail: OptionU128)
	5: ReadRef
	6: CopyLoc[0](Arg0: &SkipList<Ty0>)
	7: ImmBorrowFieldGeneric[4](SkipList.level: u64)
	8: ReadRef
	9: CopyLoc[0](Arg0: &SkipList<Ty0>)
	10: ImmBorrowFieldGeneric[5](SkipList.max_level: u64)
	11: ReadRef
	12: CopyLoc[0](Arg0: &SkipList<Ty0>)
	13: ImmBorrowFieldGeneric[6](SkipList.list_p: u64)
	14: ReadRef
	15: MoveLoc[0](Arg0: &SkipList<Ty0>)
	16: ImmBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	17: Call table::length<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>): u64
	18: Ret
}

public next_score<Ty0: store>(Arg0: &SkipListNode<Ty0>): OptionU128 {
B0:
	0: MoveLoc[0](Arg0: &SkipListNode<Ty0>)
	1: ImmBorrowFieldGeneric[7](SkipListNode.nexts: vector<OptionU128>)
	2: LdU64(0)
	3: VecImmBorrow(5)
	4: ReadRef
	5: Ret
}

public prev_score<Ty0: store>(Arg0: &SkipListNode<Ty0>): OptionU128 {
B0:
	0: MoveLoc[0](Arg0: &SkipListNode<Ty0>)
	1: ImmBorrowFieldGeneric[8](SkipListNode.prev: OptionU128)
	2: ReadRef
	3: Ret
}

public borrow_value<Ty0: store>(Arg0: &SkipListNode<Ty0>): &Ty0 {
B0:
	0: MoveLoc[0](Arg0: &SkipListNode<Ty0>)
	1: ImmBorrowFieldGeneric[3](SkipListNode.value: Ty0)
	2: Ret
}

public borrow_mut_value<Ty0: store>(Arg0: &mut SkipListNode<Ty0>): &mut Ty0 {
B0:
	0: MoveLoc[0](Arg0: &mut SkipListNode<Ty0>)
	1: MutBorrowFieldGeneric[3](SkipListNode.value: Ty0)
	2: Ret
}

public insert<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u128, Arg2: Ty0) {
L3:	loc0: u128
L4:	loc1: u64
L5:	loc2: u64
L6:	loc3: SkipListNode<Ty0>
L7:	loc4: &mut SkipListNode<Ty0>
L8:	loc5: &mut vector<OptionU128>
L9:	loc6: &mut SkipListNode<Ty0>
L10:	loc7: OptionU128
L11:	loc8: &mut OptionU128
L12:	loc9: OptionU128
B0:
	0: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	2: CopyLoc[1](Arg1: u128)
	3: Call table::contains<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>, u128): bool
	4: Not
	5: BrFalse(7)
B1:
	6: Branch(11)
B2:
	7: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	8: Pop
	9: LdConst[0](u64: 0)
	10: Abort
B3:
	11: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	12: CopyLoc[1](Arg1: u128)
	13: MoveLoc[2](Arg2: Ty0)
	14: Call create_node<Ty0>(&mut SkipList<Ty0>, u128, Ty0): u64 * SkipListNode<Ty0>
	15: StLoc[6](loc3: SkipListNode<Ty0>)
	16: StLoc[5](loc2: u64)
	17: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	18: ImmBorrowFieldGeneric[4](SkipList.level: u64)
	19: ReadRef
	20: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	21: MutBorrowFieldGeneric[1](SkipList.head: vector<OptionU128>)
	22: Call option_u128::none(): OptionU128
	23: StLoc[12](loc9: OptionU128)
	24: StLoc[8](loc5: &mut vector<OptionU128>)
	25: StLoc[4](loc1: u64)
	26: Call option_u128::none(): OptionU128
	27: StLoc[10](loc7: OptionU128)
B4:
	28: CopyLoc[4](loc1: u64)
	29: LdU64(0)
	30: Gt
	31: BrFalse(112)
B5:
	32: Branch(33)
B6:
	33: CopyLoc[8](loc5: &mut vector<OptionU128>)
	34: CopyLoc[4](loc1: u64)
	35: LdU64(1)
	36: Sub
	37: VecMutBorrow(5)
	38: StLoc[11](loc8: &mut OptionU128)
B7:
	39: CopyLoc[11](loc8: &mut OptionU128)
	40: CopyLoc[1](Arg1: u128)
	41: StLoc[3](loc0: u128)
	42: FreezeRef
	43: MoveLoc[3](loc0: u128)
	44: Call option_u128::is_some_and_lte(&OptionU128, u128): bool
	45: BrFalse(71)
B8:
	46: Branch(47)
B9:
	47: MoveLoc[8](loc5: &mut vector<OptionU128>)
	48: Pop
	49: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	50: MutBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	51: MoveLoc[11](loc8: &mut OptionU128)
	52: FreezeRef
	53: Call option_u128::borrow(&OptionU128): u128
	54: Call table::borrow_mut<u128, SkipListNode<Ty0>>(&mut Table<u128, SkipListNode<Ty0>>, u128): &mut SkipListNode<Ty0>
	55: StLoc[9](loc6: &mut SkipListNode<Ty0>)
	56: CopyLoc[9](loc6: &mut SkipListNode<Ty0>)
	57: ImmBorrowFieldGeneric[9](SkipListNode.score: u128)
	58: ReadRef
	59: Call option_u128::some(u128): OptionU128
	60: StLoc[12](loc9: OptionU128)
	61: MoveLoc[9](loc6: &mut SkipListNode<Ty0>)
	62: MutBorrowFieldGeneric[7](SkipListNode.nexts: vector<OptionU128>)
	63: StLoc[8](loc5: &mut vector<OptionU128>)
	64: CopyLoc[8](loc5: &mut vector<OptionU128>)
	65: CopyLoc[4](loc1: u64)
	66: LdU64(1)
	67: Sub
	68: VecMutBorrow(5)
	69: StLoc[11](loc8: &mut OptionU128)
	70: Branch(39)
B10:
	71: CopyLoc[5](loc2: u64)
	72: CopyLoc[4](loc1: u64)
	73: Ge
	74: BrFalse(105)
B11:
	75: MutBorrowLoc[6](loc3: SkipListNode<Ty0>)
	76: MutBorrowFieldGeneric[7](SkipListNode.nexts: vector<OptionU128>)
	77: CopyLoc[11](loc8: &mut OptionU128)
	78: ReadRef
	79: VecPushBack(5)
	80: CopyLoc[4](loc1: u64)
	81: LdU64(1)
	82: Eq
	83: BrFalse(101)
B12:
	84: CopyLoc[12](loc9: OptionU128)
	85: MutBorrowLoc[6](loc3: SkipListNode<Ty0>)
	86: MutBorrowFieldGeneric[8](SkipListNode.prev: OptionU128)
	87: WriteRef
	88: CopyLoc[11](loc8: &mut OptionU128)
	89: FreezeRef
	90: Call option_u128::is_some(&OptionU128): bool
	91: BrFalse(96)
B13:
	92: CopyLoc[11](loc8: &mut OptionU128)
	93: ReadRef
	94: StLoc[10](loc7: OptionU128)
	95: Branch(101)
B14:
	96: CopyLoc[1](Arg1: u128)
	97: Call option_u128::some(u128): OptionU128
	98: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	99: MutBorrowFieldGeneric[2](SkipList.tail: OptionU128)
	100: WriteRef
B15:
	101: MoveLoc[11](loc8: &mut OptionU128)
	102: CopyLoc[1](Arg1: u128)
	103: Call option_u128::swap_or_fill(&mut OptionU128, u128)
	104: Branch(107)
B16:
	105: MoveLoc[11](loc8: &mut OptionU128)
	106: Pop
B17:
	107: MoveLoc[4](loc1: u64)
	108: LdU64(1)
	109: Sub
	110: StLoc[4](loc1: u64)
	111: Branch(28)
B18:
	112: MoveLoc[8](loc5: &mut vector<OptionU128>)
	113: Pop
	114: MutBorrowLoc[6](loc3: SkipListNode<Ty0>)
	115: MutBorrowFieldGeneric[7](SkipListNode.nexts: vector<OptionU128>)
	116: Call vector::reverse<OptionU128>(&mut vector<OptionU128>)
	117: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	118: MutBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	119: CopyLoc[1](Arg1: u128)
	120: MoveLoc[6](loc3: SkipListNode<Ty0>)
	121: Call table::add<u128, SkipListNode<Ty0>>(&mut Table<u128, SkipListNode<Ty0>>, u128, SkipListNode<Ty0>)
	122: ImmBorrowLoc[10](loc7: OptionU128)
	123: Call option_u128::is_some(&OptionU128): bool
	124: BrFalse(137)
B19:
	125: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	126: MutBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	127: ImmBorrowLoc[10](loc7: OptionU128)
	128: Call option_u128::borrow(&OptionU128): u128
	129: Call table::borrow_mut<u128, SkipListNode<Ty0>>(&mut Table<u128, SkipListNode<Ty0>>, u128): &mut SkipListNode<Ty0>
	130: StLoc[7](loc4: &mut SkipListNode<Ty0>)
	131: MoveLoc[1](Arg1: u128)
	132: Call option_u128::some(u128): OptionU128
	133: MoveLoc[7](loc4: &mut SkipListNode<Ty0>)
	134: MutBorrowFieldGeneric[8](SkipListNode.prev: OptionU128)
	135: WriteRef
	136: Branch(139)
B20:
	137: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	138: Pop
B21:
	139: Ret
}

public remove<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u128): Ty0 {
L2:	loc0: u128
L3:	loc1: u64
L4:	loc2: &mut SkipListNode<Ty0>
L5:	loc3: u128
L6:	loc4: &mut vector<OptionU128>
L7:	loc5: SkipListNode<Ty0>
L8:	loc6: &OptionU128
L9:	loc7: &mut OptionU128
B0:
	0: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	2: CopyLoc[1](Arg1: u128)
	3: Call table::contains<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>, u128): bool
	4: BrFalse(6)
B1:
	5: Branch(10)
B2:
	6: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	7: Pop
	8: LdConst[1](u64: 1)
	9: Abort
B3:
	10: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	11: ImmBorrowFieldGeneric[4](SkipList.level: u64)
	12: ReadRef
	13: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	14: MutBorrowFieldGeneric[1](SkipList.head: vector<OptionU128>)
	15: StLoc[6](loc4: &mut vector<OptionU128>)
	16: StLoc[3](loc1: u64)
	17: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	18: MutBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	19: CopyLoc[1](Arg1: u128)
	20: Call table::remove<u128, SkipListNode<Ty0>>(&mut Table<u128, SkipListNode<Ty0>>, u128): SkipListNode<Ty0>
	21: StLoc[7](loc5: SkipListNode<Ty0>)
B4:
	22: CopyLoc[3](loc1: u64)
	23: LdU64(0)
	24: Gt
	25: BrFalse(83)
B5:
	26: Branch(27)
B6:
	27: CopyLoc[6](loc4: &mut vector<OptionU128>)
	28: CopyLoc[3](loc1: u64)
	29: LdU64(1)
	30: Sub
	31: VecMutBorrow(5)
	32: StLoc[9](loc7: &mut OptionU128)
B7:
	33: CopyLoc[9](loc7: &mut OptionU128)
	34: CopyLoc[1](Arg1: u128)
	35: StLoc[2](loc0: u128)
	36: FreezeRef
	37: MoveLoc[2](loc0: u128)
	38: Call option_u128::is_some_and_lte(&OptionU128, u128): bool
	39: BrFalse(76)
B8:
	40: Branch(41)
B9:
	41: CopyLoc[9](loc7: &mut OptionU128)
	42: FreezeRef
	43: Call option_u128::borrow(&OptionU128): u128
	44: StLoc[5](loc3: u128)
	45: CopyLoc[5](loc3: u128)
	46: CopyLoc[1](Arg1: u128)
	47: Eq
	48: BrFalse(59)
B10:
	49: ImmBorrowLoc[7](loc5: SkipListNode<Ty0>)
	50: ImmBorrowFieldGeneric[7](SkipListNode.nexts: vector<OptionU128>)
	51: CopyLoc[3](loc1: u64)
	52: LdU64(1)
	53: Sub
	54: VecImmBorrow(5)
	55: ReadRef
	56: CopyLoc[9](loc7: &mut OptionU128)
	57: WriteRef
	58: Branch(75)
B11:
	59: MoveLoc[9](loc7: &mut OptionU128)
	60: Pop
	61: MoveLoc[6](loc4: &mut vector<OptionU128>)
	62: Pop
	63: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	64: MutBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	65: MoveLoc[5](loc3: u128)
	66: Call table::borrow_mut<u128, SkipListNode<Ty0>>(&mut Table<u128, SkipListNode<Ty0>>, u128): &mut SkipListNode<Ty0>
	67: MutBorrowFieldGeneric[7](SkipListNode.nexts: vector<OptionU128>)
	68: StLoc[6](loc4: &mut vector<OptionU128>)
	69: CopyLoc[6](loc4: &mut vector<OptionU128>)
	70: CopyLoc[3](loc1: u64)
	71: LdU64(1)
	72: Sub
	73: VecMutBorrow(5)
	74: StLoc[9](loc7: &mut OptionU128)
B12:
	75: Branch(33)
B13:
	76: MoveLoc[9](loc7: &mut OptionU128)
	77: Pop
	78: MoveLoc[3](loc1: u64)
	79: LdU64(1)
	80: Sub
	81: StLoc[3](loc1: u64)
	82: Branch(22)
B14:
	83: MoveLoc[6](loc4: &mut vector<OptionU128>)
	84: Pop
	85: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	86: ImmBorrowFieldGeneric[2](SkipList.tail: OptionU128)
	87: Call option_u128::borrow(&OptionU128): u128
	88: MoveLoc[1](Arg1: u128)
	89: Eq
	90: BrFalse(97)
B15:
	91: ImmBorrowLoc[7](loc5: SkipListNode<Ty0>)
	92: ImmBorrowFieldGeneric[8](SkipListNode.prev: OptionU128)
	93: ReadRef
	94: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	95: MutBorrowFieldGeneric[2](SkipList.tail: OptionU128)
	96: WriteRef
B16:
	97: ImmBorrowLoc[7](loc5: SkipListNode<Ty0>)
	98: ImmBorrowFieldGeneric[7](SkipListNode.nexts: vector<OptionU128>)
	99: LdU64(0)
	100: VecImmBorrow(5)
	101: StLoc[8](loc6: &OptionU128)
	102: CopyLoc[8](loc6: &OptionU128)
	103: Call option_u128::is_some(&OptionU128): bool
	104: BrFalse(118)
B17:
	105: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	106: MutBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	107: MoveLoc[8](loc6: &OptionU128)
	108: Call option_u128::borrow(&OptionU128): u128
	109: Call table::borrow_mut<u128, SkipListNode<Ty0>>(&mut Table<u128, SkipListNode<Ty0>>, u128): &mut SkipListNode<Ty0>
	110: StLoc[4](loc2: &mut SkipListNode<Ty0>)
	111: ImmBorrowLoc[7](loc5: SkipListNode<Ty0>)
	112: ImmBorrowFieldGeneric[8](SkipListNode.prev: OptionU128)
	113: ReadRef
	114: MoveLoc[4](loc2: &mut SkipListNode<Ty0>)
	115: MutBorrowFieldGeneric[8](SkipListNode.prev: OptionU128)
	116: WriteRef
	117: Branch(122)
B18:
	118: MoveLoc[8](loc6: &OptionU128)
	119: Pop
	120: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	121: Pop
B19:
	122: MoveLoc[7](loc5: SkipListNode<Ty0>)
	123: Call drop_node<Ty0>(SkipListNode<Ty0>): Ty0
	124: Ret
}

public find_next<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u128, Arg2: bool): OptionU128 {
L3:	loc0: bool
L4:	loc1: bool
L5:	loc2: u128
L6:	loc3: OptionU128
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: CopyLoc[1](Arg1: u128)
	2: Call find<Ty0>(&SkipList<Ty0>, u128): OptionU128
	3: StLoc[6](loc3: OptionU128)
	4: ImmBorrowLoc[6](loc3: OptionU128)
	5: Call option_u128::is_none(&OptionU128): bool
	6: BrFalse(11)
B1:
	7: MoveLoc[0](Arg0: &SkipList<Ty0>)
	8: Pop
	9: MoveLoc[6](loc3: OptionU128)
	10: Ret
B2:
	11: ImmBorrowLoc[6](loc3: OptionU128)
	12: Call option_u128::borrow(&OptionU128): u128
	13: StLoc[5](loc2: u128)
	14: MoveLoc[2](Arg2: bool)
	15: BrFalse(21)
B3:
	16: CopyLoc[5](loc2: u128)
	17: CopyLoc[1](Arg1: u128)
	18: Eq
	19: StLoc[4](loc1: bool)
	20: Branch(23)
B4:
	21: LdFalse
	22: StLoc[4](loc1: bool)
B5:
	23: MoveLoc[4](loc1: bool)
	24: BrFalse(28)
B6:
	25: LdTrue
	26: StLoc[3](loc0: bool)
	27: Branch(32)
B7:
	28: CopyLoc[5](loc2: u128)
	29: MoveLoc[1](Arg1: u128)
	30: Gt
	31: StLoc[3](loc0: bool)
B8:
	32: MoveLoc[3](loc0: bool)
	33: BrFalse(38)
B9:
	34: MoveLoc[0](Arg0: &SkipList<Ty0>)
	35: Pop
	36: MoveLoc[6](loc3: OptionU128)
	37: Ret
B10:
	38: MoveLoc[0](Arg0: &SkipList<Ty0>)
	39: MoveLoc[5](loc2: u128)
	40: Call borrow_node<Ty0>(&SkipList<Ty0>, u128): &SkipListNode<Ty0>
	41: ImmBorrowFieldGeneric[7](SkipListNode.nexts: vector<OptionU128>)
	42: LdU64(0)
	43: VecImmBorrow(5)
	44: ReadRef
	45: Ret
}

public find_prev<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u128, Arg2: bool): OptionU128 {
L3:	loc0: bool
L4:	loc1: bool
L5:	loc2: u128
L6:	loc3: OptionU128
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: CopyLoc[1](Arg1: u128)
	2: Call find<Ty0>(&SkipList<Ty0>, u128): OptionU128
	3: StLoc[6](loc3: OptionU128)
	4: ImmBorrowLoc[6](loc3: OptionU128)
	5: Call option_u128::is_none(&OptionU128): bool
	6: BrFalse(11)
B1:
	7: MoveLoc[0](Arg0: &SkipList<Ty0>)
	8: Pop
	9: MoveLoc[6](loc3: OptionU128)
	10: Ret
B2:
	11: ImmBorrowLoc[6](loc3: OptionU128)
	12: Call option_u128::borrow(&OptionU128): u128
	13: StLoc[5](loc2: u128)
	14: MoveLoc[2](Arg2: bool)
	15: BrFalse(21)
B3:
	16: CopyLoc[5](loc2: u128)
	17: CopyLoc[1](Arg1: u128)
	18: Eq
	19: StLoc[4](loc1: bool)
	20: Branch(23)
B4:
	21: LdFalse
	22: StLoc[4](loc1: bool)
B5:
	23: MoveLoc[4](loc1: bool)
	24: BrFalse(28)
B6:
	25: LdTrue
	26: StLoc[3](loc0: bool)
	27: Branch(32)
B7:
	28: CopyLoc[5](loc2: u128)
	29: MoveLoc[1](Arg1: u128)
	30: Lt
	31: StLoc[3](loc0: bool)
B8:
	32: MoveLoc[3](loc0: bool)
	33: BrFalse(38)
B9:
	34: MoveLoc[0](Arg0: &SkipList<Ty0>)
	35: Pop
	36: MoveLoc[6](loc3: OptionU128)
	37: Ret
B10:
	38: MoveLoc[0](Arg0: &SkipList<Ty0>)
	39: MoveLoc[5](loc2: u128)
	40: Call borrow_node<Ty0>(&SkipList<Ty0>, u128): &SkipListNode<Ty0>
	41: ImmBorrowFieldGeneric[8](SkipListNode.prev: OptionU128)
	42: ReadRef
	43: Ret
}

find<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u128): OptionU128 {
L2:	loc0: bool
L3:	loc1: OptionU128
L4:	loc2: u64
L5:	loc3: u128
L6:	loc4: &vector<OptionU128>
L7:	loc5: &SkipListNode<Ty0>
L8:	loc6: OptionU128
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[4](SkipList.level: u64)
	2: ReadRef
	3: CopyLoc[0](Arg0: &SkipList<Ty0>)
	4: ImmBorrowFieldGeneric[1](SkipList.head: vector<OptionU128>)
	5: Call option_u128::none(): OptionU128
	6: StLoc[3](loc1: OptionU128)
	7: StLoc[6](loc4: &vector<OptionU128>)
	8: StLoc[4](loc2: u64)
B1:
	9: CopyLoc[4](loc2: u64)
	10: LdU64(0)
	11: Gt
	12: BrFalse(81)
B2:
	13: Branch(14)
B3:
	14: CopyLoc[6](loc4: &vector<OptionU128>)
	15: CopyLoc[4](loc2: u64)
	16: LdU64(1)
	17: Sub
	18: VecImmBorrow(5)
	19: ReadRef
	20: StLoc[8](loc6: OptionU128)
B4:
	21: ImmBorrowLoc[8](loc6: OptionU128)
	22: CopyLoc[1](Arg1: u128)
	23: Call option_u128::is_some_and_lte(&OptionU128, u128): bool
	24: BrFalse(58)
B5:
	25: Branch(26)
B6:
	26: MoveLoc[6](loc4: &vector<OptionU128>)
	27: Pop
	28: ImmBorrowLoc[8](loc6: OptionU128)
	29: Call option_u128::borrow(&OptionU128): u128
	30: StLoc[5](loc3: u128)
	31: CopyLoc[5](loc3: u128)
	32: CopyLoc[1](Arg1: u128)
	33: Eq
	34: BrFalse(40)
B7:
	35: MoveLoc[0](Arg0: &SkipList<Ty0>)
	36: Pop
	37: MoveLoc[5](loc3: u128)
	38: Call option_u128::some(u128): OptionU128
	39: Ret
B8:
	40: CopyLoc[0](Arg0: &SkipList<Ty0>)
	41: ImmBorrowFieldGeneric[0](SkipList.inner: Table<u128, SkipListNode<Ty0>>)
	42: MoveLoc[5](loc3: u128)
	43: Call table::borrow<u128, SkipListNode<Ty0>>(&Table<u128, SkipListNode<Ty0>>, u128): &SkipListNode<Ty0>
	44: StLoc[7](loc5: &SkipListNode<Ty0>)
	45: MoveLoc[8](loc6: OptionU128)
	46: StLoc[3](loc1: OptionU128)
	47: MoveLoc[7](loc5: &SkipListNode<Ty0>)
	48: ImmBorrowFieldGeneric[7](SkipListNode.nexts: vector<OptionU128>)
	49: StLoc[6](loc4: &vector<OptionU128>)
	50: CopyLoc[6](loc4: &vector<OptionU128>)
	51: CopyLoc[4](loc2: u64)
	52: LdU64(1)
	53: Sub
	54: VecImmBorrow(5)
	55: ReadRef
	56: StLoc[8](loc6: OptionU128)
	57: Branch(21)
B9:
	58: CopyLoc[4](loc2: u64)
	59: LdU64(1)
	60: Eq
	61: BrFalse(66)
B10:
	62: ImmBorrowLoc[3](loc1: OptionU128)
	63: Call option_u128::is_some(&OptionU128): bool
	64: StLoc[2](loc0: bool)
	65: Branch(68)
B11:
	66: LdFalse
	67: StLoc[2](loc0: bool)
B12:
	68: MoveLoc[2](loc0: bool)
	69: BrFalse(76)
B13:
	70: MoveLoc[6](loc4: &vector<OptionU128>)
	71: Pop
	72: MoveLoc[0](Arg0: &SkipList<Ty0>)
	73: Pop
	74: MoveLoc[3](loc1: OptionU128)
	75: Ret
B14:
	76: MoveLoc[4](loc2: u64)
	77: LdU64(1)
	78: Sub
	79: StLoc[4](loc2: u64)
	80: Branch(9)
B15:
	81: MoveLoc[6](loc4: &vector<OptionU128>)
	82: Pop
	83: MoveLoc[0](Arg0: &SkipList<Ty0>)
	84: ImmBorrowFieldGeneric[1](SkipList.head: vector<OptionU128>)
	85: LdU64(0)
	86: VecImmBorrow(5)
	87: ReadRef
	88: Ret
}

rand_level<Ty0: store>(Arg0: u64, Arg1: &SkipList<Ty0>): u64 {
L2:	loc0: u64
L3:	loc1: u64
B0:
	0: LdU64(1)
	1: StLoc[2](loc0: u64)
	2: CopyLoc[1](Arg1: &SkipList<Ty0>)
	3: ImmBorrowFieldGeneric[6](SkipList.list_p: u64)
	4: ReadRef
	5: StLoc[3](loc1: u64)
B1:
	6: CopyLoc[0](Arg0: u64)
	7: CopyLoc[3](loc1: u64)
	8: Mod
	9: LdU64(0)
	10: Eq
	11: BrFalse(48)
B2:
	12: Branch(13)
B3:
	13: MoveLoc[3](loc1: u64)
	14: CopyLoc[1](Arg1: &SkipList<Ty0>)
	15: ImmBorrowFieldGeneric[6](SkipList.list_p: u64)
	16: ReadRef
	17: Mul
	18: StLoc[3](loc1: u64)
	19: MoveLoc[2](loc0: u64)
	20: LdU64(1)
	21: Add
	22: StLoc[2](loc0: u64)
	23: CopyLoc[2](loc0: u64)
	24: CopyLoc[1](Arg1: &SkipList<Ty0>)
	25: ImmBorrowFieldGeneric[4](SkipList.level: u64)
	26: ReadRef
	27: Gt
	28: BrFalse(47)
B4:
	29: MoveLoc[2](loc0: u64)
	30: CopyLoc[1](Arg1: &SkipList<Ty0>)
	31: ImmBorrowFieldGeneric[5](SkipList.max_level: u64)
	32: ReadRef
	33: Ge
	34: BrFalse(40)
B5:
	35: MoveLoc[1](Arg1: &SkipList<Ty0>)
	36: ImmBorrowFieldGeneric[5](SkipList.max_level: u64)
	37: ReadRef
	38: StLoc[2](loc0: u64)
	39: Branch(48)
B6:
	40: MoveLoc[1](Arg1: &SkipList<Ty0>)
	41: ImmBorrowFieldGeneric[4](SkipList.level: u64)
	42: ReadRef
	43: LdU64(1)
	44: Add
	45: StLoc[2](loc0: u64)
	46: Branch(48)
B7:
	47: Branch(6)
B8:
	48: MoveLoc[2](loc0: u64)
	49: Ret
}

create_node<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u128, Arg2: Ty0): u64 * SkipListNode<Ty0> {
L3:	loc0: u64
B0:
	0: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	1: MutBorrowFieldGeneric[10](SkipList.random: Random)
	2: Call random::rand(&mut Random): u64
	3: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	4: FreezeRef
	5: Call rand_level<Ty0>(u64, &SkipList<Ty0>): u64
	6: StLoc[3](loc0: u64)
	7: CopyLoc[3](loc0: u64)
	8: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	9: ImmBorrowFieldGeneric[4](SkipList.level: u64)
	10: ReadRef
	11: Gt
	12: BrFalse(22)
B1:
	13: CopyLoc[3](loc0: u64)
	14: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	15: MutBorrowFieldGeneric[4](SkipList.level: u64)
	16: WriteRef
	17: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	18: MutBorrowFieldGeneric[1](SkipList.head: vector<OptionU128>)
	19: Call option_u128::none(): OptionU128
	20: VecPushBack(5)
	21: Branch(24)
B2:
	22: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	23: Pop
B3:
	24: MoveLoc[3](loc0: u64)
	25: MoveLoc[1](Arg1: u128)
	26: VecPack(5, 0)
	27: Call option_u128::none(): OptionU128
	28: MoveLoc[2](Arg2: Ty0)
	29: PackGeneric[1](SkipListNode<Ty0>)
	30: Ret
}

drop_node<Ty0: store>(Arg0: SkipListNode<Ty0>): Ty0 {
L1:	loc0: Ty0
B0:
	0: MoveLoc[0](Arg0: SkipListNode<Ty0>)
	1: UnpackGeneric[1](SkipListNode<Ty0>)
	2: StLoc[1](loc0: Ty0)
	3: Pop
	4: Pop
	5: Pop
	6: MoveLoc[1](loc0: Ty0)
	7: Ret
}

Constants [
	0 => u64: 0
	1 => u64: 1
	2 => u64: 3
]
}

