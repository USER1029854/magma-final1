// Move bytecode v7
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.tick {
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i32;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::math_u128;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick_math;
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64;
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::skip_list;
use 0000000000000000000000000000000000000000000000000000000000000001::option;
use 0000000000000000000000000000000000000000000000000000000000000001::vector;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct TickManager has store {
	tick_spacing: u32,
	ticks: SkipList<Tick>
}

struct Tick has copy, drop, store {
	index: I32,
	sqrt_price: u128,
	liquidity_net: I128,
	liquidity_gross: u128,
	fee_growth_outside_a: u128,
	fee_growth_outside_b: u128,
	points_growth_outside: u128,
	rewards_growth_outside: vector<u128>,
	magma_distribution_staked_liquidity_net: I128,
	magma_distribution_growth_outside: u128
}

public(friend) new(Arg0: u32, Arg1: u64, Arg2: &mut TxContext): TickManager {
B0:
	0: MoveLoc[0](Arg0: u32)
	1: LdU64(16)
	2: LdU64(2)
	3: MoveLoc[1](Arg1: u64)
	4: MoveLoc[2](Arg2: &mut TxContext)
	5: Call skip_list::new<Tick>(u64, u64, u64, &mut TxContext): SkipList<Tick>
	6: Pack[0](TickManager)
	7: Ret
}

public borrow_tick(Arg0: &TickManager, Arg1: I32): &Tick {
B0:
	0: MoveLoc[0](Arg0: &TickManager)
	1: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	2: MoveLoc[1](Arg1: I32)
	3: Call tick_score(I32): u64
	4: Call skip_list::borrow<Tick>(&SkipList<Tick>, u64): &Tick
	5: Ret
}

public borrow_tick_for_swap(Arg0: &TickManager, Arg1: u64, Arg2: bool): &Tick * OptionU64 {
L3:	loc0: OptionU64
L4:	loc1: OptionU64
L5:	loc2: &Node<Tick>
B0:
	0: MoveLoc[0](Arg0: &TickManager)
	1: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	2: MoveLoc[1](Arg1: u64)
	3: Call skip_list::borrow_node<Tick>(&SkipList<Tick>, u64): &Node<Tick>
	4: StLoc[5](loc2: &Node<Tick>)
	5: MoveLoc[2](Arg2: bool)
	6: BrFalse(11)
B1:
	7: CopyLoc[5](loc2: &Node<Tick>)
	8: Call skip_list::prev_score<Tick>(&Node<Tick>): OptionU64
	9: StLoc[3](loc0: OptionU64)
	10: Branch(14)
B2:
	11: CopyLoc[5](loc2: &Node<Tick>)
	12: Call skip_list::next_score<Tick>(&Node<Tick>): OptionU64
	13: StLoc[3](loc0: OptionU64)
B3:
	14: MoveLoc[3](loc0: OptionU64)
	15: StLoc[4](loc1: OptionU64)
	16: MoveLoc[5](loc2: &Node<Tick>)
	17: Call skip_list::borrow_value<Tick>(&Node<Tick>): &Tick
	18: MoveLoc[4](loc1: OptionU64)
	19: Ret
}

public(friend) cross_by_swap(Arg0: &mut TickManager, Arg1: I32, Arg2: bool, Arg3: u128, Arg4: u128, Arg5: u128, Arg6: u128, Arg7: u128, Arg8: vector<u128>, Arg9: u128): u128 * u128 {
L10:	loc0: I128
L11:	loc1: I128
L12:	loc2: u128
L13:	loc3: u128
L14:	loc4: u64
L15:	loc5: u128
L16:	loc6: u128
L17:	loc7: u128
L18:	loc8: I128
L19:	loc9: u128
L20:	loc10: I128
L21:	loc11: u128
L22:	loc12: u128
L23:	loc13: u128
L24:	loc14: &mut Tick
L25:	loc15: &mut u128
B0:
	0: MoveLoc[0](Arg0: &mut TickManager)
	1: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	2: MoveLoc[1](Arg1: I32)
	3: Call tick_score(I32): u64
	4: Call skip_list::borrow_mut<Tick>(&mut SkipList<Tick>, u64): &mut Tick
	5: StLoc[24](loc14: &mut Tick)
	6: MoveLoc[2](Arg2: bool)
	7: BrFalse(19)
B1:
	8: CopyLoc[24](loc14: &mut Tick)
	9: ImmBorrowField[1](Tick.liquidity_net: I128)
	10: ReadRef
	11: Call i128::neg(I128): I128
	12: CopyLoc[24](loc14: &mut Tick)
	13: ImmBorrowField[2](Tick.magma_distribution_staked_liquidity_net: I128)
	14: ReadRef
	15: Call i128::neg(I128): I128
	16: StLoc[11](loc1: I128)
	17: StLoc[10](loc0: I128)
	18: Branch(27)
B2:
	19: CopyLoc[24](loc14: &mut Tick)
	20: ImmBorrowField[1](Tick.liquidity_net: I128)
	21: ReadRef
	22: CopyLoc[24](loc14: &mut Tick)
	23: ImmBorrowField[2](Tick.magma_distribution_staked_liquidity_net: I128)
	24: ReadRef
	25: StLoc[11](loc1: I128)
	26: StLoc[10](loc0: I128)
B3:
	27: MoveLoc[10](loc0: I128)
	28: MoveLoc[11](loc1: I128)
	29: StLoc[20](loc10: I128)
	30: StLoc[18](loc8: I128)
	31: CopyLoc[18](loc8: I128)
	32: Call i128::is_neg(I128): bool
	33: Not
	34: BrFalse(68)
B4:
	35: MoveLoc[18](loc8: I128)
	36: Call i128::abs_u128(I128): u128
	37: StLoc[15](loc5: u128)
	38: CopyLoc[15](loc5: u128)
	39: CopyLoc[3](Arg3: u128)
	40: Call math_u128::add_check(u128, u128): bool
	41: BrFalse(43)
B5:
	42: Branch(47)
B6:
	43: MoveLoc[24](loc14: &mut Tick)
	44: Pop
	45: LdConst[1](u64: 1)
	46: Abort
B7:
	47: MoveLoc[20](loc10: I128)
	48: Call i128::abs_u128(I128): u128
	49: StLoc[22](loc12: u128)
	50: CopyLoc[22](loc12: u128)
	51: CopyLoc[4](Arg4: u128)
	52: Call math_u128::add_check(u128, u128): bool
	53: BrFalse(55)
B8:
	54: Branch(59)
B9:
	55: MoveLoc[24](loc14: &mut Tick)
	56: Pop
	57: LdConst[1](u64: 1)
	58: Abort
B10:
	59: MoveLoc[3](Arg3: u128)
	60: MoveLoc[15](loc5: u128)
	61: Add
	62: MoveLoc[4](Arg4: u128)
	63: MoveLoc[22](loc12: u128)
	64: Add
	65: StLoc[13](loc3: u128)
	66: StLoc[12](loc2: u128)
	67: Branch(100)
B11:
	68: MoveLoc[18](loc8: I128)
	69: Call i128::abs_u128(I128): u128
	70: StLoc[16](loc6: u128)
	71: CopyLoc[3](Arg3: u128)
	72: CopyLoc[16](loc6: u128)
	73: Ge
	74: BrFalse(76)
B12:
	75: Branch(80)
B13:
	76: MoveLoc[24](loc14: &mut Tick)
	77: Pop
	78: LdConst[1](u64: 1)
	79: Abort
B14:
	80: MoveLoc[20](loc10: I128)
	81: Call i128::abs_u128(I128): u128
	82: StLoc[23](loc13: u128)
	83: CopyLoc[4](Arg4: u128)
	84: CopyLoc[23](loc13: u128)
	85: Ge
	86: BrFalse(88)
B15:
	87: Branch(92)
B16:
	88: MoveLoc[24](loc14: &mut Tick)
	89: Pop
	90: LdU64(13906834539415601151)
	91: Abort
B17:
	92: MoveLoc[3](Arg3: u128)
	93: MoveLoc[16](loc6: u128)
	94: Sub
	95: MoveLoc[4](Arg4: u128)
	96: MoveLoc[23](loc13: u128)
	97: Sub
	98: StLoc[13](loc3: u128)
	99: StLoc[12](loc2: u128)
B18:
	100: MoveLoc[12](loc2: u128)
	101: MoveLoc[13](loc3: u128)
	102: StLoc[19](loc9: u128)
	103: StLoc[17](loc7: u128)
	104: MoveLoc[5](Arg5: u128)
	105: CopyLoc[24](loc14: &mut Tick)
	106: ImmBorrowField[3](Tick.fee_growth_outside_a: u128)
	107: ReadRef
	108: Call math_u128::wrapping_sub(u128, u128): u128
	109: CopyLoc[24](loc14: &mut Tick)
	110: MutBorrowField[3](Tick.fee_growth_outside_a: u128)
	111: WriteRef
	112: MoveLoc[6](Arg6: u128)
	113: CopyLoc[24](loc14: &mut Tick)
	114: ImmBorrowField[4](Tick.fee_growth_outside_b: u128)
	115: ReadRef
	116: Call math_u128::wrapping_sub(u128, u128): u128
	117: CopyLoc[24](loc14: &mut Tick)
	118: MutBorrowField[4](Tick.fee_growth_outside_b: u128)
	119: WriteRef
	120: LdU64(0)
	121: StLoc[14](loc4: u64)
B19:
	122: CopyLoc[14](loc4: u64)
	123: ImmBorrowLoc[8](Arg8: vector<u128>)
	124: VecLen(20)
	125: Lt
	126: BrFalse(159)
B20:
	127: ImmBorrowLoc[8](Arg8: vector<u128>)
	128: CopyLoc[14](loc4: u64)
	129: VecImmBorrow(20)
	130: ReadRef
	131: StLoc[21](loc11: u128)
	132: CopyLoc[24](loc14: &mut Tick)
	133: ImmBorrowField[5](Tick.rewards_growth_outside: vector<u128>)
	134: VecLen(20)
	135: CopyLoc[14](loc4: u64)
	136: Gt
	137: BrFalse(150)
B21:
	138: CopyLoc[24](loc14: &mut Tick)
	139: MutBorrowField[5](Tick.rewards_growth_outside: vector<u128>)
	140: CopyLoc[14](loc4: u64)
	141: VecMutBorrow(20)
	142: StLoc[25](loc15: &mut u128)
	143: MoveLoc[21](loc11: u128)
	144: CopyLoc[25](loc15: &mut u128)
	145: ReadRef
	146: Call math_u128::wrapping_sub(u128, u128): u128
	147: MoveLoc[25](loc15: &mut u128)
	148: WriteRef
	149: Branch(154)
B22:
	150: CopyLoc[24](loc14: &mut Tick)
	151: MutBorrowField[5](Tick.rewards_growth_outside: vector<u128>)
	152: MoveLoc[21](loc11: u128)
	153: VecPushBack(20)
B23:
	154: MoveLoc[14](loc4: u64)
	155: LdU64(1)
	156: Add
	157: StLoc[14](loc4: u64)
	158: Branch(122)
B24:
	159: MoveLoc[7](Arg7: u128)
	160: CopyLoc[24](loc14: &mut Tick)
	161: ImmBorrowField[6](Tick.points_growth_outside: u128)
	162: ReadRef
	163: Call math_u128::wrapping_sub(u128, u128): u128
	164: CopyLoc[24](loc14: &mut Tick)
	165: MutBorrowField[6](Tick.points_growth_outside: u128)
	166: WriteRef
	167: MoveLoc[9](Arg9: u128)
	168: CopyLoc[24](loc14: &mut Tick)
	169: ImmBorrowField[7](Tick.magma_distribution_growth_outside: u128)
	170: ReadRef
	171: Call math_u128::wrapping_sub(u128, u128): u128
	172: MoveLoc[24](loc14: &mut Tick)
	173: MutBorrowField[7](Tick.magma_distribution_growth_outside: u128)
	174: WriteRef
	175: MoveLoc[17](loc7: u128)
	176: MoveLoc[19](loc9: u128)
	177: Ret
}

public(friend) decrease_liquidity(Arg0: &mut TickManager, Arg1: I32, Arg2: I32, Arg3: I32, Arg4: u128, Arg5: u128, Arg6: u128, Arg7: u128, Arg8: vector<u128>, Arg9: u128) {
L10:	loc0: u64
L11:	loc1: u64
B0:
	0: CopyLoc[4](Arg4: u128)
	1: LdU128(0)
	2: Eq
	3: BrFalse(7)
B1:
	4: MoveLoc[0](Arg0: &mut TickManager)
	5: Pop
	6: Ret
B2:
	7: MoveLoc[2](Arg2: I32)
	8: Call tick_score(I32): u64
	9: StLoc[10](loc0: u64)
	10: MoveLoc[3](Arg3: I32)
	11: Call tick_score(I32): u64
	12: StLoc[11](loc1: u64)
	13: CopyLoc[0](Arg0: &mut TickManager)
	14: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	15: CopyLoc[10](loc0: u64)
	16: Call skip_list::contains<Tick>(&SkipList<Tick>, u64): bool
	17: BrFalse(19)
B3:
	18: Branch(23)
B4:
	19: MoveLoc[0](Arg0: &mut TickManager)
	20: Pop
	21: LdConst[3](u64: 3)
	22: Abort
B5:
	23: CopyLoc[0](Arg0: &mut TickManager)
	24: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	25: CopyLoc[11](loc1: u64)
	26: Call skip_list::contains<Tick>(&SkipList<Tick>, u64): bool
	27: BrFalse(29)
B6:
	28: Branch(33)
B7:
	29: MoveLoc[0](Arg0: &mut TickManager)
	30: Pop
	31: LdConst[3](u64: 3)
	32: Abort
B8:
	33: CopyLoc[0](Arg0: &mut TickManager)
	34: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	35: CopyLoc[10](loc0: u64)
	36: Call skip_list::borrow_mut<Tick>(&mut SkipList<Tick>, u64): &mut Tick
	37: CopyLoc[1](Arg1: I32)
	38: CopyLoc[4](Arg4: u128)
	39: LdFalse
	40: LdFalse
	41: LdFalse
	42: CopyLoc[5](Arg5: u128)
	43: CopyLoc[6](Arg6: u128)
	44: CopyLoc[7](Arg7: u128)
	45: CopyLoc[8](Arg8: vector<u128>)
	46: CopyLoc[9](Arg9: u128)
	47: Call update_by_liquidity(&mut Tick, I32, u128, bool, bool, bool, u128, u128, u128, vector<u128>, u128): u128
	48: LdU128(0)
	49: Eq
	50: BrFalse(56)
B9:
	51: CopyLoc[0](Arg0: &mut TickManager)
	52: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	53: MoveLoc[10](loc0: u64)
	54: Call skip_list::remove<Tick>(&mut SkipList<Tick>, u64): Tick
	55: Pop
B10:
	56: CopyLoc[0](Arg0: &mut TickManager)
	57: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	58: CopyLoc[11](loc1: u64)
	59: Call skip_list::borrow_mut<Tick>(&mut SkipList<Tick>, u64): &mut Tick
	60: MoveLoc[1](Arg1: I32)
	61: MoveLoc[4](Arg4: u128)
	62: LdFalse
	63: LdFalse
	64: LdTrue
	65: MoveLoc[5](Arg5: u128)
	66: MoveLoc[6](Arg6: u128)
	67: MoveLoc[7](Arg7: u128)
	68: MoveLoc[8](Arg8: vector<u128>)
	69: MoveLoc[9](Arg9: u128)
	70: Call update_by_liquidity(&mut Tick, I32, u128, bool, bool, bool, u128, u128, u128, vector<u128>, u128): u128
	71: LdU128(0)
	72: Eq
	73: BrFalse(80)
B11:
	74: MoveLoc[0](Arg0: &mut TickManager)
	75: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	76: MoveLoc[11](loc1: u64)
	77: Call skip_list::remove<Tick>(&mut SkipList<Tick>, u64): Tick
	78: Pop
	79: Branch(82)
B12:
	80: MoveLoc[0](Arg0: &mut TickManager)
	81: Pop
B13:
	82: Ret
}

default(Arg0: I32): Tick {
L1:	loc0: I32
L2:	loc1: I128
L3:	loc2: u128
L4:	loc3: I128
L5:	loc4: vector<u128>
B0:
	0: CopyLoc[0](Arg0: I32)
	1: StLoc[1](loc0: I32)
	2: MoveLoc[0](Arg0: I32)
	3: Call tick_math::get_sqrt_price_at_tick(I32): u128
	4: StLoc[3](loc2: u128)
	5: LdU128(0)
	6: Call i128::from(u128): I128
	7: StLoc[4](loc3: I128)
	8: VecPack(20, 0)
	9: StLoc[5](loc4: vector<u128>)
	10: LdU128(0)
	11: Call i128::from(u128): I128
	12: StLoc[2](loc1: I128)
	13: MoveLoc[1](loc0: I32)
	14: MoveLoc[3](loc2: u128)
	15: MoveLoc[4](loc3: I128)
	16: LdU128(0)
	17: LdU128(0)
	18: LdU128(0)
	19: LdU128(0)
	20: MoveLoc[5](loc4: vector<u128>)
	21: MoveLoc[2](loc1: I128)
	22: LdU128(0)
	23: Pack[1](Tick)
	24: Ret
}

default_rewards_growth_outside(Arg0: u64): vector<u128> {
L1:	loc0: vector<u128>
L2:	loc1: u64
L3:	loc2: vector<u128>
B0:
	0: CopyLoc[0](Arg0: u64)
	1: LdU64(0)
	2: Le
	3: BrFalse(7)
B1:
	4: VecPack(20, 0)
	5: StLoc[1](loc0: vector<u128>)
	6: Branch(26)
B2:
	7: VecPack(20, 0)
	8: StLoc[3](loc2: vector<u128>)
	9: LdU64(0)
	10: StLoc[2](loc1: u64)
B3:
	11: CopyLoc[2](loc1: u64)
	12: CopyLoc[0](Arg0: u64)
	13: Lt
	14: BrFalse(24)
B4:
	15: Branch(16)
B5:
	16: MutBorrowLoc[3](loc2: vector<u128>)
	17: LdU128(0)
	18: VecPushBack(20)
	19: MoveLoc[2](loc1: u64)
	20: LdU64(1)
	21: Add
	22: StLoc[2](loc1: u64)
	23: Branch(11)
B6:
	24: MoveLoc[3](loc2: vector<u128>)
	25: StLoc[1](loc0: vector<u128>)
B7:
	26: MoveLoc[1](loc0: vector<u128>)
	27: Ret
}

public fee_growth_outside(Arg0: &Tick): u128 * u128 {
B0:
	0: CopyLoc[0](Arg0: &Tick)
	1: ImmBorrowField[3](Tick.fee_growth_outside_a: u128)
	2: ReadRef
	3: MoveLoc[0](Arg0: &Tick)
	4: ImmBorrowField[4](Tick.fee_growth_outside_b: u128)
	5: ReadRef
	6: Ret
}

public fetch_ticks(Arg0: &TickManager, Arg1: vector<u32>, Arg2: u64): vector<Tick> {
L3:	loc0: OptionU64
L4:	loc1: u64
L5:	loc2: OptionU64
L6:	loc3: &Node<Tick>
L7:	loc4: vector<Tick>
B0:
	0: VecPack(11, 0)
	1: StLoc[7](loc4: vector<Tick>)
	2: ImmBorrowLoc[1](Arg1: vector<u32>)
	3: Call vector::is_empty<u32>(&vector<u32>): bool
	4: BrFalse(10)
B1:
	5: CopyLoc[0](Arg0: &TickManager)
	6: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	7: Call skip_list::head<Tick>(&SkipList<Tick>): OptionU64
	8: StLoc[3](loc0: OptionU64)
	9: Branch(21)
B2:
	10: CopyLoc[0](Arg0: &TickManager)
	11: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	12: ImmBorrowLoc[1](Arg1: vector<u32>)
	13: LdU64(0)
	14: VecImmBorrow(26)
	15: ReadRef
	16: Call i32::from_u32(u32): I32
	17: Call tick_score(I32): u64
	18: LdFalse
	19: Call skip_list::find_next<Tick>(&SkipList<Tick>, u64, bool): OptionU64
	20: StLoc[3](loc0: OptionU64)
B3:
	21: MoveLoc[3](loc0: OptionU64)
	22: StLoc[5](loc2: OptionU64)
	23: LdU64(0)
	24: StLoc[4](loc1: u64)
B4:
	25: ImmBorrowLoc[5](loc2: OptionU64)
	26: Call option_u64::is_some(&OptionU64): bool
	27: BrFalse(53)
B5:
	28: Branch(29)
B6:
	29: CopyLoc[0](Arg0: &TickManager)
	30: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	31: ImmBorrowLoc[5](loc2: OptionU64)
	32: Call option_u64::borrow(&OptionU64): u64
	33: Call skip_list::borrow_node<Tick>(&SkipList<Tick>, u64): &Node<Tick>
	34: StLoc[6](loc3: &Node<Tick>)
	35: MutBorrowLoc[7](loc4: vector<Tick>)
	36: CopyLoc[6](loc3: &Node<Tick>)
	37: Call skip_list::borrow_value<Tick>(&Node<Tick>): &Tick
	38: ReadRef
	39: VecPushBack(11)
	40: MoveLoc[6](loc3: &Node<Tick>)
	41: Call skip_list::next_score<Tick>(&Node<Tick>): OptionU64
	42: StLoc[5](loc2: OptionU64)
	43: MoveLoc[4](loc1: u64)
	44: LdU64(1)
	45: Add
	46: StLoc[4](loc1: u64)
	47: CopyLoc[4](loc1: u64)
	48: CopyLoc[2](Arg2: u64)
	49: Eq
	50: BrFalse(25)
B7:
	51: MoveLoc[0](Arg0: &TickManager)
	52: Pop
B8:
	53: MoveLoc[7](loc4: vector<Tick>)
	54: Ret
}

public first_score_for_swap(Arg0: &TickManager, Arg1: I32, Arg2: bool): OptionU64 {
L3:	loc0: OptionU64
L4:	loc1: OptionU64
B0:
	0: MoveLoc[2](Arg2: bool)
	1: BrFalse(10)
B1:
	2: MoveLoc[0](Arg0: &TickManager)
	3: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	4: MoveLoc[1](Arg1: I32)
	5: Call tick_score(I32): u64
	6: LdTrue
	7: Call skip_list::find_prev<Tick>(&SkipList<Tick>, u64, bool): OptionU64
	8: StLoc[4](loc1: OptionU64)
	9: Branch(34)
B2:
	10: CopyLoc[1](Arg1: I32)
	11: Call tick_math::tick_bound(): u32
	12: LdU32(1)
	13: Add
	14: Call i32::neg_from(u32): I32
	15: Call i32::eq(I32, I32): bool
	16: BrFalse(25)
B3:
	17: MoveLoc[0](Arg0: &TickManager)
	18: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	19: Call tick_math::min_tick(): I32
	20: Call tick_score(I32): u64
	21: LdTrue
	22: Call skip_list::find_next<Tick>(&SkipList<Tick>, u64, bool): OptionU64
	23: StLoc[3](loc0: OptionU64)
	24: Branch(32)
B4:
	25: MoveLoc[0](Arg0: &TickManager)
	26: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	27: MoveLoc[1](Arg1: I32)
	28: Call tick_score(I32): u64
	29: LdFalse
	30: Call skip_list::find_next<Tick>(&SkipList<Tick>, u64, bool): OptionU64
	31: StLoc[3](loc0: OptionU64)
B5:
	32: MoveLoc[3](loc0: OptionU64)
	33: StLoc[4](loc1: OptionU64)
B6:
	34: MoveLoc[4](loc1: OptionU64)
	35: Ret
}

public get_fee_in_range(Arg0: I32, Arg1: u128, Arg2: u128, Arg3: Option<Tick>, Arg4: Option<Tick>): u128 * u128 {
L5:	loc0: u128
L6:	loc1: u128
L7:	loc2: u128
L8:	loc3: u128
L9:	loc4: u128
L10:	loc5: u128
L11:	loc6: u128
L12:	loc7: u128
L13:	loc8: u128
L14:	loc9: u128
L15:	loc10: u128
L16:	loc11: u128
L17:	loc12: &Tick
L18:	loc13: &Tick
B0:
	0: ImmBorrowLoc[3](Arg3: Option<Tick>)
	1: Call option::is_none<Tick>(&Option<Tick>): bool
	2: BrFalse(8)
B1:
	3: CopyLoc[1](Arg1: u128)
	4: CopyLoc[2](Arg2: u128)
	5: StLoc[8](loc3: u128)
	6: StLoc[7](loc2: u128)
	7: Branch(42)
B2:
	8: ImmBorrowLoc[3](Arg3: Option<Tick>)
	9: Call option::borrow<Tick>(&Option<Tick>): &Tick
	10: StLoc[17](loc12: &Tick)
	11: CopyLoc[0](Arg0: I32)
	12: CopyLoc[17](loc12: &Tick)
	13: ImmBorrowField[8](Tick.index: I32)
	14: ReadRef
	15: Call i32::lt(I32, I32): bool
	16: BrFalse(30)
B3:
	17: CopyLoc[1](Arg1: u128)
	18: CopyLoc[17](loc12: &Tick)
	19: ImmBorrowField[3](Tick.fee_growth_outside_a: u128)
	20: ReadRef
	21: Call math_u128::wrapping_sub(u128, u128): u128
	22: CopyLoc[2](Arg2: u128)
	23: MoveLoc[17](loc12: &Tick)
	24: ImmBorrowField[4](Tick.fee_growth_outside_b: u128)
	25: ReadRef
	26: Call math_u128::wrapping_sub(u128, u128): u128
	27: StLoc[6](loc1: u128)
	28: StLoc[5](loc0: u128)
	29: Branch(38)
B4:
	30: CopyLoc[17](loc12: &Tick)
	31: ImmBorrowField[3](Tick.fee_growth_outside_a: u128)
	32: ReadRef
	33: MoveLoc[17](loc12: &Tick)
	34: ImmBorrowField[4](Tick.fee_growth_outside_b: u128)
	35: ReadRef
	36: StLoc[6](loc1: u128)
	37: StLoc[5](loc0: u128)
B5:
	38: MoveLoc[5](loc0: u128)
	39: MoveLoc[6](loc1: u128)
	40: StLoc[8](loc3: u128)
	41: StLoc[7](loc2: u128)
B6:
	42: MoveLoc[7](loc2: u128)
	43: MoveLoc[8](loc3: u128)
	44: StLoc[15](loc10: u128)
	45: StLoc[13](loc8: u128)
	46: ImmBorrowLoc[4](Arg4: Option<Tick>)
	47: Call option::is_none<Tick>(&Option<Tick>): bool
	48: BrFalse(54)
B7:
	49: LdU128(0)
	50: LdU128(0)
	51: StLoc[12](loc7: u128)
	52: StLoc[11](loc6: u128)
	53: Branch(88)
B8:
	54: ImmBorrowLoc[4](Arg4: Option<Tick>)
	55: Call option::borrow<Tick>(&Option<Tick>): &Tick
	56: StLoc[18](loc13: &Tick)
	57: MoveLoc[0](Arg0: I32)
	58: CopyLoc[18](loc13: &Tick)
	59: ImmBorrowField[8](Tick.index: I32)
	60: ReadRef
	61: Call i32::lt(I32, I32): bool
	62: BrFalse(72)
B9:
	63: CopyLoc[18](loc13: &Tick)
	64: ImmBorrowField[3](Tick.fee_growth_outside_a: u128)
	65: ReadRef
	66: MoveLoc[18](loc13: &Tick)
	67: ImmBorrowField[4](Tick.fee_growth_outside_b: u128)
	68: ReadRef
	69: StLoc[10](loc5: u128)
	70: StLoc[9](loc4: u128)
	71: Branch(84)
B10:
	72: CopyLoc[1](Arg1: u128)
	73: CopyLoc[18](loc13: &Tick)
	74: ImmBorrowField[3](Tick.fee_growth_outside_a: u128)
	75: ReadRef
	76: Call math_u128::wrapping_sub(u128, u128): u128
	77: CopyLoc[2](Arg2: u128)
	78: MoveLoc[18](loc13: &Tick)
	79: ImmBorrowField[4](Tick.fee_growth_outside_b: u128)
	80: ReadRef
	81: Call math_u128::wrapping_sub(u128, u128): u128
	82: StLoc[10](loc5: u128)
	83: StLoc[9](loc4: u128)
B11:
	84: MoveLoc[9](loc4: u128)
	85: MoveLoc[10](loc5: u128)
	86: StLoc[12](loc7: u128)
	87: StLoc[11](loc6: u128)
B12:
	88: MoveLoc[11](loc6: u128)
	89: MoveLoc[12](loc7: u128)
	90: StLoc[16](loc11: u128)
	91: StLoc[14](loc9: u128)
	92: MoveLoc[1](Arg1: u128)
	93: MoveLoc[13](loc8: u128)
	94: Call math_u128::wrapping_sub(u128, u128): u128
	95: MoveLoc[14](loc9: u128)
	96: Call math_u128::wrapping_sub(u128, u128): u128
	97: MoveLoc[2](Arg2: u128)
	98: MoveLoc[15](loc10: u128)
	99: Call math_u128::wrapping_sub(u128, u128): u128
	100: MoveLoc[16](loc11: u128)
	101: Call math_u128::wrapping_sub(u128, u128): u128
	102: Ret
}

public get_magma_distribution_growth_in_range(Arg0: I32, Arg1: u128, Arg2: Option<Tick>, Arg3: Option<Tick>): u128 {
L4:	loc0: u128
L5:	loc1: u128
L6:	loc2: u128
L7:	loc3: u128
L8:	loc4: u128
L9:	loc5: u128
L10:	loc6: &Tick
L11:	loc7: &Tick
B0:
	0: ImmBorrowLoc[2](Arg2: Option<Tick>)
	1: Call option::is_none<Tick>(&Option<Tick>): bool
	2: BrFalse(6)
B1:
	3: CopyLoc[1](Arg1: u128)
	4: StLoc[5](loc1: u128)
	5: Branch(28)
B2:
	6: ImmBorrowLoc[2](Arg2: Option<Tick>)
	7: Call option::borrow<Tick>(&Option<Tick>): &Tick
	8: StLoc[10](loc6: &Tick)
	9: CopyLoc[0](Arg0: I32)
	10: CopyLoc[10](loc6: &Tick)
	11: ImmBorrowField[8](Tick.index: I32)
	12: ReadRef
	13: Call i32::lt(I32, I32): bool
	14: BrFalse(22)
B3:
	15: CopyLoc[1](Arg1: u128)
	16: MoveLoc[10](loc6: &Tick)
	17: ImmBorrowField[7](Tick.magma_distribution_growth_outside: u128)
	18: ReadRef
	19: Call math_u128::wrapping_sub(u128, u128): u128
	20: StLoc[4](loc0: u128)
	21: Branch(26)
B4:
	22: MoveLoc[10](loc6: &Tick)
	23: ImmBorrowField[7](Tick.magma_distribution_growth_outside: u128)
	24: ReadRef
	25: StLoc[4](loc0: u128)
B5:
	26: MoveLoc[4](loc0: u128)
	27: StLoc[5](loc1: u128)
B6:
	28: MoveLoc[5](loc1: u128)
	29: StLoc[8](loc4: u128)
	30: ImmBorrowLoc[3](Arg3: Option<Tick>)
	31: Call option::is_none<Tick>(&Option<Tick>): bool
	32: BrFalse(36)
B7:
	33: LdU128(0)
	34: StLoc[7](loc3: u128)
	35: Branch(58)
B8:
	36: ImmBorrowLoc[3](Arg3: Option<Tick>)
	37: Call option::borrow<Tick>(&Option<Tick>): &Tick
	38: StLoc[11](loc7: &Tick)
	39: MoveLoc[0](Arg0: I32)
	40: CopyLoc[11](loc7: &Tick)
	41: ImmBorrowField[8](Tick.index: I32)
	42: ReadRef
	43: Call i32::lt(I32, I32): bool
	44: BrFalse(50)
B9:
	45: MoveLoc[11](loc7: &Tick)
	46: ImmBorrowField[7](Tick.magma_distribution_growth_outside: u128)
	47: ReadRef
	48: StLoc[6](loc2: u128)
	49: Branch(56)
B10:
	50: CopyLoc[1](Arg1: u128)
	51: MoveLoc[11](loc7: &Tick)
	52: ImmBorrowField[7](Tick.magma_distribution_growth_outside: u128)
	53: ReadRef
	54: Call math_u128::wrapping_sub(u128, u128): u128
	55: StLoc[6](loc2: u128)
B11:
	56: MoveLoc[6](loc2: u128)
	57: StLoc[7](loc3: u128)
B12:
	58: MoveLoc[7](loc3: u128)
	59: StLoc[9](loc5: u128)
	60: MoveLoc[1](Arg1: u128)
	61: MoveLoc[8](loc4: u128)
	62: Call math_u128::wrapping_sub(u128, u128): u128
	63: MoveLoc[9](loc5: u128)
	64: Call math_u128::wrapping_sub(u128, u128): u128
	65: Ret
}

public get_points_in_range(Arg0: I32, Arg1: u128, Arg2: Option<Tick>, Arg3: Option<Tick>): u128 {
L4:	loc0: u128
L5:	loc1: u128
L6:	loc2: u128
L7:	loc3: u128
L8:	loc4: u128
L9:	loc5: u128
L10:	loc6: &Tick
L11:	loc7: &Tick
B0:
	0: ImmBorrowLoc[2](Arg2: Option<Tick>)
	1: Call option::is_none<Tick>(&Option<Tick>): bool
	2: BrFalse(6)
B1:
	3: CopyLoc[1](Arg1: u128)
	4: StLoc[5](loc1: u128)
	5: Branch(28)
B2:
	6: ImmBorrowLoc[2](Arg2: Option<Tick>)
	7: Call option::borrow<Tick>(&Option<Tick>): &Tick
	8: StLoc[10](loc6: &Tick)
	9: CopyLoc[0](Arg0: I32)
	10: CopyLoc[10](loc6: &Tick)
	11: ImmBorrowField[8](Tick.index: I32)
	12: ReadRef
	13: Call i32::lt(I32, I32): bool
	14: BrFalse(22)
B3:
	15: CopyLoc[1](Arg1: u128)
	16: MoveLoc[10](loc6: &Tick)
	17: ImmBorrowField[6](Tick.points_growth_outside: u128)
	18: ReadRef
	19: Call math_u128::wrapping_sub(u128, u128): u128
	20: StLoc[4](loc0: u128)
	21: Branch(26)
B4:
	22: MoveLoc[10](loc6: &Tick)
	23: ImmBorrowField[6](Tick.points_growth_outside: u128)
	24: ReadRef
	25: StLoc[4](loc0: u128)
B5:
	26: MoveLoc[4](loc0: u128)
	27: StLoc[5](loc1: u128)
B6:
	28: MoveLoc[5](loc1: u128)
	29: StLoc[8](loc4: u128)
	30: ImmBorrowLoc[3](Arg3: Option<Tick>)
	31: Call option::is_none<Tick>(&Option<Tick>): bool
	32: BrFalse(36)
B7:
	33: LdU128(0)
	34: StLoc[7](loc3: u128)
	35: Branch(58)
B8:
	36: ImmBorrowLoc[3](Arg3: Option<Tick>)
	37: Call option::borrow<Tick>(&Option<Tick>): &Tick
	38: StLoc[11](loc7: &Tick)
	39: MoveLoc[0](Arg0: I32)
	40: CopyLoc[11](loc7: &Tick)
	41: ImmBorrowField[8](Tick.index: I32)
	42: ReadRef
	43: Call i32::lt(I32, I32): bool
	44: BrFalse(50)
B9:
	45: MoveLoc[11](loc7: &Tick)
	46: ImmBorrowField[6](Tick.points_growth_outside: u128)
	47: ReadRef
	48: StLoc[6](loc2: u128)
	49: Branch(56)
B10:
	50: CopyLoc[1](Arg1: u128)
	51: MoveLoc[11](loc7: &Tick)
	52: ImmBorrowField[6](Tick.points_growth_outside: u128)
	53: ReadRef
	54: Call math_u128::wrapping_sub(u128, u128): u128
	55: StLoc[6](loc2: u128)
B11:
	56: MoveLoc[6](loc2: u128)
	57: StLoc[7](loc3: u128)
B12:
	58: MoveLoc[7](loc3: u128)
	59: StLoc[9](loc5: u128)
	60: MoveLoc[1](Arg1: u128)
	61: MoveLoc[8](loc4: u128)
	62: Call math_u128::wrapping_sub(u128, u128): u128
	63: MoveLoc[9](loc5: u128)
	64: Call math_u128::wrapping_sub(u128, u128): u128
	65: Ret
}

public get_reward_growth_outside(Arg0: &Tick, Arg1: u64): u128 {
L2:	loc0: u128
B0:
	0: CopyLoc[0](Arg0: &Tick)
	1: ImmBorrowField[5](Tick.rewards_growth_outside: vector<u128>)
	2: VecLen(20)
	3: CopyLoc[1](Arg1: u64)
	4: Le
	5: BrFalse(11)
B1:
	6: MoveLoc[0](Arg0: &Tick)
	7: Pop
	8: LdU128(0)
	9: StLoc[2](loc0: u128)
	10: Branch(17)
B2:
	11: MoveLoc[0](Arg0: &Tick)
	12: ImmBorrowField[5](Tick.rewards_growth_outside: vector<u128>)
	13: MoveLoc[1](Arg1: u64)
	14: VecImmBorrow(20)
	15: ReadRef
	16: StLoc[2](loc0: u128)
B3:
	17: MoveLoc[2](loc0: u128)
	18: Ret
}

public get_rewards_in_range(Arg0: I32, Arg1: vector<u128>, Arg2: Option<Tick>, Arg3: Option<Tick>): vector<u128> {
L4:	loc0: u128
L5:	loc1: u128
L6:	loc2: u128
L7:	loc3: u128
L8:	loc4: u64
L9:	loc5: vector<u128>
L10:	loc6: u128
L11:	loc7: u128
L12:	loc8: u128
L13:	loc9: &Tick
L14:	loc10: &Tick
B0:
	0: VecPack(20, 0)
	1: StLoc[9](loc5: vector<u128>)
	2: LdU64(0)
	3: StLoc[8](loc4: u64)
B1:
	4: CopyLoc[8](loc4: u64)
	5: ImmBorrowLoc[1](Arg1: vector<u128>)
	6: VecLen(20)
	7: Lt
	8: BrFalse(87)
B2:
	9: Branch(10)
B3:
	10: ImmBorrowLoc[1](Arg1: vector<u128>)
	11: CopyLoc[8](loc4: u64)
	12: VecImmBorrow(20)
	13: ReadRef
	14: StLoc[10](loc6: u128)
	15: ImmBorrowLoc[2](Arg2: Option<Tick>)
	16: Call option::is_none<Tick>(&Option<Tick>): bool
	17: BrFalse(21)
B4:
	18: CopyLoc[10](loc6: u128)
	19: StLoc[5](loc1: u128)
	20: Branch(43)
B5:
	21: ImmBorrowLoc[2](Arg2: Option<Tick>)
	22: Call option::borrow<Tick>(&Option<Tick>): &Tick
	23: StLoc[13](loc9: &Tick)
	24: CopyLoc[0](Arg0: I32)
	25: CopyLoc[13](loc9: &Tick)
	26: ImmBorrowField[8](Tick.index: I32)
	27: ReadRef
	28: Call i32::lt(I32, I32): bool
	29: BrFalse(37)
B6:
	30: CopyLoc[10](loc6: u128)
	31: MoveLoc[13](loc9: &Tick)
	32: CopyLoc[8](loc4: u64)
	33: Call get_reward_growth_outside(&Tick, u64): u128
	34: Call math_u128::wrapping_sub(u128, u128): u128
	35: StLoc[4](loc0: u128)
	36: Branch(41)
B7:
	37: MoveLoc[13](loc9: &Tick)
	38: CopyLoc[8](loc4: u64)
	39: Call get_reward_growth_outside(&Tick, u64): u128
	40: StLoc[4](loc0: u128)
B8:
	41: MoveLoc[4](loc0: u128)
	42: StLoc[5](loc1: u128)
B9:
	43: MoveLoc[5](loc1: u128)
	44: StLoc[11](loc7: u128)
	45: ImmBorrowLoc[3](Arg3: Option<Tick>)
	46: Call option::is_none<Tick>(&Option<Tick>): bool
	47: BrFalse(51)
B10:
	48: LdU128(0)
	49: StLoc[7](loc3: u128)
	50: Branch(73)
B11:
	51: ImmBorrowLoc[3](Arg3: Option<Tick>)
	52: Call option::borrow<Tick>(&Option<Tick>): &Tick
	53: StLoc[14](loc10: &Tick)
	54: CopyLoc[0](Arg0: I32)
	55: CopyLoc[14](loc10: &Tick)
	56: ImmBorrowField[8](Tick.index: I32)
	57: ReadRef
	58: Call i32::lt(I32, I32): bool
	59: BrFalse(65)
B12:
	60: MoveLoc[14](loc10: &Tick)
	61: CopyLoc[8](loc4: u64)
	62: Call get_reward_growth_outside(&Tick, u64): u128
	63: StLoc[6](loc2: u128)
	64: Branch(71)
B13:
	65: CopyLoc[10](loc6: u128)
	66: MoveLoc[14](loc10: &Tick)
	67: CopyLoc[8](loc4: u64)
	68: Call get_reward_growth_outside(&Tick, u64): u128
	69: Call math_u128::wrapping_sub(u128, u128): u128
	70: StLoc[6](loc2: u128)
B14:
	71: MoveLoc[6](loc2: u128)
	72: StLoc[7](loc3: u128)
B15:
	73: MoveLoc[7](loc3: u128)
	74: StLoc[12](loc8: u128)
	75: MutBorrowLoc[9](loc5: vector<u128>)
	76: MoveLoc[10](loc6: u128)
	77: MoveLoc[11](loc7: u128)
	78: Call math_u128::wrapping_sub(u128, u128): u128
	79: MoveLoc[12](loc8: u128)
	80: Call math_u128::wrapping_sub(u128, u128): u128
	81: VecPushBack(20)
	82: MoveLoc[8](loc4: u64)
	83: LdU64(1)
	84: Add
	85: StLoc[8](loc4: u64)
	86: Branch(4)
B16:
	87: MoveLoc[9](loc5: vector<u128>)
	88: Ret
}

public(friend) increase_liquidity(Arg0: &mut TickManager, Arg1: I32, Arg2: I32, Arg3: I32, Arg4: u128, Arg5: u128, Arg6: u128, Arg7: u128, Arg8: vector<u128>, Arg9: u128) {
L10:	loc0: bool
L11:	loc1: u64
L12:	loc2: bool
L13:	loc3: u64
B0:
	0: CopyLoc[4](Arg4: u128)
	1: LdU128(0)
	2: Eq
	3: BrFalse(7)
B1:
	4: MoveLoc[0](Arg0: &mut TickManager)
	5: Pop
	6: Ret
B2:
	7: CopyLoc[2](Arg2: I32)
	8: Call tick_score(I32): u64
	9: StLoc[11](loc1: u64)
	10: CopyLoc[3](Arg3: I32)
	11: Call tick_score(I32): u64
	12: StLoc[13](loc3: u64)
	13: LdFalse
	14: StLoc[12](loc2: bool)
	15: LdFalse
	16: StLoc[10](loc0: bool)
	17: CopyLoc[0](Arg0: &mut TickManager)
	18: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	19: CopyLoc[11](loc1: u64)
	20: Call skip_list::contains<Tick>(&SkipList<Tick>, u64): bool
	21: Not
	22: BrFalse(31)
B3:
	23: CopyLoc[0](Arg0: &mut TickManager)
	24: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	25: CopyLoc[11](loc1: u64)
	26: MoveLoc[2](Arg2: I32)
	27: Call default(I32): Tick
	28: Call skip_list::insert<Tick>(&mut SkipList<Tick>, u64, Tick)
	29: LdTrue
	30: StLoc[10](loc0: bool)
B4:
	31: CopyLoc[0](Arg0: &mut TickManager)
	32: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	33: CopyLoc[13](loc3: u64)
	34: Call skip_list::contains<Tick>(&SkipList<Tick>, u64): bool
	35: Not
	36: BrFalse(45)
B5:
	37: CopyLoc[0](Arg0: &mut TickManager)
	38: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	39: CopyLoc[13](loc3: u64)
	40: MoveLoc[3](Arg3: I32)
	41: Call default(I32): Tick
	42: Call skip_list::insert<Tick>(&mut SkipList<Tick>, u64, Tick)
	43: LdTrue
	44: StLoc[12](loc2: bool)
B6:
	45: CopyLoc[0](Arg0: &mut TickManager)
	46: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	47: MoveLoc[11](loc1: u64)
	48: Call skip_list::borrow_mut<Tick>(&mut SkipList<Tick>, u64): &mut Tick
	49: CopyLoc[1](Arg1: I32)
	50: CopyLoc[4](Arg4: u128)
	51: MoveLoc[10](loc0: bool)
	52: LdTrue
	53: LdFalse
	54: CopyLoc[5](Arg5: u128)
	55: CopyLoc[6](Arg6: u128)
	56: CopyLoc[7](Arg7: u128)
	57: CopyLoc[8](Arg8: vector<u128>)
	58: CopyLoc[9](Arg9: u128)
	59: Call update_by_liquidity(&mut Tick, I32, u128, bool, bool, bool, u128, u128, u128, vector<u128>, u128): u128
	60: Pop
	61: MoveLoc[0](Arg0: &mut TickManager)
	62: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	63: MoveLoc[13](loc3: u64)
	64: Call skip_list::borrow_mut<Tick>(&mut SkipList<Tick>, u64): &mut Tick
	65: MoveLoc[1](Arg1: I32)
	66: MoveLoc[4](Arg4: u128)
	67: MoveLoc[12](loc2: bool)
	68: LdTrue
	69: LdTrue
	70: MoveLoc[5](Arg5: u128)
	71: MoveLoc[6](Arg6: u128)
	72: MoveLoc[7](Arg7: u128)
	73: MoveLoc[8](Arg8: vector<u128>)
	74: MoveLoc[9](Arg9: u128)
	75: Call update_by_liquidity(&mut Tick, I32, u128, bool, bool, bool, u128, u128, u128, vector<u128>, u128): u128
	76: Pop
	77: Ret
}

public index(Arg0: &Tick): I32 {
B0:
	0: MoveLoc[0](Arg0: &Tick)
	1: ImmBorrowField[8](Tick.index: I32)
	2: ReadRef
	3: Ret
}

public liquidity_gross(Arg0: &Tick): u128 {
B0:
	0: MoveLoc[0](Arg0: &Tick)
	1: ImmBorrowField[9](Tick.liquidity_gross: u128)
	2: ReadRef
	3: Ret
}

public liquidity_net(Arg0: &Tick): I128 {
B0:
	0: MoveLoc[0](Arg0: &Tick)
	1: ImmBorrowField[1](Tick.liquidity_net: I128)
	2: ReadRef
	3: Ret
}

public points_growth_outside(Arg0: &Tick): u128 {
B0:
	0: MoveLoc[0](Arg0: &Tick)
	1: ImmBorrowField[6](Tick.points_growth_outside: u128)
	2: ReadRef
	3: Ret
}

public rewards_growth_outside(Arg0: &Tick): &vector<u128> {
B0:
	0: MoveLoc[0](Arg0: &Tick)
	1: ImmBorrowField[5](Tick.rewards_growth_outside: vector<u128>)
	2: Ret
}

public magma_distribution_growth_outside(Arg0: &Tick): u128 {
B0:
	0: MoveLoc[0](Arg0: &Tick)
	1: ImmBorrowField[7](Tick.magma_distribution_growth_outside: u128)
	2: ReadRef
	3: Ret
}

public magma_distribution_staked_liquidity_net(Arg0: &Tick): I128 {
B0:
	0: MoveLoc[0](Arg0: &Tick)
	1: ImmBorrowField[2](Tick.magma_distribution_staked_liquidity_net: I128)
	2: ReadRef
	3: Ret
}

public sqrt_price(Arg0: &Tick): u128 {
B0:
	0: MoveLoc[0](Arg0: &Tick)
	1: ImmBorrowField[10](Tick.sqrt_price: u128)
	2: ReadRef
	3: Ret
}

tick_score(Arg0: I32): u64 {
L1:	loc0: bool
L2:	loc1: u32
B0:
	0: MoveLoc[0](Arg0: I32)
	1: Call tick_math::tick_bound(): u32
	2: Call i32::from(u32): I32
	3: Call i32::add(I32, I32): I32
	4: Call i32::as_u32(I32): u32
	5: StLoc[2](loc1: u32)
	6: CopyLoc[2](loc1: u32)
	7: LdU32(0)
	8: Ge
	9: BrFalse(17)
B1:
	10: CopyLoc[2](loc1: u32)
	11: Call tick_math::tick_bound(): u32
	12: LdU32(2)
	13: Mul
	14: Le
	15: StLoc[1](loc0: bool)
	16: Branch(19)
B2:
	17: LdFalse
	18: StLoc[1](loc0: bool)
B3:
	19: MoveLoc[1](loc0: bool)
	20: BrFalse(22)
B4:
	21: Branch(24)
B5:
	22: LdConst[2](u64: 2)
	23: Abort
B6:
	24: MoveLoc[2](loc1: u32)
	25: CastU64
	26: Ret
}

public tick_spacing(Arg0: &TickManager): u32 {
B0:
	0: MoveLoc[0](Arg0: &TickManager)
	1: ImmBorrowField[11](TickManager.tick_spacing: u32)
	2: ReadRef
	3: Ret
}

public(friend) try_borrow_tick(Arg0: &TickManager, Arg1: I32): Option<Tick> {
L2:	loc0: u64
B0:
	0: MoveLoc[1](Arg1: I32)
	1: Call tick_score(I32): u64
	2: StLoc[2](loc0: u64)
	3: CopyLoc[0](Arg0: &TickManager)
	4: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	5: CopyLoc[2](loc0: u64)
	6: Call skip_list::contains<Tick>(&SkipList<Tick>, u64): bool
	7: Not
	8: BrFalse(13)
B1:
	9: MoveLoc[0](Arg0: &TickManager)
	10: Pop
	11: Call option::none<Tick>(): Option<Tick>
	12: Ret
B2:
	13: MoveLoc[0](Arg0: &TickManager)
	14: ImmBorrowField[0](TickManager.ticks: SkipList<Tick>)
	15: MoveLoc[2](loc0: u64)
	16: Call skip_list::borrow<Tick>(&SkipList<Tick>, u64): &Tick
	17: ReadRef
	18: Call option::some<Tick>(Tick): Option<Tick>
	19: Ret
}

public(friend) update_magma_stake(Arg0: &mut TickManager, Arg1: I32, Arg2: I128, Arg3: bool) {
L4:	loc0: &mut Tick
B0:
	0: MoveLoc[0](Arg0: &mut TickManager)
	1: MutBorrowField[0](TickManager.ticks: SkipList<Tick>)
	2: MoveLoc[1](Arg1: I32)
	3: Call tick_score(I32): u64
	4: Call skip_list::borrow_mut<Tick>(&mut SkipList<Tick>, u64): &mut Tick
	5: StLoc[4](loc0: &mut Tick)
	6: MoveLoc[3](Arg3: bool)
	7: BrFalse(17)
B1:
	8: CopyLoc[4](loc0: &mut Tick)
	9: ImmBorrowField[2](Tick.magma_distribution_staked_liquidity_net: I128)
	10: ReadRef
	11: MoveLoc[2](Arg2: I128)
	12: Call i128::wrapping_sub(I128, I128): I128
	13: MoveLoc[4](loc0: &mut Tick)
	14: MutBorrowField[2](Tick.magma_distribution_staked_liquidity_net: I128)
	15: WriteRef
	16: Branch(25)
B2:
	17: CopyLoc[4](loc0: &mut Tick)
	18: ImmBorrowField[2](Tick.magma_distribution_staked_liquidity_net: I128)
	19: ReadRef
	20: MoveLoc[2](Arg2: I128)
	21: Call i128::wrapping_add(I128, I128): I128
	22: MoveLoc[4](loc0: &mut Tick)
	23: MutBorrowField[2](Tick.magma_distribution_staked_liquidity_net: I128)
	24: WriteRef
B3:
	25: Ret
}

update_by_liquidity(Arg0: &mut Tick, Arg1: I32, Arg2: u128, Arg3: bool, Arg4: bool, Arg5: bool, Arg6: u128, Arg7: u128, Arg8: u128, Arg9: vector<u128>, Arg10: u128): u128 {
L11:	loc0: u128
L12:	loc1: u128
L13:	loc2: u128
L14:	loc3: I128
L15:	loc4: bool
L16:	loc5: I128
L17:	loc6: bool
L18:	loc7: I128
L19:	loc8: bool
L20:	loc9: u128
L21:	loc10: u128
L22:	loc11: vector<u128>
L23:	loc12: u128
L24:	loc13: u128
L25:	loc14: u128
L26:	loc15: u128
L27:	loc16: vector<u128>
L28:	loc17: u128
L29:	loc18: u128
L30:	loc19: u128
L31:	loc20: I128
L32:	loc21: u128
L33:	loc22: bool
L34:	loc23: u128
L35:	loc24: vector<u128>
B0:
	0: CopyLoc[4](Arg4: bool)
	1: BrFalse(20)
B1:
	2: CopyLoc[0](Arg0: &mut Tick)
	3: ImmBorrowField[9](Tick.liquidity_gross: u128)
	4: ReadRef
	5: CopyLoc[2](Arg2: u128)
	6: Call math_u128::add_check(u128, u128): bool
	7: BrFalse(9)
B2:
	8: Branch(13)
B3:
	9: MoveLoc[0](Arg0: &mut Tick)
	10: Pop
	11: LdConst[0](u64: 0)
	12: Abort
B4:
	13: CopyLoc[0](Arg0: &mut Tick)
	14: ImmBorrowField[9](Tick.liquidity_gross: u128)
	15: ReadRef
	16: CopyLoc[2](Arg2: u128)
	17: Add
	18: StLoc[11](loc0: u128)
	19: Branch(37)
B5:
	20: CopyLoc[0](Arg0: &mut Tick)
	21: ImmBorrowField[9](Tick.liquidity_gross: u128)
	22: ReadRef
	23: CopyLoc[2](Arg2: u128)
	24: Ge
	25: BrFalse(27)
B6:
	26: Branch(31)
B7:
	27: MoveLoc[0](Arg0: &mut Tick)
	28: Pop
	29: LdConst[1](u64: 1)
	30: Abort
B8:
	31: CopyLoc[0](Arg0: &mut Tick)
	32: ImmBorrowField[9](Tick.liquidity_gross: u128)
	33: ReadRef
	34: CopyLoc[2](Arg2: u128)
	35: Sub
	36: StLoc[11](loc0: u128)
B9:
	37: MoveLoc[11](loc0: u128)
	38: StLoc[30](loc19: u128)
	39: CopyLoc[30](loc19: u128)
	40: LdU128(0)
	41: Eq
	42: BrFalse(47)
B10:
	43: MoveLoc[0](Arg0: &mut Tick)
	44: Pop
	45: LdU128(0)
	46: Ret
B11:
	47: MoveLoc[3](Arg3: bool)
	48: BrFalse(89)
B12:
	49: MoveLoc[1](Arg1: I32)
	50: CopyLoc[0](Arg0: &mut Tick)
	51: ImmBorrowField[8](Tick.index: I32)
	52: ReadRef
	53: Call i32::lt(I32, I32): bool
	54: BrFalse(68)
B13:
	55: LdU128(0)
	56: LdU128(0)
	57: ImmBorrowLoc[9](Arg9: vector<u128>)
	58: VecLen(20)
	59: Call default_rewards_growth_outside(u64): vector<u128>
	60: LdU128(0)
	61: LdU128(0)
	62: StLoc[24](loc13: u128)
	63: StLoc[23](loc12: u128)
	64: StLoc[22](loc11: vector<u128>)
	65: StLoc[21](loc10: u128)
	66: StLoc[20](loc9: u128)
	67: Branch(78)
B14:
	68: MoveLoc[6](Arg6: u128)
	69: MoveLoc[7](Arg7: u128)
	70: MoveLoc[9](Arg9: vector<u128>)
	71: MoveLoc[8](Arg8: u128)
	72: MoveLoc[10](Arg10: u128)
	73: StLoc[24](loc13: u128)
	74: StLoc[23](loc12: u128)
	75: StLoc[22](loc11: vector<u128>)
	76: StLoc[21](loc10: u128)
	77: StLoc[20](loc9: u128)
B15:
	78: MoveLoc[20](loc9: u128)
	79: MoveLoc[21](loc10: u128)
	80: MoveLoc[22](loc11: vector<u128>)
	81: MoveLoc[23](loc12: u128)
	82: MoveLoc[24](loc13: u128)
	83: StLoc[13](loc2: u128)
	84: StLoc[12](loc1: u128)
	85: StLoc[27](loc16: vector<u128>)
	86: StLoc[26](loc15: u128)
	87: StLoc[25](loc14: u128)
	88: Branch(109)
B16:
	89: CopyLoc[0](Arg0: &mut Tick)
	90: ImmBorrowField[3](Tick.fee_growth_outside_a: u128)
	91: ReadRef
	92: CopyLoc[0](Arg0: &mut Tick)
	93: ImmBorrowField[4](Tick.fee_growth_outside_b: u128)
	94: ReadRef
	95: CopyLoc[0](Arg0: &mut Tick)
	96: ImmBorrowField[5](Tick.rewards_growth_outside: vector<u128>)
	97: ReadRef
	98: CopyLoc[0](Arg0: &mut Tick)
	99: ImmBorrowField[6](Tick.points_growth_outside: u128)
	100: ReadRef
	101: CopyLoc[0](Arg0: &mut Tick)
	102: ImmBorrowField[7](Tick.magma_distribution_growth_outside: u128)
	103: ReadRef
	104: StLoc[13](loc2: u128)
	105: StLoc[12](loc1: u128)
	106: StLoc[27](loc16: vector<u128>)
	107: StLoc[26](loc15: u128)
	108: StLoc[25](loc14: u128)
B17:
	109: MoveLoc[25](loc14: u128)
	110: MoveLoc[26](loc15: u128)
	111: MoveLoc[27](loc16: vector<u128>)
	112: MoveLoc[12](loc1: u128)
	113: MoveLoc[13](loc2: u128)
	114: StLoc[32](loc21: u128)
	115: StLoc[34](loc23: u128)
	116: StLoc[35](loc24: vector<u128>)
	117: StLoc[29](loc18: u128)
	118: StLoc[28](loc17: u128)
	119: MoveLoc[4](Arg4: bool)
	120: BrFalse(145)
B18:
	121: MoveLoc[5](Arg5: bool)
	122: BrFalse(132)
B19:
	123: CopyLoc[0](Arg0: &mut Tick)
	124: ImmBorrowField[1](Tick.liquidity_net: I128)
	125: ReadRef
	126: MoveLoc[2](Arg2: u128)
	127: Call i128::from(u128): I128
	128: Call i128::overflowing_sub(I128, I128): I128 * bool
	129: StLoc[15](loc4: bool)
	130: StLoc[14](loc3: I128)
	131: Branch(140)
B20:
	132: CopyLoc[0](Arg0: &mut Tick)
	133: ImmBorrowField[1](Tick.liquidity_net: I128)
	134: ReadRef
	135: MoveLoc[2](Arg2: u128)
	136: Call i128::from(u128): I128
	137: Call i128::overflowing_add(I128, I128): I128 * bool
	138: StLoc[15](loc4: bool)
	139: StLoc[14](loc3: I128)
B21:
	140: MoveLoc[14](loc3: I128)
	141: MoveLoc[15](loc4: bool)
	142: StLoc[19](loc8: bool)
	143: StLoc[18](loc7: I128)
	144: Branch(168)
B22:
	145: MoveLoc[5](Arg5: bool)
	146: BrFalse(156)
B23:
	147: CopyLoc[0](Arg0: &mut Tick)
	148: ImmBorrowField[1](Tick.liquidity_net: I128)
	149: ReadRef
	150: MoveLoc[2](Arg2: u128)
	151: Call i128::from(u128): I128
	152: Call i128::overflowing_add(I128, I128): I128 * bool
	153: StLoc[17](loc6: bool)
	154: StLoc[16](loc5: I128)
	155: Branch(164)
B24:
	156: CopyLoc[0](Arg0: &mut Tick)
	157: ImmBorrowField[1](Tick.liquidity_net: I128)
	158: ReadRef
	159: MoveLoc[2](Arg2: u128)
	160: Call i128::from(u128): I128
	161: Call i128::overflowing_sub(I128, I128): I128 * bool
	162: StLoc[17](loc6: bool)
	163: StLoc[16](loc5: I128)
B25:
	164: MoveLoc[16](loc5: I128)
	165: MoveLoc[17](loc6: bool)
	166: StLoc[19](loc8: bool)
	167: StLoc[18](loc7: I128)
B26:
	168: MoveLoc[18](loc7: I128)
	169: MoveLoc[19](loc8: bool)
	170: StLoc[33](loc22: bool)
	171: StLoc[31](loc20: I128)
	172: MoveLoc[33](loc22: bool)
	173: BrFalse(178)
B27:
	174: MoveLoc[0](Arg0: &mut Tick)
	175: Pop
	176: LdConst[0](u64: 0)
	177: Abort
B28:
	178: CopyLoc[30](loc19: u128)
	179: CopyLoc[0](Arg0: &mut Tick)
	180: MutBorrowField[9](Tick.liquidity_gross: u128)
	181: WriteRef
	182: MoveLoc[31](loc20: I128)
	183: CopyLoc[0](Arg0: &mut Tick)
	184: MutBorrowField[1](Tick.liquidity_net: I128)
	185: WriteRef
	186: MoveLoc[28](loc17: u128)
	187: CopyLoc[0](Arg0: &mut Tick)
	188: MutBorrowField[3](Tick.fee_growth_outside_a: u128)
	189: WriteRef
	190: MoveLoc[29](loc18: u128)
	191: CopyLoc[0](Arg0: &mut Tick)
	192: MutBorrowField[4](Tick.fee_growth_outside_b: u128)
	193: WriteRef
	194: MoveLoc[35](loc24: vector<u128>)
	195: CopyLoc[0](Arg0: &mut Tick)
	196: MutBorrowField[5](Tick.rewards_growth_outside: vector<u128>)
	197: WriteRef
	198: MoveLoc[34](loc23: u128)
	199: CopyLoc[0](Arg0: &mut Tick)
	200: MutBorrowField[6](Tick.points_growth_outside: u128)
	201: WriteRef
	202: MoveLoc[32](loc21: u128)
	203: MoveLoc[0](Arg0: &mut Tick)
	204: MutBorrowField[7](Tick.magma_distribution_growth_outside: u128)
	205: WriteRef
	206: MoveLoc[30](loc19: u128)
	207: Ret
}

Constants [
	0 => u64: 0
	1 => u64: 1
	2 => u64: 2
	3 => u64: 3
]
}

