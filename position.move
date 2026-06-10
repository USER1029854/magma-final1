// Move bytecode v7
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.position {
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::full_math_u128;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i32;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::math_u128;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::math_u64;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick_math;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::utils;
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::linked_table;
use 0000000000000000000000000000000000000000000000000000000000000001::option;
use 0000000000000000000000000000000000000000000000000000000000000001::string;
use 0000000000000000000000000000000000000000000000000000000000000001::type_name;
use 0000000000000000000000000000000000000000000000000000000000000001::vector;
use 0000000000000000000000000000000000000000000000000000000000000002::display;
use 0000000000000000000000000000000000000000000000000000000000000002::event;
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::package;
use 0000000000000000000000000000000000000000000000000000000000000002::transfer;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct StakePositionEvent has copy, drop {
	position_id: ID,
	staked: bool
}

struct PositionManager has store {
	tick_spacing: u32,
	position_index: u64,
	positions: LinkedTable<ID, PositionInfo>
}

struct POSITION has drop {
	dummy_field: bool
}

struct Position has store, key {
	id: UID,
	pool: ID,
	index: u64,
	coin_type_a: TypeName,
	coin_type_b: TypeName,
	name: String,
	description: String,
	url: String,
	tick_lower_index: I32,
	tick_upper_index: I32,
	liquidity: u128
}

struct PositionInfo has copy, drop, store {
	position_id: ID,
	liquidity: u128,
	tick_lower_index: I32,
	tick_upper_index: I32,
	fee_growth_inside_a: u128,
	fee_growth_inside_b: u128,
	fee_owned_a: u64,
	fee_owned_b: u64,
	points_owned: u128,
	points_growth_inside: u128,
	rewards: vector<PositionReward>,
	magma_distribution_staked: bool,
	magma_distribution_growth_inside: u128,
	magma_distribution_owned: u64
}

struct PositionReward has copy, drop, store {
	growth_inside: u128,
	amount_owned: u64
}

public is_empty(Arg0: &PositionInfo): bool {
L1:	loc0: bool
L2:	loc1: bool
L3:	loc2: u64
L4:	loc3: bool
B0:
	0: LdTrue
	1: StLoc[4](loc3: bool)
	2: LdU64(0)
	3: StLoc[3](loc2: u64)
B1:
	4: CopyLoc[3](loc2: u64)
	5: CopyLoc[0](Arg0: &PositionInfo)
	6: ImmBorrowField[0](PositionInfo.rewards: vector<PositionReward>)
	7: VecLen(39)
	8: Lt
	9: BrFalse(29)
B2:
	10: Branch(11)
B3:
	11: CopyLoc[0](Arg0: &PositionInfo)
	12: ImmBorrowField[0](PositionInfo.rewards: vector<PositionReward>)
	13: CopyLoc[3](loc2: u64)
	14: VecImmBorrow(39)
	15: ImmBorrowField[1](PositionReward.amount_owned: u64)
	16: ReadRef
	17: LdU64(0)
	18: Eq
	19: StLoc[4](loc3: bool)
	20: CopyLoc[4](loc3: bool)
	21: Not
	22: BrFalse(24)
B4:
	23: Branch(29)
B5:
	24: MoveLoc[3](loc2: u64)
	25: LdU64(1)
	26: Add
	27: StLoc[3](loc2: u64)
	28: Branch(4)
B6:
	29: CopyLoc[0](Arg0: &PositionInfo)
	30: ImmBorrowField[2](PositionInfo.liquidity: u128)
	31: ReadRef
	32: LdU128(0)
	33: Eq
	34: BrFalse(53)
B7:
	35: CopyLoc[0](Arg0: &PositionInfo)
	36: ImmBorrowField[3](PositionInfo.fee_owned_a: u64)
	37: ReadRef
	38: LdU64(0)
	39: Eq
	40: BrFalse(48)
B8:
	41: MoveLoc[0](Arg0: &PositionInfo)
	42: ImmBorrowField[4](PositionInfo.fee_owned_b: u64)
	43: ReadRef
	44: LdU64(0)
	45: Eq
	46: StLoc[1](loc0: bool)
	47: Branch(57)
B9:
	48: MoveLoc[0](Arg0: &PositionInfo)
	49: Pop
	50: LdFalse
	51: StLoc[1](loc0: bool)
	52: Branch(57)
B10:
	53: MoveLoc[0](Arg0: &PositionInfo)
	54: Pop
	55: LdFalse
	56: StLoc[1](loc0: bool)
B11:
	57: MoveLoc[1](loc0: bool)
	58: BrFalse(62)
B12:
	59: MoveLoc[4](loc3: bool)
	60: StLoc[2](loc1: bool)
	61: Branch(64)
B13:
	62: LdFalse
	63: StLoc[2](loc1: bool)
B14:
	64: MoveLoc[2](loc1: bool)
	65: Ret
}

public(friend) new(Arg0: u32, Arg1: &mut TxContext): PositionManager {
B0:
	0: MoveLoc[0](Arg0: u32)
	1: LdU64(0)
	2: MoveLoc[1](Arg1: &mut TxContext)
	3: Call linked_table::new<ID, PositionInfo>(&mut TxContext): LinkedTable<ID, PositionInfo>
	4: Pack[1](PositionManager)
	5: Ret
}

borrow_mut_position_info(Arg0: &mut PositionManager, Arg1: ID): &mut PositionInfo {
L2:	loc0: &mut PositionInfo
B0:
	0: CopyLoc[0](Arg0: &mut PositionManager)
	1: ImmBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	2: CopyLoc[1](Arg1: ID)
	3: Call linked_table::contains<ID, PositionInfo>(&LinkedTable<ID, PositionInfo>, ID): bool
	4: BrFalse(6)
B1:
	5: Branch(10)
B2:
	6: MoveLoc[0](Arg0: &mut PositionManager)
	7: Pop
	8: LdConst[5](u64: 6)
	9: Abort
B3:
	10: MoveLoc[0](Arg0: &mut PositionManager)
	11: MutBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	12: CopyLoc[1](Arg1: ID)
	13: Call linked_table::borrow_mut<ID, PositionInfo>(&mut LinkedTable<ID, PositionInfo>, ID): &mut PositionInfo
	14: StLoc[2](loc0: &mut PositionInfo)
	15: CopyLoc[2](loc0: &mut PositionInfo)
	16: ImmBorrowField[6](PositionInfo.position_id: ID)
	17: ReadRef
	18: MoveLoc[1](Arg1: ID)
	19: Eq
	20: BrFalse(22)
B4:
	21: Branch(26)
B5:
	22: MoveLoc[2](loc0: &mut PositionInfo)
	23: Pop
	24: LdConst[5](u64: 6)
	25: Abort
B6:
	26: MoveLoc[2](loc0: &mut PositionInfo)
	27: Ret
}

public borrow_position_info(Arg0: &PositionManager, Arg1: ID): &PositionInfo {
L2:	loc0: &PositionInfo
B0:
	0: CopyLoc[0](Arg0: &PositionManager)
	1: ImmBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	2: CopyLoc[1](Arg1: ID)
	3: Call linked_table::contains<ID, PositionInfo>(&LinkedTable<ID, PositionInfo>, ID): bool
	4: BrFalse(6)
B1:
	5: Branch(10)
B2:
	6: MoveLoc[0](Arg0: &PositionManager)
	7: Pop
	8: LdConst[5](u64: 6)
	9: Abort
B3:
	10: MoveLoc[0](Arg0: &PositionManager)
	11: ImmBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	12: CopyLoc[1](Arg1: ID)
	13: Call linked_table::borrow<ID, PositionInfo>(&LinkedTable<ID, PositionInfo>, ID): &PositionInfo
	14: StLoc[2](loc0: &PositionInfo)
	15: CopyLoc[2](loc0: &PositionInfo)
	16: ImmBorrowField[6](PositionInfo.position_id: ID)
	17: ReadRef
	18: MoveLoc[1](Arg1: ID)
	19: Eq
	20: BrFalse(22)
B4:
	21: Branch(26)
B5:
	22: MoveLoc[2](loc0: &PositionInfo)
	23: Pop
	24: LdConst[5](u64: 6)
	25: Abort
B6:
	26: MoveLoc[2](loc0: &PositionInfo)
	27: Ret
}

public check_position_tick_range(Arg0: I32, Arg1: I32, Arg2: u32) {
L3:	loc0: bool
B0:
	0: CopyLoc[0](Arg0: I32)
	1: CopyLoc[1](Arg1: I32)
	2: Call i32::lt(I32, I32): bool
	3: BrFalse(36)
B1:
	4: CopyLoc[0](Arg0: I32)
	5: Call tick_math::min_tick(): I32
	6: Call i32::gte(I32, I32): bool
	7: BrFalse(33)
B2:
	8: CopyLoc[1](Arg1: I32)
	9: Call tick_math::max_tick(): I32
	10: Call i32::lte(I32, I32): bool
	11: BrFalse(30)
B3:
	12: MoveLoc[0](Arg0: I32)
	13: CopyLoc[2](Arg2: u32)
	14: Call i32::from(u32): I32
	15: Call i32::mod(I32, I32): I32
	16: Call i32::zero(): I32
	17: Eq
	18: BrFalse(27)
B4:
	19: MoveLoc[1](Arg1: I32)
	20: MoveLoc[2](Arg2: u32)
	21: Call i32::from(u32): I32
	22: Call i32::mod(I32, I32): I32
	23: Call i32::zero(): I32
	24: Eq
	25: StLoc[3](loc0: bool)
	26: Branch(38)
B5:
	27: LdFalse
	28: StLoc[3](loc0: bool)
	29: Branch(38)
B6:
	30: LdFalse
	31: StLoc[3](loc0: bool)
	32: Branch(38)
B7:
	33: LdFalse
	34: StLoc[3](loc0: bool)
	35: Branch(38)
B8:
	36: LdFalse
	37: StLoc[3](loc0: bool)
B9:
	38: MoveLoc[3](loc0: bool)
	39: BrFalse(41)
B10:
	40: Branch(43)
B11:
	41: LdConst[4](u64: 5)
	42: Abort
B12:
	43: Ret
}

public(friend) close_position(Arg0: &mut PositionManager, Arg1: Position) {
L2:	loc0: ID
B0:
	0: ImmBorrowLoc[1](Arg1: Position)
	1: Call object::id<Position>(&Position): ID
	2: StLoc[2](loc0: ID)
	3: CopyLoc[0](Arg0: &mut PositionManager)
	4: CopyLoc[2](loc0: ID)
	5: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	6: FreezeRef
	7: Call is_empty(&PositionInfo): bool
	8: Not
	9: BrFalse(14)
B1:
	10: MoveLoc[0](Arg0: &mut PositionManager)
	11: Pop
	12: LdConst[6](u64: 7)
	13: Abort
B2:
	14: MoveLoc[0](Arg0: &mut PositionManager)
	15: MutBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	16: MoveLoc[2](loc0: ID)
	17: Call linked_table::remove<ID, PositionInfo>(&mut LinkedTable<ID, PositionInfo>, ID): PositionInfo
	18: Pop
	19: MoveLoc[1](Arg1: Position)
	20: Call destroy(Position)
	21: Ret
}

public(friend) decrease_liquidity(Arg0: &mut PositionManager, Arg1: &mut Position, Arg2: u128, Arg3: u128, Arg4: u128, Arg5: u128, Arg6: vector<u128>, Arg7: u128): u128 {
L8:	loc0: &mut PositionInfo
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: CopyLoc[1](Arg1: &mut Position)
	2: FreezeRef
	3: Call object::id<Position>(&Position): ID
	4: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	5: StLoc[8](loc0: &mut PositionInfo)
	6: CopyLoc[2](Arg2: u128)
	7: LdU128(0)
	8: Eq
	9: BrFalse(16)
B1:
	10: MoveLoc[1](Arg1: &mut Position)
	11: Pop
	12: MoveLoc[8](loc0: &mut PositionInfo)
	13: ImmBorrowField[2](PositionInfo.liquidity: u128)
	14: ReadRef
	15: Ret
B2:
	16: CopyLoc[8](loc0: &mut PositionInfo)
	17: MoveLoc[3](Arg3: u128)
	18: MoveLoc[4](Arg4: u128)
	19: Call update_fee_internal(&mut PositionInfo, u128, u128)
	20: CopyLoc[8](loc0: &mut PositionInfo)
	21: MoveLoc[5](Arg5: u128)
	22: Call update_points_internal(&mut PositionInfo, u128)
	23: CopyLoc[8](loc0: &mut PositionInfo)
	24: MoveLoc[6](Arg6: vector<u128>)
	25: Call update_rewards_internal(&mut PositionInfo, vector<u128>)
	26: CopyLoc[8](loc0: &mut PositionInfo)
	27: MoveLoc[7](Arg7: u128)
	28: Call update_magma_distribution_internal(&mut PositionInfo, u128)
	29: CopyLoc[8](loc0: &mut PositionInfo)
	30: ImmBorrowField[2](PositionInfo.liquidity: u128)
	31: ReadRef
	32: CopyLoc[2](Arg2: u128)
	33: Ge
	34: BrFalse(36)
B3:
	35: Branch(42)
B4:
	36: MoveLoc[8](loc0: &mut PositionInfo)
	37: Pop
	38: MoveLoc[1](Arg1: &mut Position)
	39: Pop
	40: LdConst[8](u64: 9)
	41: Abort
B5:
	42: CopyLoc[8](loc0: &mut PositionInfo)
	43: ImmBorrowField[2](PositionInfo.liquidity: u128)
	44: ReadRef
	45: MoveLoc[2](Arg2: u128)
	46: Sub
	47: CopyLoc[8](loc0: &mut PositionInfo)
	48: MutBorrowField[2](PositionInfo.liquidity: u128)
	49: WriteRef
	50: CopyLoc[8](loc0: &mut PositionInfo)
	51: ImmBorrowField[2](PositionInfo.liquidity: u128)
	52: ReadRef
	53: MoveLoc[1](Arg1: &mut Position)
	54: MutBorrowField[7](Position.liquidity: u128)
	55: WriteRef
	56: MoveLoc[8](loc0: &mut PositionInfo)
	57: ImmBorrowField[2](PositionInfo.liquidity: u128)
	58: ReadRef
	59: Ret
}

public description(Arg0: &Position): String {
B0:
	0: MoveLoc[0](Arg0: &Position)
	1: ImmBorrowField[8](Position.description: String)
	2: ReadRef
	3: Ret
}

destroy(Arg0: Position) {
B0:
	0: MoveLoc[0](Arg0: Position)
	1: Unpack[3](Position)
	2: Pop
	3: Pop
	4: Pop
	5: Pop
	6: Pop
	7: Pop
	8: Pop
	9: Pop
	10: Pop
	11: Pop
	12: Call object::delete(UID)
	13: Ret
}

public fetch_positions(Arg0: &PositionManager, Arg1: vector<ID>, Arg2: u64): vector<PositionInfo> {
L3:	loc0: Option<ID>
L4:	loc1: u64
L5:	loc2: Option<ID>
L6:	loc3: &Node<ID, PositionInfo>
L7:	loc4: vector<PositionInfo>
B0:
	0: VecPack(53, 0)
	1: StLoc[7](loc4: vector<PositionInfo>)
	2: ImmBorrowLoc[1](Arg1: vector<ID>)
	3: Call vector::is_empty<ID>(&vector<ID>): bool
	4: BrFalse(10)
B1:
	5: CopyLoc[0](Arg0: &PositionManager)
	6: ImmBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	7: Call linked_table::head<ID, PositionInfo>(&LinkedTable<ID, PositionInfo>): Option<ID>
	8: StLoc[3](loc0: Option<ID>)
	9: Branch(16)
B2:
	10: ImmBorrowLoc[1](Arg1: vector<ID>)
	11: LdU64(0)
	12: VecImmBorrow(20)
	13: ReadRef
	14: Call option::some<ID>(ID): Option<ID>
	15: StLoc[3](loc0: Option<ID>)
B3:
	16: MoveLoc[3](loc0: Option<ID>)
	17: StLoc[5](loc2: Option<ID>)
	18: LdU64(0)
	19: StLoc[4](loc1: u64)
B4:
	20: ImmBorrowLoc[5](loc2: Option<ID>)
	21: Call option::is_some<ID>(&Option<ID>): bool
	22: BrFalse(49)
B5:
	23: Branch(24)
B6:
	24: CopyLoc[0](Arg0: &PositionManager)
	25: ImmBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	26: ImmBorrowLoc[5](loc2: Option<ID>)
	27: Call option::borrow<ID>(&Option<ID>): &ID
	28: ReadRef
	29: Call linked_table::borrow_node<ID, PositionInfo>(&LinkedTable<ID, PositionInfo>, ID): &Node<ID, PositionInfo>
	30: StLoc[6](loc3: &Node<ID, PositionInfo>)
	31: CopyLoc[6](loc3: &Node<ID, PositionInfo>)
	32: Call linked_table::next<ID, PositionInfo>(&Node<ID, PositionInfo>): Option<ID>
	33: StLoc[5](loc2: Option<ID>)
	34: MutBorrowLoc[7](loc4: vector<PositionInfo>)
	35: MoveLoc[6](loc3: &Node<ID, PositionInfo>)
	36: Call linked_table::borrow_value<ID, PositionInfo>(&Node<ID, PositionInfo>): &PositionInfo
	37: ReadRef
	38: VecPushBack(53)
	39: MoveLoc[4](loc1: u64)
	40: LdU64(1)
	41: Add
	42: StLoc[4](loc1: u64)
	43: CopyLoc[4](loc1: u64)
	44: CopyLoc[2](Arg2: u64)
	45: Eq
	46: BrFalse(20)
B7:
	47: MoveLoc[0](Arg0: &PositionManager)
	48: Pop
B8:
	49: MoveLoc[7](loc4: vector<PositionInfo>)
	50: Ret
}

public(friend) increase_liquidity(Arg0: &mut PositionManager, Arg1: &mut Position, Arg2: u128, Arg3: u128, Arg4: u128, Arg5: u128, Arg6: vector<u128>, Arg7: u128): u128 {
L8:	loc0: &mut PositionInfo
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: CopyLoc[1](Arg1: &mut Position)
	2: FreezeRef
	3: Call object::id<Position>(&Position): ID
	4: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	5: StLoc[8](loc0: &mut PositionInfo)
	6: CopyLoc[8](loc0: &mut PositionInfo)
	7: MoveLoc[3](Arg3: u128)
	8: MoveLoc[4](Arg4: u128)
	9: Call update_fee_internal(&mut PositionInfo, u128, u128)
	10: CopyLoc[8](loc0: &mut PositionInfo)
	11: MoveLoc[5](Arg5: u128)
	12: Call update_points_internal(&mut PositionInfo, u128)
	13: CopyLoc[8](loc0: &mut PositionInfo)
	14: MoveLoc[6](Arg6: vector<u128>)
	15: Call update_rewards_internal(&mut PositionInfo, vector<u128>)
	16: CopyLoc[8](loc0: &mut PositionInfo)
	17: MoveLoc[7](Arg7: u128)
	18: Call update_magma_distribution_internal(&mut PositionInfo, u128)
	19: CopyLoc[8](loc0: &mut PositionInfo)
	20: ImmBorrowField[2](PositionInfo.liquidity: u128)
	21: ReadRef
	22: CopyLoc[2](Arg2: u128)
	23: Call math_u128::add_check(u128, u128): bool
	24: BrFalse(26)
B1:
	25: Branch(32)
B2:
	26: MoveLoc[8](loc0: &mut PositionInfo)
	27: Pop
	28: MoveLoc[1](Arg1: &mut Position)
	29: Pop
	30: LdConst[7](u64: 8)
	31: Abort
B3:
	32: CopyLoc[8](loc0: &mut PositionInfo)
	33: ImmBorrowField[2](PositionInfo.liquidity: u128)
	34: ReadRef
	35: MoveLoc[2](Arg2: u128)
	36: Add
	37: CopyLoc[8](loc0: &mut PositionInfo)
	38: MutBorrowField[2](PositionInfo.liquidity: u128)
	39: WriteRef
	40: CopyLoc[8](loc0: &mut PositionInfo)
	41: ImmBorrowField[2](PositionInfo.liquidity: u128)
	42: ReadRef
	43: MoveLoc[1](Arg1: &mut Position)
	44: MutBorrowField[7](Position.liquidity: u128)
	45: WriteRef
	46: MoveLoc[8](loc0: &mut PositionInfo)
	47: ImmBorrowField[2](PositionInfo.liquidity: u128)
	48: ReadRef
	49: Ret
}

public index(Arg0: &Position): u64 {
B0:
	0: MoveLoc[0](Arg0: &Position)
	1: ImmBorrowField[9](Position.index: u64)
	2: ReadRef
	3: Ret
}

public info_fee_growth_inside(Arg0: &PositionInfo): u128 * u128 {
B0:
	0: CopyLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[10](PositionInfo.fee_growth_inside_a: u128)
	2: ReadRef
	3: MoveLoc[0](Arg0: &PositionInfo)
	4: ImmBorrowField[11](PositionInfo.fee_growth_inside_b: u128)
	5: ReadRef
	6: Ret
}

public info_fee_owned(Arg0: &PositionInfo): u64 * u64 {
B0:
	0: CopyLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[3](PositionInfo.fee_owned_a: u64)
	2: ReadRef
	3: MoveLoc[0](Arg0: &PositionInfo)
	4: ImmBorrowField[4](PositionInfo.fee_owned_b: u64)
	5: ReadRef
	6: Ret
}

public info_liquidity(Arg0: &PositionInfo): u128 {
B0:
	0: MoveLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[2](PositionInfo.liquidity: u128)
	2: ReadRef
	3: Ret
}

public info_points_growth_inside(Arg0: &PositionInfo): u128 {
B0:
	0: MoveLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[12](PositionInfo.points_growth_inside: u128)
	2: ReadRef
	3: Ret
}

public info_points_owned(Arg0: &PositionInfo): u128 {
B0:
	0: MoveLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[13](PositionInfo.points_owned: u128)
	2: ReadRef
	3: Ret
}

public info_position_id(Arg0: &PositionInfo): ID {
B0:
	0: MoveLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[6](PositionInfo.position_id: ID)
	2: ReadRef
	3: Ret
}

public info_rewards(Arg0: &PositionInfo): &vector<PositionReward> {
B0:
	0: MoveLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[0](PositionInfo.rewards: vector<PositionReward>)
	2: Ret
}

public info_tick_range(Arg0: &PositionInfo): I32 * I32 {
B0:
	0: CopyLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[14](PositionInfo.tick_lower_index: I32)
	2: ReadRef
	3: MoveLoc[0](Arg0: &PositionInfo)
	4: ImmBorrowField[15](PositionInfo.tick_upper_index: I32)
	5: ReadRef
	6: Ret
}

public info_magma_distribution_owned(Arg0: &PositionInfo): u64 {
B0:
	0: MoveLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[16](PositionInfo.magma_distribution_owned: u64)
	2: ReadRef
	3: Ret
}

init(Arg0: POSITION, Arg1: &mut TxContext) {
L2:	loc0: Display<Position>
L3:	loc1: vector<String>
L4:	loc2: Publisher
L5:	loc3: vector<String>
B0:
	0: VecPack(13, 0)
	1: StLoc[3](loc1: vector<String>)
	2: MutBorrowLoc[3](loc1: vector<String>)
	3: LdConst[11](vector<u8>: "nam..)
	4: Call string::utf8(vector<u8>): String
	5: VecPushBack(13)
	6: MutBorrowLoc[3](loc1: vector<String>)
	7: LdConst[12](vector<u8>: "coi..)
	8: Call string::utf8(vector<u8>): String
	9: VecPushBack(13)
	10: MutBorrowLoc[3](loc1: vector<String>)
	11: LdConst[13](vector<u8>: "coi..)
	12: Call string::utf8(vector<u8>): String
	13: VecPushBack(13)
	14: MutBorrowLoc[3](loc1: vector<String>)
	15: LdConst[14](vector<u8>: "lin..)
	16: Call string::utf8(vector<u8>): String
	17: VecPushBack(13)
	18: MutBorrowLoc[3](loc1: vector<String>)
	19: LdConst[15](vector<u8>: "ima..)
	20: Call string::utf8(vector<u8>): String
	21: VecPushBack(13)
	22: MutBorrowLoc[3](loc1: vector<String>)
	23: LdConst[16](vector<u8>: "des..)
	24: Call string::utf8(vector<u8>): String
	25: VecPushBack(13)
	26: MutBorrowLoc[3](loc1: vector<String>)
	27: LdConst[17](vector<u8>: "web..)
	28: Call string::utf8(vector<u8>): String
	29: VecPushBack(13)
	30: MutBorrowLoc[3](loc1: vector<String>)
	31: LdConst[18](vector<u8>: "cre..)
	32: Call string::utf8(vector<u8>): String
	33: VecPushBack(13)
	34: VecPack(13, 0)
	35: StLoc[5](loc3: vector<String>)
	36: MutBorrowLoc[5](loc3: vector<String>)
	37: LdConst[19](vector<u8>: "{na..)
	38: Call string::utf8(vector<u8>): String
	39: VecPushBack(13)
	40: MutBorrowLoc[5](loc3: vector<String>)
	41: LdConst[20](vector<u8>: "{co..)
	42: Call string::utf8(vector<u8>): String
	43: VecPushBack(13)
	44: MutBorrowLoc[5](loc3: vector<String>)
	45: LdConst[21](vector<u8>: "{co..)
	46: Call string::utf8(vector<u8>): String
	47: VecPushBack(13)
	48: MutBorrowLoc[5](loc3: vector<String>)
	49: LdConst[22](vector<u8>: "htt..)
	50: Call string::utf8(vector<u8>): String
	51: VecPushBack(13)
	52: MutBorrowLoc[5](loc3: vector<String>)
	53: LdConst[23](vector<u8>: "{ur..)
	54: Call string::utf8(vector<u8>): String
	55: VecPushBack(13)
	56: MutBorrowLoc[5](loc3: vector<String>)
	57: LdConst[24](vector<u8>: "{de..)
	58: Call string::utf8(vector<u8>): String
	59: VecPushBack(13)
	60: MutBorrowLoc[5](loc3: vector<String>)
	61: LdConst[25](vector<u8>: "htt..)
	62: Call string::utf8(vector<u8>): String
	63: VecPushBack(13)
	64: MutBorrowLoc[5](loc3: vector<String>)
	65: LdConst[26](vector<u8>: "MAG..)
	66: Call string::utf8(vector<u8>): String
	67: VecPushBack(13)
	68: MoveLoc[0](Arg0: POSITION)
	69: CopyLoc[1](Arg1: &mut TxContext)
	70: Call package::claim<POSITION>(POSITION, &mut TxContext): Publisher
	71: StLoc[4](loc2: Publisher)
	72: ImmBorrowLoc[4](loc2: Publisher)
	73: MoveLoc[3](loc1: vector<String>)
	74: MoveLoc[5](loc3: vector<String>)
	75: CopyLoc[1](Arg1: &mut TxContext)
	76: Call display::new_with_fields<Position>(&Publisher, vector<String>, vector<String>, &mut TxContext): Display<Position>
	77: StLoc[2](loc0: Display<Position>)
	78: MutBorrowLoc[2](loc0: Display<Position>)
	79: Call display::update_version<Position>(&mut Display<Position>)
	80: MoveLoc[2](loc0: Display<Position>)
	81: CopyLoc[1](Arg1: &mut TxContext)
	82: FreezeRef
	83: Call tx_context::sender(&TxContext): address
	84: Call transfer::public_transfer<Display<Position>>(Display<Position>, address)
	85: MoveLoc[4](loc2: Publisher)
	86: MoveLoc[1](Arg1: &mut TxContext)
	87: FreezeRef
	88: Call tx_context::sender(&TxContext): address
	89: Call transfer::public_transfer<Publisher>(Publisher, address)
	90: Ret
}

public inited_rewards_count(Arg0: &PositionManager, Arg1: ID): u64 {
B0:
	0: MoveLoc[0](Arg0: &PositionManager)
	1: ImmBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	2: MoveLoc[1](Arg1: ID)
	3: Call linked_table::borrow<ID, PositionInfo>(&LinkedTable<ID, PositionInfo>, ID): &PositionInfo
	4: ImmBorrowField[0](PositionInfo.rewards: vector<PositionReward>)
	5: VecLen(39)
	6: Ret
}

public is_position_exist(Arg0: &PositionManager, Arg1: ID): bool {
B0:
	0: MoveLoc[0](Arg0: &PositionManager)
	1: ImmBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	2: MoveLoc[1](Arg1: ID)
	3: Call linked_table::contains<ID, PositionInfo>(&LinkedTable<ID, PositionInfo>, ID): bool
	4: Ret
}

public liquidity(Arg0: &Position): u128 {
B0:
	0: MoveLoc[0](Arg0: &Position)
	1: ImmBorrowField[7](Position.liquidity: u128)
	2: ReadRef
	3: Ret
}

public name(Arg0: &Position): String {
B0:
	0: MoveLoc[0](Arg0: &Position)
	1: ImmBorrowField[17](Position.name: String)
	2: ReadRef
	3: Ret
}

new_position_name(Arg0: u64, Arg1: u64): String {
L2:	loc0: String
B0:
	0: LdConst[27](vector<u8>: "Mag..)
	1: Call string::utf8(vector<u8>): String
	2: StLoc[2](loc0: String)
	3: MutBorrowLoc[2](loc0: String)
	4: MoveLoc[0](Arg0: u64)
	5: Call utils::str(u64): String
	6: Call string::append(&mut String, String)
	7: MutBorrowLoc[2](loc0: String)
	8: LdConst[28](vector<u8>: "-" ..)
	9: Call string::append_utf8(&mut String, vector<u8>)
	10: MutBorrowLoc[2](loc0: String)
	11: MoveLoc[1](Arg1: u64)
	12: Call utils::str(u64): String
	13: Call string::append(&mut String, String)
	14: MoveLoc[2](loc0: String)
	15: Ret
}

public(friend) open_position<Ty0, Ty1>(Arg0: &mut PositionManager, Arg1: ID, Arg2: u64, Arg3: String, Arg4: I32, Arg5: I32, Arg6: &mut TxContext): Position {
L7:	loc0: ID
L8:	loc1: vector<PositionReward>
L9:	loc2: I32
L10:	loc3: I32
L11:	loc4: Position
L12:	loc5: ID
L13:	loc6: u64
L14:	loc7: PositionInfo
B0:
	0: CopyLoc[4](Arg4: I32)
	1: CopyLoc[5](Arg5: I32)
	2: CopyLoc[0](Arg0: &mut PositionManager)
	3: ImmBorrowField[18](PositionManager.tick_spacing: u32)
	4: ReadRef
	5: Call check_position_tick_range(I32, I32, u32)
	6: CopyLoc[0](Arg0: &mut PositionManager)
	7: ImmBorrowField[19](PositionManager.position_index: u64)
	8: ReadRef
	9: LdU64(1)
	10: Add
	11: StLoc[13](loc6: u64)
	12: MoveLoc[6](Arg6: &mut TxContext)
	13: Call object::new(&mut TxContext): UID
	14: MoveLoc[1](Arg1: ID)
	15: CopyLoc[13](loc6: u64)
	16: Call type_name::get<Ty0>(): TypeName
	17: Call type_name::get<Ty1>(): TypeName
	18: MoveLoc[2](Arg2: u64)
	19: CopyLoc[13](loc6: u64)
	20: Call new_position_name(u64, u64): String
	21: LdConst[29](vector<u8>: "Mag..)
	22: Call string::utf8(vector<u8>): String
	23: MoveLoc[3](Arg3: String)
	24: CopyLoc[4](Arg4: I32)
	25: CopyLoc[5](Arg5: I32)
	26: LdU128(0)
	27: Pack[3](Position)
	28: StLoc[11](loc4: Position)
	29: ImmBorrowLoc[11](loc4: Position)
	30: Call object::id<Position>(&Position): ID
	31: StLoc[12](loc5: ID)
	32: CopyLoc[12](loc5: ID)
	33: StLoc[7](loc0: ID)
	34: MoveLoc[4](Arg4: I32)
	35: StLoc[9](loc2: I32)
	36: MoveLoc[5](Arg5: I32)
	37: StLoc[10](loc3: I32)
	38: VecPack(39, 0)
	39: StLoc[8](loc1: vector<PositionReward>)
	40: MoveLoc[7](loc0: ID)
	41: LdU128(0)
	42: MoveLoc[9](loc2: I32)
	43: MoveLoc[10](loc3: I32)
	44: LdU128(0)
	45: LdU128(0)
	46: LdU64(0)
	47: LdU64(0)
	48: LdU128(0)
	49: LdU128(0)
	50: MoveLoc[8](loc1: vector<PositionReward>)
	51: LdFalse
	52: LdU128(0)
	53: LdU64(0)
	54: Pack[4](PositionInfo)
	55: StLoc[14](loc7: PositionInfo)
	56: CopyLoc[0](Arg0: &mut PositionManager)
	57: MutBorrowField[5](PositionManager.positions: LinkedTable<ID, PositionInfo>)
	58: MoveLoc[12](loc5: ID)
	59: MoveLoc[14](loc7: PositionInfo)
	60: Call linked_table::push_back<ID, PositionInfo>(&mut LinkedTable<ID, PositionInfo>, ID, PositionInfo)
	61: MoveLoc[13](loc6: u64)
	62: MoveLoc[0](Arg0: &mut PositionManager)
	63: MutBorrowField[19](PositionManager.position_index: u64)
	64: WriteRef
	65: MoveLoc[11](loc4: Position)
	66: Ret
}

public pool_id(Arg0: &Position): ID {
B0:
	0: MoveLoc[0](Arg0: &Position)
	1: ImmBorrowField[20](Position.pool: ID)
	2: ReadRef
	3: Ret
}

public set_description(Arg0: &mut Position, Arg1: String) {
B0:
	0: MoveLoc[1](Arg1: String)
	1: MoveLoc[0](Arg0: &mut Position)
	2: MutBorrowField[8](Position.description: String)
	3: WriteRef
	4: Ret
}

public(friend) mark_position_staked(Arg0: &mut PositionManager, Arg1: ID, Arg2: bool) {
L3:	loc0: &mut PositionInfo
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	3: StLoc[3](loc0: &mut PositionInfo)
	4: CopyLoc[3](loc0: &mut PositionInfo)
	5: ImmBorrowField[21](PositionInfo.magma_distribution_staked: bool)
	6: ReadRef
	7: CopyLoc[2](Arg2: bool)
	8: Neq
	9: BrFalse(11)
B1:
	10: Branch(15)
B2:
	11: MoveLoc[3](loc0: &mut PositionInfo)
	12: Pop
	13: LdConst[10](u64: 11)
	14: Abort
B3:
	15: CopyLoc[2](Arg2: bool)
	16: CopyLoc[3](loc0: &mut PositionInfo)
	17: MutBorrowField[21](PositionInfo.magma_distribution_staked: bool)
	18: WriteRef
	19: MoveLoc[3](loc0: &mut PositionInfo)
	20: ImmBorrowField[6](PositionInfo.position_id: ID)
	21: ReadRef
	22: MoveLoc[2](Arg2: bool)
	23: Pack[0](StakePositionEvent)
	24: Call event::emit<StakePositionEvent>(StakePositionEvent)
	25: Ret
}

public(friend) reset_fee(Arg0: &mut PositionManager, Arg1: ID): u64 * u64 {
L2:	loc0: u64
L3:	loc1: u64
L4:	loc2: &mut PositionInfo
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	3: StLoc[4](loc2: &mut PositionInfo)
	4: CopyLoc[4](loc2: &mut PositionInfo)
	5: ImmBorrowField[3](PositionInfo.fee_owned_a: u64)
	6: ReadRef
	7: StLoc[2](loc0: u64)
	8: CopyLoc[4](loc2: &mut PositionInfo)
	9: ImmBorrowField[4](PositionInfo.fee_owned_b: u64)
	10: ReadRef
	11: StLoc[3](loc1: u64)
	12: LdU64(0)
	13: CopyLoc[4](loc2: &mut PositionInfo)
	14: MutBorrowField[3](PositionInfo.fee_owned_a: u64)
	15: WriteRef
	16: LdU64(0)
	17: MoveLoc[4](loc2: &mut PositionInfo)
	18: MutBorrowField[4](PositionInfo.fee_owned_b: u64)
	19: WriteRef
	20: MoveLoc[2](loc0: u64)
	21: MoveLoc[3](loc1: u64)
	22: Ret
}

public(friend) reset_rewarder(Arg0: &mut PositionManager, Arg1: ID, Arg2: u64): u64 {
L3:	loc0: u64
L4:	loc1: &mut PositionReward
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	3: MutBorrowField[0](PositionInfo.rewards: vector<PositionReward>)
	4: MoveLoc[2](Arg2: u64)
	5: VecMutBorrow(39)
	6: StLoc[4](loc1: &mut PositionReward)
	7: CopyLoc[4](loc1: &mut PositionReward)
	8: ImmBorrowField[1](PositionReward.amount_owned: u64)
	9: ReadRef
	10: StLoc[3](loc0: u64)
	11: LdU64(0)
	12: MoveLoc[4](loc1: &mut PositionReward)
	13: MutBorrowField[1](PositionReward.amount_owned: u64)
	14: WriteRef
	15: MoveLoc[3](loc0: u64)
	16: Ret
}

public reward_amount_owned(Arg0: &PositionReward): u64 {
B0:
	0: MoveLoc[0](Arg0: &PositionReward)
	1: ImmBorrowField[1](PositionReward.amount_owned: u64)
	2: ReadRef
	3: Ret
}

public reward_growth_inside(Arg0: &PositionReward): u128 {
B0:
	0: MoveLoc[0](Arg0: &PositionReward)
	1: ImmBorrowField[22](PositionReward.growth_inside: u128)
	2: ReadRef
	3: Ret
}

public(friend) rewards_amount_owned(Arg0: &PositionManager, Arg1: ID): vector<u64> {
L2:	loc0: u64
L3:	loc1: vector<u64>
L4:	loc2: &vector<PositionReward>
B0:
	0: MoveLoc[0](Arg0: &PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_position_info(&PositionManager, ID): &PositionInfo
	3: Call info_rewards(&PositionInfo): &vector<PositionReward>
	4: StLoc[4](loc2: &vector<PositionReward>)
	5: LdU64(0)
	6: StLoc[2](loc0: u64)
	7: VecPack(17, 0)
	8: StLoc[3](loc1: vector<u64>)
B1:
	9: CopyLoc[2](loc0: u64)
	10: CopyLoc[4](loc2: &vector<PositionReward>)
	11: VecLen(39)
	12: Lt
	13: BrFalse(26)
B2:
	14: Branch(15)
B3:
	15: MutBorrowLoc[3](loc1: vector<u64>)
	16: CopyLoc[4](loc2: &vector<PositionReward>)
	17: CopyLoc[2](loc0: u64)
	18: VecImmBorrow(39)
	19: Call reward_amount_owned(&PositionReward): u64
	20: VecPushBack(17)
	21: MoveLoc[2](loc0: u64)
	22: LdU64(1)
	23: Add
	24: StLoc[2](loc0: u64)
	25: Branch(9)
B4:
	26: MoveLoc[4](loc2: &vector<PositionReward>)
	27: Pop
	28: MoveLoc[3](loc1: vector<u64>)
	29: Ret
}

public set_display(Arg0: &GlobalConfig, Arg1: &Publisher, Arg2: String, Arg3: String, Arg4: String, Arg5: String, Arg6: &mut TxContext) {
L7:	loc0: Display<Position>
L8:	loc1: vector<String>
L9:	loc2: vector<String>
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: VecPack(13, 0)
	3: StLoc[8](loc1: vector<String>)
	4: MutBorrowLoc[8](loc1: vector<String>)
	5: LdConst[11](vector<u8>: "nam..)
	6: Call string::utf8(vector<u8>): String
	7: VecPushBack(13)
	8: MutBorrowLoc[8](loc1: vector<String>)
	9: LdConst[12](vector<u8>: "coi..)
	10: Call string::utf8(vector<u8>): String
	11: VecPushBack(13)
	12: MutBorrowLoc[8](loc1: vector<String>)
	13: LdConst[13](vector<u8>: "coi..)
	14: Call string::utf8(vector<u8>): String
	15: VecPushBack(13)
	16: MutBorrowLoc[8](loc1: vector<String>)
	17: LdConst[14](vector<u8>: "lin..)
	18: Call string::utf8(vector<u8>): String
	19: VecPushBack(13)
	20: MutBorrowLoc[8](loc1: vector<String>)
	21: LdConst[15](vector<u8>: "ima..)
	22: Call string::utf8(vector<u8>): String
	23: VecPushBack(13)
	24: MutBorrowLoc[8](loc1: vector<String>)
	25: LdConst[16](vector<u8>: "des..)
	26: Call string::utf8(vector<u8>): String
	27: VecPushBack(13)
	28: MutBorrowLoc[8](loc1: vector<String>)
	29: LdConst[30](vector<u8>: "pro..)
	30: Call string::utf8(vector<u8>): String
	31: VecPushBack(13)
	32: MutBorrowLoc[8](loc1: vector<String>)
	33: LdConst[18](vector<u8>: "cre..)
	34: Call string::utf8(vector<u8>): String
	35: VecPushBack(13)
	36: VecPack(13, 0)
	37: StLoc[9](loc2: vector<String>)
	38: MutBorrowLoc[9](loc2: vector<String>)
	39: LdConst[19](vector<u8>: "{na..)
	40: Call string::utf8(vector<u8>): String
	41: VecPushBack(13)
	42: MutBorrowLoc[9](loc2: vector<String>)
	43: LdConst[20](vector<u8>: "{co..)
	44: Call string::utf8(vector<u8>): String
	45: VecPushBack(13)
	46: MutBorrowLoc[9](loc2: vector<String>)
	47: LdConst[21](vector<u8>: "{co..)
	48: Call string::utf8(vector<u8>): String
	49: VecPushBack(13)
	50: MutBorrowLoc[9](loc2: vector<String>)
	51: MoveLoc[3](Arg3: String)
	52: VecPushBack(13)
	53: MutBorrowLoc[9](loc2: vector<String>)
	54: LdConst[23](vector<u8>: "{ur..)
	55: Call string::utf8(vector<u8>): String
	56: VecPushBack(13)
	57: MutBorrowLoc[9](loc2: vector<String>)
	58: MoveLoc[2](Arg2: String)
	59: VecPushBack(13)
	60: MutBorrowLoc[9](loc2: vector<String>)
	61: MoveLoc[4](Arg4: String)
	62: VecPushBack(13)
	63: MutBorrowLoc[9](loc2: vector<String>)
	64: MoveLoc[5](Arg5: String)
	65: VecPushBack(13)
	66: MoveLoc[1](Arg1: &Publisher)
	67: MoveLoc[8](loc1: vector<String>)
	68: MoveLoc[9](loc2: vector<String>)
	69: CopyLoc[6](Arg6: &mut TxContext)
	70: Call display::new_with_fields<Position>(&Publisher, vector<String>, vector<String>, &mut TxContext): Display<Position>
	71: StLoc[7](loc0: Display<Position>)
	72: MutBorrowLoc[7](loc0: Display<Position>)
	73: Call display::update_version<Position>(&mut Display<Position>)
	74: MoveLoc[7](loc0: Display<Position>)
	75: MoveLoc[6](Arg6: &mut TxContext)
	76: FreezeRef
	77: Call tx_context::sender(&TxContext): address
	78: Call transfer::public_transfer<Display<Position>>(Display<Position>, address)
	79: Ret
}

public tick_range(Arg0: &Position): I32 * I32 {
B0:
	0: CopyLoc[0](Arg0: &Position)
	1: ImmBorrowField[23](Position.tick_lower_index: I32)
	2: ReadRef
	3: MoveLoc[0](Arg0: &Position)
	4: ImmBorrowField[24](Position.tick_upper_index: I32)
	5: ReadRef
	6: Ret
}

public(friend) update_and_reset_fee(Arg0: &mut PositionManager, Arg1: ID, Arg2: u128, Arg3: u128): u64 * u64 {
L4:	loc0: u64
L5:	loc1: u64
L6:	loc2: &mut PositionInfo
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	3: StLoc[6](loc2: &mut PositionInfo)
	4: CopyLoc[6](loc2: &mut PositionInfo)
	5: MoveLoc[2](Arg2: u128)
	6: MoveLoc[3](Arg3: u128)
	7: Call update_fee_internal(&mut PositionInfo, u128, u128)
	8: CopyLoc[6](loc2: &mut PositionInfo)
	9: ImmBorrowField[3](PositionInfo.fee_owned_a: u64)
	10: ReadRef
	11: StLoc[4](loc0: u64)
	12: CopyLoc[6](loc2: &mut PositionInfo)
	13: ImmBorrowField[4](PositionInfo.fee_owned_b: u64)
	14: ReadRef
	15: StLoc[5](loc1: u64)
	16: LdU64(0)
	17: CopyLoc[6](loc2: &mut PositionInfo)
	18: MutBorrowField[3](PositionInfo.fee_owned_a: u64)
	19: WriteRef
	20: LdU64(0)
	21: MoveLoc[6](loc2: &mut PositionInfo)
	22: MutBorrowField[4](PositionInfo.fee_owned_b: u64)
	23: WriteRef
	24: MoveLoc[4](loc0: u64)
	25: MoveLoc[5](loc1: u64)
	26: Ret
}

public(friend) update_and_reset_rewards(Arg0: &mut PositionManager, Arg1: ID, Arg2: vector<u128>, Arg3: u64): u64 {
L4:	loc0: u64
L5:	loc1: &mut PositionInfo
L6:	loc2: &mut PositionReward
B0:
	0: ImmBorrowLoc[2](Arg2: vector<u128>)
	1: VecLen(11)
	2: CopyLoc[3](Arg3: u64)
	3: Gt
	4: BrFalse(6)
B1:
	5: Branch(10)
B2:
	6: MoveLoc[0](Arg0: &mut PositionManager)
	7: Pop
	8: LdConst[9](u64: 10)
	9: Abort
B3:
	10: MoveLoc[0](Arg0: &mut PositionManager)
	11: MoveLoc[1](Arg1: ID)
	12: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	13: StLoc[5](loc1: &mut PositionInfo)
	14: CopyLoc[5](loc1: &mut PositionInfo)
	15: MoveLoc[2](Arg2: vector<u128>)
	16: Call update_rewards_internal(&mut PositionInfo, vector<u128>)
	17: MoveLoc[5](loc1: &mut PositionInfo)
	18: MutBorrowField[0](PositionInfo.rewards: vector<PositionReward>)
	19: MoveLoc[3](Arg3: u64)
	20: VecMutBorrow(39)
	21: StLoc[6](loc2: &mut PositionReward)
	22: CopyLoc[6](loc2: &mut PositionReward)
	23: ImmBorrowField[1](PositionReward.amount_owned: u64)
	24: ReadRef
	25: StLoc[4](loc0: u64)
	26: LdU64(0)
	27: MoveLoc[6](loc2: &mut PositionReward)
	28: MutBorrowField[1](PositionReward.amount_owned: u64)
	29: WriteRef
	30: MoveLoc[4](loc0: u64)
	31: Ret
}

public(friend) update_and_reset_magma_distribution(Arg0: &mut PositionManager, Arg1: ID, Arg2: u128): u64 {
L3:	loc0: u64
L4:	loc1: &mut PositionInfo
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	3: StLoc[4](loc1: &mut PositionInfo)
	4: CopyLoc[4](loc1: &mut PositionInfo)
	5: MoveLoc[2](Arg2: u128)
	6: Call update_magma_distribution_internal(&mut PositionInfo, u128)
	7: CopyLoc[4](loc1: &mut PositionInfo)
	8: ImmBorrowField[16](PositionInfo.magma_distribution_owned: u64)
	9: ReadRef
	10: StLoc[3](loc0: u64)
	11: LdU64(0)
	12: MoveLoc[4](loc1: &mut PositionInfo)
	13: MutBorrowField[16](PositionInfo.magma_distribution_owned: u64)
	14: WriteRef
	15: MoveLoc[3](loc0: u64)
	16: Ret
}

public(friend) update_fee(Arg0: &mut PositionManager, Arg1: ID, Arg2: u128, Arg3: u128): u64 * u64 {
L4:	loc0: &mut PositionInfo
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	3: StLoc[4](loc0: &mut PositionInfo)
	4: CopyLoc[4](loc0: &mut PositionInfo)
	5: MoveLoc[2](Arg2: u128)
	6: MoveLoc[3](Arg3: u128)
	7: Call update_fee_internal(&mut PositionInfo, u128, u128)
	8: MoveLoc[4](loc0: &mut PositionInfo)
	9: FreezeRef
	10: Call info_fee_owned(&PositionInfo): u64 * u64
	11: Ret
}

update_fee_internal(Arg0: &mut PositionInfo, Arg1: u128, Arg2: u128) {
L3:	loc0: u64
L4:	loc1: u64
B0:
	0: CopyLoc[0](Arg0: &mut PositionInfo)
	1: ImmBorrowField[2](PositionInfo.liquidity: u128)
	2: ReadRef
	3: CopyLoc[1](Arg1: u128)
	4: CopyLoc[0](Arg0: &mut PositionInfo)
	5: ImmBorrowField[10](PositionInfo.fee_growth_inside_a: u128)
	6: ReadRef
	7: Call math_u128::wrapping_sub(u128, u128): u128
	8: LdU8(64)
	9: Call full_math_u128::mul_shr(u128, u128, u8): u128
	10: CastU64
	11: StLoc[3](loc0: u64)
	12: CopyLoc[0](Arg0: &mut PositionInfo)
	13: ImmBorrowField[2](PositionInfo.liquidity: u128)
	14: ReadRef
	15: CopyLoc[2](Arg2: u128)
	16: CopyLoc[0](Arg0: &mut PositionInfo)
	17: ImmBorrowField[11](PositionInfo.fee_growth_inside_b: u128)
	18: ReadRef
	19: Call math_u128::wrapping_sub(u128, u128): u128
	20: LdU8(64)
	21: Call full_math_u128::mul_shr(u128, u128, u8): u128
	22: CastU64
	23: StLoc[4](loc1: u64)
	24: CopyLoc[0](Arg0: &mut PositionInfo)
	25: ImmBorrowField[3](PositionInfo.fee_owned_a: u64)
	26: ReadRef
	27: CopyLoc[3](loc0: u64)
	28: Call math_u64::add_check(u64, u64): bool
	29: BrFalse(31)
B1:
	30: Branch(35)
B2:
	31: MoveLoc[0](Arg0: &mut PositionInfo)
	32: Pop
	33: LdConst[0](u64: 1)
	34: Abort
B3:
	35: CopyLoc[0](Arg0: &mut PositionInfo)
	36: ImmBorrowField[4](PositionInfo.fee_owned_b: u64)
	37: ReadRef
	38: CopyLoc[4](loc1: u64)
	39: Call math_u64::add_check(u64, u64): bool
	40: BrFalse(42)
B4:
	41: Branch(46)
B5:
	42: MoveLoc[0](Arg0: &mut PositionInfo)
	43: Pop
	44: LdConst[0](u64: 1)
	45: Abort
B6:
	46: CopyLoc[0](Arg0: &mut PositionInfo)
	47: ImmBorrowField[3](PositionInfo.fee_owned_a: u64)
	48: ReadRef
	49: MoveLoc[3](loc0: u64)
	50: Add
	51: CopyLoc[0](Arg0: &mut PositionInfo)
	52: MutBorrowField[3](PositionInfo.fee_owned_a: u64)
	53: WriteRef
	54: CopyLoc[0](Arg0: &mut PositionInfo)
	55: ImmBorrowField[4](PositionInfo.fee_owned_b: u64)
	56: ReadRef
	57: MoveLoc[4](loc1: u64)
	58: Add
	59: CopyLoc[0](Arg0: &mut PositionInfo)
	60: MutBorrowField[4](PositionInfo.fee_owned_b: u64)
	61: WriteRef
	62: MoveLoc[1](Arg1: u128)
	63: CopyLoc[0](Arg0: &mut PositionInfo)
	64: MutBorrowField[10](PositionInfo.fee_growth_inside_a: u128)
	65: WriteRef
	66: MoveLoc[2](Arg2: u128)
	67: MoveLoc[0](Arg0: &mut PositionInfo)
	68: MutBorrowField[11](PositionInfo.fee_growth_inside_b: u128)
	69: WriteRef
	70: Ret
}

public(friend) update_points(Arg0: &mut PositionManager, Arg1: ID, Arg2: u128): u128 {
L3:	loc0: &mut PositionInfo
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	3: StLoc[3](loc0: &mut PositionInfo)
	4: CopyLoc[3](loc0: &mut PositionInfo)
	5: MoveLoc[2](Arg2: u128)
	6: Call update_points_internal(&mut PositionInfo, u128)
	7: MoveLoc[3](loc0: &mut PositionInfo)
	8: ImmBorrowField[13](PositionInfo.points_owned: u128)
	9: ReadRef
	10: Ret
}

update_points_internal(Arg0: &mut PositionInfo, Arg1: u128) {
L2:	loc0: u128
B0:
	0: CopyLoc[0](Arg0: &mut PositionInfo)
	1: ImmBorrowField[2](PositionInfo.liquidity: u128)
	2: ReadRef
	3: CopyLoc[1](Arg1: u128)
	4: CopyLoc[0](Arg0: &mut PositionInfo)
	5: ImmBorrowField[12](PositionInfo.points_growth_inside: u128)
	6: ReadRef
	7: Call math_u128::wrapping_sub(u128, u128): u128
	8: LdU8(64)
	9: Call full_math_u128::mul_shr(u128, u128, u8): u128
	10: StLoc[2](loc0: u128)
	11: CopyLoc[0](Arg0: &mut PositionInfo)
	12: ImmBorrowField[13](PositionInfo.points_owned: u128)
	13: ReadRef
	14: CopyLoc[2](loc0: u128)
	15: Call math_u128::add_check(u128, u128): bool
	16: BrFalse(18)
B1:
	17: Branch(22)
B2:
	18: MoveLoc[0](Arg0: &mut PositionInfo)
	19: Pop
	20: LdConst[2](u64: 3)
	21: Abort
B3:
	22: CopyLoc[0](Arg0: &mut PositionInfo)
	23: ImmBorrowField[13](PositionInfo.points_owned: u128)
	24: ReadRef
	25: MoveLoc[2](loc0: u128)
	26: Add
	27: CopyLoc[0](Arg0: &mut PositionInfo)
	28: MutBorrowField[13](PositionInfo.points_owned: u128)
	29: WriteRef
	30: MoveLoc[1](Arg1: u128)
	31: MoveLoc[0](Arg0: &mut PositionInfo)
	32: MutBorrowField[12](PositionInfo.points_growth_inside: u128)
	33: WriteRef
	34: Ret
}

public(friend) update_rewards(Arg0: &mut PositionManager, Arg1: ID, Arg2: vector<u128>): vector<u64> {
L3:	loc0: u64
L4:	loc1: &mut PositionInfo
L5:	loc2: &vector<PositionReward>
L6:	loc3: vector<u64>
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	3: StLoc[4](loc1: &mut PositionInfo)
	4: CopyLoc[4](loc1: &mut PositionInfo)
	5: MoveLoc[2](Arg2: vector<u128>)
	6: Call update_rewards_internal(&mut PositionInfo, vector<u128>)
	7: MoveLoc[4](loc1: &mut PositionInfo)
	8: FreezeRef
	9: Call info_rewards(&PositionInfo): &vector<PositionReward>
	10: StLoc[5](loc2: &vector<PositionReward>)
	11: LdU64(0)
	12: StLoc[3](loc0: u64)
	13: VecPack(17, 0)
	14: StLoc[6](loc3: vector<u64>)
B1:
	15: CopyLoc[3](loc0: u64)
	16: CopyLoc[5](loc2: &vector<PositionReward>)
	17: VecLen(39)
	18: Lt
	19: BrFalse(32)
B2:
	20: Branch(21)
B3:
	21: MutBorrowLoc[6](loc3: vector<u64>)
	22: CopyLoc[5](loc2: &vector<PositionReward>)
	23: CopyLoc[3](loc0: u64)
	24: VecImmBorrow(39)
	25: Call reward_amount_owned(&PositionReward): u64
	26: VecPushBack(17)
	27: MoveLoc[3](loc0: u64)
	28: LdU64(1)
	29: Add
	30: StLoc[3](loc0: u64)
	31: Branch(15)
B4:
	32: MoveLoc[5](loc2: &vector<PositionReward>)
	33: Pop
	34: MoveLoc[6](loc3: vector<u64>)
	35: Ret
}

public(friend) update_magma_distribution(Arg0: &mut PositionManager, Arg1: ID, Arg2: u128): u64 {
L3:	loc0: &mut PositionInfo
B0:
	0: MoveLoc[0](Arg0: &mut PositionManager)
	1: MoveLoc[1](Arg1: ID)
	2: Call borrow_mut_position_info(&mut PositionManager, ID): &mut PositionInfo
	3: StLoc[3](loc0: &mut PositionInfo)
	4: CopyLoc[3](loc0: &mut PositionInfo)
	5: MoveLoc[2](Arg2: u128)
	6: Call update_magma_distribution_internal(&mut PositionInfo, u128)
	7: MoveLoc[3](loc0: &mut PositionInfo)
	8: ImmBorrowField[16](PositionInfo.magma_distribution_owned: u64)
	9: ReadRef
	10: Ret
}

update_magma_distribution_internal(Arg0: &mut PositionInfo, Arg1: u128) {
L2:	loc0: u64
B0:
	0: CopyLoc[0](Arg0: &mut PositionInfo)
	1: ImmBorrowField[2](PositionInfo.liquidity: u128)
	2: ReadRef
	3: CopyLoc[1](Arg1: u128)
	4: CopyLoc[0](Arg0: &mut PositionInfo)
	5: ImmBorrowField[25](PositionInfo.magma_distribution_growth_inside: u128)
	6: ReadRef
	7: Call math_u128::wrapping_sub(u128, u128): u128
	8: LdU8(64)
	9: Call full_math_u128::mul_shr(u128, u128, u8): u128
	10: CastU64
	11: StLoc[2](loc0: u64)
	12: CopyLoc[0](Arg0: &mut PositionInfo)
	13: ImmBorrowField[16](PositionInfo.magma_distribution_owned: u64)
	14: ReadRef
	15: CopyLoc[2](loc0: u64)
	16: Call math_u64::add_check(u64, u64): bool
	17: BrFalse(19)
B1:
	18: Branch(23)
B2:
	19: MoveLoc[0](Arg0: &mut PositionInfo)
	20: Pop
	21: LdU64(13906836489330753535)
	22: Abort
B3:
	23: CopyLoc[0](Arg0: &mut PositionInfo)
	24: ImmBorrowField[16](PositionInfo.magma_distribution_owned: u64)
	25: ReadRef
	26: MoveLoc[2](loc0: u64)
	27: Add
	28: CopyLoc[0](Arg0: &mut PositionInfo)
	29: MutBorrowField[16](PositionInfo.magma_distribution_owned: u64)
	30: WriteRef
	31: MoveLoc[1](Arg1: u128)
	32: MoveLoc[0](Arg0: &mut PositionInfo)
	33: MutBorrowField[25](PositionInfo.magma_distribution_growth_inside: u128)
	34: WriteRef
	35: Ret
}

update_rewards_internal(Arg0: &mut PositionInfo, Arg1: vector<u128>) {
L2:	loc0: u64
L3:	loc1: &mut PositionReward
L4:	loc2: u128
L5:	loc3: u64
B0:
	0: LdU64(0)
	1: StLoc[2](loc0: u64)
B1:
	2: CopyLoc[2](loc0: u64)
	3: ImmBorrowLoc[1](Arg1: vector<u128>)
	4: VecLen(11)
	5: Lt
	6: BrFalse(79)
B2:
	7: Branch(8)
B3:
	8: ImmBorrowLoc[1](Arg1: vector<u128>)
	9: CopyLoc[2](loc0: u64)
	10: VecImmBorrow(11)
	11: ReadRef
	12: StLoc[4](loc2: u128)
	13: CopyLoc[0](Arg0: &mut PositionInfo)
	14: ImmBorrowField[0](PositionInfo.rewards: vector<PositionReward>)
	15: VecLen(39)
	16: CopyLoc[2](loc0: u64)
	17: Gt
	18: BrFalse(62)
B4:
	19: CopyLoc[0](Arg0: &mut PositionInfo)
	20: MutBorrowField[0](PositionInfo.rewards: vector<PositionReward>)
	21: CopyLoc[2](loc0: u64)
	22: VecMutBorrow(39)
	23: StLoc[3](loc1: &mut PositionReward)
	24: CopyLoc[4](loc2: u128)
	25: CopyLoc[3](loc1: &mut PositionReward)
	26: ImmBorrowField[22](PositionReward.growth_inside: u128)
	27: ReadRef
	28: Call math_u128::wrapping_sub(u128, u128): u128
	29: CopyLoc[0](Arg0: &mut PositionInfo)
	30: ImmBorrowField[2](PositionInfo.liquidity: u128)
	31: ReadRef
	32: LdU8(64)
	33: Call full_math_u128::mul_shr(u128, u128, u8): u128
	34: CastU64
	35: StLoc[5](loc3: u64)
	36: CopyLoc[3](loc1: &mut PositionReward)
	37: ImmBorrowField[1](PositionReward.amount_owned: u64)
	38: ReadRef
	39: CopyLoc[5](loc3: u64)
	40: Call math_u64::add_check(u64, u64): bool
	41: BrFalse(43)
B5:
	42: Branch(49)
B6:
	43: MoveLoc[3](loc1: &mut PositionReward)
	44: Pop
	45: MoveLoc[0](Arg0: &mut PositionInfo)
	46: Pop
	47: LdConst[0](u64: 1)
	48: Abort
B7:
	49: MoveLoc[4](loc2: u128)
	50: CopyLoc[3](loc1: &mut PositionReward)
	51: MutBorrowField[22](PositionReward.growth_inside: u128)
	52: WriteRef
	53: CopyLoc[3](loc1: &mut PositionReward)
	54: ImmBorrowField[1](PositionReward.amount_owned: u64)
	55: ReadRef
	56: MoveLoc[5](loc3: u64)
	57: Add
	58: MoveLoc[3](loc1: &mut PositionReward)
	59: MutBorrowField[1](PositionReward.amount_owned: u64)
	60: WriteRef
	61: Branch(74)
B8:
	62: CopyLoc[0](Arg0: &mut PositionInfo)
	63: MutBorrowField[0](PositionInfo.rewards: vector<PositionReward>)
	64: CopyLoc[4](loc2: u128)
	65: MoveLoc[4](loc2: u128)
	66: CopyLoc[0](Arg0: &mut PositionInfo)
	67: ImmBorrowField[2](PositionInfo.liquidity: u128)
	68: ReadRef
	69: LdU8(64)
	70: Call full_math_u128::mul_shr(u128, u128, u8): u128
	71: CastU64
	72: Pack[5](PositionReward)
	73: VecPushBack(39)
B9:
	74: MoveLoc[2](loc0: u64)
	75: LdU64(1)
	76: Add
	77: StLoc[2](loc0: u64)
	78: Branch(2)
B10:
	79: MoveLoc[0](Arg0: &mut PositionInfo)
	80: Pop
	81: Ret
}

public url(Arg0: &Position): String {
B0:
	0: MoveLoc[0](Arg0: &Position)
	1: ImmBorrowField[26](Position.url: String)
	2: ReadRef
	3: Ret
}

public is_staked(Arg0: &PositionInfo): bool {
B0:
	0: MoveLoc[0](Arg0: &PositionInfo)
	1: ImmBorrowField[21](PositionInfo.magma_distribution_staked: bool)
	2: ReadRef
	3: Ret
}

Constants [
	0 => u64: 1
	1 => u64: 2
	2 => u64: 3
	3 => u64: 4
	4 => u64: 5
	5 => u64: 6
	6 => u64: 7
	7 => u64: 8
	8 => u64: 9
	9 => u64: 10
	10 => u64: 11
	11 => vector<u8>: "name" // interpreted as UTF8 string
	12 => vector<u8>: "coin_a" // interpreted as UTF8 string
	13 => vector<u8>: "coin_b" // interpreted as UTF8 string
	14 => vector<u8>: "link" // interpreted as UTF8 string
	15 => vector<u8>: "image_url" // interpreted as UTF8 string
	16 => vector<u8>: "description" // interpreted as UTF8 string
	17 => vector<u8>: "website" // interpreted as UTF8 string
	18 => vector<u8>: "creator" // interpreted as UTF8 string
	19 => vector<u8>: "{name}" // interpreted as UTF8 string
	20 => vector<u8>: "{coin_type_a}" // interpreted as UTF8 string
	21 => vector<u8>: "{coin_type_b}" // interpreted as UTF8 string
	22 => vector<u8>: "https://app.magmafinance.io/position?chain=sui&id={id}" // interpreted as UTF8 string
	23 => vector<u8>: "{url}" // interpreted as UTF8 string
	24 => vector<u8>: "{description}" // interpreted as UTF8 string
	25 => vector<u8>: "https://magmafinance.io" // interpreted as UTF8 string
	26 => vector<u8>: "MAGMA" // interpreted as UTF8 string
	27 => vector<u8>: "Magma position | Pool" // interpreted as UTF8 string
	28 => vector<u8>: "-" // interpreted as UTF8 string
	29 => vector<u8>: "Magma Liquidity Position" // interpreted as UTF8 string
	30 => vector<u8>: "project_url" // interpreted as UTF8 string
]
}

