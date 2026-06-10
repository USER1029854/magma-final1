// Move bytecode v6
module 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992.skip_list {
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64;
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::random;
use 0000000000000000000000000000000000000000000000000000000000000001::vector;
use 0000000000000000000000000000000000000000000000000000000000000002::dynamic_field;
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct SkipList<phantom Ty0: store> has store, key {
	id: UID,
	head: vector<OptionU64>,
	tail: OptionU64,
	level: u64,
	max_level: u64,
	list_p: u64,
	size: u64,
	random: Random
}

struct Node<Ty0: store> has store {
	score: u64,
	nexts: vector<OptionU64>,
	prev: OptionU64,
	value: Ty0
}

struct Item has drop, store {
	n: u64,
	score: u64,
	finded: OptionU64
}

public new<Ty0: store>(Arg0: u64, Arg1: u64, Arg2: u64, Arg3: &mut TxContext): SkipList<Ty0> {
L4:	loc0: UID
L5:	loc1: vector<OptionU64>
L6:	loc2: OptionU64
L7:	loc3: u64
L8:	loc4: u64
L9:	loc5: Random
B0:
	0: MoveLoc[3](Arg3: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: StLoc[4](loc0: UID)
	3: VecPack(5, 0)
	4: StLoc[5](loc1: vector<OptionU64>)
	5: Call option_u64::none(): OptionU64
	6: StLoc[6](loc2: OptionU64)
	7: MoveLoc[0](Arg0: u64)
	8: StLoc[7](loc3: u64)
	9: MoveLoc[1](Arg1: u64)
	10: StLoc[8](loc4: u64)
	11: MoveLoc[2](Arg2: u64)
	12: Call random::new(u64): Random
	13: StLoc[9](loc5: Random)
	14: MoveLoc[4](loc0: UID)
	15: MoveLoc[5](loc1: vector<OptionU64>)
	16: MoveLoc[6](loc2: OptionU64)
	17: LdU64(0)
	18: MoveLoc[7](loc3: u64)
	19: MoveLoc[8](loc4: u64)
	20: LdU64(0)
	21: MoveLoc[9](loc5: Random)
	22: PackGeneric[0](SkipList<Ty0>)
	23: Ret
}

public length<Ty0: store>(Arg0: &SkipList<Ty0>): u64 {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.size: u64)
	2: ReadRef
	3: Ret
}

public is_empty<Ty0: store>(Arg0: &SkipList<Ty0>): bool {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.size: u64)
	2: ReadRef
	3: LdU64(0)
	4: Eq
	5: Ret
}

public head<Ty0: store>(Arg0: &SkipList<Ty0>): OptionU64 {
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: Call is_empty<Ty0>(&SkipList<Ty0>): bool
	2: BrFalse(7)
B1:
	3: MoveLoc[0](Arg0: &SkipList<Ty0>)
	4: Pop
	5: Call option_u64::none(): OptionU64
	6: Ret
B2:
	7: MoveLoc[0](Arg0: &SkipList<Ty0>)
	8: ImmBorrowFieldGeneric[1](SkipList.head: vector<OptionU64>)
	9: LdU64(0)
	10: VecImmBorrow(5)
	11: ReadRef
	12: Ret
}

public tail<Ty0: store>(Arg0: &SkipList<Ty0>): OptionU64 {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[2](SkipList.tail: OptionU64)
	2: ReadRef
	3: Ret
}

public destroy_empty<Ty0: drop + store>(Arg0: SkipList<Ty0>) {
L1:	loc0: UID
L2:	loc1: u64
B0:
	0: MoveLoc[0](Arg0: SkipList<Ty0>)
	1: UnpackGeneric[0](SkipList<Ty0>)
	2: Pop
	3: StLoc[2](loc1: u64)
	4: Pop
	5: Pop
	6: Pop
	7: Pop
	8: Pop
	9: StLoc[1](loc0: UID)
	10: MoveLoc[2](loc1: u64)
	11: LdU64(0)
	12: Eq
	13: BrFalse(15)
B1:
	14: Branch(17)
B2:
	15: LdConst[2](u64: 3)
	16: Abort
B3:
	17: MoveLoc[1](loc0: UID)
	18: Call object::delete(UID)
	19: Ret
}

public contains<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u64): bool {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[3](SkipList.id: UID)
	2: MoveLoc[1](Arg1: u64)
	3: Call dynamic_field::exists_with_type<u64, Node<Ty0>>(&UID, u64): bool
	4: Ret
}

public borrow<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u64): &Ty0 {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[3](SkipList.id: UID)
	2: MoveLoc[1](Arg1: u64)
	3: Call dynamic_field::borrow<u64, Node<Ty0>>(&UID, u64): &Node<Ty0>
	4: ImmBorrowFieldGeneric[4](Node.value: Ty0)
	5: Ret
}

public borrow_mut<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u64): &mut Ty0 {
B0:
	0: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	1: MutBorrowFieldGeneric[3](SkipList.id: UID)
	2: MoveLoc[1](Arg1: u64)
	3: Call dynamic_field::borrow_mut<u64, Node<Ty0>>(&mut UID, u64): &mut Node<Ty0>
	4: MutBorrowFieldGeneric[4](Node.value: Ty0)
	5: Ret
}

public borrow_node<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u64): &Node<Ty0> {
B0:
	0: MoveLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[3](SkipList.id: UID)
	2: MoveLoc[1](Arg1: u64)
	3: Call dynamic_field::borrow<u64, Node<Ty0>>(&UID, u64): &Node<Ty0>
	4: Ret
}

public borrow_mut_node<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u64): &mut Node<Ty0> {
B0:
	0: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	1: MutBorrowFieldGeneric[3](SkipList.id: UID)
	2: MoveLoc[1](Arg1: u64)
	3: Call dynamic_field::borrow_mut<u64, Node<Ty0>>(&mut UID, u64): &mut Node<Ty0>
	4: Ret
}

public metadata<Ty0: store>(Arg0: &SkipList<Ty0>): vector<OptionU64> * OptionU64 * u64 * u64 * u64 * u64 {
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[1](SkipList.head: vector<OptionU64>)
	2: ReadRef
	3: CopyLoc[0](Arg0: &SkipList<Ty0>)
	4: ImmBorrowFieldGeneric[2](SkipList.tail: OptionU64)
	5: ReadRef
	6: CopyLoc[0](Arg0: &SkipList<Ty0>)
	7: ImmBorrowFieldGeneric[5](SkipList.level: u64)
	8: ReadRef
	9: CopyLoc[0](Arg0: &SkipList<Ty0>)
	10: ImmBorrowFieldGeneric[6](SkipList.max_level: u64)
	11: ReadRef
	12: CopyLoc[0](Arg0: &SkipList<Ty0>)
	13: ImmBorrowFieldGeneric[7](SkipList.list_p: u64)
	14: ReadRef
	15: MoveLoc[0](Arg0: &SkipList<Ty0>)
	16: ImmBorrowFieldGeneric[0](SkipList.size: u64)
	17: ReadRef
	18: Ret
}

public next_score<Ty0: store>(Arg0: &Node<Ty0>): OptionU64 {
B0:
	0: MoveLoc[0](Arg0: &Node<Ty0>)
	1: ImmBorrowFieldGeneric[8](Node.nexts: vector<OptionU64>)
	2: LdU64(0)
	3: VecImmBorrow(5)
	4: ReadRef
	5: Ret
}

public prev_score<Ty0: store>(Arg0: &Node<Ty0>): OptionU64 {
B0:
	0: MoveLoc[0](Arg0: &Node<Ty0>)
	1: ImmBorrowFieldGeneric[9](Node.prev: OptionU64)
	2: ReadRef
	3: Ret
}

public borrow_value<Ty0: store>(Arg0: &Node<Ty0>): &Ty0 {
B0:
	0: MoveLoc[0](Arg0: &Node<Ty0>)
	1: ImmBorrowFieldGeneric[4](Node.value: Ty0)
	2: Ret
}

public borrow_mut_value<Ty0: store>(Arg0: &mut Node<Ty0>): &mut Ty0 {
B0:
	0: MoveLoc[0](Arg0: &mut Node<Ty0>)
	1: MutBorrowFieldGeneric[4](Node.value: Ty0)
	2: Ret
}

public insert<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u64, Arg2: Ty0) {
L3:	loc0: u64
L4:	loc1: u64
L5:	loc2: u64
L6:	loc3: u64
L7:	loc4: Node<Ty0>
L8:	loc5: &mut Node<Ty0>
L9:	loc6: &mut vector<OptionU64>
L10:	loc7: &mut Node<Ty0>
L11:	loc8: OptionU64
L12:	loc9: &mut OptionU64
L13:	loc10: OptionU64
B0:
	0: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	1: CopyLoc[1](Arg1: u64)
	2: StLoc[3](loc0: u64)
	3: FreezeRef
	4: MoveLoc[3](loc0: u64)
	5: Call contains<Ty0>(&SkipList<Ty0>, u64): bool
	6: Not
	7: BrFalse(9)
B1:
	8: Branch(13)
B2:
	9: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	10: Pop
	11: LdConst[0](u64: 0)
	12: Abort
B3:
	13: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	14: CopyLoc[1](Arg1: u64)
	15: MoveLoc[2](Arg2: Ty0)
	16: Call create_node<Ty0>(&mut SkipList<Ty0>, u64, Ty0): u64 * Node<Ty0>
	17: StLoc[7](loc4: Node<Ty0>)
	18: StLoc[6](loc3: u64)
	19: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	20: ImmBorrowFieldGeneric[5](SkipList.level: u64)
	21: ReadRef
	22: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	23: MutBorrowFieldGeneric[1](SkipList.head: vector<OptionU64>)
	24: Call option_u64::none(): OptionU64
	25: StLoc[13](loc10: OptionU64)
	26: StLoc[9](loc6: &mut vector<OptionU64>)
	27: StLoc[5](loc2: u64)
	28: Call option_u64::none(): OptionU64
	29: StLoc[11](loc8: OptionU64)
B4:
	30: CopyLoc[5](loc2: u64)
	31: LdU64(0)
	32: Gt
	33: BrFalse(114)
B5:
	34: Branch(35)
B6:
	35: CopyLoc[9](loc6: &mut vector<OptionU64>)
	36: CopyLoc[5](loc2: u64)
	37: LdU64(1)
	38: Sub
	39: VecMutBorrow(5)
	40: StLoc[12](loc9: &mut OptionU64)
B7:
	41: CopyLoc[12](loc9: &mut OptionU64)
	42: CopyLoc[1](Arg1: u64)
	43: StLoc[4](loc1: u64)
	44: FreezeRef
	45: MoveLoc[4](loc1: u64)
	46: Call option_u64::is_some_and_lte(&OptionU64, u64): bool
	47: BrFalse(73)
B8:
	48: Branch(49)
B9:
	49: MoveLoc[9](loc6: &mut vector<OptionU64>)
	50: Pop
	51: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	52: MutBorrowFieldGeneric[3](SkipList.id: UID)
	53: MoveLoc[12](loc9: &mut OptionU64)
	54: FreezeRef
	55: Call option_u64::borrow(&OptionU64): u64
	56: Call dynamic_field::borrow_mut<u64, Node<Ty0>>(&mut UID, u64): &mut Node<Ty0>
	57: StLoc[10](loc7: &mut Node<Ty0>)
	58: CopyLoc[10](loc7: &mut Node<Ty0>)
	59: ImmBorrowFieldGeneric[10](Node.score: u64)
	60: ReadRef
	61: Call option_u64::some(u64): OptionU64
	62: StLoc[13](loc10: OptionU64)
	63: MoveLoc[10](loc7: &mut Node<Ty0>)
	64: MutBorrowFieldGeneric[8](Node.nexts: vector<OptionU64>)
	65: StLoc[9](loc6: &mut vector<OptionU64>)
	66: CopyLoc[9](loc6: &mut vector<OptionU64>)
	67: CopyLoc[5](loc2: u64)
	68: LdU64(1)
	69: Sub
	70: VecMutBorrow(5)
	71: StLoc[12](loc9: &mut OptionU64)
	72: Branch(41)
B10:
	73: CopyLoc[6](loc3: u64)
	74: CopyLoc[5](loc2: u64)
	75: Ge
	76: BrFalse(107)
B11:
	77: MutBorrowLoc[7](loc4: Node<Ty0>)
	78: MutBorrowFieldGeneric[8](Node.nexts: vector<OptionU64>)
	79: CopyLoc[12](loc9: &mut OptionU64)
	80: ReadRef
	81: VecPushBack(5)
	82: CopyLoc[5](loc2: u64)
	83: LdU64(1)
	84: Eq
	85: BrFalse(103)
B12:
	86: CopyLoc[13](loc10: OptionU64)
	87: MutBorrowLoc[7](loc4: Node<Ty0>)
	88: MutBorrowFieldGeneric[9](Node.prev: OptionU64)
	89: WriteRef
	90: CopyLoc[12](loc9: &mut OptionU64)
	91: FreezeRef
	92: Call option_u64::is_some(&OptionU64): bool
	93: BrFalse(98)
B13:
	94: CopyLoc[12](loc9: &mut OptionU64)
	95: ReadRef
	96: StLoc[11](loc8: OptionU64)
	97: Branch(103)
B14:
	98: CopyLoc[1](Arg1: u64)
	99: Call option_u64::some(u64): OptionU64
	100: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	101: MutBorrowFieldGeneric[2](SkipList.tail: OptionU64)
	102: WriteRef
B15:
	103: MoveLoc[12](loc9: &mut OptionU64)
	104: CopyLoc[1](Arg1: u64)
	105: Call option_u64::swap_or_fill(&mut OptionU64, u64)
	106: Branch(109)
B16:
	107: MoveLoc[12](loc9: &mut OptionU64)
	108: Pop
B17:
	109: MoveLoc[5](loc2: u64)
	110: LdU64(1)
	111: Sub
	112: StLoc[5](loc2: u64)
	113: Branch(30)
B18:
	114: MoveLoc[9](loc6: &mut vector<OptionU64>)
	115: Pop
	116: ImmBorrowLoc[11](loc8: OptionU64)
	117: Call option_u64::is_some(&OptionU64): bool
	118: BrFalse(129)
B19:
	119: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	120: ImmBorrowLoc[11](loc8: OptionU64)
	121: Call option_u64::borrow(&OptionU64): u64
	122: Call borrow_mut_node<Ty0>(&mut SkipList<Ty0>, u64): &mut Node<Ty0>
	123: StLoc[8](loc5: &mut Node<Ty0>)
	124: CopyLoc[1](Arg1: u64)
	125: Call option_u64::some(u64): OptionU64
	126: MoveLoc[8](loc5: &mut Node<Ty0>)
	127: MutBorrowFieldGeneric[9](Node.prev: OptionU64)
	128: WriteRef
B20:
	129: MutBorrowLoc[7](loc4: Node<Ty0>)
	130: MutBorrowFieldGeneric[8](Node.nexts: vector<OptionU64>)
	131: Call vector::reverse<OptionU64>(&mut vector<OptionU64>)
	132: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	133: MutBorrowFieldGeneric[3](SkipList.id: UID)
	134: MoveLoc[1](Arg1: u64)
	135: MoveLoc[7](loc4: Node<Ty0>)
	136: Call dynamic_field::add<u64, Node<Ty0>>(&mut UID, u64, Node<Ty0>)
	137: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	138: ImmBorrowFieldGeneric[0](SkipList.size: u64)
	139: ReadRef
	140: LdU64(1)
	141: Add
	142: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	143: MutBorrowFieldGeneric[0](SkipList.size: u64)
	144: WriteRef
	145: Ret
}

public remove<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u64): Ty0 {
L2:	loc0: u64
L3:	loc1: u64
L4:	loc2: u64
L5:	loc3: &mut Node<Ty0>
L6:	loc4: u64
L7:	loc5: &mut vector<OptionU64>
L8:	loc6: Node<Ty0>
L9:	loc7: &OptionU64
L10:	loc8: &mut OptionU64
B0:
	0: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	1: CopyLoc[1](Arg1: u64)
	2: StLoc[2](loc0: u64)
	3: FreezeRef
	4: MoveLoc[2](loc0: u64)
	5: Call contains<Ty0>(&SkipList<Ty0>, u64): bool
	6: BrFalse(8)
B1:
	7: Branch(12)
B2:
	8: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	9: Pop
	10: LdConst[1](u64: 1)
	11: Abort
B3:
	12: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	13: ImmBorrowFieldGeneric[5](SkipList.level: u64)
	14: ReadRef
	15: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	16: MutBorrowFieldGeneric[1](SkipList.head: vector<OptionU64>)
	17: StLoc[7](loc5: &mut vector<OptionU64>)
	18: StLoc[4](loc2: u64)
	19: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	20: MutBorrowFieldGeneric[3](SkipList.id: UID)
	21: CopyLoc[1](Arg1: u64)
	22: Call dynamic_field::remove<u64, Node<Ty0>>(&mut UID, u64): Node<Ty0>
	23: StLoc[8](loc6: Node<Ty0>)
B4:
	24: CopyLoc[4](loc2: u64)
	25: LdU64(0)
	26: Gt
	27: BrFalse(84)
B5:
	28: Branch(29)
B6:
	29: CopyLoc[7](loc5: &mut vector<OptionU64>)
	30: CopyLoc[4](loc2: u64)
	31: LdU64(1)
	32: Sub
	33: VecMutBorrow(5)
	34: StLoc[10](loc8: &mut OptionU64)
B7:
	35: CopyLoc[10](loc8: &mut OptionU64)
	36: CopyLoc[1](Arg1: u64)
	37: StLoc[3](loc1: u64)
	38: FreezeRef
	39: MoveLoc[3](loc1: u64)
	40: Call option_u64::is_some_and_lte(&OptionU64, u64): bool
	41: BrFalse(77)
B8:
	42: Branch(43)
B9:
	43: CopyLoc[10](loc8: &mut OptionU64)
	44: FreezeRef
	45: Call option_u64::borrow(&OptionU64): u64
	46: StLoc[6](loc4: u64)
	47: CopyLoc[6](loc4: u64)
	48: CopyLoc[1](Arg1: u64)
	49: Eq
	50: BrFalse(61)
B10:
	51: ImmBorrowLoc[8](loc6: Node<Ty0>)
	52: ImmBorrowFieldGeneric[8](Node.nexts: vector<OptionU64>)
	53: CopyLoc[4](loc2: u64)
	54: LdU64(1)
	55: Sub
	56: VecImmBorrow(5)
	57: ReadRef
	58: CopyLoc[10](loc8: &mut OptionU64)
	59: WriteRef
	60: Branch(76)
B11:
	61: MoveLoc[10](loc8: &mut OptionU64)
	62: Pop
	63: MoveLoc[7](loc5: &mut vector<OptionU64>)
	64: Pop
	65: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	66: MoveLoc[6](loc4: u64)
	67: Call borrow_mut_node<Ty0>(&mut SkipList<Ty0>, u64): &mut Node<Ty0>
	68: MutBorrowFieldGeneric[8](Node.nexts: vector<OptionU64>)
	69: StLoc[7](loc5: &mut vector<OptionU64>)
	70: CopyLoc[7](loc5: &mut vector<OptionU64>)
	71: CopyLoc[4](loc2: u64)
	72: LdU64(1)
	73: Sub
	74: VecMutBorrow(5)
	75: StLoc[10](loc8: &mut OptionU64)
B12:
	76: Branch(35)
B13:
	77: MoveLoc[10](loc8: &mut OptionU64)
	78: Pop
	79: MoveLoc[4](loc2: u64)
	80: LdU64(1)
	81: Sub
	82: StLoc[4](loc2: u64)
	83: Branch(24)
B14:
	84: MoveLoc[7](loc5: &mut vector<OptionU64>)
	85: Pop
	86: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	87: ImmBorrowFieldGeneric[2](SkipList.tail: OptionU64)
	88: Call option_u64::borrow(&OptionU64): u64
	89: MoveLoc[1](Arg1: u64)
	90: Eq
	91: BrFalse(98)
B15:
	92: ImmBorrowLoc[8](loc6: Node<Ty0>)
	93: ImmBorrowFieldGeneric[9](Node.prev: OptionU64)
	94: ReadRef
	95: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	96: MutBorrowFieldGeneric[2](SkipList.tail: OptionU64)
	97: WriteRef
B16:
	98: ImmBorrowLoc[8](loc6: Node<Ty0>)
	99: ImmBorrowFieldGeneric[8](Node.nexts: vector<OptionU64>)
	100: LdU64(0)
	101: VecImmBorrow(5)
	102: StLoc[9](loc7: &OptionU64)
	103: CopyLoc[9](loc7: &OptionU64)
	104: Call option_u64::is_some(&OptionU64): bool
	105: BrFalse(118)
B17:
	106: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	107: MoveLoc[9](loc7: &OptionU64)
	108: Call option_u64::borrow(&OptionU64): u64
	109: Call borrow_mut_node<Ty0>(&mut SkipList<Ty0>, u64): &mut Node<Ty0>
	110: StLoc[5](loc3: &mut Node<Ty0>)
	111: ImmBorrowLoc[8](loc6: Node<Ty0>)
	112: ImmBorrowFieldGeneric[9](Node.prev: OptionU64)
	113: ReadRef
	114: MoveLoc[5](loc3: &mut Node<Ty0>)
	115: MutBorrowFieldGeneric[9](Node.prev: OptionU64)
	116: WriteRef
	117: Branch(120)
B18:
	118: MoveLoc[9](loc7: &OptionU64)
	119: Pop
B19:
	120: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	121: ImmBorrowFieldGeneric[0](SkipList.size: u64)
	122: ReadRef
	123: LdU64(1)
	124: Sub
	125: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	126: MutBorrowFieldGeneric[0](SkipList.size: u64)
	127: WriteRef
	128: MoveLoc[8](loc6: Node<Ty0>)
	129: Call drop_node<Ty0>(Node<Ty0>): Ty0
	130: Ret
}

public find_next<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u64, Arg2: bool): OptionU64 {
L3:	loc0: bool
L4:	loc1: bool
L5:	loc2: u64
L6:	loc3: OptionU64
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: CopyLoc[1](Arg1: u64)
	2: Call find<Ty0>(&SkipList<Ty0>, u64): OptionU64
	3: StLoc[6](loc3: OptionU64)
	4: ImmBorrowLoc[6](loc3: OptionU64)
	5: Call option_u64::is_none(&OptionU64): bool
	6: BrFalse(11)
B1:
	7: MoveLoc[0](Arg0: &SkipList<Ty0>)
	8: Pop
	9: MoveLoc[6](loc3: OptionU64)
	10: Ret
B2:
	11: ImmBorrowLoc[6](loc3: OptionU64)
	12: Call option_u64::borrow(&OptionU64): u64
	13: StLoc[5](loc2: u64)
	14: MoveLoc[2](Arg2: bool)
	15: BrFalse(21)
B3:
	16: CopyLoc[5](loc2: u64)
	17: CopyLoc[1](Arg1: u64)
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
	28: CopyLoc[5](loc2: u64)
	29: MoveLoc[1](Arg1: u64)
	30: Gt
	31: StLoc[3](loc0: bool)
B8:
	32: MoveLoc[3](loc0: bool)
	33: BrFalse(38)
B9:
	34: MoveLoc[0](Arg0: &SkipList<Ty0>)
	35: Pop
	36: MoveLoc[6](loc3: OptionU64)
	37: Ret
B10:
	38: MoveLoc[0](Arg0: &SkipList<Ty0>)
	39: MoveLoc[5](loc2: u64)
	40: Call borrow_node<Ty0>(&SkipList<Ty0>, u64): &Node<Ty0>
	41: ImmBorrowFieldGeneric[8](Node.nexts: vector<OptionU64>)
	42: LdU64(0)
	43: VecImmBorrow(5)
	44: ReadRef
	45: Ret
}

public find_prev<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u64, Arg2: bool): OptionU64 {
L3:	loc0: bool
L4:	loc1: bool
L5:	loc2: u64
L6:	loc3: OptionU64
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: CopyLoc[1](Arg1: u64)
	2: Call find<Ty0>(&SkipList<Ty0>, u64): OptionU64
	3: StLoc[6](loc3: OptionU64)
	4: ImmBorrowLoc[6](loc3: OptionU64)
	5: Call option_u64::is_none(&OptionU64): bool
	6: BrFalse(11)
B1:
	7: MoveLoc[0](Arg0: &SkipList<Ty0>)
	8: Pop
	9: MoveLoc[6](loc3: OptionU64)
	10: Ret
B2:
	11: ImmBorrowLoc[6](loc3: OptionU64)
	12: Call option_u64::borrow(&OptionU64): u64
	13: StLoc[5](loc2: u64)
	14: MoveLoc[2](Arg2: bool)
	15: BrFalse(21)
B3:
	16: CopyLoc[5](loc2: u64)
	17: CopyLoc[1](Arg1: u64)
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
	28: CopyLoc[5](loc2: u64)
	29: MoveLoc[1](Arg1: u64)
	30: Lt
	31: StLoc[3](loc0: bool)
B8:
	32: MoveLoc[3](loc0: bool)
	33: BrFalse(38)
B9:
	34: MoveLoc[0](Arg0: &SkipList<Ty0>)
	35: Pop
	36: MoveLoc[6](loc3: OptionU64)
	37: Ret
B10:
	38: MoveLoc[0](Arg0: &SkipList<Ty0>)
	39: MoveLoc[5](loc2: u64)
	40: Call borrow_node<Ty0>(&SkipList<Ty0>, u64): &Node<Ty0>
	41: ImmBorrowFieldGeneric[9](Node.prev: OptionU64)
	42: ReadRef
	43: Ret
}

find<Ty0: store>(Arg0: &SkipList<Ty0>, Arg1: u64): OptionU64 {
L2:	loc0: bool
L3:	loc1: OptionU64
L4:	loc2: u64
L5:	loc3: u64
L6:	loc4: &vector<OptionU64>
L7:	loc5: &Node<Ty0>
L8:	loc6: OptionU64
B0:
	0: CopyLoc[0](Arg0: &SkipList<Ty0>)
	1: ImmBorrowFieldGeneric[0](SkipList.size: u64)
	2: ReadRef
	3: LdU64(0)
	4: Eq
	5: BrFalse(10)
B1:
	6: MoveLoc[0](Arg0: &SkipList<Ty0>)
	7: Pop
	8: Call option_u64::none(): OptionU64
	9: Ret
B2:
	10: CopyLoc[0](Arg0: &SkipList<Ty0>)
	11: ImmBorrowFieldGeneric[5](SkipList.level: u64)
	12: ReadRef
	13: CopyLoc[0](Arg0: &SkipList<Ty0>)
	14: ImmBorrowFieldGeneric[1](SkipList.head: vector<OptionU64>)
	15: Call option_u64::none(): OptionU64
	16: StLoc[3](loc1: OptionU64)
	17: StLoc[6](loc4: &vector<OptionU64>)
	18: StLoc[4](loc2: u64)
B3:
	19: CopyLoc[4](loc2: u64)
	20: LdU64(0)
	21: Gt
	22: BrFalse(90)
B4:
	23: Branch(24)
B5:
	24: CopyLoc[6](loc4: &vector<OptionU64>)
	25: CopyLoc[4](loc2: u64)
	26: LdU64(1)
	27: Sub
	28: VecImmBorrow(5)
	29: ReadRef
	30: StLoc[8](loc6: OptionU64)
B6:
	31: ImmBorrowLoc[8](loc6: OptionU64)
	32: CopyLoc[1](Arg1: u64)
	33: Call option_u64::is_some_and_lte(&OptionU64, u64): bool
	34: BrFalse(67)
B7:
	35: Branch(36)
B8:
	36: MoveLoc[6](loc4: &vector<OptionU64>)
	37: Pop
	38: ImmBorrowLoc[8](loc6: OptionU64)
	39: Call option_u64::borrow(&OptionU64): u64
	40: StLoc[5](loc3: u64)
	41: CopyLoc[5](loc3: u64)
	42: CopyLoc[1](Arg1: u64)
	43: Eq
	44: BrFalse(50)
B9:
	45: MoveLoc[0](Arg0: &SkipList<Ty0>)
	46: Pop
	47: MoveLoc[5](loc3: u64)
	48: Call option_u64::some(u64): OptionU64
	49: Ret
B10:
	50: CopyLoc[0](Arg0: &SkipList<Ty0>)
	51: MoveLoc[5](loc3: u64)
	52: Call borrow_node<Ty0>(&SkipList<Ty0>, u64): &Node<Ty0>
	53: StLoc[7](loc5: &Node<Ty0>)
	54: MoveLoc[8](loc6: OptionU64)
	55: StLoc[3](loc1: OptionU64)
	56: MoveLoc[7](loc5: &Node<Ty0>)
	57: ImmBorrowFieldGeneric[8](Node.nexts: vector<OptionU64>)
	58: StLoc[6](loc4: &vector<OptionU64>)
	59: CopyLoc[6](loc4: &vector<OptionU64>)
	60: CopyLoc[4](loc2: u64)
	61: LdU64(1)
	62: Sub
	63: VecImmBorrow(5)
	64: ReadRef
	65: StLoc[8](loc6: OptionU64)
	66: Branch(31)
B11:
	67: CopyLoc[4](loc2: u64)
	68: LdU64(1)
	69: Eq
	70: BrFalse(75)
B12:
	71: ImmBorrowLoc[3](loc1: OptionU64)
	72: Call option_u64::is_some(&OptionU64): bool
	73: StLoc[2](loc0: bool)
	74: Branch(77)
B13:
	75: LdFalse
	76: StLoc[2](loc0: bool)
B14:
	77: MoveLoc[2](loc0: bool)
	78: BrFalse(85)
B15:
	79: MoveLoc[6](loc4: &vector<OptionU64>)
	80: Pop
	81: MoveLoc[0](Arg0: &SkipList<Ty0>)
	82: Pop
	83: MoveLoc[3](loc1: OptionU64)
	84: Ret
B16:
	85: MoveLoc[4](loc2: u64)
	86: LdU64(1)
	87: Sub
	88: StLoc[4](loc2: u64)
	89: Branch(19)
B17:
	90: MoveLoc[6](loc4: &vector<OptionU64>)
	91: Pop
	92: MoveLoc[0](Arg0: &SkipList<Ty0>)
	93: ImmBorrowFieldGeneric[1](SkipList.head: vector<OptionU64>)
	94: LdU64(0)
	95: VecImmBorrow(5)
	96: ReadRef
	97: Ret
}

rand_level<Ty0: store>(Arg0: u64, Arg1: &SkipList<Ty0>): u64 {
L2:	loc0: u64
L3:	loc1: u64
B0:
	0: LdU64(1)
	1: StLoc[2](loc0: u64)
	2: CopyLoc[1](Arg1: &SkipList<Ty0>)
	3: ImmBorrowFieldGeneric[7](SkipList.list_p: u64)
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
	15: ImmBorrowFieldGeneric[7](SkipList.list_p: u64)
	16: ReadRef
	17: Mul
	18: StLoc[3](loc1: u64)
	19: MoveLoc[2](loc0: u64)
	20: LdU64(1)
	21: Add
	22: StLoc[2](loc0: u64)
	23: CopyLoc[2](loc0: u64)
	24: CopyLoc[1](Arg1: &SkipList<Ty0>)
	25: ImmBorrowFieldGeneric[5](SkipList.level: u64)
	26: ReadRef
	27: Gt
	28: BrFalse(47)
B4:
	29: MoveLoc[2](loc0: u64)
	30: CopyLoc[1](Arg1: &SkipList<Ty0>)
	31: ImmBorrowFieldGeneric[6](SkipList.max_level: u64)
	32: ReadRef
	33: Ge
	34: BrFalse(40)
B5:
	35: MoveLoc[1](Arg1: &SkipList<Ty0>)
	36: ImmBorrowFieldGeneric[6](SkipList.max_level: u64)
	37: ReadRef
	38: StLoc[2](loc0: u64)
	39: Branch(48)
B6:
	40: MoveLoc[1](Arg1: &SkipList<Ty0>)
	41: ImmBorrowFieldGeneric[5](SkipList.level: u64)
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

create_node<Ty0: store>(Arg0: &mut SkipList<Ty0>, Arg1: u64, Arg2: Ty0): u64 * Node<Ty0> {
L3:	loc0: u64
B0:
	0: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	1: MutBorrowFieldGeneric[11](SkipList.random: Random)
	2: Call random::rand(&mut Random): u64
	3: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	4: FreezeRef
	5: Call rand_level<Ty0>(u64, &SkipList<Ty0>): u64
	6: StLoc[3](loc0: u64)
	7: CopyLoc[3](loc0: u64)
	8: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	9: ImmBorrowFieldGeneric[5](SkipList.level: u64)
	10: ReadRef
	11: Gt
	12: BrFalse(22)
B1:
	13: CopyLoc[3](loc0: u64)
	14: CopyLoc[0](Arg0: &mut SkipList<Ty0>)
	15: MutBorrowFieldGeneric[5](SkipList.level: u64)
	16: WriteRef
	17: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	18: MutBorrowFieldGeneric[1](SkipList.head: vector<OptionU64>)
	19: Call option_u64::none(): OptionU64
	20: VecPushBack(5)
	21: Branch(24)
B2:
	22: MoveLoc[0](Arg0: &mut SkipList<Ty0>)
	23: Pop
B3:
	24: MoveLoc[3](loc0: u64)
	25: MoveLoc[1](Arg1: u64)
	26: VecPack(5, 0)
	27: Call option_u64::none(): OptionU64
	28: MoveLoc[2](Arg2: Ty0)
	29: PackGeneric[1](Node<Ty0>)
	30: Ret
}

drop_node<Ty0: store>(Arg0: Node<Ty0>): Ty0 {
L1:	loc0: Ty0
B0:
	0: MoveLoc[0](Arg0: Node<Ty0>)
	1: UnpackGeneric[1](Node<Ty0>)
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
	3 => u64: 4
]
}

