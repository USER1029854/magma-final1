// Move bytecode v6
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.pool {
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::full_math_u128;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::full_math_u64;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i32;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::math_u128;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::math_u64;
use 2de81c0f5cc2aa176da9f093834efbf846d581afa46516bf4952b6efd3a44992::gauge_cap;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::clmm_math;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::partner;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::position;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::rewarder;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick_math;
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64;
use 0000000000000000000000000000000000000000000000000000000000000001::ascii;
use 0000000000000000000000000000000000000000000000000000000000000001::option;
use 0000000000000000000000000000000000000000000000000000000000000001::string;
use 0000000000000000000000000000000000000000000000000000000000000001::type_name;
use 0000000000000000000000000000000000000000000000000000000000000002::balance;
use 0000000000000000000000000000000000000000000000000000000000000002::clock;
use 0000000000000000000000000000000000000000000000000000000000000002::display;
use 0000000000000000000000000000000000000000000000000000000000000002::event;
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::package;
use 0000000000000000000000000000000000000000000000000000000000000002::transfer;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct POOL has drop {
	dummy_field: bool
}

struct Pool<phantom Ty0, phantom Ty1> has store, key {
	id: UID,
	coin_a: Balance<Ty0>,
	coin_b: Balance<Ty1>,
	tick_spacing: u32,
	fee_rate: u64,
	liquidity: u128,
	current_sqrt_price: u128,
	current_tick_index: I32,
	fee_growth_global_a: u128,
	fee_growth_global_b: u128,
	fee_protocol_coin_a: u64,
	fee_protocol_coin_b: u64,
	tick_manager: TickManager,
	rewarder_manager: RewarderManager,
	position_manager: PositionManager,
	is_pause: bool,
	index: u64,
	url: String,
	unstaked_liquidity_fee_rate: u64,
	magma_distribution_gauger_id: Option<ID>,
	magma_distribution_growth_global: u128,
	magma_distribution_rate: u128,
	magma_distribution_reserve: u64,
	magma_distribution_period_finish: u64,
	magma_distribution_rollover: u64,
	magma_distribution_last_updated: u64,
	magma_distribution_staked_liquidity: u128,
	magma_distribution_gauger_fee: PoolFee
}

struct PoolFee has drop, store {
	coin_a: u64,
	coin_b: u64
}

struct SwapResult has copy, drop {
	amount_in: u64,
	amount_out: u64,
	fee_amount: u64,
	protocol_fee_amount: u64,
	ref_fee_amount: u64,
	gauge_fee_amount: u64,
	steps: u64
}

struct FlashSwapReceipt<phantom Ty0, phantom Ty1> {
	pool_id: ID,
	a2b: bool,
	partner_id: ID,
	pay_amount: u64,
	fee_amount: u64,
	protocol_fee_amount: u64,
	ref_fee_amount: u64,
	gauge_fee_amount: u64
}

struct AddLiquidityReceipt<phantom Ty0, phantom Ty1> {
	pool_id: ID,
	amount_a: u64,
	amount_b: u64
}

struct CalculatedSwapResult has copy, drop, store {
	amount_in: u64,
	amount_out: u64,
	fee_amount: u64,
	fee_rate: u64,
	ref_fee_amount: u64,
	gauge_fee_amount: u64,
	protocol_fee_amount: u64,
	after_sqrt_price: u128,
	is_exceed: bool,
	step_results: vector<SwapStepResult>
}

struct SwapStepResult has copy, drop, store {
	current_sqrt_price: u128,
	target_sqrt_price: u128,
	current_liquidity: u128,
	amount_in: u64,
	amount_out: u64,
	fee_amount: u64,
	remainder_amount: u64
}

struct OpenPositionEvent has copy, drop, store {
	pool: ID,
	tick_lower: I32,
	tick_upper: I32,
	position: ID
}

struct ClosePositionEvent has copy, drop, store {
	pool: ID,
	position: ID
}

struct AddLiquidityEvent has copy, drop, store {
	pool: ID,
	position: ID,
	tick_lower: I32,
	tick_upper: I32,
	liquidity: u128,
	after_liquidity: u128,
	amount_a: u64,
	amount_b: u64
}

struct RemoveLiquidityEvent has copy, drop, store {
	pool: ID,
	position: ID,
	tick_lower: I32,
	tick_upper: I32,
	liquidity: u128,
	after_liquidity: u128,
	amount_a: u64,
	amount_b: u64
}

struct SwapEvent has copy, drop, store {
	atob: bool,
	pool: ID,
	partner: ID,
	amount_in: u64,
	amount_out: u64,
	magma_fee_amount: u64,
	protocol_fee_amount: u64,
	ref_fee_amount: u64,
	fee_amount: u64,
	vault_a_amount: u64,
	vault_b_amount: u64,
	before_sqrt_price: u128,
	after_sqrt_price: u128,
	steps: u64
}

struct CollectProtocolFeeEvent has copy, drop, store {
	pool: ID,
	amount_a: u64,
	amount_b: u64
}

struct CollectFeeEvent has copy, drop, store {
	position: ID,
	pool: ID,
	amount_a: u64,
	amount_b: u64
}

struct UpdateFeeRateEvent has copy, drop, store {
	pool: ID,
	old_fee_rate: u64,
	new_fee_rate: u64
}

struct UpdateEmissionEvent has copy, drop, store {
	pool: ID,
	rewarder_type: TypeName,
	emissions_per_second: u128
}

struct AddRewarderEvent has copy, drop, store {
	pool: ID,
	rewarder_type: TypeName
}

struct CollectRewardEvent has copy, drop, store {
	position: ID,
	pool: ID,
	amount: u64
}

struct CollectGaugeFeeEvent has copy, drop, store {
	pool: ID,
	amount_a: u64,
	amount_b: u64
}

struct UpdateUnstakedLiquidityFeeRateEvent has copy, drop, store {
	pool: ID,
	old_fee_rate: u64,
	new_fee_rate: u64
}

public magma_distribution_gauger_fee<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): PoolFee {
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	2: ImmBorrowField[1](PoolFee.coin_a: u64)
	3: ReadRef
	4: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	5: ImmBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	6: ImmBorrowField[2](PoolFee.coin_b: u64)
	7: ReadRef
	8: Pack[2](PoolFee)
	9: Ret
}

public pool_fee_a_b(Arg0: &PoolFee): u64 * u64 {
B0:
	0: CopyLoc[0](Arg0: &PoolFee)
	1: ImmBorrowField[1](PoolFee.coin_a: u64)
	2: ReadRef
	3: MoveLoc[0](Arg0: &PoolFee)
	4: ImmBorrowField[2](PoolFee.coin_b: u64)
	5: ReadRef
	6: Ret
}

public(friend) new<Ty0, Ty1>(Arg0: u32, Arg1: u128, Arg2: u64, Arg3: String, Arg4: u64, Arg5: &Clock, Arg6: &mut TxContext): Pool<Ty0, Ty1> {
B0:
	0: CopyLoc[6](Arg6: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: Call balance::zero<Ty0>(): Balance<Ty0>
	3: Call balance::zero<Ty1>(): Balance<Ty1>
	4: CopyLoc[0](Arg0: u32)
	5: MoveLoc[2](Arg2: u64)
	6: LdU128(0)
	7: CopyLoc[1](Arg1: u128)
	8: MoveLoc[1](Arg1: u128)
	9: Call tick_math::get_tick_at_sqrt_price(u128): I32
	10: LdU128(0)
	11: LdU128(0)
	12: LdU64(0)
	13: LdU64(0)
	14: CopyLoc[0](Arg0: u32)
	15: CopyLoc[5](Arg5: &Clock)
	16: Call clock::timestamp_ms(&Clock): u64
	17: CopyLoc[6](Arg6: &mut TxContext)
	18: Call tick::new(u32, u64, &mut TxContext): TickManager
	19: Call rewarder::new(): RewarderManager
	20: MoveLoc[0](Arg0: u32)
	21: MoveLoc[6](Arg6: &mut TxContext)
	22: Call position::new(u32, &mut TxContext): PositionManager
	23: LdFalse
	24: MoveLoc[4](Arg4: u64)
	25: MoveLoc[3](Arg3: String)
	26: Call config::default_unstaked_fee_rate(): u64
	27: Call option::none<ID>(): Option<ID>
	28: LdU128(0)
	29: LdU128(0)
	30: LdU64(0)
	31: LdU64(0)
	32: LdU64(0)
	33: MoveLoc[5](Arg5: &Clock)
	34: Call clock::timestamp_ms(&Clock): u64
	35: LdU64(1000)
	36: Div
	37: LdU128(0)
	38: LdU64(0)
	39: LdU64(0)
	40: Pack[2](PoolFee)
	41: PackGeneric[0](Pool<Ty0, Ty1>)
	42: Ret
}

public get_amount_by_liquidity(Arg0: I32, Arg1: I32, Arg2: I32, Arg3: u128, Arg4: u128, Arg5: bool): u64 * u64 {
L6:	loc0: u64
L7:	loc1: u64
L8:	loc2: u64
L9:	loc3: u64
B0:
	0: CopyLoc[4](Arg4: u128)
	1: LdU128(0)
	2: Eq
	3: BrFalse(7)
B1:
	4: LdU64(0)
	5: LdU64(0)
	6: Ret
B2:
	7: CopyLoc[2](Arg2: I32)
	8: CopyLoc[0](Arg0: I32)
	9: Call i32::lt(I32, I32): bool
	10: BrFalse(22)
B3:
	11: MoveLoc[0](Arg0: I32)
	12: Call tick_math::get_sqrt_price_at_tick(I32): u128
	13: MoveLoc[1](Arg1: I32)
	14: Call tick_math::get_sqrt_price_at_tick(I32): u128
	15: MoveLoc[4](Arg4: u128)
	16: MoveLoc[5](Arg5: bool)
	17: Call clmm_math::get_delta_a(u128, u128, u128, bool): u64
	18: LdU64(0)
	19: StLoc[9](loc3: u64)
	20: StLoc[8](loc2: u64)
	21: Branch(55)
B4:
	22: MoveLoc[2](Arg2: I32)
	23: CopyLoc[1](Arg1: I32)
	24: Call i32::lt(I32, I32): bool
	25: BrFalse(41)
B5:
	26: CopyLoc[3](Arg3: u128)
	27: MoveLoc[1](Arg1: I32)
	28: Call tick_math::get_sqrt_price_at_tick(I32): u128
	29: CopyLoc[4](Arg4: u128)
	30: CopyLoc[5](Arg5: bool)
	31: Call clmm_math::get_delta_a(u128, u128, u128, bool): u64
	32: MoveLoc[0](Arg0: I32)
	33: Call tick_math::get_sqrt_price_at_tick(I32): u128
	34: MoveLoc[3](Arg3: u128)
	35: MoveLoc[4](Arg4: u128)
	36: MoveLoc[5](Arg5: bool)
	37: Call clmm_math::get_delta_b(u128, u128, u128, bool): u64
	38: StLoc[7](loc1: u64)
	39: StLoc[6](loc0: u64)
	40: Branch(51)
B6:
	41: LdU64(0)
	42: MoveLoc[0](Arg0: I32)
	43: Call tick_math::get_sqrt_price_at_tick(I32): u128
	44: MoveLoc[1](Arg1: I32)
	45: Call tick_math::get_sqrt_price_at_tick(I32): u128
	46: MoveLoc[4](Arg4: u128)
	47: MoveLoc[5](Arg5: bool)
	48: Call clmm_math::get_delta_b(u128, u128, u128, bool): u64
	49: StLoc[7](loc1: u64)
	50: StLoc[6](loc0: u64)
B7:
	51: MoveLoc[6](loc0: u64)
	52: MoveLoc[7](loc1: u64)
	53: StLoc[9](loc3: u64)
	54: StLoc[8](loc2: u64)
B8:
	55: MoveLoc[8](loc2: u64)
	56: MoveLoc[9](loc3: u64)
	57: Ret
}

public borrow_position_info<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: ID): &PositionInfo {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	2: MoveLoc[1](Arg1: ID)
	3: Call position::borrow_position_info(&PositionManager, ID): &PositionInfo
	4: Ret
}

public close_position<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: Position) {
L3:	loc0: ID
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(12)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: LdConst[13](u64: 13)
	11: Abort
B3:
	12: ImmBorrowLoc[2](Arg2: Position)
	13: Call object::id<Position>(&Position): ID
	14: StLoc[3](loc0: ID)
	15: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	16: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	17: MoveLoc[2](Arg2: Position)
	18: Call position::close_position(&mut PositionManager, Position)
	19: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	20: FreezeRef
	21: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	22: MoveLoc[3](loc0: ID)
	23: Pack[9](ClosePositionEvent)
	24: Call event::emit<ClosePositionEvent>(ClosePositionEvent)
	25: Ret
}

public fetch_positions<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: vector<ID>, Arg2: u64): vector<PositionInfo> {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	2: MoveLoc[1](Arg1: vector<ID>)
	3: MoveLoc[2](Arg2: u64)
	4: Call position::fetch_positions(&PositionManager, vector<ID>, u64): vector<PositionInfo>
	5: Ret
}

public is_position_exist<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: ID): bool {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	2: MoveLoc[1](Arg1: ID)
	3: Call position::is_position_exist(&PositionManager, ID): bool
	4: Ret
}

public liquidity<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u128 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	2: ReadRef
	3: Ret
}

public open_position<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: u32, Arg3: u32, Arg4: &mut TxContext): Position {
L5:	loc0: ID
L6:	loc1: Position
L7:	loc2: I32
L8:	loc3: I32
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(14)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[4](Arg4: &mut TxContext)
	11: Pop
	12: LdConst[13](u64: 13)
	13: Abort
B3:
	14: MoveLoc[2](Arg2: u32)
	15: Call i32::from_u32(u32): I32
	16: StLoc[7](loc2: I32)
	17: MoveLoc[3](Arg3: u32)
	18: Call i32::from_u32(u32): I32
	19: StLoc[8](loc3: I32)
	20: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	21: FreezeRef
	22: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	23: StLoc[5](loc0: ID)
	24: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	25: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	26: CopyLoc[5](loc0: ID)
	27: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	28: ImmBorrowFieldGeneric[4](Pool.index: u64)
	29: ReadRef
	30: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	31: ImmBorrowFieldGeneric[5](Pool.url: String)
	32: ReadRef
	33: CopyLoc[7](loc2: I32)
	34: CopyLoc[8](loc3: I32)
	35: MoveLoc[4](Arg4: &mut TxContext)
	36: Call position::open_position<Ty0, Ty1>(&mut PositionManager, ID, u64, String, I32, I32, &mut TxContext): Position
	37: StLoc[6](loc1: Position)
	38: MoveLoc[5](loc0: ID)
	39: MoveLoc[7](loc2: I32)
	40: MoveLoc[8](loc3: I32)
	41: ImmBorrowLoc[6](loc1: Position)
	42: Call object::id<Position>(&Position): ID
	43: Pack[8](OpenPositionEvent)
	44: Call event::emit<OpenPositionEvent>(OpenPositionEvent)
	45: MoveLoc[6](loc1: Position)
	46: Ret
}

public update_emission<Ty0, Ty1, Ty2>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &RewarderGlobalVault, Arg3: u128, Arg4: &Clock, Arg5: &mut TxContext) {
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(20)
B2:
	8: MoveLoc[2](Arg2: &RewarderGlobalVault)
	9: Pop
	10: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	11: Pop
	12: MoveLoc[5](Arg5: &mut TxContext)
	13: Pop
	14: MoveLoc[4](Arg4: &Clock)
	15: Pop
	16: MoveLoc[0](Arg0: &GlobalConfig)
	17: Pop
	18: LdConst[13](u64: 13)
	19: Abort
B3:
	20: MoveLoc[0](Arg0: &GlobalConfig)
	21: MoveLoc[5](Arg5: &mut TxContext)
	22: FreezeRef
	23: Call tx_context::sender(&TxContext): address
	24: Call config::check_rewarder_manager_role(&GlobalConfig, address)
	25: MoveLoc[2](Arg2: &RewarderGlobalVault)
	26: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	27: MutBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	28: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	29: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	30: ReadRef
	31: CopyLoc[3](Arg3: u128)
	32: MoveLoc[4](Arg4: &Clock)
	33: Call clock::timestamp_ms(&Clock): u64
	34: LdU64(1000)
	35: Div
	36: Call rewarder::update_emission<Ty2>(&RewarderGlobalVault, &mut RewarderManager, u128, u128, u64)
	37: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	38: FreezeRef
	39: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	40: Call type_name::get<Ty2>(): TypeName
	41: MoveLoc[3](Arg3: u128)
	42: Pack[16](UpdateEmissionEvent)
	43: Call event::emit<UpdateEmissionEvent>(UpdateEmissionEvent)
	44: Ret
}

public borrow_tick<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: I32): &Tick {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	2: MoveLoc[1](Arg1: I32)
	3: Call tick::borrow_tick(&TickManager, I32): &Tick
	4: Ret
}

public fetch_ticks<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: vector<u32>, Arg2: u64): vector<Tick> {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	2: MoveLoc[1](Arg1: vector<u32>)
	3: MoveLoc[2](Arg2: u64)
	4: Call tick::fetch_ticks(&TickManager, vector<u32>, u64): vector<Tick>
	5: Ret
}

public index<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u64 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[4](Pool.index: u64)
	2: ReadRef
	3: Ret
}

public add_liquidity<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &mut Position, Arg3: u128, Arg4: &Clock, Arg5: &mut TxContext): AddLiquidityReceipt<Ty0, Ty1> {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[3](Arg3: u128)
	3: LdU128(0)
	4: Neq
	5: BrFalse(7)
B1:
	6: Branch(15)
B2:
	7: MoveLoc[2](Arg2: &mut Position)
	8: Pop
	9: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	10: Pop
	11: MoveLoc[4](Arg4: &Clock)
	12: Pop
	13: LdConst[3](u64: 3)
	14: Abort
B3:
	15: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	16: MoveLoc[2](Arg2: &mut Position)
	17: LdFalse
	18: MoveLoc[3](Arg3: u128)
	19: LdU64(0)
	20: LdFalse
	21: MoveLoc[4](Arg4: &Clock)
	22: Call clock::timestamp_ms(&Clock): u64
	23: LdU64(1000)
	24: Div
	25: Call add_liquidity_internal<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, &mut Position, bool, u128, u64, bool, u64): AddLiquidityReceipt<Ty0, Ty1>
	26: Ret
}

public add_liquidity_fix_coin<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &mut Position, Arg3: u64, Arg4: bool, Arg5: &Clock, Arg6: &mut TxContext): AddLiquidityReceipt<Ty0, Ty1> {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[3](Arg3: u64)
	3: LdU64(0)
	4: Gt
	5: BrFalse(7)
B1:
	6: Branch(15)
B2:
	7: MoveLoc[2](Arg2: &mut Position)
	8: Pop
	9: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	10: Pop
	11: MoveLoc[5](Arg5: &Clock)
	12: Pop
	13: LdConst[0](u64: 0)
	14: Abort
B3:
	15: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	16: MoveLoc[2](Arg2: &mut Position)
	17: LdTrue
	18: LdU128(0)
	19: MoveLoc[3](Arg3: u64)
	20: MoveLoc[4](Arg4: bool)
	21: MoveLoc[5](Arg5: &Clock)
	22: Call clock::timestamp_ms(&Clock): u64
	23: LdU64(1000)
	24: Div
	25: Call add_liquidity_internal<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, &mut Position, bool, u128, u64, bool, u64): AddLiquidityReceipt<Ty0, Ty1>
	26: Ret
}

validate_pool_position<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: &Position) {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	2: MoveLoc[1](Arg1: &Position)
	3: Call position::pool_id(&Position): ID
	4: Eq
	5: BrFalse(7)
B1:
	6: Branch(9)
B2:
	7: LdU64(9223373806381301759)
	8: Abort
B3:
	9: Ret
}

add_liquidity_internal<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &mut Position, Arg2: bool, Arg3: u128, Arg4: u64, Arg5: bool, Arg6: u64): AddLiquidityReceipt<Ty0, Ty1> {
L7:	loc0: u128
L8:	loc1: u64
L9:	loc2: u64
L10:	loc3: bool
L11:	loc4: u64
L12:	loc5: u64
L13:	loc6: u64
L14:	loc7: u64
L15:	loc8: u128
L16:	loc9: u128
L17:	loc10: u128
L18:	loc11: u128
L19:	loc12: u128
L20:	loc13: u128
L21:	loc14: vector<u128>
L22:	loc15: I32
L23:	loc16: I32
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(12)
B2:
	6: MoveLoc[1](Arg1: &mut Position)
	7: Pop
	8: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: LdConst[13](u64: 13)
	11: Abort
B3:
	12: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	13: FreezeRef
	14: CopyLoc[1](Arg1: &mut Position)
	15: FreezeRef
	16: Call validate_pool_position<Ty0, Ty1>(&Pool<Ty0, Ty1>, &Position)
	17: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	18: MutBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	19: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	20: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	21: ReadRef
	22: MoveLoc[6](Arg6: u64)
	23: Call rewarder::settle(&mut RewarderManager, u128, u64)
	24: CopyLoc[1](Arg1: &mut Position)
	25: FreezeRef
	26: Call position::tick_range(&Position): I32 * I32
	27: StLoc[23](loc16: I32)
	28: StLoc[22](loc15: I32)
	29: MoveLoc[2](Arg2: bool)
	30: BrFalse(46)
B4:
	31: CopyLoc[22](loc15: I32)
	32: CopyLoc[23](loc16: I32)
	33: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	34: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	35: ReadRef
	36: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	37: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	38: ReadRef
	39: MoveLoc[4](Arg4: u64)
	40: MoveLoc[5](Arg5: bool)
	41: Call clmm_math::get_liquidity_by_amount(I32, I32, I32, u128, u64, bool): u128 * u64 * u64
	42: StLoc[9](loc2: u64)
	43: StLoc[8](loc1: u64)
	44: StLoc[7](loc0: u128)
	45: Branch(65)
B5:
	46: CopyLoc[22](loc15: I32)
	47: CopyLoc[23](loc16: I32)
	48: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	49: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	50: ReadRef
	51: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	52: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	53: ReadRef
	54: CopyLoc[3](Arg3: u128)
	55: LdTrue
	56: Call clmm_math::get_amount_by_liquidity(I32, I32, I32, u128, u128, bool): u64 * u64
	57: StLoc[14](loc7: u64)
	58: StLoc[12](loc5: u64)
	59: CopyLoc[3](Arg3: u128)
	60: MoveLoc[12](loc5: u64)
	61: MoveLoc[14](loc7: u64)
	62: StLoc[9](loc2: u64)
	63: StLoc[8](loc1: u64)
	64: StLoc[7](loc0: u128)
B6:
	65: MoveLoc[7](loc0: u128)
	66: MoveLoc[8](loc1: u64)
	67: MoveLoc[9](loc2: u64)
	68: StLoc[13](loc6: u64)
	69: StLoc[11](loc4: u64)
	70: StLoc[18](loc11: u128)
	71: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	72: FreezeRef
	73: CopyLoc[22](loc15: I32)
	74: CopyLoc[23](loc16: I32)
	75: Call get_all_growths_in_tick_range<Ty0, Ty1>(&Pool<Ty0, Ty1>, I32, I32): u128 * u128 * vector<u128> * u128 * u128
	76: StLoc[19](loc12: u128)
	77: StLoc[20](loc13: u128)
	78: StLoc[21](loc14: vector<u128>)
	79: StLoc[16](loc9: u128)
	80: StLoc[15](loc8: u128)
	81: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	82: MutBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	83: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	84: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	85: ReadRef
	86: CopyLoc[22](loc15: I32)
	87: CopyLoc[23](loc16: I32)
	88: CopyLoc[18](loc11: u128)
	89: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	90: ImmBorrowFieldGeneric[10](Pool.fee_growth_global_a: u128)
	91: ReadRef
	92: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	93: ImmBorrowFieldGeneric[11](Pool.fee_growth_global_b: u128)
	94: ReadRef
	95: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	96: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	97: Call rewarder::points_growth_global(&RewarderManager): u128
	98: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	99: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	100: Call rewarder::rewards_growth_global(&RewarderManager): vector<u128>
	101: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	102: ImmBorrowFieldGeneric[12](Pool.magma_distribution_growth_global: u128)
	103: ReadRef
	104: Call tick::increase_liquidity(&mut TickManager, I32, I32, I32, u128, u128, u128, u128, vector<u128>, u128)
	105: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	106: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	107: ReadRef
	108: CopyLoc[22](loc15: I32)
	109: Call i32::gte(I32, I32): bool
	110: BrFalse(118)
B7:
	111: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	112: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	113: ReadRef
	114: CopyLoc[23](loc16: I32)
	115: Call i32::lt(I32, I32): bool
	116: StLoc[10](loc3: bool)
	117: Branch(120)
B8:
	118: LdFalse
	119: StLoc[10](loc3: bool)
B9:
	120: MoveLoc[10](loc3: bool)
	121: BrFalse(143)
B10:
	122: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	123: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	124: ReadRef
	125: CopyLoc[18](loc11: u128)
	126: Call math_u128::add_check(u128, u128): bool
	127: BrFalse(129)
B11:
	128: Branch(135)
B12:
	129: MoveLoc[1](Arg1: &mut Position)
	130: Pop
	131: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	132: Pop
	133: LdConst[1](u64: 1)
	134: Abort
B13:
	135: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	136: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	137: ReadRef
	138: CopyLoc[18](loc11: u128)
	139: Add
	140: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	141: MutBorrowFieldGeneric[3](Pool.liquidity: u128)
	142: WriteRef
B14:
	143: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	144: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	145: CopyLoc[1](Arg1: &mut Position)
	146: MoveLoc[18](loc11: u128)
	147: MoveLoc[15](loc8: u128)
	148: MoveLoc[16](loc9: u128)
	149: MoveLoc[20](loc13: u128)
	150: MoveLoc[21](loc14: vector<u128>)
	151: MoveLoc[19](loc12: u128)
	152: Call position::increase_liquidity(&mut PositionManager, &mut Position, u128, u128, u128, u128, vector<u128>, u128): u128
	153: StLoc[17](loc10: u128)
	154: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	155: FreezeRef
	156: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	157: MoveLoc[1](Arg1: &mut Position)
	158: FreezeRef
	159: Call object::id<Position>(&Position): ID
	160: MoveLoc[22](loc15: I32)
	161: MoveLoc[23](loc16: I32)
	162: MoveLoc[3](Arg3: u128)
	163: MoveLoc[17](loc10: u128)
	164: CopyLoc[11](loc4: u64)
	165: CopyLoc[13](loc6: u64)
	166: Pack[10](AddLiquidityEvent)
	167: Call event::emit<AddLiquidityEvent>(AddLiquidityEvent)
	168: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	169: FreezeRef
	170: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	171: MoveLoc[11](loc4: u64)
	172: MoveLoc[13](loc6: u64)
	173: PackGeneric[1](AddLiquidityReceipt<Ty0, Ty1>)
	174: Ret
}

public add_liquidity_pay_amount<Ty0, Ty1>(Arg0: &AddLiquidityReceipt<Ty0, Ty1>): u64 * u64 {
B0:
	0: CopyLoc[0](Arg0: &AddLiquidityReceipt<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[13](AddLiquidityReceipt.amount_a: u64)
	2: ReadRef
	3: MoveLoc[0](Arg0: &AddLiquidityReceipt<Ty0, Ty1>)
	4: ImmBorrowFieldGeneric[14](AddLiquidityReceipt.amount_b: u64)
	5: ReadRef
	6: Ret
}

public balances<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u64 * u64 {
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	2: Call balance::value<Ty0>(&Balance<Ty0>): u64
	3: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	4: ImmBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	5: Call balance::value<Ty1>(&Balance<Ty1>): u64
	6: Ret
}

public calculate_and_update_fee<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: ID): u64 * u64 {
L3:	loc0: u64
L4:	loc1: u64
L5:	loc2: u128
L6:	loc3: u128
L7:	loc4: &PositionInfo
L8:	loc5: I32
L9:	loc6: I32
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(12)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: LdConst[13](u64: 13)
	11: Abort
B3:
	12: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	13: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	14: CopyLoc[2](Arg2: ID)
	15: Call position::borrow_position_info(&PositionManager, ID): &PositionInfo
	16: StLoc[7](loc4: &PositionInfo)
	17: CopyLoc[7](loc4: &PositionInfo)
	18: Call position::info_liquidity(&PositionInfo): u128
	19: LdU128(0)
	20: Neq
	21: BrFalse(42)
B4:
	22: MoveLoc[7](loc4: &PositionInfo)
	23: Call position::info_tick_range(&PositionInfo): I32 * I32
	24: StLoc[9](loc6: I32)
	25: StLoc[8](loc5: I32)
	26: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	27: FreezeRef
	28: MoveLoc[8](loc5: I32)
	29: MoveLoc[9](loc6: I32)
	30: Call get_fee_in_tick_range<Ty0, Ty1>(&Pool<Ty0, Ty1>, I32, I32): u128 * u128
	31: StLoc[6](loc3: u128)
	32: StLoc[5](loc2: u128)
	33: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	34: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	35: MoveLoc[2](Arg2: ID)
	36: MoveLoc[5](loc2: u128)
	37: MoveLoc[6](loc3: u128)
	38: Call position::update_fee(&mut PositionManager, ID, u128, u128): u64 * u64
	39: StLoc[4](loc1: u64)
	40: StLoc[3](loc0: u64)
	41: Branch(48)
B5:
	42: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	43: Pop
	44: MoveLoc[7](loc4: &PositionInfo)
	45: Call position::info_fee_owned(&PositionInfo): u64 * u64
	46: StLoc[4](loc1: u64)
	47: StLoc[3](loc0: u64)
B6:
	48: MoveLoc[3](loc0: u64)
	49: MoveLoc[4](loc1: u64)
	50: Ret
}

public calculate_and_update_points<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: ID, Arg3: &Clock): u128 {
L4:	loc0: u128
L5:	loc1: u128
L6:	loc2: &PositionInfo
L7:	loc3: I32
L8:	loc4: I32
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(14)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[3](Arg3: &Clock)
	11: Pop
	12: LdConst[13](u64: 13)
	13: Abort
B3:
	14: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	15: MutBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	16: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	17: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	18: ReadRef
	19: MoveLoc[3](Arg3: &Clock)
	20: Call clock::timestamp_ms(&Clock): u64
	21: LdU64(1000)
	22: Div
	23: Call rewarder::settle(&mut RewarderManager, u128, u64)
	24: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	25: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	26: CopyLoc[2](Arg2: ID)
	27: Call position::borrow_position_info(&PositionManager, ID): &PositionInfo
	28: StLoc[6](loc2: &PositionInfo)
	29: CopyLoc[6](loc2: &PositionInfo)
	30: Call position::info_liquidity(&PositionInfo): u128
	31: LdU128(0)
	32: Neq
	33: BrFalse(51)
B4:
	34: MoveLoc[6](loc2: &PositionInfo)
	35: Call position::info_tick_range(&PositionInfo): I32 * I32
	36: StLoc[8](loc4: I32)
	37: StLoc[7](loc3: I32)
	38: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	39: FreezeRef
	40: MoveLoc[7](loc3: I32)
	41: MoveLoc[8](loc4: I32)
	42: Call get_points_in_tick_range<Ty0, Ty1>(&Pool<Ty0, Ty1>, I32, I32): u128
	43: StLoc[5](loc1: u128)
	44: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	45: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	46: MoveLoc[2](Arg2: ID)
	47: MoveLoc[5](loc1: u128)
	48: Call position::update_points(&mut PositionManager, ID, u128): u128
	49: StLoc[4](loc0: u128)
	50: Branch(59)
B5:
	51: MoveLoc[6](loc2: &PositionInfo)
	52: Pop
	53: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	54: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	55: MoveLoc[2](Arg2: ID)
	56: Call position::borrow_position_info(&PositionManager, ID): &PositionInfo
	57: Call position::info_points_owned(&PositionInfo): u128
	58: StLoc[4](loc0: u128)
B6:
	59: MoveLoc[4](loc0: u128)
	60: Ret
}

public calculate_and_update_reward<Ty0, Ty1, Ty2>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: ID, Arg3: &Clock): u64 {
L4:	loc0: Option<u64>
L5:	loc1: vector<u64>
B0:
	0: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	2: Call rewarder::rewarder_index<Ty2>(&RewarderManager): Option<u64>
	3: StLoc[4](loc0: Option<u64>)
	4: ImmBorrowLoc[4](loc0: Option<u64>)
	5: Call option::is_some<u64>(&Option<u64>): bool
	6: BrFalse(8)
B1:
	7: Branch(16)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[3](Arg3: &Clock)
	11: Pop
	12: MoveLoc[0](Arg0: &GlobalConfig)
	13: Pop
	14: LdConst[17](u64: 17)
	15: Abort
B3:
	16: MoveLoc[0](Arg0: &GlobalConfig)
	17: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	18: MoveLoc[2](Arg2: ID)
	19: MoveLoc[3](Arg3: &Clock)
	20: Call calculate_and_update_rewards<Ty0, Ty1>(&GlobalConfig, &mut Pool<Ty0, Ty1>, ID, &Clock): vector<u64>
	21: StLoc[5](loc1: vector<u64>)
	22: ImmBorrowLoc[5](loc1: vector<u64>)
	23: MutBorrowLoc[4](loc0: Option<u64>)
	24: Call option::extract<u64>(&mut Option<u64>): u64
	25: VecImmBorrow(22)
	26: ReadRef
	27: Ret
}

public calculate_and_update_rewards<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: ID, Arg3: &Clock): vector<u64> {
L4:	loc0: vector<u64>
L5:	loc1: &PositionInfo
L6:	loc2: vector<u128>
L7:	loc3: I32
L8:	loc4: I32
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(14)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[3](Arg3: &Clock)
	11: Pop
	12: LdConst[13](u64: 13)
	13: Abort
B3:
	14: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	15: MutBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	16: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	17: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	18: ReadRef
	19: MoveLoc[3](Arg3: &Clock)
	20: Call clock::timestamp_ms(&Clock): u64
	21: LdU64(1000)
	22: Div
	23: Call rewarder::settle(&mut RewarderManager, u128, u64)
	24: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	25: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	26: CopyLoc[2](Arg2: ID)
	27: Call position::borrow_position_info(&PositionManager, ID): &PositionInfo
	28: StLoc[5](loc1: &PositionInfo)
	29: CopyLoc[5](loc1: &PositionInfo)
	30: Call position::info_liquidity(&PositionInfo): u128
	31: LdU128(0)
	32: Neq
	33: BrFalse(51)
B4:
	34: MoveLoc[5](loc1: &PositionInfo)
	35: Call position::info_tick_range(&PositionInfo): I32 * I32
	36: StLoc[8](loc4: I32)
	37: StLoc[7](loc3: I32)
	38: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	39: FreezeRef
	40: MoveLoc[7](loc3: I32)
	41: MoveLoc[8](loc4: I32)
	42: Call get_rewards_in_tick_range<Ty0, Ty1>(&Pool<Ty0, Ty1>, I32, I32): vector<u128>
	43: StLoc[6](loc2: vector<u128>)
	44: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	45: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	46: MoveLoc[2](Arg2: ID)
	47: MoveLoc[6](loc2: vector<u128>)
	48: Call position::update_rewards(&mut PositionManager, ID, vector<u128>): vector<u64>
	49: StLoc[4](loc0: vector<u64>)
	50: Branch(58)
B5:
	51: MoveLoc[5](loc1: &PositionInfo)
	52: Pop
	53: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	54: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	55: MoveLoc[2](Arg2: ID)
	56: Call position::rewards_amount_owned(&PositionManager, ID): vector<u64>
	57: StLoc[4](loc0: vector<u64>)
B6:
	58: MoveLoc[4](loc0: vector<u64>)
	59: Ret
}

public calculate_and_update_magma_distribution<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: ID): u64 {
L3:	loc0: u64
L4:	loc1: u128
L5:	loc2: &PositionInfo
L6:	loc3: I32
L7:	loc4: I32
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(12)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: LdConst[13](u64: 13)
	11: Abort
B3:
	12: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	13: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	14: CopyLoc[2](Arg2: ID)
	15: Call position::borrow_position_info(&PositionManager, ID): &PositionInfo
	16: StLoc[5](loc2: &PositionInfo)
	17: CopyLoc[5](loc2: &PositionInfo)
	18: Call position::info_liquidity(&PositionInfo): u128
	19: LdU128(0)
	20: Neq
	21: BrFalse(49)
B4:
	22: MoveLoc[5](loc2: &PositionInfo)
	23: Call position::info_tick_range(&PositionInfo): I32 * I32
	24: StLoc[7](loc4: I32)
	25: StLoc[6](loc3: I32)
	26: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	27: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	28: ReadRef
	29: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	30: ImmBorrowFieldGeneric[12](Pool.magma_distribution_growth_global: u128)
	31: ReadRef
	32: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	33: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	34: MoveLoc[6](loc3: I32)
	35: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	36: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	37: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	38: MoveLoc[7](loc4: I32)
	39: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	40: Call tick::get_magma_distribution_growth_in_range(I32, u128, Option<Tick>, Option<Tick>): u128
	41: StLoc[4](loc1: u128)
	42: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	43: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	44: MoveLoc[2](Arg2: ID)
	45: MoveLoc[4](loc1: u128)
	46: Call position::update_magma_distribution(&mut PositionManager, ID, u128): u64
	47: StLoc[3](loc0: u64)
	48: Branch(54)
B5:
	49: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	50: Pop
	51: MoveLoc[5](loc2: &PositionInfo)
	52: Call position::info_magma_distribution_owned(&PositionInfo): u64
	53: StLoc[3](loc0: u64)
B6:
	54: MoveLoc[3](loc0: u64)
	55: Ret
}

public calculate_swap_result<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &Pool<Ty0, Ty1>, Arg2: bool, Arg3: bool, Arg4: u64): CalculatedSwapResult {
L5:	loc0: vector<SwapStepResult>
L6:	loc1: u64
L7:	loc2: bool
L8:	loc3: u64
L9:	loc4: I128
L10:	loc5: I128
L11:	loc6: u64
L12:	loc7: u128
L13:	loc8: u128
L14:	loc9: u128
L15:	loc10: u64
L16:	loc11: CalculatedSwapResult
L17:	loc12: u128
L18:	loc13: u128
L19:	loc14: u64
L20:	loc15: u128
L21:	loc16: u64
L22:	loc17: OptionU64
L23:	loc18: u64
L24:	loc19: u64
L25:	loc20: OptionU64
L26:	loc21: u64
L27:	loc22: u64
L28:	loc23: u64
L29:	loc24: SwapStepResult
L30:	loc25: u128
L31:	loc26: SwapResult
L32:	loc27: &Tick
L33:	loc28: I128
L34:	loc29: I128
L35:	loc30: u128
L36:	loc31: u64
B0:
	0: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	2: ReadRef
	3: StLoc[20](loc15: u128)
	4: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	5: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	6: ReadRef
	7: StLoc[17](loc12: u128)
	8: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	9: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	10: ReadRef
	11: StLoc[18](loc13: u128)
	12: Call default_swap_result(): SwapResult
	13: StLoc[31](loc26: SwapResult)
	14: MoveLoc[4](Arg4: u64)
	15: StLoc[15](loc10: u64)
	16: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	17: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	18: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	19: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	20: ReadRef
	21: CopyLoc[2](Arg2: bool)
	22: Call tick::first_score_for_swap(&TickManager, I32, bool): OptionU64
	23: StLoc[22](loc17: OptionU64)
	24: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	25: ImmBorrowFieldGeneric[18](Pool.fee_rate: u64)
	26: ReadRef
	27: StLoc[11](loc6: u64)
	28: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	29: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	30: ReadRef
	31: StLoc[12](loc7: u128)
	32: VecPack(145, 0)
	33: StLoc[5](loc0: vector<SwapStepResult>)
	34: LdU64(0)
	35: LdU64(0)
	36: LdU64(0)
	37: MoveLoc[11](loc6: u64)
	38: LdU64(0)
	39: LdU64(0)
	40: LdU64(0)
	41: MoveLoc[12](loc7: u128)
	42: LdFalse
	43: MoveLoc[5](loc0: vector<SwapStepResult>)
	44: Pack[6](CalculatedSwapResult)
	45: StLoc[16](loc11: CalculatedSwapResult)
	46: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	47: ImmBorrowFieldGeneric[19](Pool.unstaked_liquidity_fee_rate: u64)
	48: ReadRef
	49: Call config::default_unstaked_fee_rate(): u64
	50: Eq
	51: BrFalse(56)
B1:
	52: CopyLoc[0](Arg0: &GlobalConfig)
	53: Call config::unstaked_liquidity_fee_rate(&GlobalConfig): u64
	54: StLoc[6](loc1: u64)
	55: Branch(60)
B2:
	56: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	57: ImmBorrowFieldGeneric[19](Pool.unstaked_liquidity_fee_rate: u64)
	58: ReadRef
	59: StLoc[6](loc1: u64)
B3:
	60: MoveLoc[6](loc1: u64)
	61: StLoc[36](loc31: u64)
	62: MoveLoc[0](Arg0: &GlobalConfig)
	63: Call config::protocol_fee_rate(&GlobalConfig): u64
	64: StLoc[24](loc19: u64)
B4:
	65: CopyLoc[15](loc10: u64)
	66: LdU64(0)
	67: Gt
	68: BrFalse(278)
B5:
	69: Branch(70)
B6:
	70: ImmBorrowLoc[22](loc17: OptionU64)
	71: Call option_u64::is_none(&OptionU64): bool
	72: BrFalse(80)
B7:
	73: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	74: Pop
	75: LdTrue
	76: MutBorrowLoc[16](loc11: CalculatedSwapResult)
	77: MutBorrowField[22](CalculatedSwapResult.is_exceed: bool)
	78: WriteRef
	79: Branch(278)
B8:
	80: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	81: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	82: ImmBorrowLoc[22](loc17: OptionU64)
	83: Call option_u64::borrow(&OptionU64): u64
	84: CopyLoc[2](Arg2: bool)
	85: Call tick::borrow_tick_for_swap(&TickManager, u64, bool): &Tick * OptionU64
	86: StLoc[25](loc20: OptionU64)
	87: StLoc[32](loc27: &Tick)
	88: MoveLoc[25](loc20: OptionU64)
	89: StLoc[22](loc17: OptionU64)
	90: CopyLoc[32](loc27: &Tick)
	91: Call tick::sqrt_price(&Tick): u128
	92: StLoc[35](loc30: u128)
	93: CopyLoc[20](loc15: u128)
	94: CopyLoc[35](loc30: u128)
	95: CopyLoc[17](loc12: u128)
	96: CopyLoc[15](loc10: u64)
	97: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	98: ImmBorrowFieldGeneric[18](Pool.fee_rate: u64)
	99: ReadRef
	100: CopyLoc[2](Arg2: bool)
	101: CopyLoc[3](Arg3: bool)
	102: Call clmm_math::compute_swap_step(u128, u128, u128, u64, u64, bool, bool): u64 * u64 * u128 * u64
	103: StLoc[28](loc23: u64)
	104: StLoc[30](loc25: u128)
	105: StLoc[27](loc22: u64)
	106: StLoc[26](loc21: u64)
	107: CopyLoc[26](loc21: u64)
	108: LdU64(0)
	109: Neq
	110: BrFalse(114)
B9:
	111: LdTrue
	112: StLoc[7](loc2: bool)
	113: Branch(118)
B10:
	114: CopyLoc[28](loc23: u64)
	115: LdU64(0)
	116: Neq
	117: StLoc[7](loc2: bool)
B11:
	118: MoveLoc[7](loc2: bool)
	119: BrFalse(164)
B12:
	120: CopyLoc[3](Arg3: bool)
	121: BrFalse(129)
B13:
	122: MoveLoc[15](loc10: u64)
	123: CopyLoc[26](loc21: u64)
	124: Call check_remainer_amount_sub(u64, u64): u64
	125: CopyLoc[28](loc23: u64)
	126: Call check_remainer_amount_sub(u64, u64): u64
	127: StLoc[8](loc3: u64)
	128: Branch(133)
B14:
	129: MoveLoc[15](loc10: u64)
	130: CopyLoc[27](loc22: u64)
	131: Call check_remainer_amount_sub(u64, u64): u64
	132: StLoc[8](loc3: u64)
B15:
	133: MoveLoc[8](loc3: u64)
	134: StLoc[15](loc10: u64)
	135: CopyLoc[28](loc23: u64)
	136: CopyLoc[24](loc19: u64)
	137: Call config::protocol_fee_rate_denom(): u64
	138: Call full_math_u64::mul_div_ceil(u64, u64, u64): u64
	139: StLoc[19](loc14: u64)
	140: CopyLoc[28](loc23: u64)
	141: CopyLoc[19](loc14: u64)
	142: Sub
	143: StLoc[23](loc18: u64)
	144: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	145: MoveLoc[23](loc18: u64)
	146: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	147: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	148: ReadRef
	149: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	150: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	151: ReadRef
	152: CopyLoc[36](loc31: u64)
	153: Call calculate_fees<Ty0, Ty1>(&Pool<Ty0, Ty1>, u64, u128, u128, u64): u128 * u64
	154: StLoc[21](loc16: u64)
	155: Pop
	156: MutBorrowLoc[31](loc26: SwapResult)
	157: CopyLoc[26](loc21: u64)
	158: CopyLoc[27](loc22: u64)
	159: CopyLoc[28](loc23: u64)
	160: MoveLoc[19](loc14: u64)
	161: LdU64(0)
	162: MoveLoc[21](loc16: u64)
	163: Call update_swap_result(&mut SwapResult, u64, u64, u64, u64, u64, u64)
B16:
	164: MoveLoc[20](loc15: u128)
	165: CopyLoc[35](loc30: u128)
	166: CopyLoc[17](loc12: u128)
	167: MoveLoc[26](loc21: u64)
	168: MoveLoc[27](loc22: u64)
	169: MoveLoc[28](loc23: u64)
	170: CopyLoc[15](loc10: u64)
	171: Pack[7](SwapStepResult)
	172: StLoc[29](loc24: SwapStepResult)
	173: MutBorrowLoc[16](loc11: CalculatedSwapResult)
	174: MutBorrowField[23](CalculatedSwapResult.step_results: vector<SwapStepResult>)
	175: MoveLoc[29](loc24: SwapStepResult)
	176: VecPushBack(145)
	177: CopyLoc[30](loc25: u128)
	178: CopyLoc[35](loc30: u128)
	179: Eq
	180: BrFalse(273)
B17:
	181: MoveLoc[35](loc30: u128)
	182: StLoc[20](loc15: u128)
	183: CopyLoc[2](Arg2: bool)
	184: BrFalse(194)
B18:
	185: CopyLoc[32](loc27: &Tick)
	186: Call tick::liquidity_net(&Tick): I128
	187: Call i128::neg(I128): I128
	188: MoveLoc[32](loc27: &Tick)
	189: Call tick::magma_distribution_staked_liquidity_net(&Tick): I128
	190: Call i128::neg(I128): I128
	191: StLoc[10](loc5: I128)
	192: StLoc[9](loc4: I128)
	193: Branch(200)
B19:
	194: CopyLoc[32](loc27: &Tick)
	195: Call tick::liquidity_net(&Tick): I128
	196: MoveLoc[32](loc27: &Tick)
	197: Call tick::magma_distribution_staked_liquidity_net(&Tick): I128
	198: StLoc[10](loc5: I128)
	199: StLoc[9](loc4: I128)
B20:
	200: MoveLoc[9](loc4: I128)
	201: MoveLoc[10](loc5: I128)
	202: StLoc[34](loc29: I128)
	203: StLoc[33](loc28: I128)
	204: CopyLoc[33](loc28: I128)
	205: Call i128::abs_u128(I128): u128
	206: StLoc[13](loc8: u128)
	207: CopyLoc[34](loc29: I128)
	208: Call i128::abs_u128(I128): u128
	209: StLoc[14](loc9: u128)
	210: MoveLoc[33](loc28: I128)
	211: Call i128::is_neg(I128): bool
	212: Not
	213: BrFalse(228)
B21:
	214: CopyLoc[17](loc12: u128)
	215: CopyLoc[13](loc8: u128)
	216: Call math_u128::add_check(u128, u128): bool
	217: BrFalse(219)
B22:
	218: Branch(223)
B23:
	219: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	220: Pop
	221: LdConst[1](u64: 1)
	222: Abort
B24:
	223: MoveLoc[17](loc12: u128)
	224: MoveLoc[13](loc8: u128)
	225: Add
	226: StLoc[17](loc12: u128)
	227: Branch(241)
B25:
	228: CopyLoc[17](loc12: u128)
	229: CopyLoc[13](loc8: u128)
	230: Ge
	231: BrFalse(233)
B26:
	232: Branch(237)
B27:
	233: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	234: Pop
	235: LdConst[1](u64: 1)
	236: Abort
B28:
	237: MoveLoc[17](loc12: u128)
	238: MoveLoc[13](loc8: u128)
	239: Sub
	240: StLoc[17](loc12: u128)
B29:
	241: MoveLoc[34](loc29: I128)
	242: Call i128::is_neg(I128): bool
	243: Not
	244: BrFalse(259)
B30:
	245: CopyLoc[18](loc13: u128)
	246: CopyLoc[14](loc9: u128)
	247: Call math_u128::add_check(u128, u128): bool
	248: BrFalse(250)
B31:
	249: Branch(254)
B32:
	250: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	251: Pop
	252: LdConst[1](u64: 1)
	253: Abort
B33:
	254: MoveLoc[18](loc13: u128)
	255: MoveLoc[14](loc9: u128)
	256: Add
	257: StLoc[18](loc13: u128)
	258: Branch(65)
B34:
	259: CopyLoc[18](loc13: u128)
	260: CopyLoc[14](loc9: u128)
	261: Ge
	262: BrFalse(264)
B35:
	263: Branch(268)
B36:
	264: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	265: Pop
	266: LdConst[1](u64: 1)
	267: Abort
B37:
	268: MoveLoc[18](loc13: u128)
	269: MoveLoc[14](loc9: u128)
	270: Sub
	271: StLoc[18](loc13: u128)
	272: Branch(65)
B38:
	273: MoveLoc[32](loc27: &Tick)
	274: Pop
	275: MoveLoc[30](loc25: u128)
	276: StLoc[20](loc15: u128)
	277: Branch(65)
B39:
	278: ImmBorrowLoc[31](loc26: SwapResult)
	279: ImmBorrowField[24](SwapResult.amount_in: u64)
	280: ReadRef
	281: MutBorrowLoc[16](loc11: CalculatedSwapResult)
	282: MutBorrowField[25](CalculatedSwapResult.amount_in: u64)
	283: WriteRef
	284: ImmBorrowLoc[31](loc26: SwapResult)
	285: ImmBorrowField[26](SwapResult.amount_out: u64)
	286: ReadRef
	287: MutBorrowLoc[16](loc11: CalculatedSwapResult)
	288: MutBorrowField[27](CalculatedSwapResult.amount_out: u64)
	289: WriteRef
	290: ImmBorrowLoc[31](loc26: SwapResult)
	291: ImmBorrowField[28](SwapResult.fee_amount: u64)
	292: ReadRef
	293: MutBorrowLoc[16](loc11: CalculatedSwapResult)
	294: MutBorrowField[29](CalculatedSwapResult.fee_amount: u64)
	295: WriteRef
	296: ImmBorrowLoc[31](loc26: SwapResult)
	297: ImmBorrowField[30](SwapResult.gauge_fee_amount: u64)
	298: ReadRef
	299: MutBorrowLoc[16](loc11: CalculatedSwapResult)
	300: MutBorrowField[31](CalculatedSwapResult.gauge_fee_amount: u64)
	301: WriteRef
	302: ImmBorrowLoc[31](loc26: SwapResult)
	303: ImmBorrowField[32](SwapResult.protocol_fee_amount: u64)
	304: ReadRef
	305: MutBorrowLoc[16](loc11: CalculatedSwapResult)
	306: MutBorrowField[33](CalculatedSwapResult.protocol_fee_amount: u64)
	307: WriteRef
	308: MoveLoc[20](loc15: u128)
	309: MutBorrowLoc[16](loc11: CalculatedSwapResult)
	310: MutBorrowField[34](CalculatedSwapResult.after_sqrt_price: u128)
	311: WriteRef
	312: MoveLoc[16](loc11: CalculatedSwapResult)
	313: Ret
}

public calculate_swap_result_with_partner<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &Pool<Ty0, Ty1>, Arg2: bool, Arg3: bool, Arg4: u64, Arg5: u64): CalculatedSwapResult {
L6:	loc0: vector<SwapStepResult>
L7:	loc1: u64
L8:	loc2: bool
L9:	loc3: u64
L10:	loc4: I128
L11:	loc5: I128
L12:	loc6: u64
L13:	loc7: u128
L14:	loc8: u128
L15:	loc9: u128
L16:	loc10: u64
L17:	loc11: CalculatedSwapResult
L18:	loc12: u128
L19:	loc13: u128
L20:	loc14: u128
L21:	loc15: u64
L22:	loc16: OptionU64
L23:	loc17: u64
L24:	loc18: u64
L25:	loc19: OptionU64
L26:	loc20: u64
L27:	loc21: u64
L28:	loc22: u64
L29:	loc23: u64
L30:	loc24: u64
L31:	loc25: SwapStepResult
L32:	loc26: u128
L33:	loc27: SwapResult
L34:	loc28: &Tick
L35:	loc29: I128
L36:	loc30: I128
L37:	loc31: u128
L38:	loc32: u64
B0:
	0: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	2: ReadRef
	3: StLoc[20](loc14: u128)
	4: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	5: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	6: ReadRef
	7: StLoc[18](loc12: u128)
	8: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	9: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	10: ReadRef
	11: StLoc[19](loc13: u128)
	12: Call default_swap_result(): SwapResult
	13: StLoc[33](loc27: SwapResult)
	14: MoveLoc[4](Arg4: u64)
	15: StLoc[16](loc10: u64)
	16: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	17: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	18: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	19: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	20: ReadRef
	21: CopyLoc[2](Arg2: bool)
	22: Call tick::first_score_for_swap(&TickManager, I32, bool): OptionU64
	23: StLoc[22](loc16: OptionU64)
	24: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	25: ImmBorrowFieldGeneric[18](Pool.fee_rate: u64)
	26: ReadRef
	27: StLoc[12](loc6: u64)
	28: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	29: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	30: ReadRef
	31: StLoc[13](loc7: u128)
	32: VecPack(145, 0)
	33: StLoc[6](loc0: vector<SwapStepResult>)
	34: LdU64(0)
	35: LdU64(0)
	36: LdU64(0)
	37: MoveLoc[12](loc6: u64)
	38: LdU64(0)
	39: LdU64(0)
	40: LdU64(0)
	41: MoveLoc[13](loc7: u128)
	42: LdFalse
	43: MoveLoc[6](loc0: vector<SwapStepResult>)
	44: Pack[6](CalculatedSwapResult)
	45: StLoc[17](loc11: CalculatedSwapResult)
	46: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	47: ImmBorrowFieldGeneric[19](Pool.unstaked_liquidity_fee_rate: u64)
	48: ReadRef
	49: Call config::default_unstaked_fee_rate(): u64
	50: Eq
	51: BrFalse(56)
B1:
	52: CopyLoc[0](Arg0: &GlobalConfig)
	53: Call config::unstaked_liquidity_fee_rate(&GlobalConfig): u64
	54: StLoc[7](loc1: u64)
	55: Branch(60)
B2:
	56: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	57: ImmBorrowFieldGeneric[19](Pool.unstaked_liquidity_fee_rate: u64)
	58: ReadRef
	59: StLoc[7](loc1: u64)
B3:
	60: MoveLoc[7](loc1: u64)
	61: StLoc[38](loc32: u64)
	62: MoveLoc[0](Arg0: &GlobalConfig)
	63: Call config::protocol_fee_rate(&GlobalConfig): u64
	64: StLoc[24](loc18: u64)
B4:
	65: CopyLoc[16](loc10: u64)
	66: LdU64(0)
	67: Gt
	68: BrFalse(299)
B5:
	69: Branch(70)
B6:
	70: ImmBorrowLoc[22](loc16: OptionU64)
	71: Call option_u64::is_none(&OptionU64): bool
	72: BrFalse(80)
B7:
	73: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	74: Pop
	75: LdTrue
	76: MutBorrowLoc[17](loc11: CalculatedSwapResult)
	77: MutBorrowField[22](CalculatedSwapResult.is_exceed: bool)
	78: WriteRef
	79: Branch(299)
B8:
	80: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	81: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	82: ImmBorrowLoc[22](loc16: OptionU64)
	83: Call option_u64::borrow(&OptionU64): u64
	84: CopyLoc[2](Arg2: bool)
	85: Call tick::borrow_tick_for_swap(&TickManager, u64, bool): &Tick * OptionU64
	86: StLoc[25](loc19: OptionU64)
	87: StLoc[34](loc28: &Tick)
	88: MoveLoc[25](loc19: OptionU64)
	89: StLoc[22](loc16: OptionU64)
	90: CopyLoc[34](loc28: &Tick)
	91: Call tick::sqrt_price(&Tick): u128
	92: StLoc[37](loc31: u128)
	93: CopyLoc[20](loc14: u128)
	94: CopyLoc[37](loc31: u128)
	95: CopyLoc[18](loc12: u128)
	96: CopyLoc[16](loc10: u64)
	97: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	98: ImmBorrowFieldGeneric[18](Pool.fee_rate: u64)
	99: ReadRef
	100: CopyLoc[2](Arg2: bool)
	101: CopyLoc[3](Arg3: bool)
	102: Call clmm_math::compute_swap_step(u128, u128, u128, u64, u64, bool, bool): u64 * u64 * u128 * u64
	103: StLoc[28](loc22: u64)
	104: StLoc[32](loc26: u128)
	105: StLoc[27](loc21: u64)
	106: StLoc[26](loc20: u64)
	107: CopyLoc[26](loc20: u64)
	108: LdU64(0)
	109: Neq
	110: BrFalse(114)
B9:
	111: LdTrue
	112: StLoc[8](loc2: bool)
	113: Branch(118)
B10:
	114: CopyLoc[28](loc22: u64)
	115: LdU64(0)
	116: Neq
	117: StLoc[8](loc2: bool)
B11:
	118: MoveLoc[8](loc2: bool)
	119: BrFalse(185)
B12:
	120: CopyLoc[3](Arg3: bool)
	121: BrFalse(129)
B13:
	122: MoveLoc[16](loc10: u64)
	123: CopyLoc[26](loc20: u64)
	124: Call check_remainer_amount_sub(u64, u64): u64
	125: CopyLoc[28](loc22: u64)
	126: Call check_remainer_amount_sub(u64, u64): u64
	127: StLoc[9](loc3: u64)
	128: Branch(133)
B14:
	129: MoveLoc[16](loc10: u64)
	130: CopyLoc[27](loc21: u64)
	131: Call check_remainer_amount_sub(u64, u64): u64
	132: StLoc[9](loc3: u64)
B15:
	133: MoveLoc[9](loc3: u64)
	134: StLoc[16](loc10: u64)
	135: CopyLoc[28](loc22: u64)
	136: CopyLoc[5](Arg5: u64)
	137: Call config::protocol_fee_rate_denom(): u64
	138: Call full_math_u64::mul_div_ceil(u64, u64, u64): u64
	139: StLoc[29](loc23: u64)
	140: CopyLoc[28](loc22: u64)
	141: CopyLoc[29](loc23: u64)
	142: Sub
	143: StLoc[23](loc17: u64)
	144: LdU64(0)
	145: StLoc[21](loc15: u64)
	146: LdU64(0)
	147: StLoc[30](loc24: u64)
	148: CopyLoc[23](loc17: u64)
	149: LdU64(0)
	150: Gt
	151: BrFalse(177)
B16:
	152: CopyLoc[23](loc17: u64)
	153: CopyLoc[24](loc18: u64)
	154: Call config::protocol_fee_rate_denom(): u64
	155: Call full_math_u64::mul_div_ceil(u64, u64, u64): u64
	156: StLoc[30](loc24: u64)
	157: MoveLoc[23](loc17: u64)
	158: CopyLoc[30](loc24: u64)
	159: Sub
	160: StLoc[23](loc17: u64)
	161: CopyLoc[23](loc17: u64)
	162: LdU64(0)
	163: Gt
	164: BrFalse(177)
B17:
	165: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	166: MoveLoc[23](loc17: u64)
	167: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	168: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	169: ReadRef
	170: CopyLoc[1](Arg1: &Pool<Ty0, Ty1>)
	171: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	172: ReadRef
	173: CopyLoc[38](loc32: u64)
	174: Call calculate_fees<Ty0, Ty1>(&Pool<Ty0, Ty1>, u64, u128, u128, u64): u128 * u64
	175: StLoc[21](loc15: u64)
	176: Pop
B18:
	177: MutBorrowLoc[33](loc27: SwapResult)
	178: CopyLoc[26](loc20: u64)
	179: CopyLoc[27](loc21: u64)
	180: CopyLoc[28](loc22: u64)
	181: MoveLoc[30](loc24: u64)
	182: MoveLoc[29](loc23: u64)
	183: MoveLoc[21](loc15: u64)
	184: Call update_swap_result(&mut SwapResult, u64, u64, u64, u64, u64, u64)
B19:
	185: MoveLoc[20](loc14: u128)
	186: CopyLoc[37](loc31: u128)
	187: CopyLoc[18](loc12: u128)
	188: MoveLoc[26](loc20: u64)
	189: MoveLoc[27](loc21: u64)
	190: MoveLoc[28](loc22: u64)
	191: CopyLoc[16](loc10: u64)
	192: Pack[7](SwapStepResult)
	193: StLoc[31](loc25: SwapStepResult)
	194: MutBorrowLoc[17](loc11: CalculatedSwapResult)
	195: MutBorrowField[23](CalculatedSwapResult.step_results: vector<SwapStepResult>)
	196: MoveLoc[31](loc25: SwapStepResult)
	197: VecPushBack(145)
	198: CopyLoc[32](loc26: u128)
	199: CopyLoc[37](loc31: u128)
	200: Eq
	201: BrFalse(294)
B20:
	202: MoveLoc[37](loc31: u128)
	203: StLoc[20](loc14: u128)
	204: CopyLoc[2](Arg2: bool)
	205: BrFalse(215)
B21:
	206: CopyLoc[34](loc28: &Tick)
	207: Call tick::liquidity_net(&Tick): I128
	208: Call i128::neg(I128): I128
	209: MoveLoc[34](loc28: &Tick)
	210: Call tick::magma_distribution_staked_liquidity_net(&Tick): I128
	211: Call i128::neg(I128): I128
	212: StLoc[11](loc5: I128)
	213: StLoc[10](loc4: I128)
	214: Branch(221)
B22:
	215: CopyLoc[34](loc28: &Tick)
	216: Call tick::liquidity_net(&Tick): I128
	217: MoveLoc[34](loc28: &Tick)
	218: Call tick::magma_distribution_staked_liquidity_net(&Tick): I128
	219: StLoc[11](loc5: I128)
	220: StLoc[10](loc4: I128)
B23:
	221: MoveLoc[10](loc4: I128)
	222: MoveLoc[11](loc5: I128)
	223: StLoc[36](loc30: I128)
	224: StLoc[35](loc29: I128)
	225: CopyLoc[35](loc29: I128)
	226: Call i128::abs_u128(I128): u128
	227: StLoc[14](loc8: u128)
	228: CopyLoc[36](loc30: I128)
	229: Call i128::abs_u128(I128): u128
	230: StLoc[15](loc9: u128)
	231: MoveLoc[35](loc29: I128)
	232: Call i128::is_neg(I128): bool
	233: Not
	234: BrFalse(249)
B24:
	235: CopyLoc[18](loc12: u128)
	236: CopyLoc[14](loc8: u128)
	237: Call math_u128::add_check(u128, u128): bool
	238: BrFalse(240)
B25:
	239: Branch(244)
B26:
	240: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	241: Pop
	242: LdConst[1](u64: 1)
	243: Abort
B27:
	244: MoveLoc[18](loc12: u128)
	245: MoveLoc[14](loc8: u128)
	246: Add
	247: StLoc[18](loc12: u128)
	248: Branch(262)
B28:
	249: CopyLoc[18](loc12: u128)
	250: CopyLoc[14](loc8: u128)
	251: Ge
	252: BrFalse(254)
B29:
	253: Branch(258)
B30:
	254: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	255: Pop
	256: LdConst[1](u64: 1)
	257: Abort
B31:
	258: MoveLoc[18](loc12: u128)
	259: MoveLoc[14](loc8: u128)
	260: Sub
	261: StLoc[18](loc12: u128)
B32:
	262: MoveLoc[36](loc30: I128)
	263: Call i128::is_neg(I128): bool
	264: Not
	265: BrFalse(280)
B33:
	266: CopyLoc[19](loc13: u128)
	267: CopyLoc[15](loc9: u128)
	268: Call math_u128::add_check(u128, u128): bool
	269: BrFalse(271)
B34:
	270: Branch(275)
B35:
	271: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	272: Pop
	273: LdConst[1](u64: 1)
	274: Abort
B36:
	275: MoveLoc[19](loc13: u128)
	276: MoveLoc[15](loc9: u128)
	277: Add
	278: StLoc[19](loc13: u128)
	279: Branch(65)
B37:
	280: CopyLoc[19](loc13: u128)
	281: CopyLoc[15](loc9: u128)
	282: Ge
	283: BrFalse(285)
B38:
	284: Branch(289)
B39:
	285: MoveLoc[1](Arg1: &Pool<Ty0, Ty1>)
	286: Pop
	287: LdConst[1](u64: 1)
	288: Abort
B40:
	289: MoveLoc[19](loc13: u128)
	290: MoveLoc[15](loc9: u128)
	291: Sub
	292: StLoc[19](loc13: u128)
	293: Branch(65)
B41:
	294: MoveLoc[34](loc28: &Tick)
	295: Pop
	296: MoveLoc[32](loc26: u128)
	297: StLoc[20](loc14: u128)
	298: Branch(65)
B42:
	299: ImmBorrowLoc[33](loc27: SwapResult)
	300: ImmBorrowField[24](SwapResult.amount_in: u64)
	301: ReadRef
	302: MutBorrowLoc[17](loc11: CalculatedSwapResult)
	303: MutBorrowField[25](CalculatedSwapResult.amount_in: u64)
	304: WriteRef
	305: ImmBorrowLoc[33](loc27: SwapResult)
	306: ImmBorrowField[26](SwapResult.amount_out: u64)
	307: ReadRef
	308: MutBorrowLoc[17](loc11: CalculatedSwapResult)
	309: MutBorrowField[27](CalculatedSwapResult.amount_out: u64)
	310: WriteRef
	311: ImmBorrowLoc[33](loc27: SwapResult)
	312: ImmBorrowField[28](SwapResult.fee_amount: u64)
	313: ReadRef
	314: MutBorrowLoc[17](loc11: CalculatedSwapResult)
	315: MutBorrowField[29](CalculatedSwapResult.fee_amount: u64)
	316: WriteRef
	317: ImmBorrowLoc[33](loc27: SwapResult)
	318: ImmBorrowField[30](SwapResult.gauge_fee_amount: u64)
	319: ReadRef
	320: MutBorrowLoc[17](loc11: CalculatedSwapResult)
	321: MutBorrowField[31](CalculatedSwapResult.gauge_fee_amount: u64)
	322: WriteRef
	323: ImmBorrowLoc[33](loc27: SwapResult)
	324: ImmBorrowField[32](SwapResult.protocol_fee_amount: u64)
	325: ReadRef
	326: MutBorrowLoc[17](loc11: CalculatedSwapResult)
	327: MutBorrowField[33](CalculatedSwapResult.protocol_fee_amount: u64)
	328: WriteRef
	329: ImmBorrowLoc[33](loc27: SwapResult)
	330: ImmBorrowField[35](SwapResult.ref_fee_amount: u64)
	331: ReadRef
	332: MutBorrowLoc[17](loc11: CalculatedSwapResult)
	333: MutBorrowField[36](CalculatedSwapResult.ref_fee_amount: u64)
	334: WriteRef
	335: MoveLoc[20](loc14: u128)
	336: MutBorrowLoc[17](loc11: CalculatedSwapResult)
	337: MutBorrowField[34](CalculatedSwapResult.after_sqrt_price: u128)
	338: WriteRef
	339: MoveLoc[17](loc11: CalculatedSwapResult)
	340: Ret
}

public calculate_swap_result_step_results(Arg0: &CalculatedSwapResult): &vector<SwapStepResult> {
B0:
	0: MoveLoc[0](Arg0: &CalculatedSwapResult)
	1: ImmBorrowField[23](CalculatedSwapResult.step_results: vector<SwapStepResult>)
	2: Ret
}

public calculated_swap_result_after_sqrt_price(Arg0: &CalculatedSwapResult): u128 {
B0:
	0: MoveLoc[0](Arg0: &CalculatedSwapResult)
	1: ImmBorrowField[34](CalculatedSwapResult.after_sqrt_price: u128)
	2: ReadRef
	3: Ret
}

public calculated_swap_result_amount_in(Arg0: &CalculatedSwapResult): u64 {
B0:
	0: MoveLoc[0](Arg0: &CalculatedSwapResult)
	1: ImmBorrowField[25](CalculatedSwapResult.amount_in: u64)
	2: ReadRef
	3: Ret
}

public calculated_swap_result_amount_out(Arg0: &CalculatedSwapResult): u64 {
B0:
	0: MoveLoc[0](Arg0: &CalculatedSwapResult)
	1: ImmBorrowField[27](CalculatedSwapResult.amount_out: u64)
	2: ReadRef
	3: Ret
}

public calculated_swap_result_fees_amount(Arg0: &CalculatedSwapResult): u64 * u64 * u64 * u64 {
B0:
	0: CopyLoc[0](Arg0: &CalculatedSwapResult)
	1: ImmBorrowField[29](CalculatedSwapResult.fee_amount: u64)
	2: ReadRef
	3: CopyLoc[0](Arg0: &CalculatedSwapResult)
	4: ImmBorrowField[36](CalculatedSwapResult.ref_fee_amount: u64)
	5: ReadRef
	6: CopyLoc[0](Arg0: &CalculatedSwapResult)
	7: ImmBorrowField[33](CalculatedSwapResult.protocol_fee_amount: u64)
	8: ReadRef
	9: MoveLoc[0](Arg0: &CalculatedSwapResult)
	10: ImmBorrowField[31](CalculatedSwapResult.gauge_fee_amount: u64)
	11: ReadRef
	12: Ret
}

public calculated_swap_result_is_exceed(Arg0: &CalculatedSwapResult): bool {
B0:
	0: MoveLoc[0](Arg0: &CalculatedSwapResult)
	1: ImmBorrowField[22](CalculatedSwapResult.is_exceed: bool)
	2: ReadRef
	3: Ret
}

public calculated_swap_result_step_swap_result(Arg0: &CalculatedSwapResult, Arg1: u64): &SwapStepResult {
B0:
	0: MoveLoc[0](Arg0: &CalculatedSwapResult)
	1: ImmBorrowField[23](CalculatedSwapResult.step_results: vector<SwapStepResult>)
	2: MoveLoc[1](Arg1: u64)
	3: VecImmBorrow(145)
	4: Ret
}

public calculated_swap_result_steps_length(Arg0: &CalculatedSwapResult): u64 {
B0:
	0: MoveLoc[0](Arg0: &CalculatedSwapResult)
	1: ImmBorrowField[23](CalculatedSwapResult.step_results: vector<SwapStepResult>)
	2: VecLen(145)
	3: Ret
}

check_remainer_amount_sub(Arg0: u64, Arg1: u64): u64 {
B0:
	0: CopyLoc[0](Arg0: u64)
	1: CopyLoc[1](Arg1: u64)
	2: Ge
	3: BrFalse(5)
B1:
	4: Branch(7)
B2:
	5: LdConst[5](u64: 5)
	6: Abort
B3:
	7: MoveLoc[0](Arg0: u64)
	8: MoveLoc[1](Arg1: u64)
	9: Sub
	10: Ret
}

public collect_fee<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &Position, Arg3: bool): Balance<Ty0> * Balance<Ty1> {
L4:	loc0: bool
L5:	loc1: u64
L6:	loc2: u64
L7:	loc3: u64
L8:	loc4: u64
L9:	loc5: u128
L10:	loc6: u128
L11:	loc7: ID
L12:	loc8: I32
L13:	loc9: I32
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(14)
B2:
	8: MoveLoc[2](Arg2: &Position)
	9: Pop
	10: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	11: Pop
	12: LdConst[13](u64: 13)
	13: Abort
B3:
	14: CopyLoc[2](Arg2: &Position)
	15: Call object::id<Position>(&Position): ID
	16: StLoc[11](loc7: ID)
	17: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	18: FreezeRef
	19: CopyLoc[11](loc7: ID)
	20: Call borrow_position_info<Ty0, Ty1>(&Pool<Ty0, Ty1>, ID): &PositionInfo
	21: Call position::is_staked(&PositionInfo): bool
	22: BrFalse(30)
B4:
	23: MoveLoc[2](Arg2: &Position)
	24: Pop
	25: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	26: Pop
	27: Call balance::zero<Ty0>(): Balance<Ty0>
	28: Call balance::zero<Ty1>(): Balance<Ty1>
	29: Ret
B5:
	30: CopyLoc[2](Arg2: &Position)
	31: Call position::tick_range(&Position): I32 * I32
	32: StLoc[13](loc9: I32)
	33: StLoc[12](loc8: I32)
	34: MoveLoc[3](Arg3: bool)
	35: BrFalse(42)
B6:
	36: MoveLoc[2](Arg2: &Position)
	37: Call position::liquidity(&Position): u128
	38: LdU128(0)
	39: Neq
	40: StLoc[4](loc0: bool)
	41: Branch(46)
B7:
	42: MoveLoc[2](Arg2: &Position)
	43: Pop
	44: LdFalse
	45: StLoc[4](loc0: bool)
B8:
	46: MoveLoc[4](loc0: bool)
	47: BrFalse(64)
B9:
	48: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	49: FreezeRef
	50: MoveLoc[12](loc8: I32)
	51: MoveLoc[13](loc9: I32)
	52: Call get_fee_in_tick_range<Ty0, Ty1>(&Pool<Ty0, Ty1>, I32, I32): u128 * u128
	53: StLoc[10](loc6: u128)
	54: StLoc[9](loc5: u128)
	55: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	56: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	57: CopyLoc[11](loc7: ID)
	58: MoveLoc[9](loc5: u128)
	59: MoveLoc[10](loc6: u128)
	60: Call position::update_and_reset_fee(&mut PositionManager, ID, u128, u128): u64 * u64
	61: StLoc[6](loc2: u64)
	62: StLoc[5](loc1: u64)
	63: Branch(70)
B10:
	64: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	65: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	66: CopyLoc[11](loc7: ID)
	67: Call position::reset_fee(&mut PositionManager, ID): u64 * u64
	68: StLoc[6](loc2: u64)
	69: StLoc[5](loc1: u64)
B11:
	70: MoveLoc[5](loc1: u64)
	71: MoveLoc[6](loc2: u64)
	72: StLoc[8](loc4: u64)
	73: StLoc[7](loc3: u64)
	74: MoveLoc[11](loc7: ID)
	75: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	76: FreezeRef
	77: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	78: CopyLoc[7](loc3: u64)
	79: CopyLoc[8](loc4: u64)
	80: Pack[14](CollectFeeEvent)
	81: Call event::emit<CollectFeeEvent>(CollectFeeEvent)
	82: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	83: MutBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	84: MoveLoc[7](loc3: u64)
	85: Call balance::split<Ty0>(&mut Balance<Ty0>, u64): Balance<Ty0>
	86: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	87: MutBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	88: MoveLoc[8](loc4: u64)
	89: Call balance::split<Ty1>(&mut Balance<Ty1>, u64): Balance<Ty1>
	90: Ret
}

public collect_protocol_fee<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &mut TxContext): Balance<Ty0> * Balance<Ty1> {
L3:	loc0: u64
L4:	loc1: u64
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(16)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[2](Arg2: &mut TxContext)
	11: Pop
	12: MoveLoc[0](Arg0: &GlobalConfig)
	13: Pop
	14: LdConst[13](u64: 13)
	15: Abort
B3:
	16: MoveLoc[0](Arg0: &GlobalConfig)
	17: MoveLoc[2](Arg2: &mut TxContext)
	18: FreezeRef
	19: Call tx_context::sender(&TxContext): address
	20: Call config::check_protocol_fee_claim_role(&GlobalConfig, address)
	21: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	22: ImmBorrowFieldGeneric[20](Pool.fee_protocol_coin_a: u64)
	23: ReadRef
	24: StLoc[3](loc0: u64)
	25: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	26: ImmBorrowFieldGeneric[21](Pool.fee_protocol_coin_b: u64)
	27: ReadRef
	28: StLoc[4](loc1: u64)
	29: LdU64(0)
	30: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	31: MutBorrowFieldGeneric[20](Pool.fee_protocol_coin_a: u64)
	32: WriteRef
	33: LdU64(0)
	34: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	35: MutBorrowFieldGeneric[21](Pool.fee_protocol_coin_b: u64)
	36: WriteRef
	37: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	38: FreezeRef
	39: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	40: CopyLoc[3](loc0: u64)
	41: CopyLoc[4](loc1: u64)
	42: Pack[13](CollectProtocolFeeEvent)
	43: Call event::emit<CollectProtocolFeeEvent>(CollectProtocolFeeEvent)
	44: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	45: MutBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	46: MoveLoc[3](loc0: u64)
	47: Call balance::split<Ty0>(&mut Balance<Ty0>, u64): Balance<Ty0>
	48: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	49: MutBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	50: MoveLoc[4](loc1: u64)
	51: Call balance::split<Ty1>(&mut Balance<Ty1>, u64): Balance<Ty1>
	52: Ret
}

public collect_reward<Ty0, Ty1, Ty2>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &Position, Arg3: &mut RewarderGlobalVault, Arg4: bool, Arg5: &Clock): Balance<Ty2> {
L6:	loc0: bool
L7:	loc1: bool
L8:	loc2: u64
L9:	loc3: u64
L10:	loc4: Option<u64>
L11:	loc5: ID
L12:	loc6: u64
L13:	loc7: vector<u128>
L14:	loc8: I32
L15:	loc9: I32
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(18)
B2:
	8: MoveLoc[3](Arg3: &mut RewarderGlobalVault)
	9: Pop
	10: MoveLoc[2](Arg2: &Position)
	11: Pop
	12: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	13: Pop
	14: MoveLoc[5](Arg5: &Clock)
	15: Pop
	16: LdConst[13](u64: 13)
	17: Abort
B3:
	18: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	19: MutBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	20: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	21: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	22: ReadRef
	23: MoveLoc[5](Arg5: &Clock)
	24: Call clock::timestamp_ms(&Clock): u64
	25: LdU64(1000)
	26: Div
	27: Call rewarder::settle(&mut RewarderManager, u128, u64)
	28: CopyLoc[2](Arg2: &Position)
	29: Call object::id<Position>(&Position): ID
	30: StLoc[11](loc5: ID)
	31: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	32: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	33: Call rewarder::rewarder_index<Ty2>(&RewarderManager): Option<u64>
	34: StLoc[10](loc4: Option<u64>)
	35: ImmBorrowLoc[10](loc4: Option<u64>)
	36: Call option::is_some<u64>(&Option<u64>): bool
	37: BrFalse(39)
B4:
	38: Branch(47)
B5:
	39: MoveLoc[3](Arg3: &mut RewarderGlobalVault)
	40: Pop
	41: MoveLoc[2](Arg2: &Position)
	42: Pop
	43: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	44: Pop
	45: LdConst[17](u64: 17)
	46: Abort
B6:
	47: MutBorrowLoc[10](loc4: Option<u64>)
	48: Call option::extract<u64>(&mut Option<u64>): u64
	49: StLoc[12](loc6: u64)
	50: MoveLoc[4](Arg4: bool)
	51: BrFalse(58)
B7:
	52: CopyLoc[2](Arg2: &Position)
	53: Call position::liquidity(&Position): u128
	54: LdU128(0)
	55: Neq
	56: StLoc[7](loc1: bool)
	57: Branch(60)
B8:
	58: LdFalse
	59: StLoc[7](loc1: bool)
B9:
	60: MoveLoc[7](loc1: bool)
	61: BrFalse(65)
B10:
	62: LdTrue
	63: StLoc[6](loc0: bool)
	64: Branch(72)
B11:
	65: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	66: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	67: CopyLoc[11](loc5: ID)
	68: Call position::inited_rewards_count(&PositionManager, ID): u64
	69: CopyLoc[12](loc6: u64)
	70: Le
	71: StLoc[6](loc0: bool)
B12:
	72: MoveLoc[6](loc0: bool)
	73: BrFalse(92)
B13:
	74: MoveLoc[2](Arg2: &Position)
	75: Call position::tick_range(&Position): I32 * I32
	76: StLoc[15](loc9: I32)
	77: StLoc[14](loc8: I32)
	78: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	79: FreezeRef
	80: MoveLoc[14](loc8: I32)
	81: MoveLoc[15](loc9: I32)
	82: Call get_rewards_in_tick_range<Ty0, Ty1>(&Pool<Ty0, Ty1>, I32, I32): vector<u128>
	83: StLoc[13](loc7: vector<u128>)
	84: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	85: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	86: CopyLoc[11](loc5: ID)
	87: MoveLoc[13](loc7: vector<u128>)
	88: MoveLoc[12](loc6: u64)
	89: Call position::update_and_reset_rewards(&mut PositionManager, ID, vector<u128>, u64): u64
	90: StLoc[8](loc2: u64)
	91: Branch(100)
B14:
	92: MoveLoc[2](Arg2: &Position)
	93: Pop
	94: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	95: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	96: CopyLoc[11](loc5: ID)
	97: MoveLoc[12](loc6: u64)
	98: Call position::reset_rewarder(&mut PositionManager, ID, u64): u64
	99: StLoc[8](loc2: u64)
B15:
	100: MoveLoc[8](loc2: u64)
	101: StLoc[9](loc3: u64)
	102: MoveLoc[11](loc5: ID)
	103: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	104: FreezeRef
	105: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	106: CopyLoc[9](loc3: u64)
	107: Pack[18](CollectRewardEvent)
	108: Call event::emit<CollectRewardEvent>(CollectRewardEvent)
	109: MoveLoc[3](Arg3: &mut RewarderGlobalVault)
	110: MoveLoc[9](loc3: u64)
	111: Call rewarder::withdraw_reward<Ty2>(&mut RewarderGlobalVault, u64): Balance<Ty2>
	112: Ret
}

public current_sqrt_price<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u128 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	2: ReadRef
	3: Ret
}

public current_tick_index<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): I32 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	2: ReadRef
	3: Ret
}

default_swap_result(): SwapResult {
B0:
	0: LdU64(0)
	1: LdU64(0)
	2: LdU64(0)
	3: LdU64(0)
	4: LdU64(0)
	5: LdU64(0)
	6: LdU64(0)
	7: Pack[3](SwapResult)
	8: Ret
}

public fee_rate<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u64 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[18](Pool.fee_rate: u64)
	2: ReadRef
	3: Ret
}

public fees_growth_global<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u128 * u128 {
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[10](Pool.fee_growth_global_a: u128)
	2: ReadRef
	3: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	4: ImmBorrowFieldGeneric[11](Pool.fee_growth_global_b: u128)
	5: ReadRef
	6: Ret
}

public flash_swap<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: bool, Arg3: bool, Arg4: u64, Arg5: u128, Arg6: &Clock): Balance<Ty0> * Balance<Ty1> * FlashSwapReceipt<Ty0, Ty1> {
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(16)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[6](Arg6: &Clock)
	11: Pop
	12: MoveLoc[0](Arg0: &GlobalConfig)
	13: Pop
	14: LdConst[13](u64: 13)
	15: Abort
B3:
	16: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	17: MoveLoc[0](Arg0: &GlobalConfig)
	18: LdConst[24](address: 0x00..)
	19: Call object::id_from_address(address): ID
	20: LdU64(0)
	21: MoveLoc[2](Arg2: bool)
	22: MoveLoc[3](Arg3: bool)
	23: MoveLoc[4](Arg4: u64)
	24: MoveLoc[5](Arg5: u128)
	25: MoveLoc[6](Arg6: &Clock)
	26: Call flash_swap_internal<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, &GlobalConfig, ID, u64, bool, bool, u64, u128, &Clock): Balance<Ty0> * Balance<Ty1> * FlashSwapReceipt<Ty0, Ty1>
	27: Ret
}

flash_swap_internal<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &GlobalConfig, Arg2: ID, Arg3: u64, Arg4: bool, Arg5: bool, Arg6: u64, Arg7: u128, Arg8: &Clock): Balance<Ty0> * Balance<Ty1> * FlashSwapReceipt<Ty0, Ty1> {
L9:	loc0: bool
L10:	loc1: Balance<Ty1>
L11:	loc2: bool
L12:	loc3: ID
L13:	loc4: ID
L14:	loc5: u64
L15:	loc6: u64
L16:	loc7: u64
L17:	loc8: u64
L18:	loc9: u64
L19:	loc10: u64
L20:	loc11: bool
L21:	loc12: u64
L22:	loc13: u64
L23:	loc14: u128
L24:	loc15: u128
L25:	loc16: u64
L26:	loc17: u64
L27:	loc18: u64
L28:	loc19: u128
L29:	loc20: bool
L30:	loc21: bool
L31:	loc22: &mut Pool<Ty0, Ty1>
L32:	loc23: Balance<Ty0>
L33:	loc24: Balance<Ty0>
L34:	loc25: Balance<Ty1>
L35:	loc26: u64
L36:	loc27: FlashSwapReceipt<Ty0, Ty1>
L37:	loc28: SwapResult
B0:
	0: CopyLoc[6](Arg6: u64)
	1: LdU64(0)
	2: Gt
	3: BrFalse(5)
B1:
	4: Branch(13)
B2:
	5: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	6: Pop
	7: MoveLoc[8](Arg8: &Clock)
	8: Pop
	9: MoveLoc[1](Arg1: &GlobalConfig)
	10: Pop
	11: LdConst[0](u64: 0)
	12: Abort
B3:
	13: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	14: MutBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	15: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	16: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	17: ReadRef
	18: CopyLoc[8](Arg8: &Clock)
	19: Call clock::timestamp_ms(&Clock): u64
	20: LdU64(1000)
	21: Div
	22: Call rewarder::settle(&mut RewarderManager, u128, u64)
	23: CopyLoc[4](Arg4: bool)
	24: BrFalse(49)
B4:
	25: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	26: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	27: ReadRef
	28: CopyLoc[7](Arg7: u128)
	29: Gt
	30: BrFalse(36)
B5:
	31: CopyLoc[7](Arg7: u128)
	32: Call tick_math::min_sqrt_price(): u128
	33: Ge
	34: StLoc[9](loc0: bool)
	35: Branch(38)
B6:
	36: LdFalse
	37: StLoc[9](loc0: bool)
B7:
	38: MoveLoc[9](loc0: bool)
	39: BrFalse(41)
B8:
	40: Branch(73)
B9:
	41: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	42: Pop
	43: MoveLoc[8](Arg8: &Clock)
	44: Pop
	45: MoveLoc[1](Arg1: &GlobalConfig)
	46: Pop
	47: LdConst[11](u64: 11)
	48: Abort
B10:
	49: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	50: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	51: ReadRef
	52: CopyLoc[7](Arg7: u128)
	53: Lt
	54: BrFalse(60)
B11:
	55: CopyLoc[7](Arg7: u128)
	56: Call tick_math::max_sqrt_price(): u128
	57: Le
	58: StLoc[20](loc11: bool)
	59: Branch(62)
B12:
	60: LdFalse
	61: StLoc[20](loc11: bool)
B13:
	62: MoveLoc[20](loc11: bool)
	63: BrFalse(65)
B14:
	64: Branch(73)
B15:
	65: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	66: Pop
	67: MoveLoc[8](Arg8: &Clock)
	68: Pop
	69: MoveLoc[1](Arg1: &GlobalConfig)
	70: Pop
	71: LdConst[11](u64: 11)
	72: Abort
B16:
	73: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	74: ImmBorrowFieldGeneric[19](Pool.unstaked_liquidity_fee_rate: u64)
	75: ReadRef
	76: StLoc[35](loc26: u64)
	77: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	78: StLoc[31](loc22: &mut Pool<Ty0, Ty1>)
	79: CopyLoc[4](Arg4: bool)
	80: StLoc[30](loc21: bool)
	81: MoveLoc[5](Arg5: bool)
	82: StLoc[29](loc20: bool)
	83: MoveLoc[7](Arg7: u128)
	84: StLoc[28](loc19: u128)
	85: MoveLoc[6](Arg6: u64)
	86: StLoc[27](loc18: u64)
	87: CopyLoc[35](loc26: u64)
	88: Call config::default_unstaked_fee_rate(): u64
	89: Eq
	90: BrFalse(95)
B17:
	91: CopyLoc[1](Arg1: &GlobalConfig)
	92: Call config::unstaked_liquidity_fee_rate(&GlobalConfig): u64
	93: StLoc[26](loc17: u64)
	94: Branch(97)
B18:
	95: MoveLoc[35](loc26: u64)
	96: StLoc[26](loc17: u64)
B19:
	97: MoveLoc[31](loc22: &mut Pool<Ty0, Ty1>)
	98: MoveLoc[30](loc21: bool)
	99: MoveLoc[29](loc20: bool)
	100: MoveLoc[28](loc19: u128)
	101: MoveLoc[27](loc18: u64)
	102: MoveLoc[26](loc17: u64)
	103: MoveLoc[1](Arg1: &GlobalConfig)
	104: Call config::protocol_fee_rate(&GlobalConfig): u64
	105: MoveLoc[3](Arg3: u64)
	106: MoveLoc[8](Arg8: &Clock)
	107: Call swap_in_pool<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, bool, bool, u128, u64, u64, u64, u64, &Clock): SwapResult
	108: StLoc[37](loc28: SwapResult)
	109: ImmBorrowLoc[37](loc28: SwapResult)
	110: ImmBorrowField[26](SwapResult.amount_out: u64)
	111: ReadRef
	112: LdU64(0)
	113: Gt
	114: BrFalse(116)
B20:
	115: Branch(120)
B21:
	116: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	117: Pop
	118: LdConst[18](u64: 18)
	119: Abort
B22:
	120: CopyLoc[4](Arg4: bool)
	121: BrFalse(132)
B23:
	122: Call balance::zero<Ty0>(): Balance<Ty0>
	123: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	124: MutBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	125: ImmBorrowLoc[37](loc28: SwapResult)
	126: ImmBorrowField[26](SwapResult.amount_out: u64)
	127: ReadRef
	128: Call balance::split<Ty1>(&mut Balance<Ty1>, u64): Balance<Ty1>
	129: StLoc[10](loc1: Balance<Ty1>)
	130: StLoc[32](loc23: Balance<Ty0>)
	131: Branch(141)
B24:
	132: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	133: MutBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	134: ImmBorrowLoc[37](loc28: SwapResult)
	135: ImmBorrowField[26](SwapResult.amount_out: u64)
	136: ReadRef
	137: Call balance::split<Ty0>(&mut Balance<Ty0>, u64): Balance<Ty0>
	138: Call balance::zero<Ty1>(): Balance<Ty1>
	139: StLoc[10](loc1: Balance<Ty1>)
	140: StLoc[32](loc23: Balance<Ty0>)
B25:
	141: MoveLoc[32](loc23: Balance<Ty0>)
	142: MoveLoc[10](loc1: Balance<Ty1>)
	143: StLoc[34](loc25: Balance<Ty1>)
	144: StLoc[33](loc24: Balance<Ty0>)
	145: CopyLoc[4](Arg4: bool)
	146: StLoc[11](loc2: bool)
	147: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	148: FreezeRef
	149: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	150: StLoc[12](loc3: ID)
	151: CopyLoc[2](Arg2: ID)
	152: StLoc[13](loc4: ID)
	153: ImmBorrowLoc[37](loc28: SwapResult)
	154: ImmBorrowField[24](SwapResult.amount_in: u64)
	155: ReadRef
	156: ImmBorrowLoc[37](loc28: SwapResult)
	157: ImmBorrowField[28](SwapResult.fee_amount: u64)
	158: ReadRef
	159: Add
	160: StLoc[14](loc5: u64)
	161: ImmBorrowLoc[37](loc28: SwapResult)
	162: ImmBorrowField[26](SwapResult.amount_out: u64)
	163: ReadRef
	164: StLoc[15](loc6: u64)
	165: ImmBorrowLoc[37](loc28: SwapResult)
	166: ImmBorrowField[35](SwapResult.ref_fee_amount: u64)
	167: ReadRef
	168: StLoc[16](loc7: u64)
	169: ImmBorrowLoc[37](loc28: SwapResult)
	170: ImmBorrowField[28](SwapResult.fee_amount: u64)
	171: ReadRef
	172: StLoc[17](loc8: u64)
	173: ImmBorrowLoc[37](loc28: SwapResult)
	174: ImmBorrowField[30](SwapResult.gauge_fee_amount: u64)
	175: ReadRef
	176: StLoc[18](loc9: u64)
	177: ImmBorrowLoc[37](loc28: SwapResult)
	178: ImmBorrowField[32](SwapResult.protocol_fee_amount: u64)
	179: ReadRef
	180: StLoc[19](loc10: u64)
	181: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	182: ImmBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	183: Call balance::value<Ty0>(&Balance<Ty0>): u64
	184: StLoc[21](loc12: u64)
	185: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	186: ImmBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	187: Call balance::value<Ty1>(&Balance<Ty1>): u64
	188: StLoc[22](loc13: u64)
	189: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	190: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	191: ReadRef
	192: StLoc[23](loc14: u128)
	193: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	194: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	195: ReadRef
	196: StLoc[24](loc15: u128)
	197: ImmBorrowLoc[37](loc28: SwapResult)
	198: ImmBorrowField[39](SwapResult.steps: u64)
	199: ReadRef
	200: StLoc[25](loc16: u64)
	201: MoveLoc[11](loc2: bool)
	202: MoveLoc[12](loc3: ID)
	203: MoveLoc[13](loc4: ID)
	204: MoveLoc[14](loc5: u64)
	205: MoveLoc[15](loc6: u64)
	206: MoveLoc[18](loc9: u64)
	207: MoveLoc[19](loc10: u64)
	208: MoveLoc[16](loc7: u64)
	209: MoveLoc[17](loc8: u64)
	210: MoveLoc[21](loc12: u64)
	211: MoveLoc[22](loc13: u64)
	212: MoveLoc[23](loc14: u128)
	213: MoveLoc[24](loc15: u128)
	214: MoveLoc[25](loc16: u64)
	215: Pack[12](SwapEvent)
	216: Call event::emit<SwapEvent>(SwapEvent)
	217: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	218: FreezeRef
	219: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	220: MoveLoc[4](Arg4: bool)
	221: MoveLoc[2](Arg2: ID)
	222: ImmBorrowLoc[37](loc28: SwapResult)
	223: ImmBorrowField[24](SwapResult.amount_in: u64)
	224: ReadRef
	225: ImmBorrowLoc[37](loc28: SwapResult)
	226: ImmBorrowField[28](SwapResult.fee_amount: u64)
	227: ReadRef
	228: Add
	229: ImmBorrowLoc[37](loc28: SwapResult)
	230: ImmBorrowField[28](SwapResult.fee_amount: u64)
	231: ReadRef
	232: ImmBorrowLoc[37](loc28: SwapResult)
	233: ImmBorrowField[32](SwapResult.protocol_fee_amount: u64)
	234: ReadRef
	235: ImmBorrowLoc[37](loc28: SwapResult)
	236: ImmBorrowField[35](SwapResult.ref_fee_amount: u64)
	237: ReadRef
	238: ImmBorrowLoc[37](loc28: SwapResult)
	239: ImmBorrowField[30](SwapResult.gauge_fee_amount: u64)
	240: ReadRef
	241: PackGeneric[2](FlashSwapReceipt<Ty0, Ty1>)
	242: StLoc[36](loc27: FlashSwapReceipt<Ty0, Ty1>)
	243: MoveLoc[33](loc24: Balance<Ty0>)
	244: MoveLoc[34](loc25: Balance<Ty1>)
	245: MoveLoc[36](loc27: FlashSwapReceipt<Ty0, Ty1>)
	246: Ret
}

public flash_swap_with_partner<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &Partner, Arg3: bool, Arg4: bool, Arg5: u64, Arg6: u128, Arg7: &Clock): Balance<Ty0> * Balance<Ty1> * FlashSwapReceipt<Ty0, Ty1> {
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(18)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[2](Arg2: &Partner)
	11: Pop
	12: MoveLoc[7](Arg7: &Clock)
	13: Pop
	14: MoveLoc[0](Arg0: &GlobalConfig)
	15: Pop
	16: LdConst[13](u64: 13)
	17: Abort
B3:
	18: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	19: MoveLoc[0](Arg0: &GlobalConfig)
	20: CopyLoc[2](Arg2: &Partner)
	21: Call object::id<Partner>(&Partner): ID
	22: MoveLoc[2](Arg2: &Partner)
	23: CopyLoc[7](Arg7: &Clock)
	24: Call clock::timestamp_ms(&Clock): u64
	25: LdU64(1000)
	26: Div
	27: Call partner::current_ref_fee_rate(&Partner, u64): u64
	28: MoveLoc[3](Arg3: bool)
	29: MoveLoc[4](Arg4: bool)
	30: MoveLoc[5](Arg5: u64)
	31: MoveLoc[6](Arg6: u128)
	32: MoveLoc[7](Arg7: &Clock)
	33: Call flash_swap_internal<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, &GlobalConfig, ID, u64, bool, bool, u64, u128, &Clock): Balance<Ty0> * Balance<Ty1> * FlashSwapReceipt<Ty0, Ty1>
	34: Ret
}

public get_fee_in_tick_range<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: I32, Arg2: I32): u128 * u128 {
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	2: ReadRef
	3: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	4: ImmBorrowFieldGeneric[10](Pool.fee_growth_global_a: u128)
	5: ReadRef
	6: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	7: ImmBorrowFieldGeneric[11](Pool.fee_growth_global_b: u128)
	8: ReadRef
	9: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	10: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	11: MoveLoc[1](Arg1: I32)
	12: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	13: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	14: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	15: MoveLoc[2](Arg2: I32)
	16: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	17: Call tick::get_fee_in_range(I32, u128, u128, Option<Tick>, Option<Tick>): u128 * u128
	18: Ret
}

public get_all_growths_in_tick_range<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: I32, Arg2: I32): u128 * u128 * vector<u128> * u128 * u128 {
L3:	loc0: Option<Tick>
L4:	loc1: Option<Tick>
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	2: MoveLoc[1](Arg1: I32)
	3: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	4: StLoc[3](loc0: Option<Tick>)
	5: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	6: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	7: MoveLoc[2](Arg2: I32)
	8: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	9: StLoc[4](loc1: Option<Tick>)
	10: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	11: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	12: ReadRef
	13: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	14: ImmBorrowFieldGeneric[10](Pool.fee_growth_global_a: u128)
	15: ReadRef
	16: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	17: ImmBorrowFieldGeneric[11](Pool.fee_growth_global_b: u128)
	18: ReadRef
	19: CopyLoc[3](loc0: Option<Tick>)
	20: CopyLoc[4](loc1: Option<Tick>)
	21: Call tick::get_fee_in_range(I32, u128, u128, Option<Tick>, Option<Tick>): u128 * u128
	22: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	23: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	24: ReadRef
	25: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	26: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	27: Call rewarder::rewards_growth_global(&RewarderManager): vector<u128>
	28: CopyLoc[3](loc0: Option<Tick>)
	29: CopyLoc[4](loc1: Option<Tick>)
	30: Call tick::get_rewards_in_range(I32, vector<u128>, Option<Tick>, Option<Tick>): vector<u128>
	31: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	32: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	33: ReadRef
	34: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	35: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	36: Call rewarder::points_growth_global(&RewarderManager): u128
	37: CopyLoc[3](loc0: Option<Tick>)
	38: CopyLoc[4](loc1: Option<Tick>)
	39: Call tick::get_points_in_range(I32, u128, Option<Tick>, Option<Tick>): u128
	40: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	41: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	42: ReadRef
	43: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	44: ImmBorrowFieldGeneric[12](Pool.magma_distribution_growth_global: u128)
	45: ReadRef
	46: MoveLoc[3](loc0: Option<Tick>)
	47: MoveLoc[4](loc1: Option<Tick>)
	48: Call tick::get_magma_distribution_growth_in_range(I32, u128, Option<Tick>, Option<Tick>): u128
	49: Ret
}

public get_liquidity_from_amount(Arg0: I32, Arg1: I32, Arg2: I32, Arg3: u128, Arg4: u64, Arg5: bool): u128 * u64 * u64 {
L6:	loc0: u128
L7:	loc1: u64
L8:	loc2: u64
L9:	loc3: u128
L10:	loc4: u64
L11:	loc5: u64
L12:	loc6: u128
L13:	loc7: u64
L14:	loc8: u64
L15:	loc9: u64
L16:	loc10: u64
L17:	loc11: u128
L18:	loc12: u128
B0:
	0: MoveLoc[5](Arg5: bool)
	1: BrFalse(53)
B1:
	2: CopyLoc[2](Arg2: I32)
	3: CopyLoc[0](Arg0: I32)
	4: Call i32::lt(I32, I32): bool
	5: BrFalse(19)
B2:
	6: MoveLoc[0](Arg0: I32)
	7: Call tick_math::get_sqrt_price_at_tick(I32): u128
	8: MoveLoc[1](Arg1: I32)
	9: Call tick_math::get_sqrt_price_at_tick(I32): u128
	10: CopyLoc[4](Arg4: u64)
	11: LdFalse
	12: Call clmm_math::get_liquidity_from_a(u128, u128, u64, bool): u128
	13: MoveLoc[4](Arg4: u64)
	14: LdU64(0)
	15: StLoc[8](loc2: u64)
	16: StLoc[7](loc1: u64)
	17: StLoc[6](loc0: u128)
	18: Branch(46)
B3:
	19: MoveLoc[2](Arg2: I32)
	20: CopyLoc[1](Arg1: I32)
	21: Call i32::lt(I32, I32): bool
	22: BrFalse(24)
B4:
	23: Branch(26)
B5:
	24: LdConst[19](u64: 19)
	25: Abort
B6:
	26: CopyLoc[3](Arg3: u128)
	27: MoveLoc[1](Arg1: I32)
	28: Call tick_math::get_sqrt_price_at_tick(I32): u128
	29: CopyLoc[4](Arg4: u64)
	30: LdFalse
	31: Call clmm_math::get_liquidity_from_a(u128, u128, u64, bool): u128
	32: StLoc[17](loc11: u128)
	33: MoveLoc[3](Arg3: u128)
	34: MoveLoc[0](Arg0: I32)
	35: Call tick_math::get_sqrt_price_at_tick(I32): u128
	36: CopyLoc[17](loc11: u128)
	37: LdTrue
	38: Call clmm_math::get_delta_b(u128, u128, u128, bool): u64
	39: StLoc[16](loc10: u64)
	40: MoveLoc[17](loc11: u128)
	41: MoveLoc[4](Arg4: u64)
	42: MoveLoc[16](loc10: u64)
	43: StLoc[8](loc2: u64)
	44: StLoc[7](loc1: u64)
	45: StLoc[6](loc0: u128)
B7:
	46: MoveLoc[6](loc0: u128)
	47: MoveLoc[7](loc1: u64)
	48: MoveLoc[8](loc2: u64)
	49: StLoc[14](loc8: u64)
	50: StLoc[13](loc7: u64)
	51: StLoc[12](loc6: u128)
	52: Branch(103)
B8:
	53: CopyLoc[2](Arg2: I32)
	54: CopyLoc[1](Arg1: I32)
	55: Call i32::gte(I32, I32): bool
	56: BrFalse(70)
B9:
	57: MoveLoc[0](Arg0: I32)
	58: Call tick_math::get_sqrt_price_at_tick(I32): u128
	59: MoveLoc[1](Arg1: I32)
	60: Call tick_math::get_sqrt_price_at_tick(I32): u128
	61: CopyLoc[4](Arg4: u64)
	62: LdFalse
	63: Call clmm_math::get_liquidity_from_b(u128, u128, u64, bool): u128
	64: LdU64(0)
	65: MoveLoc[4](Arg4: u64)
	66: StLoc[11](loc5: u64)
	67: StLoc[10](loc4: u64)
	68: StLoc[9](loc3: u128)
	69: Branch(97)
B10:
	70: MoveLoc[2](Arg2: I32)
	71: CopyLoc[0](Arg0: I32)
	72: Call i32::gte(I32, I32): bool
	73: BrFalse(75)
B11:
	74: Branch(77)
B12:
	75: LdConst[19](u64: 19)
	76: Abort
B13:
	77: MoveLoc[0](Arg0: I32)
	78: Call tick_math::get_sqrt_price_at_tick(I32): u128
	79: CopyLoc[3](Arg3: u128)
	80: CopyLoc[4](Arg4: u64)
	81: LdFalse
	82: Call clmm_math::get_liquidity_from_b(u128, u128, u64, bool): u128
	83: StLoc[18](loc12: u128)
	84: MoveLoc[3](Arg3: u128)
	85: MoveLoc[1](Arg1: I32)
	86: Call tick_math::get_sqrt_price_at_tick(I32): u128
	87: CopyLoc[18](loc12: u128)
	88: LdTrue
	89: Call clmm_math::get_delta_a(u128, u128, u128, bool): u64
	90: StLoc[15](loc9: u64)
	91: MoveLoc[18](loc12: u128)
	92: MoveLoc[15](loc9: u64)
	93: MoveLoc[4](Arg4: u64)
	94: StLoc[11](loc5: u64)
	95: StLoc[10](loc4: u64)
	96: StLoc[9](loc3: u128)
B14:
	97: MoveLoc[9](loc3: u128)
	98: MoveLoc[10](loc4: u64)
	99: MoveLoc[11](loc5: u64)
	100: StLoc[14](loc8: u64)
	101: StLoc[13](loc7: u64)
	102: StLoc[12](loc6: u128)
B15:
	103: MoveLoc[12](loc6: u128)
	104: MoveLoc[13](loc7: u64)
	105: MoveLoc[14](loc8: u64)
	106: Ret
}

public get_points_in_tick_range<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: I32, Arg2: I32): u128 {
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	2: ReadRef
	3: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	4: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	5: Call rewarder::points_growth_global(&RewarderManager): u128
	6: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	7: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	8: MoveLoc[1](Arg1: I32)
	9: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	10: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	11: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	12: MoveLoc[2](Arg2: I32)
	13: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	14: Call tick::get_points_in_range(I32, u128, Option<Tick>, Option<Tick>): u128
	15: Ret
}

public get_position_amounts<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: ID): u64 * u64 {
L2:	loc0: &PositionInfo
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	2: MoveLoc[1](Arg1: ID)
	3: Call position::borrow_position_info(&PositionManager, ID): &PositionInfo
	4: StLoc[2](loc0: &PositionInfo)
	5: CopyLoc[2](loc0: &PositionInfo)
	6: Call position::info_tick_range(&PositionInfo): I32 * I32
	7: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	8: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	9: ReadRef
	10: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	11: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	12: ReadRef
	13: MoveLoc[2](loc0: &PositionInfo)
	14: Call position::info_liquidity(&PositionInfo): u128
	15: LdFalse
	16: Call get_amount_by_liquidity(I32, I32, I32, u128, u128, bool): u64 * u64
	17: Ret
}

public get_position_fee<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: ID): u64 * u64 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	2: MoveLoc[1](Arg1: ID)
	3: Call position::borrow_position_info(&PositionManager, ID): &PositionInfo
	4: Call position::info_fee_owned(&PositionInfo): u64 * u64
	5: Ret
}

public get_position_points<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: ID): u128 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	2: MoveLoc[1](Arg1: ID)
	3: Call position::borrow_position_info(&PositionManager, ID): &PositionInfo
	4: Call position::info_points_owned(&PositionInfo): u128
	5: Ret
}

public get_position_reward<Ty0, Ty1, Ty2>(Arg0: &Pool<Ty0, Ty1>, Arg1: ID): u64 {
L2:	loc0: Option<u64>
L3:	loc1: vector<u64>
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	2: Call rewarder::rewarder_index<Ty2>(&RewarderManager): Option<u64>
	3: StLoc[2](loc0: Option<u64>)
	4: ImmBorrowLoc[2](loc0: Option<u64>)
	5: Call option::is_some<u64>(&Option<u64>): bool
	6: BrFalse(8)
B1:
	7: Branch(12)
B2:
	8: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	9: Pop
	10: LdConst[17](u64: 17)
	11: Abort
B3:
	12: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	13: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	14: MoveLoc[1](Arg1: ID)
	15: Call position::rewards_amount_owned(&PositionManager, ID): vector<u64>
	16: StLoc[3](loc1: vector<u64>)
	17: ImmBorrowLoc[3](loc1: vector<u64>)
	18: MutBorrowLoc[2](loc0: Option<u64>)
	19: Call option::extract<u64>(&mut Option<u64>): u64
	20: VecImmBorrow(22)
	21: ReadRef
	22: Ret
}

public get_position_rewards<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: ID): vector<u64> {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	2: MoveLoc[1](Arg1: ID)
	3: Call position::rewards_amount_owned(&PositionManager, ID): vector<u64>
	4: Ret
}

public get_rewards_in_tick_range<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: I32, Arg2: I32): vector<u128> {
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	2: ReadRef
	3: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	4: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	5: Call rewarder::rewards_growth_global(&RewarderManager): vector<u128>
	6: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	7: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	8: MoveLoc[1](Arg1: I32)
	9: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	10: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	11: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	12: MoveLoc[2](Arg2: I32)
	13: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	14: Call tick::get_rewards_in_range(I32, vector<u128>, Option<Tick>, Option<Tick>): vector<u128>
	15: Ret
}

init(Arg0: POOL, Arg1: &mut TxContext) {
B0:
	0: MoveLoc[0](Arg0: POOL)
	1: CopyLoc[1](Arg1: &mut TxContext)
	2: Call package::claim<POOL>(POOL, &mut TxContext): Publisher
	3: MoveLoc[1](Arg1: &mut TxContext)
	4: FreezeRef
	5: Call tx_context::sender(&TxContext): address
	6: Call transfer::public_transfer<Publisher>(Publisher, address)
	7: Ret
}

public initialize_rewarder<Ty0, Ty1, Ty2>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &mut TxContext) {
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(16)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[2](Arg2: &mut TxContext)
	11: Pop
	12: MoveLoc[0](Arg0: &GlobalConfig)
	13: Pop
	14: LdConst[13](u64: 13)
	15: Abort
B3:
	16: MoveLoc[0](Arg0: &GlobalConfig)
	17: MoveLoc[2](Arg2: &mut TxContext)
	18: FreezeRef
	19: Call tx_context::sender(&TxContext): address
	20: Call config::check_rewarder_manager_role(&GlobalConfig, address)
	21: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	22: MutBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	23: Call rewarder::add_rewarder<Ty2>(&mut RewarderManager)
	24: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	25: FreezeRef
	26: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	27: Call type_name::get<Ty2>(): TypeName
	28: Pack[17](AddRewarderEvent)
	29: Call event::emit<AddRewarderEvent>(AddRewarderEvent)
	30: Ret
}

public is_pause<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): bool {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	2: ReadRef
	3: Ret
}

public pause<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &mut TxContext) {
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: MoveLoc[0](Arg0: &GlobalConfig)
	3: MoveLoc[2](Arg2: &mut TxContext)
	4: FreezeRef
	5: Call tx_context::sender(&TxContext): address
	6: Call config::check_pool_manager_role(&GlobalConfig, address)
	7: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	8: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	9: ReadRef
	10: Not
	11: BrFalse(13)
B1:
	12: Branch(17)
B2:
	13: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	14: Pop
	15: LdU64(9223376739843964927)
	16: Abort
B3:
	17: LdTrue
	18: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	19: MutBorrowFieldGeneric[2](Pool.is_pause: bool)
	20: WriteRef
	21: Ret
}

public position_manager<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): &PositionManager {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	2: Ret
}

public protocol_fee<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u64 * u64 {
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[20](Pool.fee_protocol_coin_a: u64)
	2: ReadRef
	3: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	4: ImmBorrowFieldGeneric[21](Pool.fee_protocol_coin_b: u64)
	5: ReadRef
	6: Ret
}

public unstaked_liquidity_fee_rate<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u64 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[19](Pool.unstaked_liquidity_fee_rate: u64)
	2: ReadRef
	3: Ret
}

public fees_amount<Ty0, Ty1>(Arg0: &FlashSwapReceipt<Ty0, Ty1>): u64 * u64 * u64 * u64 {
B0:
	0: CopyLoc[0](Arg0: &FlashSwapReceipt<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[22](FlashSwapReceipt.fee_amount: u64)
	2: ReadRef
	3: CopyLoc[0](Arg0: &FlashSwapReceipt<Ty0, Ty1>)
	4: ImmBorrowFieldGeneric[23](FlashSwapReceipt.ref_fee_amount: u64)
	5: ReadRef
	6: CopyLoc[0](Arg0: &FlashSwapReceipt<Ty0, Ty1>)
	7: ImmBorrowFieldGeneric[24](FlashSwapReceipt.protocol_fee_amount: u64)
	8: ReadRef
	9: MoveLoc[0](Arg0: &FlashSwapReceipt<Ty0, Ty1>)
	10: ImmBorrowFieldGeneric[25](FlashSwapReceipt.gauge_fee_amount: u64)
	11: ReadRef
	12: Ret
}

public remove_liquidity<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &mut Position, Arg3: u128, Arg4: &Clock): Balance<Ty0> * Balance<Ty1> {
L5:	loc0: bool
L6:	loc1: u64
L7:	loc2: u64
L8:	loc3: u128
L9:	loc4: u128
L10:	loc5: u128
L11:	loc6: u128
L12:	loc7: vector<u128>
L13:	loc8: I32
L14:	loc9: I32
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(16)
B2:
	8: MoveLoc[2](Arg2: &mut Position)
	9: Pop
	10: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	11: Pop
	12: MoveLoc[4](Arg4: &Clock)
	13: Pop
	14: LdConst[13](u64: 13)
	15: Abort
B3:
	16: CopyLoc[3](Arg3: u128)
	17: LdU128(0)
	18: Gt
	19: BrFalse(21)
B4:
	20: Branch(29)
B5:
	21: MoveLoc[2](Arg2: &mut Position)
	22: Pop
	23: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	24: Pop
	25: MoveLoc[4](Arg4: &Clock)
	26: Pop
	27: LdConst[3](u64: 3)
	28: Abort
B6:
	29: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	30: MutBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	31: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	32: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	33: ReadRef
	34: MoveLoc[4](Arg4: &Clock)
	35: Call clock::timestamp_ms(&Clock): u64
	36: LdU64(1000)
	37: Div
	38: Call rewarder::settle(&mut RewarderManager, u128, u64)
	39: CopyLoc[2](Arg2: &mut Position)
	40: FreezeRef
	41: Call position::tick_range(&Position): I32 * I32
	42: StLoc[14](loc9: I32)
	43: StLoc[13](loc8: I32)
	44: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	45: FreezeRef
	46: CopyLoc[13](loc8: I32)
	47: CopyLoc[14](loc9: I32)
	48: Call get_all_growths_in_tick_range<Ty0, Ty1>(&Pool<Ty0, Ty1>, I32, I32): u128 * u128 * vector<u128> * u128 * u128
	49: StLoc[10](loc5: u128)
	50: StLoc[11](loc6: u128)
	51: StLoc[12](loc7: vector<u128>)
	52: StLoc[9](loc4: u128)
	53: StLoc[8](loc3: u128)
	54: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	55: MutBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	56: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	57: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	58: ReadRef
	59: CopyLoc[13](loc8: I32)
	60: CopyLoc[14](loc9: I32)
	61: CopyLoc[3](Arg3: u128)
	62: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	63: ImmBorrowFieldGeneric[10](Pool.fee_growth_global_a: u128)
	64: ReadRef
	65: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	66: ImmBorrowFieldGeneric[11](Pool.fee_growth_global_b: u128)
	67: ReadRef
	68: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	69: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	70: Call rewarder::points_growth_global(&RewarderManager): u128
	71: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	72: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	73: Call rewarder::rewards_growth_global(&RewarderManager): vector<u128>
	74: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	75: ImmBorrowFieldGeneric[12](Pool.magma_distribution_growth_global: u128)
	76: ReadRef
	77: Call tick::decrease_liquidity(&mut TickManager, I32, I32, I32, u128, u128, u128, u128, vector<u128>, u128)
	78: CopyLoc[13](loc8: I32)
	79: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	80: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	81: ReadRef
	82: Call i32::lte(I32, I32): bool
	83: BrFalse(91)
B7:
	84: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	85: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	86: ReadRef
	87: CopyLoc[14](loc9: I32)
	88: Call i32::lt(I32, I32): bool
	89: StLoc[5](loc0: bool)
	90: Branch(93)
B8:
	91: LdFalse
	92: StLoc[5](loc0: bool)
B9:
	93: MoveLoc[5](loc0: bool)
	94: BrFalse(103)
B10:
	95: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	96: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	97: ReadRef
	98: CopyLoc[3](Arg3: u128)
	99: Sub
	100: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	101: MutBorrowFieldGeneric[3](Pool.liquidity: u128)
	102: WriteRef
B11:
	103: CopyLoc[13](loc8: I32)
	104: CopyLoc[14](loc9: I32)
	105: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	106: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	107: ReadRef
	108: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	109: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	110: ReadRef
	111: CopyLoc[3](Arg3: u128)
	112: LdFalse
	113: Call get_amount_by_liquidity(I32, I32, I32, u128, u128, bool): u64 * u64
	114: StLoc[7](loc2: u64)
	115: StLoc[6](loc1: u64)
	116: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	117: FreezeRef
	118: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	119: CopyLoc[2](Arg2: &mut Position)
	120: FreezeRef
	121: Call object::id<Position>(&Position): ID
	122: MoveLoc[13](loc8: I32)
	123: MoveLoc[14](loc9: I32)
	124: CopyLoc[3](Arg3: u128)
	125: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	126: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	127: MoveLoc[2](Arg2: &mut Position)
	128: MoveLoc[3](Arg3: u128)
	129: MoveLoc[8](loc3: u128)
	130: MoveLoc[9](loc4: u128)
	131: MoveLoc[11](loc6: u128)
	132: MoveLoc[12](loc7: vector<u128>)
	133: MoveLoc[10](loc5: u128)
	134: Call position::decrease_liquidity(&mut PositionManager, &mut Position, u128, u128, u128, u128, vector<u128>, u128): u128
	135: CopyLoc[6](loc1: u64)
	136: CopyLoc[7](loc2: u64)
	137: Pack[11](RemoveLiquidityEvent)
	138: Call event::emit<RemoveLiquidityEvent>(RemoveLiquidityEvent)
	139: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	140: MutBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	141: MoveLoc[6](loc1: u64)
	142: Call balance::split<Ty0>(&mut Balance<Ty0>, u64): Balance<Ty0>
	143: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	144: MutBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	145: MoveLoc[7](loc2: u64)
	146: Call balance::split<Ty1>(&mut Balance<Ty1>, u64): Balance<Ty1>
	147: Ret
}

public repay_add_liquidity<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: Balance<Ty0>, Arg3: Balance<Ty1>, Arg4: AddLiquidityReceipt<Ty0, Ty1>) {
L5:	loc0: u64
L6:	loc1: u64
L7:	loc2: ID
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: MoveLoc[4](Arg4: AddLiquidityReceipt<Ty0, Ty1>)
	3: UnpackGeneric[1](AddLiquidityReceipt<Ty0, Ty1>)
	4: StLoc[6](loc1: u64)
	5: StLoc[5](loc0: u64)
	6: StLoc[7](loc2: ID)
	7: ImmBorrowLoc[2](Arg2: Balance<Ty0>)
	8: Call balance::value<Ty0>(&Balance<Ty0>): u64
	9: MoveLoc[5](loc0: u64)
	10: Eq
	11: BrFalse(13)
B1:
	12: Branch(17)
B2:
	13: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	14: Pop
	15: LdConst[0](u64: 0)
	16: Abort
B3:
	17: ImmBorrowLoc[3](Arg3: Balance<Ty1>)
	18: Call balance::value<Ty1>(&Balance<Ty1>): u64
	19: MoveLoc[6](loc1: u64)
	20: Eq
	21: BrFalse(23)
B4:
	22: Branch(27)
B5:
	23: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	24: Pop
	25: LdConst[0](u64: 0)
	26: Abort
B6:
	27: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	28: FreezeRef
	29: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	30: MoveLoc[7](loc2: ID)
	31: Eq
	32: BrFalse(34)
B7:
	33: Branch(38)
B8:
	34: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	35: Pop
	36: LdConst[12](u64: 12)
	37: Abort
B9:
	38: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	39: MutBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	40: MoveLoc[2](Arg2: Balance<Ty0>)
	41: Call balance::join<Ty0>(&mut Balance<Ty0>, Balance<Ty0>): u64
	42: Pop
	43: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	44: MutBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	45: MoveLoc[3](Arg3: Balance<Ty1>)
	46: Call balance::join<Ty1>(&mut Balance<Ty1>, Balance<Ty1>): u64
	47: Pop
	48: Ret
}

public repay_flash_swap<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: Balance<Ty0>, Arg3: Balance<Ty1>, Arg4: FlashSwapReceipt<Ty0, Ty1>) {
L5:	loc0: bool
L6:	loc1: u64
L7:	loc2: ID
L8:	loc3: u64
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(12)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: LdConst[13](u64: 13)
	11: Abort
B3:
	12: MoveLoc[4](Arg4: FlashSwapReceipt<Ty0, Ty1>)
	13: UnpackGeneric[2](FlashSwapReceipt<Ty0, Ty1>)
	14: Pop
	15: StLoc[8](loc3: u64)
	16: Pop
	17: Pop
	18: StLoc[6](loc1: u64)
	19: Pop
	20: StLoc[5](loc0: bool)
	21: StLoc[7](loc2: ID)
	22: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	23: FreezeRef
	24: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	25: MoveLoc[7](loc2: ID)
	26: Eq
	27: BrFalse(29)
B4:
	28: Branch(33)
B5:
	29: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	30: Pop
	31: LdConst[14](u64: 14)
	32: Abort
B6:
	33: MoveLoc[8](loc3: u64)
	34: LdU64(0)
	35: Eq
	36: BrFalse(38)
B7:
	37: Branch(42)
B8:
	38: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	39: Pop
	40: LdConst[14](u64: 14)
	41: Abort
B9:
	42: MoveLoc[5](loc0: bool)
	43: BrFalse(62)
B10:
	44: ImmBorrowLoc[2](Arg2: Balance<Ty0>)
	45: Call balance::value<Ty0>(&Balance<Ty0>): u64
	46: MoveLoc[6](loc1: u64)
	47: Eq
	48: BrFalse(50)
B11:
	49: Branch(54)
B12:
	50: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	51: Pop
	52: LdConst[0](u64: 0)
	53: Abort
B13:
	54: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	55: MutBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	56: MoveLoc[2](Arg2: Balance<Ty0>)
	57: Call balance::join<Ty0>(&mut Balance<Ty0>, Balance<Ty0>): u64
	58: Pop
	59: MoveLoc[3](Arg3: Balance<Ty1>)
	60: Call balance::destroy_zero<Ty1>(Balance<Ty1>)
	61: Branch(79)
B14:
	62: ImmBorrowLoc[3](Arg3: Balance<Ty1>)
	63: Call balance::value<Ty1>(&Balance<Ty1>): u64
	64: MoveLoc[6](loc1: u64)
	65: Eq
	66: BrFalse(68)
B15:
	67: Branch(72)
B16:
	68: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	69: Pop
	70: LdConst[0](u64: 0)
	71: Abort
B17:
	72: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	73: MutBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	74: MoveLoc[3](Arg3: Balance<Ty1>)
	75: Call balance::join<Ty1>(&mut Balance<Ty1>, Balance<Ty1>): u64
	76: Pop
	77: MoveLoc[2](Arg2: Balance<Ty0>)
	78: Call balance::destroy_zero<Ty0>(Balance<Ty0>)
B18:
	79: Ret
}

public repay_flash_swap_with_partner<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &mut Partner, Arg3: Balance<Ty0>, Arg4: Balance<Ty1>, Arg5: FlashSwapReceipt<Ty0, Ty1>) {
L6:	loc0: bool
L7:	loc1: ID
L8:	loc2: u64
L9:	loc3: ID
L10:	loc4: u64
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(14)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[2](Arg2: &mut Partner)
	11: Pop
	12: LdConst[13](u64: 13)
	13: Abort
B3:
	14: MoveLoc[5](Arg5: FlashSwapReceipt<Ty0, Ty1>)
	15: UnpackGeneric[2](FlashSwapReceipt<Ty0, Ty1>)
	16: Pop
	17: StLoc[10](loc4: u64)
	18: Pop
	19: Pop
	20: StLoc[8](loc2: u64)
	21: StLoc[7](loc1: ID)
	22: StLoc[6](loc0: bool)
	23: StLoc[9](loc3: ID)
	24: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	25: FreezeRef
	26: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	27: MoveLoc[9](loc3: ID)
	28: Eq
	29: BrFalse(31)
B4:
	30: Branch(37)
B5:
	31: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	32: Pop
	33: MoveLoc[2](Arg2: &mut Partner)
	34: Pop
	35: LdConst[14](u64: 14)
	36: Abort
B6:
	37: CopyLoc[2](Arg2: &mut Partner)
	38: FreezeRef
	39: Call object::id<Partner>(&Partner): ID
	40: MoveLoc[7](loc1: ID)
	41: Eq
	42: BrFalse(44)
B7:
	43: Branch(50)
B8:
	44: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	45: Pop
	46: MoveLoc[2](Arg2: &mut Partner)
	47: Pop
	48: LdConst[14](u64: 14)
	49: Abort
B9:
	50: MoveLoc[6](loc0: bool)
	51: BrFalse(84)
B10:
	52: ImmBorrowLoc[3](Arg3: Balance<Ty0>)
	53: Call balance::value<Ty0>(&Balance<Ty0>): u64
	54: MoveLoc[8](loc2: u64)
	55: Eq
	56: BrFalse(58)
B11:
	57: Branch(64)
B12:
	58: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	59: Pop
	60: MoveLoc[2](Arg2: &mut Partner)
	61: Pop
	62: LdConst[0](u64: 0)
	63: Abort
B13:
	64: CopyLoc[10](loc4: u64)
	65: LdU64(0)
	66: Gt
	67: BrFalse(74)
B14:
	68: MoveLoc[2](Arg2: &mut Partner)
	69: MutBorrowLoc[3](Arg3: Balance<Ty0>)
	70: MoveLoc[10](loc4: u64)
	71: Call balance::split<Ty0>(&mut Balance<Ty0>, u64): Balance<Ty0>
	72: Call partner::receive_ref_fee<Ty0>(&mut Partner, Balance<Ty0>)
	73: Branch(76)
B15:
	74: MoveLoc[2](Arg2: &mut Partner)
	75: Pop
B16:
	76: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	77: MutBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	78: MoveLoc[3](Arg3: Balance<Ty0>)
	79: Call balance::join<Ty0>(&mut Balance<Ty0>, Balance<Ty0>): u64
	80: Pop
	81: MoveLoc[4](Arg4: Balance<Ty1>)
	82: Call balance::destroy_zero<Ty1>(Balance<Ty1>)
	83: Branch(115)
B17:
	84: ImmBorrowLoc[4](Arg4: Balance<Ty1>)
	85: Call balance::value<Ty1>(&Balance<Ty1>): u64
	86: MoveLoc[8](loc2: u64)
	87: Eq
	88: BrFalse(90)
B18:
	89: Branch(96)
B19:
	90: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	91: Pop
	92: MoveLoc[2](Arg2: &mut Partner)
	93: Pop
	94: LdConst[0](u64: 0)
	95: Abort
B20:
	96: CopyLoc[10](loc4: u64)
	97: LdU64(0)
	98: Gt
	99: BrFalse(106)
B21:
	100: MoveLoc[2](Arg2: &mut Partner)
	101: MutBorrowLoc[4](Arg4: Balance<Ty1>)
	102: MoveLoc[10](loc4: u64)
	103: Call balance::split<Ty1>(&mut Balance<Ty1>, u64): Balance<Ty1>
	104: Call partner::receive_ref_fee<Ty1>(&mut Partner, Balance<Ty1>)
	105: Branch(108)
B22:
	106: MoveLoc[2](Arg2: &mut Partner)
	107: Pop
B23:
	108: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	109: MutBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	110: MoveLoc[4](Arg4: Balance<Ty1>)
	111: Call balance::join<Ty1>(&mut Balance<Ty1>, Balance<Ty1>): u64
	112: Pop
	113: MoveLoc[3](Arg3: Balance<Ty0>)
	114: Call balance::destroy_zero<Ty0>(Balance<Ty0>)
B24:
	115: Ret
}

public rewarder_manager<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): &RewarderManager {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	2: Ret
}

public set_display<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &Publisher, Arg2: String, Arg3: String, Arg4: String, Arg5: String, Arg6: String, Arg7: String, Arg8: &mut TxContext) {
L9:	loc0: Display<Pool<Ty0, Ty1>>
L10:	loc1: vector<String>
L11:	loc2: vector<String>
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: VecPack(74, 0)
	3: StLoc[10](loc1: vector<String>)
	4: MutBorrowLoc[10](loc1: vector<String>)
	5: LdConst[25](vector<u8>: "nam..)
	6: Call string::utf8(vector<u8>): String
	7: VecPushBack(74)
	8: MutBorrowLoc[10](loc1: vector<String>)
	9: LdConst[26](vector<u8>: "coi..)
	10: Call string::utf8(vector<u8>): String
	11: VecPushBack(74)
	12: MutBorrowLoc[10](loc1: vector<String>)
	13: LdConst[27](vector<u8>: "coi..)
	14: Call string::utf8(vector<u8>): String
	15: VecPushBack(74)
	16: MutBorrowLoc[10](loc1: vector<String>)
	17: LdConst[28](vector<u8>: "lin..)
	18: Call string::utf8(vector<u8>): String
	19: VecPushBack(74)
	20: MutBorrowLoc[10](loc1: vector<String>)
	21: LdConst[29](vector<u8>: "ima..)
	22: Call string::utf8(vector<u8>): String
	23: VecPushBack(74)
	24: MutBorrowLoc[10](loc1: vector<String>)
	25: LdConst[30](vector<u8>: "des..)
	26: Call string::utf8(vector<u8>): String
	27: VecPushBack(74)
	28: MutBorrowLoc[10](loc1: vector<String>)
	29: LdConst[31](vector<u8>: "pro..)
	30: Call string::utf8(vector<u8>): String
	31: VecPushBack(74)
	32: MutBorrowLoc[10](loc1: vector<String>)
	33: LdConst[32](vector<u8>: "cre..)
	34: Call string::utf8(vector<u8>): String
	35: VecPushBack(74)
	36: VecPack(74, 0)
	37: StLoc[11](loc2: vector<String>)
	38: MutBorrowLoc[11](loc2: vector<String>)
	39: MoveLoc[2](Arg2: String)
	40: VecPushBack(74)
	41: MutBorrowLoc[11](loc2: vector<String>)
	42: Call type_name::get<Ty0>(): TypeName
	43: Call type_name::into_string(TypeName): String
	44: Call string::from_ascii(String): String
	45: VecPushBack(74)
	46: MutBorrowLoc[11](loc2: vector<String>)
	47: Call type_name::get<Ty1>(): TypeName
	48: Call type_name::into_string(TypeName): String
	49: Call string::from_ascii(String): String
	50: VecPushBack(74)
	51: MutBorrowLoc[11](loc2: vector<String>)
	52: MoveLoc[5](Arg5: String)
	53: VecPushBack(74)
	54: MutBorrowLoc[11](loc2: vector<String>)
	55: MoveLoc[4](Arg4: String)
	56: VecPushBack(74)
	57: MutBorrowLoc[11](loc2: vector<String>)
	58: MoveLoc[3](Arg3: String)
	59: VecPushBack(74)
	60: MutBorrowLoc[11](loc2: vector<String>)
	61: MoveLoc[6](Arg6: String)
	62: VecPushBack(74)
	63: MutBorrowLoc[11](loc2: vector<String>)
	64: MoveLoc[7](Arg7: String)
	65: VecPushBack(74)
	66: MoveLoc[1](Arg1: &Publisher)
	67: MoveLoc[10](loc1: vector<String>)
	68: MoveLoc[11](loc2: vector<String>)
	69: CopyLoc[8](Arg8: &mut TxContext)
	70: Call display::new_with_fields<Pool<Ty0, Ty1>>(&Publisher, vector<String>, vector<String>, &mut TxContext): Display<Pool<Ty0, Ty1>>
	71: StLoc[9](loc0: Display<Pool<Ty0, Ty1>>)
	72: MutBorrowLoc[9](loc0: Display<Pool<Ty0, Ty1>>)
	73: Call display::update_version<Pool<Ty0, Ty1>>(&mut Display<Pool<Ty0, Ty1>>)
	74: MoveLoc[9](loc0: Display<Pool<Ty0, Ty1>>)
	75: MoveLoc[8](Arg8: &mut TxContext)
	76: FreezeRef
	77: Call tx_context::sender(&TxContext): address
	78: Call transfer::public_transfer<Display<Pool<Ty0, Ty1>>>(Display<Pool<Ty0, Ty1>>, address)
	79: Ret
}

public step_swap_result_amount_in(Arg0: &SwapStepResult): u64 {
B0:
	0: MoveLoc[0](Arg0: &SwapStepResult)
	1: ImmBorrowField[44](SwapStepResult.amount_in: u64)
	2: ReadRef
	3: Ret
}

public step_swap_result_amount_out(Arg0: &SwapStepResult): u64 {
B0:
	0: MoveLoc[0](Arg0: &SwapStepResult)
	1: ImmBorrowField[45](SwapStepResult.amount_out: u64)
	2: ReadRef
	3: Ret
}

public step_swap_result_current_liquidity(Arg0: &SwapStepResult): u128 {
B0:
	0: MoveLoc[0](Arg0: &SwapStepResult)
	1: ImmBorrowField[46](SwapStepResult.current_liquidity: u128)
	2: ReadRef
	3: Ret
}

public step_swap_result_current_sqrt_price(Arg0: &SwapStepResult): u128 {
B0:
	0: MoveLoc[0](Arg0: &SwapStepResult)
	1: ImmBorrowField[47](SwapStepResult.current_sqrt_price: u128)
	2: ReadRef
	3: Ret
}

public step_swap_result_fee_amount(Arg0: &SwapStepResult): u64 {
B0:
	0: MoveLoc[0](Arg0: &SwapStepResult)
	1: ImmBorrowField[48](SwapStepResult.fee_amount: u64)
	2: ReadRef
	3: Ret
}

public step_swap_result_remainder_amount(Arg0: &SwapStepResult): u64 {
B0:
	0: MoveLoc[0](Arg0: &SwapStepResult)
	1: ImmBorrowField[49](SwapStepResult.remainder_amount: u64)
	2: ReadRef
	3: Ret
}

public step_swap_result_target_sqrt_price(Arg0: &SwapStepResult): u128 {
B0:
	0: MoveLoc[0](Arg0: &SwapStepResult)
	1: ImmBorrowField[50](SwapStepResult.target_sqrt_price: u128)
	2: ReadRef
	3: Ret
}

swap_in_pool<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: bool, Arg2: bool, Arg3: u128, Arg4: u64, Arg5: u64, Arg6: u64, Arg7: u64, Arg8: &Clock): SwapResult {
L9:	loc0: bool
L10:	loc1: u128
L11:	loc2: bool
L12:	loc3: I32
L13:	loc4: u64
L14:	loc5: u64
L15:	loc6: OptionU64
L16:	loc7: u64
L17:	loc8: OptionU64
L18:	loc9: u128
L19:	loc10: u128
L20:	loc11: u64
L21:	loc12: u64
L22:	loc13: u64
L23:	loc14: u128
L24:	loc15: u64
L25:	loc16: u64
L26:	loc17: SwapResult
L27:	loc18: &Tick
L28:	loc19: I32
L29:	loc20: u128
B0:
	0: CopyLoc[7](Arg7: u64)
	1: LdU64(10000)
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(11)
B2:
	5: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	6: Pop
	7: MoveLoc[8](Arg8: &Clock)
	8: Pop
	9: LdConst[16](u64: 16)
	10: Abort
B3:
	11: Call default_swap_result(): SwapResult
	12: StLoc[26](loc17: SwapResult)
	13: MoveLoc[4](Arg4: u64)
	14: StLoc[13](loc4: u64)
	15: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	16: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	17: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	18: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	19: ReadRef
	20: CopyLoc[1](Arg1: bool)
	21: Call tick::first_score_for_swap(&TickManager, I32, bool): OptionU64
	22: StLoc[15](loc6: OptionU64)
B4:
	23: CopyLoc[13](loc4: u64)
	24: LdU64(0)
	25: Gt
	26: BrFalse(34)
B5:
	27: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	28: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	29: ReadRef
	30: CopyLoc[3](Arg3: u128)
	31: Neq
	32: StLoc[9](loc0: bool)
	33: Branch(36)
B6:
	34: LdFalse
	35: StLoc[9](loc0: bool)
B7:
	36: MoveLoc[9](loc0: bool)
	37: BrFalse(260)
B8:
	38: ImmBorrowLoc[15](loc6: OptionU64)
	39: Call option_u64::is_none(&OptionU64): bool
	40: BrFalse(47)
B9:
	41: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	42: Pop
	43: MoveLoc[8](Arg8: &Clock)
	44: Pop
	45: LdConst[20](u64: 20)
	46: Abort
B10:
	47: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	48: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	49: ImmBorrowLoc[15](loc6: OptionU64)
	50: Call option_u64::borrow(&OptionU64): u64
	51: CopyLoc[1](Arg1: bool)
	52: Call tick::borrow_tick_for_swap(&TickManager, u64, bool): &Tick * OptionU64
	53: StLoc[17](loc8: OptionU64)
	54: StLoc[27](loc18: &Tick)
	55: MoveLoc[17](loc8: OptionU64)
	56: StLoc[15](loc6: OptionU64)
	57: CopyLoc[27](loc18: &Tick)
	58: Call tick::index(&Tick): I32
	59: StLoc[28](loc19: I32)
	60: MoveLoc[27](loc18: &Tick)
	61: Call tick::sqrt_price(&Tick): u128
	62: StLoc[29](loc20: u128)
	63: CopyLoc[1](Arg1: bool)
	64: BrFalse(70)
B11:
	65: CopyLoc[3](Arg3: u128)
	66: CopyLoc[29](loc20: u128)
	67: Call math_u128::max(u128, u128): u128
	68: StLoc[10](loc1: u128)
	69: Branch(74)
B12:
	70: CopyLoc[3](Arg3: u128)
	71: CopyLoc[29](loc20: u128)
	72: Call math_u128::min(u128, u128): u128
	73: StLoc[10](loc1: u128)
B13:
	74: MoveLoc[10](loc1: u128)
	75: StLoc[19](loc10: u128)
	76: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	77: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	78: ReadRef
	79: CopyLoc[19](loc10: u128)
	80: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	81: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	82: ReadRef
	83: CopyLoc[13](loc4: u64)
	84: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	85: ImmBorrowFieldGeneric[18](Pool.fee_rate: u64)
	86: ReadRef
	87: CopyLoc[1](Arg1: bool)
	88: CopyLoc[2](Arg2: bool)
	89: Call clmm_math::compute_swap_step(u128, u128, u128, u64, u64, bool, bool): u64 * u64 * u128 * u64
	90: StLoc[22](loc13: u64)
	91: StLoc[23](loc14: u128)
	92: StLoc[21](loc12: u64)
	93: StLoc[20](loc11: u64)
	94: CopyLoc[20](loc11: u64)
	95: LdU64(0)
	96: Neq
	97: BrFalse(101)
B14:
	98: LdTrue
	99: StLoc[11](loc2: bool)
	100: Branch(105)
B15:
	101: CopyLoc[22](loc13: u64)
	102: LdU64(0)
	103: Neq
	104: StLoc[11](loc2: bool)
B16:
	105: MoveLoc[11](loc2: bool)
	106: BrFalse(183)
B17:
	107: CopyLoc[2](Arg2: bool)
	108: BrFalse(116)
B18:
	109: MoveLoc[13](loc4: u64)
	110: CopyLoc[20](loc11: u64)
	111: Call check_remainer_amount_sub(u64, u64): u64
	112: CopyLoc[22](loc13: u64)
	113: Call check_remainer_amount_sub(u64, u64): u64
	114: StLoc[13](loc4: u64)
	115: Branch(120)
B19:
	116: MoveLoc[13](loc4: u64)
	117: CopyLoc[21](loc12: u64)
	118: Call check_remainer_amount_sub(u64, u64): u64
	119: StLoc[13](loc4: u64)
B20:
	120: CopyLoc[22](loc13: u64)
	121: CopyLoc[7](Arg7: u64)
	122: Call config::protocol_fee_rate_denom(): u64
	123: Call full_math_u64::mul_div_ceil(u64, u64, u64): u64
	124: StLoc[24](loc15: u64)
	125: CopyLoc[22](loc13: u64)
	126: CopyLoc[24](loc15: u64)
	127: Sub
	128: StLoc[16](loc7: u64)
	129: LdU64(0)
	130: StLoc[14](loc5: u64)
	131: LdU64(0)
	132: StLoc[25](loc16: u64)
	133: CopyLoc[16](loc7: u64)
	134: LdU64(0)
	135: Gt
	136: BrFalse(167)
B21:
	137: CopyLoc[16](loc7: u64)
	138: CopyLoc[6](Arg6: u64)
	139: Call config::protocol_fee_rate_denom(): u64
	140: Call full_math_u64::mul_div_ceil(u64, u64, u64): u64
	141: StLoc[25](loc16: u64)
	142: MoveLoc[16](loc7: u64)
	143: CopyLoc[25](loc16: u64)
	144: Sub
	145: StLoc[16](loc7: u64)
	146: CopyLoc[16](loc7: u64)
	147: LdU64(0)
	148: Gt
	149: BrFalse(167)
B22:
	150: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	151: FreezeRef
	152: CopyLoc[16](loc7: u64)
	153: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	154: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	155: ReadRef
	156: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	157: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	158: ReadRef
	159: CopyLoc[5](Arg5: u64)
	160: Call calculate_fees<Ty0, Ty1>(&Pool<Ty0, Ty1>, u64, u128, u128, u64): u128 * u64
	161: StLoc[14](loc5: u64)
	162: Pop
	163: MoveLoc[16](loc7: u64)
	164: CopyLoc[14](loc5: u64)
	165: Sub
	166: StLoc[16](loc7: u64)
B23:
	167: MutBorrowLoc[26](loc17: SwapResult)
	168: MoveLoc[20](loc11: u64)
	169: MoveLoc[21](loc12: u64)
	170: MoveLoc[22](loc13: u64)
	171: MoveLoc[25](loc16: u64)
	172: MoveLoc[24](loc15: u64)
	173: MoveLoc[14](loc5: u64)
	174: Call update_swap_result(&mut SwapResult, u64, u64, u64, u64, u64, u64)
	175: CopyLoc[16](loc7: u64)
	176: LdU64(0)
	177: Gt
	178: BrFalse(183)
B24:
	179: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	180: MoveLoc[16](loc7: u64)
	181: CopyLoc[1](Arg1: bool)
	182: Call update_fee_growth_global<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, u64, bool)
B25:
	183: CopyLoc[23](loc14: u128)
	184: MoveLoc[29](loc20: u128)
	185: Eq
	186: BrFalse(244)
B26:
	187: MoveLoc[19](loc10: u128)
	188: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	189: MutBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	190: WriteRef
	191: CopyLoc[1](Arg1: bool)
	192: BrFalse(199)
B27:
	193: CopyLoc[28](loc19: I32)
	194: LdU32(1)
	195: Call i32::from(u32): I32
	196: Call i32::sub(I32, I32): I32
	197: StLoc[12](loc3: I32)
	198: Branch(201)
B28:
	199: CopyLoc[28](loc19: I32)
	200: StLoc[12](loc3: I32)
B29:
	201: MoveLoc[12](loc3: I32)
	202: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	203: MutBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	204: WriteRef
	205: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	206: CopyLoc[8](Arg8: &Clock)
	207: Call update_magma_distribution_growth_global_internal<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, &Clock): u64
	208: Pop
	209: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	210: MutBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	211: MoveLoc[28](loc19: I32)
	212: CopyLoc[1](Arg1: bool)
	213: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	214: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	215: ReadRef
	216: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	217: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	218: ReadRef
	219: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	220: ImmBorrowFieldGeneric[10](Pool.fee_growth_global_a: u128)
	221: ReadRef
	222: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	223: ImmBorrowFieldGeneric[11](Pool.fee_growth_global_b: u128)
	224: ReadRef
	225: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	226: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	227: Call rewarder::points_growth_global(&RewarderManager): u128
	228: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	229: ImmBorrowFieldGeneric[6](Pool.rewarder_manager: RewarderManager)
	230: Call rewarder::rewards_growth_global(&RewarderManager): vector<u128>
	231: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	232: ImmBorrowFieldGeneric[12](Pool.magma_distribution_growth_global: u128)
	233: ReadRef
	234: Call tick::cross_by_swap(&mut TickManager, I32, bool, u128, u128, u128, u128, u128, vector<u128>, u128): u128 * u128
	235: StLoc[18](loc9: u128)
	236: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	237: MutBorrowFieldGeneric[3](Pool.liquidity: u128)
	238: WriteRef
	239: MoveLoc[18](loc9: u128)
	240: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	241: MutBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	242: WriteRef
	243: Branch(23)
B30:
	244: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	245: ImmBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	246: ReadRef
	247: CopyLoc[23](loc14: u128)
	248: Neq
	249: BrFalse(23)
B31:
	250: CopyLoc[23](loc14: u128)
	251: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	252: MutBorrowFieldGeneric[9](Pool.current_sqrt_price: u128)
	253: WriteRef
	254: MoveLoc[23](loc14: u128)
	255: Call tick_math::get_tick_at_sqrt_price(u128): I32
	256: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	257: MutBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	258: WriteRef
	259: Branch(23)
B32:
	260: MoveLoc[8](Arg8: &Clock)
	261: Pop
	262: MoveLoc[1](Arg1: bool)
	263: BrFalse(287)
B33:
	264: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	265: ImmBorrowFieldGeneric[20](Pool.fee_protocol_coin_a: u64)
	266: ReadRef
	267: ImmBorrowLoc[26](loc17: SwapResult)
	268: ImmBorrowField[32](SwapResult.protocol_fee_amount: u64)
	269: ReadRef
	270: Add
	271: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	272: MutBorrowFieldGeneric[20](Pool.fee_protocol_coin_a: u64)
	273: WriteRef
	274: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	275: ImmBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	276: ImmBorrowField[1](PoolFee.coin_a: u64)
	277: ReadRef
	278: ImmBorrowLoc[26](loc17: SwapResult)
	279: ImmBorrowField[30](SwapResult.gauge_fee_amount: u64)
	280: ReadRef
	281: Add
	282: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	283: MutBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	284: MutBorrowField[1](PoolFee.coin_a: u64)
	285: WriteRef
	286: Branch(309)
B34:
	287: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	288: ImmBorrowFieldGeneric[21](Pool.fee_protocol_coin_b: u64)
	289: ReadRef
	290: ImmBorrowLoc[26](loc17: SwapResult)
	291: ImmBorrowField[32](SwapResult.protocol_fee_amount: u64)
	292: ReadRef
	293: Add
	294: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	295: MutBorrowFieldGeneric[21](Pool.fee_protocol_coin_b: u64)
	296: WriteRef
	297: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	298: ImmBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	299: ImmBorrowField[2](PoolFee.coin_b: u64)
	300: ReadRef
	301: ImmBorrowLoc[26](loc17: SwapResult)
	302: ImmBorrowField[30](SwapResult.gauge_fee_amount: u64)
	303: ReadRef
	304: Add
	305: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	306: MutBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	307: MutBorrowField[2](PoolFee.coin_b: u64)
	308: WriteRef
B35:
	309: MoveLoc[26](loc17: SwapResult)
	310: Ret
}

public swap_pay_amount<Ty0, Ty1>(Arg0: &FlashSwapReceipt<Ty0, Ty1>): u64 {
B0:
	0: MoveLoc[0](Arg0: &FlashSwapReceipt<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[26](FlashSwapReceipt.pay_amount: u64)
	2: ReadRef
	3: Ret
}

public tick_manager<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): &TickManager {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	2: Ret
}

public tick_spacing<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u32 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[27](Pool.tick_spacing: u32)
	2: ReadRef
	3: Ret
}

public unpause<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: &mut TxContext) {
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: MoveLoc[0](Arg0: &GlobalConfig)
	3: MoveLoc[2](Arg2: &mut TxContext)
	4: FreezeRef
	5: Call tx_context::sender(&TxContext): address
	6: Call config::check_pool_manager_role(&GlobalConfig, address)
	7: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	8: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	9: ReadRef
	10: BrFalse(12)
B1:
	11: Branch(16)
B2:
	12: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	13: Pop
	14: LdU64(9223378204427812863)
	15: Abort
B3:
	16: LdFalse
	17: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	18: MutBorrowFieldGeneric[2](Pool.is_pause: bool)
	19: WriteRef
	20: Ret
}

public update_unstaked_liquidity_fee_rate<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: u64, Arg3: &mut TxContext) {
L4:	loc0: bool
L5:	loc1: u64
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(16)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[3](Arg3: &mut TxContext)
	11: Pop
	12: MoveLoc[0](Arg0: &GlobalConfig)
	13: Pop
	14: LdConst[13](u64: 13)
	15: Abort
B3:
	16: CopyLoc[2](Arg2: u64)
	17: Call config::default_unstaked_fee_rate(): u64
	18: Eq
	19: BrFalse(23)
B4:
	20: LdTrue
	21: StLoc[4](loc0: bool)
	22: Branch(27)
B5:
	23: CopyLoc[2](Arg2: u64)
	24: Call config::max_unstaked_liquidity_fee_rate(): u64
	25: Le
	26: StLoc[4](loc0: bool)
B6:
	27: MoveLoc[4](loc0: bool)
	28: BrFalse(30)
B7:
	29: Branch(38)
B8:
	30: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	31: Pop
	32: MoveLoc[3](Arg3: &mut TxContext)
	33: Pop
	34: MoveLoc[0](Arg0: &GlobalConfig)
	35: Pop
	36: LdConst[9](u64: 9)
	37: Abort
B9:
	38: CopyLoc[2](Arg2: u64)
	39: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	40: ImmBorrowFieldGeneric[19](Pool.unstaked_liquidity_fee_rate: u64)
	41: ReadRef
	42: Neq
	43: BrFalse(45)
B10:
	44: Branch(53)
B11:
	45: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	46: Pop
	47: MoveLoc[3](Arg3: &mut TxContext)
	48: Pop
	49: MoveLoc[0](Arg0: &GlobalConfig)
	50: Pop
	51: LdConst[9](u64: 9)
	52: Abort
B12:
	53: MoveLoc[0](Arg0: &GlobalConfig)
	54: MoveLoc[3](Arg3: &mut TxContext)
	55: FreezeRef
	56: Call tx_context::sender(&TxContext): address
	57: Call config::check_pool_manager_role(&GlobalConfig, address)
	58: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	59: ImmBorrowFieldGeneric[19](Pool.unstaked_liquidity_fee_rate: u64)
	60: ReadRef
	61: StLoc[5](loc1: u64)
	62: CopyLoc[2](Arg2: u64)
	63: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	64: MutBorrowFieldGeneric[19](Pool.unstaked_liquidity_fee_rate: u64)
	65: WriteRef
	66: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	67: FreezeRef
	68: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	69: MoveLoc[5](loc1: u64)
	70: MoveLoc[2](Arg2: u64)
	71: Pack[20](UpdateUnstakedLiquidityFeeRateEvent)
	72: Call event::emit<UpdateUnstakedLiquidityFeeRateEvent>(UpdateUnstakedLiquidityFeeRateEvent)
	73: Ret
}

public update_fee_rate<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: u64, Arg3: &mut TxContext) {
L4:	loc0: u64
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(16)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[3](Arg3: &mut TxContext)
	11: Pop
	12: MoveLoc[0](Arg0: &GlobalConfig)
	13: Pop
	14: LdConst[13](u64: 13)
	15: Abort
B3:
	16: CopyLoc[2](Arg2: u64)
	17: Call config::max_fee_rate(): u64
	18: Gt
	19: BrFalse(28)
B4:
	20: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	21: Pop
	22: MoveLoc[3](Arg3: &mut TxContext)
	23: Pop
	24: MoveLoc[0](Arg0: &GlobalConfig)
	25: Pop
	26: LdConst[9](u64: 9)
	27: Abort
B5:
	28: MoveLoc[0](Arg0: &GlobalConfig)
	29: MoveLoc[3](Arg3: &mut TxContext)
	30: FreezeRef
	31: Call tx_context::sender(&TxContext): address
	32: Call config::check_pool_manager_role(&GlobalConfig, address)
	33: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	34: ImmBorrowFieldGeneric[18](Pool.fee_rate: u64)
	35: ReadRef
	36: StLoc[4](loc0: u64)
	37: CopyLoc[2](Arg2: u64)
	38: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	39: MutBorrowFieldGeneric[18](Pool.fee_rate: u64)
	40: WriteRef
	41: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	42: FreezeRef
	43: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	44: MoveLoc[4](loc0: u64)
	45: MoveLoc[2](Arg2: u64)
	46: Pack[15](UpdateFeeRateEvent)
	47: Call event::emit<UpdateFeeRateEvent>(UpdateFeeRateEvent)
	48: Ret
}

update_fee_growth_global<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: u64, Arg2: bool) {
L3:	loc0: bool
B0:
	0: CopyLoc[1](Arg1: u64)
	1: LdU64(0)
	2: Eq
	3: BrFalse(7)
B1:
	4: LdTrue
	5: StLoc[3](loc0: bool)
	6: Branch(13)
B2:
	7: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	8: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	9: ReadRef
	10: LdU128(0)
	11: Eq
	12: StLoc[3](loc0: bool)
B3:
	13: MoveLoc[3](loc0: bool)
	14: BrFalse(18)
B4:
	15: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	16: Pop
	17: Ret
B5:
	18: MoveLoc[2](Arg2: bool)
	19: BrFalse(36)
B6:
	20: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	21: ImmBorrowFieldGeneric[10](Pool.fee_growth_global_a: u128)
	22: ReadRef
	23: MoveLoc[1](Arg1: u64)
	24: CastU128
	25: LdU8(64)
	26: Shl
	27: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	28: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	29: ReadRef
	30: Div
	31: Call math_u128::wrapping_add(u128, u128): u128
	32: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	33: MutBorrowFieldGeneric[10](Pool.fee_growth_global_a: u128)
	34: WriteRef
	35: Branch(51)
B7:
	36: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	37: ImmBorrowFieldGeneric[11](Pool.fee_growth_global_b: u128)
	38: ReadRef
	39: MoveLoc[1](Arg1: u64)
	40: CastU128
	41: LdU8(64)
	42: Shl
	43: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	44: ImmBorrowFieldGeneric[3](Pool.liquidity: u128)
	45: ReadRef
	46: Div
	47: Call math_u128::wrapping_add(u128, u128): u128
	48: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	49: MutBorrowFieldGeneric[11](Pool.fee_growth_global_b: u128)
	50: WriteRef
B8:
	51: Ret
}

public update_pool_url<Ty0, Ty1>(Arg0: &GlobalConfig, Arg1: &mut Pool<Ty0, Ty1>, Arg2: String, Arg3: &mut TxContext) {
B0:
	0: CopyLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: CopyLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	3: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	4: ReadRef
	5: Not
	6: BrFalse(8)
B1:
	7: Branch(16)
B2:
	8: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[3](Arg3: &mut TxContext)
	11: Pop
	12: MoveLoc[0](Arg0: &GlobalConfig)
	13: Pop
	14: LdConst[13](u64: 13)
	15: Abort
B3:
	16: MoveLoc[0](Arg0: &GlobalConfig)
	17: MoveLoc[3](Arg3: &mut TxContext)
	18: FreezeRef
	19: Call tx_context::sender(&TxContext): address
	20: Call config::check_pool_manager_role(&GlobalConfig, address)
	21: MoveLoc[2](Arg2: String)
	22: MoveLoc[1](Arg1: &mut Pool<Ty0, Ty1>)
	23: MutBorrowFieldGeneric[5](Pool.url: String)
	24: WriteRef
	25: Ret
}

update_swap_result(Arg0: &mut SwapResult, Arg1: u64, Arg2: u64, Arg3: u64, Arg4: u64, Arg5: u64, Arg6: u64) {
B0:
	0: CopyLoc[0](Arg0: &mut SwapResult)
	1: ImmBorrowField[24](SwapResult.amount_in: u64)
	2: ReadRef
	3: CopyLoc[1](Arg1: u64)
	4: Call math_u64::add_check(u64, u64): bool
	5: BrFalse(7)
B1:
	6: Branch(11)
B2:
	7: MoveLoc[0](Arg0: &mut SwapResult)
	8: Pop
	9: LdConst[6](u64: 6)
	10: Abort
B3:
	11: CopyLoc[0](Arg0: &mut SwapResult)
	12: ImmBorrowField[26](SwapResult.amount_out: u64)
	13: ReadRef
	14: CopyLoc[2](Arg2: u64)
	15: Call math_u64::add_check(u64, u64): bool
	16: BrFalse(18)
B4:
	17: Branch(22)
B5:
	18: MoveLoc[0](Arg0: &mut SwapResult)
	19: Pop
	20: LdConst[7](u64: 7)
	21: Abort
B6:
	22: CopyLoc[0](Arg0: &mut SwapResult)
	23: ImmBorrowField[28](SwapResult.fee_amount: u64)
	24: ReadRef
	25: CopyLoc[3](Arg3: u64)
	26: Call math_u64::add_check(u64, u64): bool
	27: BrFalse(29)
B7:
	28: Branch(33)
B8:
	29: MoveLoc[0](Arg0: &mut SwapResult)
	30: Pop
	31: LdConst[8](u64: 8)
	32: Abort
B9:
	33: CopyLoc[0](Arg0: &mut SwapResult)
	34: ImmBorrowField[24](SwapResult.amount_in: u64)
	35: ReadRef
	36: MoveLoc[1](Arg1: u64)
	37: Add
	38: CopyLoc[0](Arg0: &mut SwapResult)
	39: MutBorrowField[24](SwapResult.amount_in: u64)
	40: WriteRef
	41: CopyLoc[0](Arg0: &mut SwapResult)
	42: ImmBorrowField[26](SwapResult.amount_out: u64)
	43: ReadRef
	44: MoveLoc[2](Arg2: u64)
	45: Add
	46: CopyLoc[0](Arg0: &mut SwapResult)
	47: MutBorrowField[26](SwapResult.amount_out: u64)
	48: WriteRef
	49: CopyLoc[0](Arg0: &mut SwapResult)
	50: ImmBorrowField[28](SwapResult.fee_amount: u64)
	51: ReadRef
	52: MoveLoc[3](Arg3: u64)
	53: Add
	54: CopyLoc[0](Arg0: &mut SwapResult)
	55: MutBorrowField[28](SwapResult.fee_amount: u64)
	56: WriteRef
	57: CopyLoc[0](Arg0: &mut SwapResult)
	58: ImmBorrowField[32](SwapResult.protocol_fee_amount: u64)
	59: ReadRef
	60: MoveLoc[4](Arg4: u64)
	61: Add
	62: CopyLoc[0](Arg0: &mut SwapResult)
	63: MutBorrowField[32](SwapResult.protocol_fee_amount: u64)
	64: WriteRef
	65: CopyLoc[0](Arg0: &mut SwapResult)
	66: ImmBorrowField[30](SwapResult.gauge_fee_amount: u64)
	67: ReadRef
	68: MoveLoc[6](Arg6: u64)
	69: Add
	70: CopyLoc[0](Arg0: &mut SwapResult)
	71: MutBorrowField[30](SwapResult.gauge_fee_amount: u64)
	72: WriteRef
	73: CopyLoc[0](Arg0: &mut SwapResult)
	74: ImmBorrowField[35](SwapResult.ref_fee_amount: u64)
	75: ReadRef
	76: MoveLoc[5](Arg5: u64)
	77: Add
	78: CopyLoc[0](Arg0: &mut SwapResult)
	79: MutBorrowField[35](SwapResult.ref_fee_amount: u64)
	80: WriteRef
	81: CopyLoc[0](Arg0: &mut SwapResult)
	82: ImmBorrowField[39](SwapResult.steps: u64)
	83: ReadRef
	84: LdU64(1)
	85: Add
	86: MoveLoc[0](Arg0: &mut SwapResult)
	87: MutBorrowField[39](SwapResult.steps: u64)
	88: WriteRef
	89: Ret
}

public url<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): String {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[5](Pool.url: String)
	2: ReadRef
	3: Ret
}

public mark_position_staked<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &GaugeCap, Arg2: ID) {
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(12)
B2:
	6: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	7: Pop
	8: MoveLoc[1](Arg1: &GaugeCap)
	9: Pop
	10: LdConst[13](u64: 13)
	11: Abort
B3:
	12: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	13: FreezeRef
	14: MoveLoc[1](Arg1: &GaugeCap)
	15: Call check_gauge_cap<Ty0, Ty1>(&Pool<Ty0, Ty1>, &GaugeCap)
	16: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	17: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	18: MoveLoc[2](Arg2: ID)
	19: LdTrue
	20: Call position::mark_position_staked(&mut PositionManager, ID, bool)
	21: Ret
}

public mark_position_unstaked<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &GaugeCap, Arg2: ID) {
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(12)
B2:
	6: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	7: Pop
	8: MoveLoc[1](Arg1: &GaugeCap)
	9: Pop
	10: LdConst[13](u64: 13)
	11: Abort
B3:
	12: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	13: FreezeRef
	14: MoveLoc[1](Arg1: &GaugeCap)
	15: Call check_gauge_cap<Ty0, Ty1>(&Pool<Ty0, Ty1>, &GaugeCap)
	16: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	17: MutBorrowFieldGeneric[1](Pool.position_manager: PositionManager)
	18: MoveLoc[2](Arg2: ID)
	19: LdFalse
	20: Call position::mark_position_staked(&mut PositionManager, ID, bool)
	21: Ret
}

calculate_fees<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: u64, Arg2: u128, Arg3: u128, Arg4: u64): u128 * u64 {
L5:	loc0: u128
L6:	loc1: u64
L7:	loc2: u128
L8:	loc3: u64
L9:	loc4: u128
L10:	loc5: u64
B0:
	0: CopyLoc[2](Arg2: u128)
	1: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	2: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	3: ReadRef
	4: Eq
	5: BrFalse(11)
B1:
	6: LdU128(0)
	7: MoveLoc[1](Arg1: u64)
	8: StLoc[8](loc3: u64)
	9: StLoc[7](loc2: u128)
	10: Branch(48)
B2:
	11: CopyLoc[3](Arg3: u128)
	12: LdU128(0)
	13: Eq
	14: BrFalse(29)
B3:
	15: MoveLoc[1](Arg1: u64)
	16: CastU128
	17: LdU128(0)
	18: MoveLoc[4](Arg4: u64)
	19: Call apply_unstaked_fees(u128, u128, u64): u128 * u128
	20: StLoc[9](loc4: u128)
	21: LdConst[23](u128: 1844..)
	22: MoveLoc[2](Arg2: u128)
	23: Call full_math_u128::mul_div_floor(u128, u128, u128): u128
	24: MoveLoc[9](loc4: u128)
	25: CastU64
	26: StLoc[6](loc1: u64)
	27: StLoc[5](loc0: u128)
	28: Branch(44)
B4:
	29: MoveLoc[1](Arg1: u64)
	30: CopyLoc[2](Arg2: u128)
	31: CopyLoc[3](Arg3: u128)
	32: MoveLoc[4](Arg4: u64)
	33: Call split_fees(u64, u128, u128, u64): u64 * u64
	34: StLoc[10](loc5: u64)
	35: CastU128
	36: LdConst[23](u128: 1844..)
	37: MoveLoc[2](Arg2: u128)
	38: MoveLoc[3](Arg3: u128)
	39: Sub
	40: Call full_math_u128::mul_div_floor(u128, u128, u128): u128
	41: MoveLoc[10](loc5: u64)
	42: StLoc[6](loc1: u64)
	43: StLoc[5](loc0: u128)
B5:
	44: MoveLoc[5](loc0: u128)
	45: MoveLoc[6](loc1: u64)
	46: StLoc[8](loc3: u64)
	47: StLoc[7](loc2: u128)
B6:
	48: MoveLoc[7](loc2: u128)
	49: MoveLoc[8](loc3: u64)
	50: Ret
}

split_fees(Arg0: u64, Arg1: u128, Arg2: u128, Arg3: u64): u64 * u64 {
L4:	loc0: u128
L5:	loc1: u128
B0:
	0: CopyLoc[0](Arg0: u64)
	1: CastU128
	2: MoveLoc[2](Arg2: u128)
	3: MoveLoc[1](Arg1: u128)
	4: Call full_math_u128::mul_div_ceil(u128, u128, u128): u128
	5: StLoc[5](loc1: u128)
	6: MoveLoc[0](Arg0: u64)
	7: CastU128
	8: CopyLoc[5](loc1: u128)
	9: Sub
	10: MoveLoc[5](loc1: u128)
	11: MoveLoc[3](Arg3: u64)
	12: Call apply_unstaked_fees(u128, u128, u64): u128 * u128
	13: StLoc[4](loc0: u128)
	14: CastU64
	15: MoveLoc[4](loc0: u128)
	16: CastU64
	17: Ret
}

apply_unstaked_fees(Arg0: u128, Arg1: u128, Arg2: u64): u128 * u128 {
L3:	loc0: u128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: MoveLoc[2](Arg2: u64)
	2: CastU128
	3: LdU128(10000)
	4: Call full_math_u128::mul_div_ceil(u128, u128, u128): u128
	5: StLoc[3](loc0: u128)
	6: MoveLoc[0](Arg0: u128)
	7: CopyLoc[3](loc0: u128)
	8: Sub
	9: MoveLoc[1](Arg1: u128)
	10: MoveLoc[3](loc0: u128)
	11: Add
	12: Ret
}

public update_magma_distribution_growth_global<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &GaugeCap, Arg2: &Clock) {
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(14)
B2:
	6: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	7: Pop
	8: MoveLoc[1](Arg1: &GaugeCap)
	9: Pop
	10: MoveLoc[2](Arg2: &Clock)
	11: Pop
	12: LdConst[13](u64: 13)
	13: Abort
B3:
	14: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	15: FreezeRef
	16: MoveLoc[1](Arg1: &GaugeCap)
	17: Call check_gauge_cap<Ty0, Ty1>(&Pool<Ty0, Ty1>, &GaugeCap)
	18: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	19: MoveLoc[2](Arg2: &Clock)
	20: Call update_magma_distribution_growth_global_internal<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, &Clock): u64
	21: Pop
	22: Ret
}

update_magma_distribution_growth_global_internal<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &Clock): u64 {
L2:	loc0: u64
L3:	loc1: u64
L4:	loc2: u64
L5:	loc3: u64
B0:
	0: MoveLoc[1](Arg1: &Clock)
	1: Call clock::timestamp_ms(&Clock): u64
	2: LdU64(1000)
	3: Div
	4: StLoc[3](loc1: u64)
	5: CopyLoc[3](loc1: u64)
	6: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	7: ImmBorrowFieldGeneric[28](Pool.magma_distribution_last_updated: u64)
	8: ReadRef
	9: Sub
	10: StLoc[2](loc0: u64)
	11: LdU64(0)
	12: StLoc[4](loc2: u64)
	13: CopyLoc[2](loc0: u64)
	14: LdU64(0)
	15: Neq
	16: BrFalse(86)
B1:
	17: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	18: ImmBorrowFieldGeneric[29](Pool.magma_distribution_reserve: u64)
	19: ReadRef
	20: LdU64(0)
	21: Gt
	22: BrFalse(81)
B2:
	23: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	24: ImmBorrowFieldGeneric[30](Pool.magma_distribution_rate: u128)
	25: ReadRef
	26: MoveLoc[2](loc0: u64)
	27: CastU128
	28: LdConst[23](u128: 1844..)
	29: Call full_math_u128::mul_div_floor(u128, u128, u128): u128
	30: CastU64
	31: StLoc[5](loc3: u64)
	32: CopyLoc[5](loc3: u64)
	33: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	34: ImmBorrowFieldGeneric[29](Pool.magma_distribution_reserve: u64)
	35: ReadRef
	36: Gt
	37: BrFalse(42)
B3:
	38: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	39: ImmBorrowFieldGeneric[29](Pool.magma_distribution_reserve: u64)
	40: ReadRef
	41: StLoc[5](loc3: u64)
B4:
	42: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	43: ImmBorrowFieldGeneric[29](Pool.magma_distribution_reserve: u64)
	44: ReadRef
	45: CopyLoc[5](loc3: u64)
	46: Sub
	47: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	48: MutBorrowFieldGeneric[29](Pool.magma_distribution_reserve: u64)
	49: WriteRef
	50: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	51: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	52: ReadRef
	53: LdU128(0)
	54: Gt
	55: BrFalse(71)
B5:
	56: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	57: ImmBorrowFieldGeneric[12](Pool.magma_distribution_growth_global: u128)
	58: ReadRef
	59: CopyLoc[5](loc3: u64)
	60: CastU128
	61: LdConst[23](u128: 1844..)
	62: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	63: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	64: ReadRef
	65: Call full_math_u128::mul_div_floor(u128, u128, u128): u128
	66: Add
	67: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	68: MutBorrowFieldGeneric[12](Pool.magma_distribution_growth_global: u128)
	69: WriteRef
	70: Branch(79)
B6:
	71: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	72: ImmBorrowFieldGeneric[31](Pool.magma_distribution_rollover: u64)
	73: ReadRef
	74: CopyLoc[5](loc3: u64)
	75: Add
	76: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	77: MutBorrowFieldGeneric[31](Pool.magma_distribution_rollover: u64)
	78: WriteRef
B7:
	79: MoveLoc[5](loc3: u64)
	80: StLoc[4](loc2: u64)
B8:
	81: MoveLoc[3](loc1: u64)
	82: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	83: MutBorrowFieldGeneric[28](Pool.magma_distribution_last_updated: u64)
	84: WriteRef
	85: Branch(88)
B9:
	86: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	87: Pop
B10:
	88: MoveLoc[4](loc2: u64)
	89: Ret
}

check_tick_range(Arg0: I32, Arg1: I32): bool {
L2:	loc0: bool
B0:
	0: CopyLoc[0](Arg0: I32)
	1: CopyLoc[1](Arg1: I32)
	2: Call i32::gte(I32, I32): bool
	3: BrFalse(7)
B1:
	4: LdTrue
	5: StLoc[2](loc0: bool)
	6: Branch(18)
B2:
	7: MoveLoc[0](Arg0: I32)
	8: Call tick_math::min_tick(): I32
	9: Call i32::lt(I32, I32): bool
	10: BrFalse(14)
B3:
	11: LdTrue
	12: StLoc[2](loc0: bool)
	13: Branch(18)
B4:
	14: MoveLoc[1](Arg1: I32)
	15: Call tick_math::max_tick(): I32
	16: Call i32::gt(I32, I32): bool
	17: StLoc[2](loc0: bool)
B5:
	18: MoveLoc[2](loc0: bool)
	19: BrFalse(22)
B6:
	20: LdFalse
	21: Ret
B7:
	22: LdTrue
	23: Ret
}

public get_magma_distribution_growth_inside<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: I32, Arg2: I32, Arg3: u128): u128 {
B0:
	0: CopyLoc[1](Arg1: I32)
	1: CopyLoc[2](Arg2: I32)
	2: Call check_tick_range(I32, I32): bool
	3: BrFalse(5)
B1:
	4: Branch(9)
B2:
	5: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	6: Pop
	7: LdU64(9223378947457155071)
	8: Abort
B3:
	9: CopyLoc[3](Arg3: u128)
	10: LdU128(0)
	11: Eq
	12: BrFalse(17)
B4:
	13: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	14: ImmBorrowFieldGeneric[12](Pool.magma_distribution_growth_global: u128)
	15: ReadRef
	16: StLoc[3](Arg3: u128)
B5:
	17: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	18: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	19: ReadRef
	20: MoveLoc[3](Arg3: u128)
	21: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	22: MoveLoc[1](Arg1: I32)
	23: Call borrow_tick<Ty0, Ty1>(&Pool<Ty0, Ty1>, I32): &Tick
	24: ReadRef
	25: Call option::some<Tick>(Tick): Option<Tick>
	26: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	27: MoveLoc[2](Arg2: I32)
	28: Call borrow_tick<Ty0, Ty1>(&Pool<Ty0, Ty1>, I32): &Tick
	29: ReadRef
	30: Call option::some<Tick>(Tick): Option<Tick>
	31: Call tick::get_magma_distribution_growth_in_range(I32, u128, Option<Tick>, Option<Tick>): u128
	32: Ret
}

update_magma_distribution_internal<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: I128, Arg2: I32, Arg3: I32, Arg4: &Clock) {
L5:	loc0: bool
L6:	loc1: Option<Tick>
L7:	loc2: Option<Tick>
L8:	loc3: bool
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	2: ReadRef
	3: CopyLoc[2](Arg2: I32)
	4: Call i32::gte(I32, I32): bool
	5: BrFalse(13)
B1:
	6: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	7: ImmBorrowFieldGeneric[8](Pool.current_tick_index: I32)
	8: ReadRef
	9: CopyLoc[3](Arg3: I32)
	10: Call i32::lt(I32, I32): bool
	11: StLoc[5](loc0: bool)
	12: Branch(15)
B2:
	13: LdFalse
	14: StLoc[5](loc0: bool)
B3:
	15: MoveLoc[5](loc0: bool)
	16: BrFalse(63)
B4:
	17: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	18: MoveLoc[4](Arg4: &Clock)
	19: Call update_magma_distribution_growth_global_internal<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, &Clock): u64
	20: Pop
	21: CopyLoc[1](Arg1: I128)
	22: Call i128::is_neg(I128): bool
	23: BrFalse(36)
B5:
	24: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	25: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	26: ReadRef
	27: CopyLoc[1](Arg1: I128)
	28: Call i128::abs_u128(I128): u128
	29: Ge
	30: BrFalse(32)
B6:
	31: Branch(52)
B7:
	32: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	33: Pop
	34: LdU64(9223379024766566399)
	35: Abort
B8:
	36: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	37: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	38: ReadRef
	39: Call i128::from(u128): I128
	40: CopyLoc[1](Arg1: I128)
	41: Call i128::overflowing_add(I128, I128): I128 * bool
	42: StLoc[8](loc3: bool)
	43: Pop
	44: MoveLoc[8](loc3: bool)
	45: Not
	46: BrFalse(48)
B9:
	47: Branch(52)
B10:
	48: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	49: Pop
	50: LdU64(9223379033357877270)
	51: Abort
B11:
	52: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	53: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	54: ReadRef
	55: Call i128::from(u128): I128
	56: CopyLoc[1](Arg1: I128)
	57: Call i128::add(I128, I128): I128
	58: Call i128::as_u128(I128): u128
	59: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	60: MutBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	61: WriteRef
	62: Branch(65)
B12:
	63: MoveLoc[4](Arg4: &Clock)
	64: Pop
B13:
	65: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	66: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	67: CopyLoc[2](Arg2: I32)
	68: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	69: StLoc[6](loc1: Option<Tick>)
	70: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	71: ImmBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	72: CopyLoc[3](Arg3: I32)
	73: Call tick::try_borrow_tick(&TickManager, I32): Option<Tick>
	74: StLoc[7](loc2: Option<Tick>)
	75: ImmBorrowLoc[6](loc1: Option<Tick>)
	76: Call option::is_some<Tick>(&Option<Tick>): bool
	77: BrFalse(84)
B14:
	78: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	79: MutBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	80: MoveLoc[2](Arg2: I32)
	81: CopyLoc[1](Arg1: I128)
	82: LdFalse
	83: Call tick::update_magma_stake(&mut TickManager, I32, I128, bool)
B15:
	84: ImmBorrowLoc[7](loc2: Option<Tick>)
	85: Call option::is_some<Tick>(&Option<Tick>): bool
	86: BrFalse(94)
B16:
	87: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	88: MutBorrowFieldGeneric[7](Pool.tick_manager: TickManager)
	89: MoveLoc[3](Arg3: I32)
	90: MoveLoc[1](Arg1: I128)
	91: LdTrue
	92: Call tick::update_magma_stake(&mut TickManager, I32, I128, bool)
	93: Branch(96)
B17:
	94: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	95: Pop
B18:
	96: Ret
}

public stake_in_magma_distribution<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &GaugeCap, Arg2: u128, Arg3: I32, Arg4: I32, Arg5: &Clock) {
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(14)
B2:
	6: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	7: Pop
	8: MoveLoc[1](Arg1: &GaugeCap)
	9: Pop
	10: MoveLoc[5](Arg5: &Clock)
	11: Pop
	12: LdConst[13](u64: 13)
	13: Abort
B3:
	14: CopyLoc[2](Arg2: u128)
	15: LdU128(0)
	16: Neq
	17: BrFalse(19)
B4:
	18: Branch(27)
B5:
	19: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	20: Pop
	21: MoveLoc[1](Arg1: &GaugeCap)
	22: Pop
	23: MoveLoc[5](Arg5: &Clock)
	24: Pop
	25: LdU64(9223379140730683391)
	26: Abort
B6:
	27: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	28: FreezeRef
	29: MoveLoc[1](Arg1: &GaugeCap)
	30: Call check_gauge_cap<Ty0, Ty1>(&Pool<Ty0, Ty1>, &GaugeCap)
	31: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	32: MoveLoc[2](Arg2: u128)
	33: Call i128::from(u128): I128
	34: MoveLoc[3](Arg3: I32)
	35: MoveLoc[4](Arg4: I32)
	36: MoveLoc[5](Arg5: &Clock)
	37: Call update_magma_distribution_internal<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, I128, I32, I32, &Clock)
	38: Ret
}

public unstake_from_magma_distribution<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &GaugeCap, Arg2: u128, Arg3: I32, Arg4: I32, Arg5: &Clock) {
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(14)
B2:
	6: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	7: Pop
	8: MoveLoc[1](Arg1: &GaugeCap)
	9: Pop
	10: MoveLoc[5](Arg5: &Clock)
	11: Pop
	12: LdConst[13](u64: 13)
	13: Abort
B3:
	14: CopyLoc[2](Arg2: u128)
	15: LdU128(0)
	16: Neq
	17: BrFalse(19)
B4:
	18: Branch(27)
B5:
	19: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	20: Pop
	21: MoveLoc[1](Arg1: &GaugeCap)
	22: Pop
	23: MoveLoc[5](Arg5: &Clock)
	24: Pop
	25: LdU64(9223379200860225535)
	26: Abort
B6:
	27: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	28: FreezeRef
	29: MoveLoc[1](Arg1: &GaugeCap)
	30: Call check_gauge_cap<Ty0, Ty1>(&Pool<Ty0, Ty1>, &GaugeCap)
	31: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	32: MoveLoc[2](Arg2: u128)
	33: Call i128::from(u128): I128
	34: Call i128::neg(I128): I128
	35: MoveLoc[3](Arg3: I32)
	36: MoveLoc[4](Arg4: I32)
	37: MoveLoc[5](Arg5: &Clock)
	38: Call update_magma_distribution_internal<Ty0, Ty1>(&mut Pool<Ty0, Ty1>, I128, I32, I32, &Clock)
	39: Ret
}

public get_magma_distribution_last_updated<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u64 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[28](Pool.magma_distribution_last_updated: u64)
	2: ReadRef
	3: Ret
}

public get_magma_distribution_growth_global<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u128 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[12](Pool.magma_distribution_growth_global: u128)
	2: ReadRef
	3: Ret
}

public get_magma_distribution_reserve<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u64 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[29](Pool.magma_distribution_reserve: u64)
	2: ReadRef
	3: Ret
}

public get_magma_distribution_staked_liquidity<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u128 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[17](Pool.magma_distribution_staked_liquidity: u128)
	2: ReadRef
	3: Ret
}

public get_magma_distribution_gauger_id<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): ID {
B0:
	0: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[32](Pool.magma_distribution_gauger_id: Option<ID>)
	2: Call option::is_some<ID>(&Option<ID>): bool
	3: BrFalse(5)
B1:
	4: Branch(9)
B2:
	5: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	6: Pop
	7: LdU64(9223379295349506047)
	8: Abort
B3:
	9: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	10: ImmBorrowFieldGeneric[32](Pool.magma_distribution_gauger_id: Option<ID>)
	11: Call option::borrow<ID>(&Option<ID>): &ID
	12: ReadRef
	13: Ret
}

public get_magma_distribution_rollover<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>): u64 {
B0:
	0: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[31](Pool.magma_distribution_rollover: u64)
	2: ReadRef
	3: Ret
}

public init_magma_distribution_gauge<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &GaugeCap) {
B0:
	0: CopyLoc[1](Arg1: &GaugeCap)
	1: Call gauge_cap::get_pool_id(&GaugeCap): ID
	2: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	3: FreezeRef
	4: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	5: Eq
	6: BrFalse(8)
B1:
	7: Branch(14)
B2:
	8: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	9: Pop
	10: MoveLoc[1](Arg1: &GaugeCap)
	11: Pop
	12: LdU64(9223379334004211711)
	13: Abort
B3:
	14: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	15: MutBorrowFieldGeneric[32](Pool.magma_distribution_gauger_id: Option<ID>)
	16: MoveLoc[1](Arg1: &GaugeCap)
	17: Call gauge_cap::get_gauge_id(&GaugeCap): ID
	18: Call option::fill<ID>(&mut Option<ID>, ID)
	19: Ret
}

check_gauge_cap<Ty0, Ty1>(Arg0: &Pool<Ty0, Ty1>, Arg1: &GaugeCap) {
L2:	loc0: bool
L3:	loc1: bool
L4:	loc2: ID
L5:	loc3: &ID
L6:	loc4: &Option<ID>
B0:
	0: CopyLoc[1](Arg1: &GaugeCap)
	1: Call gauge_cap::get_pool_id(&GaugeCap): ID
	2: CopyLoc[0](Arg0: &Pool<Ty0, Ty1>)
	3: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	4: Eq
	5: BrFalse(32)
B1:
	6: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	7: ImmBorrowFieldGeneric[32](Pool.magma_distribution_gauger_id: Option<ID>)
	8: StLoc[6](loc4: &Option<ID>)
	9: CopyLoc[6](loc4: &Option<ID>)
	10: Call option::is_some<ID>(&Option<ID>): bool
	11: BrFalse(23)
B2:
	12: MoveLoc[6](loc4: &Option<ID>)
	13: Call option::borrow<ID>(&Option<ID>): &ID
	14: StLoc[5](loc3: &ID)
	15: MoveLoc[1](Arg1: &GaugeCap)
	16: Call gauge_cap::get_gauge_id(&GaugeCap): ID
	17: StLoc[4](loc2: ID)
	18: MoveLoc[5](loc3: &ID)
	19: ImmBorrowLoc[4](loc2: ID)
	20: Eq
	21: StLoc[3](loc1: bool)
	22: Branch(29)
B3:
	23: MoveLoc[6](loc4: &Option<ID>)
	24: Pop
	25: MoveLoc[1](Arg1: &GaugeCap)
	26: Pop
	27: LdFalse
	28: StLoc[3](loc1: bool)
B4:
	29: MoveLoc[3](loc1: bool)
	30: StLoc[2](loc0: bool)
	31: Branch(38)
B5:
	32: MoveLoc[0](Arg0: &Pool<Ty0, Ty1>)
	33: Pop
	34: MoveLoc[1](Arg1: &GaugeCap)
	35: Pop
	36: LdFalse
	37: StLoc[2](loc0: bool)
B6:
	38: MoveLoc[2](loc0: bool)
	39: BrFalse(41)
B7:
	40: Branch(43)
B8:
	41: LdU64(9223379355479048191)
	42: Abort
B9:
	43: Ret
}

public sync_magma_distribution_reward<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &GaugeCap, Arg2: u128, Arg3: u64, Arg4: u64) {
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(12)
B2:
	6: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	7: Pop
	8: MoveLoc[1](Arg1: &GaugeCap)
	9: Pop
	10: LdConst[13](u64: 13)
	11: Abort
B3:
	12: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	13: FreezeRef
	14: MoveLoc[1](Arg1: &GaugeCap)
	15: Call check_gauge_cap<Ty0, Ty1>(&Pool<Ty0, Ty1>, &GaugeCap)
	16: MoveLoc[2](Arg2: u128)
	17: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	18: MutBorrowFieldGeneric[30](Pool.magma_distribution_rate: u128)
	19: WriteRef
	20: MoveLoc[3](Arg3: u64)
	21: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	22: MutBorrowFieldGeneric[29](Pool.magma_distribution_reserve: u64)
	23: WriteRef
	24: MoveLoc[4](Arg4: u64)
	25: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	26: MutBorrowFieldGeneric[33](Pool.magma_distribution_period_finish: u64)
	27: WriteRef
	28: LdU64(0)
	29: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	30: MutBorrowFieldGeneric[31](Pool.magma_distribution_rollover: u64)
	31: WriteRef
	32: Ret
}

public collect_magma_distribution_gauger_fees<Ty0, Ty1>(Arg0: &mut Pool<Ty0, Ty1>, Arg1: &GaugeCap): Balance<Ty0> * Balance<Ty1> {
L2:	loc0: Balance<Ty0>
L3:	loc1: Balance<Ty1>
B0:
	0: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	1: ImmBorrowFieldGeneric[2](Pool.is_pause: bool)
	2: ReadRef
	3: Not
	4: BrFalse(6)
B1:
	5: Branch(12)
B2:
	6: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	7: Pop
	8: MoveLoc[1](Arg1: &GaugeCap)
	9: Pop
	10: LdConst[13](u64: 13)
	11: Abort
B3:
	12: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	13: FreezeRef
	14: MoveLoc[1](Arg1: &GaugeCap)
	15: Call check_gauge_cap<Ty0, Ty1>(&Pool<Ty0, Ty1>, &GaugeCap)
	16: Call balance::zero<Ty0>(): Balance<Ty0>
	17: StLoc[2](loc0: Balance<Ty0>)
	18: Call balance::zero<Ty1>(): Balance<Ty1>
	19: StLoc[3](loc1: Balance<Ty1>)
	20: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	21: ImmBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	22: ImmBorrowField[1](PoolFee.coin_a: u64)
	23: ReadRef
	24: LdU64(0)
	25: Gt
	26: BrFalse(42)
B4:
	27: MutBorrowLoc[2](loc0: Balance<Ty0>)
	28: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	29: MutBorrowFieldGeneric[15](Pool.coin_a: Balance<Ty0>)
	30: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	31: ImmBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	32: ImmBorrowField[1](PoolFee.coin_a: u64)
	33: ReadRef
	34: Call balance::split<Ty0>(&mut Balance<Ty0>, u64): Balance<Ty0>
	35: Call balance::join<Ty0>(&mut Balance<Ty0>, Balance<Ty0>): u64
	36: Pop
	37: LdU64(0)
	38: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	39: MutBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	40: MutBorrowField[1](PoolFee.coin_a: u64)
	41: WriteRef
B5:
	42: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	43: ImmBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	44: ImmBorrowField[2](PoolFee.coin_b: u64)
	45: ReadRef
	46: LdU64(0)
	47: Gt
	48: BrFalse(64)
B6:
	49: MutBorrowLoc[3](loc1: Balance<Ty1>)
	50: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	51: MutBorrowFieldGeneric[16](Pool.coin_b: Balance<Ty1>)
	52: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	53: ImmBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	54: ImmBorrowField[2](PoolFee.coin_b: u64)
	55: ReadRef
	56: Call balance::split<Ty1>(&mut Balance<Ty1>, u64): Balance<Ty1>
	57: Call balance::join<Ty1>(&mut Balance<Ty1>, Balance<Ty1>): u64
	58: Pop
	59: LdU64(0)
	60: CopyLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	61: MutBorrowFieldGeneric[0](Pool.magma_distribution_gauger_fee: PoolFee)
	62: MutBorrowField[2](PoolFee.coin_b: u64)
	63: WriteRef
B7:
	64: MoveLoc[0](Arg0: &mut Pool<Ty0, Ty1>)
	65: FreezeRef
	66: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	67: ImmBorrowLoc[2](loc0: Balance<Ty0>)
	68: Call balance::value<Ty0>(&Balance<Ty0>): u64
	69: ImmBorrowLoc[3](loc1: Balance<Ty1>)
	70: Call balance::value<Ty1>(&Balance<Ty1>): u64
	71: Pack[19](CollectGaugeFeeEvent)
	72: Call event::emit<CollectGaugeFeeEvent>(CollectGaugeFeeEvent)
	73: MoveLoc[2](loc0: Balance<Ty0>)
	74: MoveLoc[3](loc1: Balance<Ty1>)
	75: Ret
}

Constants [
	0 => u64: 0
	1 => u64: 1
	2 => u64: 2
	3 => u64: 3
	4 => u64: 4
	5 => u64: 5
	6 => u64: 6
	7 => u64: 7
	8 => u64: 8
	9 => u64: 9
	10 => u64: 10
	11 => u64: 11
	12 => u64: 12
	13 => u64: 13
	14 => u64: 14
	15 => u64: 15
	16 => u64: 16
	17 => u64: 17
	18 => u64: 18
	19 => u64: 19
	20 => u64: 20
	21 => vector<u8>: "ErrStakedLiquidityOverflow" // interpreted as UTF8 string
	22 => vector<u8>: "staked liquidity overflow" // interpreted as UTF8 string
	23 => u128: 18446744073709551616
	24 => address: 0x0000000000000000000000000000000000000000000000000000000000000000
	25 => vector<u8>: "name" // interpreted as UTF8 string
	26 => vector<u8>: "coin_a" // interpreted as UTF8 string
	27 => vector<u8>: "coin_b" // interpreted as UTF8 string
	28 => vector<u8>: "link" // interpreted as UTF8 string
	29 => vector<u8>: "image_url" // interpreted as UTF8 string
	30 => vector<u8>: "description" // interpreted as UTF8 string
	31 => vector<u8>: "project_url" // interpreted as UTF8 string
	32 => vector<u8>: "creator" // interpreted as UTF8 string
]
}

