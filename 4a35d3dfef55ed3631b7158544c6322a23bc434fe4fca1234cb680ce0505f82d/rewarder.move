// Move bytecode v6
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.rewarder {
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::full_math_u128;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config;
use 0000000000000000000000000000000000000000000000000000000000000001::option;
use 0000000000000000000000000000000000000000000000000000000000000001::type_name;
use 0000000000000000000000000000000000000000000000000000000000000002::bag;
use 0000000000000000000000000000000000000000000000000000000000000002::balance;
use 0000000000000000000000000000000000000000000000000000000000000002::event;
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::transfer;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct RewarderManager has store {
	rewarders: vector<Rewarder>,
	points_released: u128,
	points_growth_global: u128,
	last_updated_time: u64
}

struct Rewarder has copy, drop, store {
	reward_coin: TypeName,
	emissions_per_second: u128,
	growth_global: u128
}

struct RewarderGlobalVault has store, key {
	id: UID,
	balances: Bag
}

struct RewarderInitEvent has copy, drop {
	global_vault_id: ID
}

struct DepositEvent has copy, drop, store {
	reward_type: TypeName,
	deposit_amount: u64,
	after_amount: u64
}

struct EmergentWithdrawEvent has copy, drop, store {
	reward_type: TypeName,
	withdraw_amount: u64,
	after_amount: u64
}

public(friend) new(): RewarderManager {
B0:
	0: VecPack(21, 0)
	1: LdU128(0)
	2: LdU128(0)
	3: LdU64(0)
	4: Pack[0](RewarderManager)
	5: Ret
}

public(friend) add_rewarder<Ty0>(Arg0: &mut RewarderManager) {
L1:	loc0: Option<u64>
B0:
	0: CopyLoc[0](Arg0: &mut RewarderManager)
	1: FreezeRef
	2: Call rewarder_index<Ty0>(&RewarderManager): Option<u64>
	3: StLoc[1](loc0: Option<u64>)
	4: ImmBorrowLoc[1](loc0: Option<u64>)
	5: Call option::is_none<u64>(&Option<u64>): bool
	6: BrFalse(8)
B1:
	7: Branch(12)
B2:
	8: MoveLoc[0](Arg0: &mut RewarderManager)
	9: Pop
	10: LdConst[1](u64: 2)
	11: Abort
B3:
	12: CopyLoc[0](Arg0: &mut RewarderManager)
	13: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	14: VecLen(21)
	15: LdU64(2)
	16: Le
	17: BrFalse(19)
B4:
	18: Branch(23)
B5:
	19: MoveLoc[0](Arg0: &mut RewarderManager)
	20: Pop
	21: LdConst[0](u64: 1)
	22: Abort
B6:
	23: MoveLoc[0](Arg0: &mut RewarderManager)
	24: MutBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	25: Call type_name::get<Ty0>(): TypeName
	26: LdU128(0)
	27: LdU128(0)
	28: Pack[1](Rewarder)
	29: VecPushBack(21)
	30: Ret
}

public balance_of<Ty0>(Arg0: &RewarderGlobalVault): u64 {
L1:	loc0: TypeName
B0:
	0: Call type_name::get<Ty0>(): TypeName
	1: StLoc[1](loc0: TypeName)
	2: CopyLoc[0](Arg0: &RewarderGlobalVault)
	3: ImmBorrowField[1](RewarderGlobalVault.balances: Bag)
	4: CopyLoc[1](loc0: TypeName)
	5: Call bag::contains<TypeName>(&Bag, TypeName): bool
	6: Not
	7: BrFalse(12)
B1:
	8: MoveLoc[0](Arg0: &RewarderGlobalVault)
	9: Pop
	10: LdU64(0)
	11: Ret
B2:
	12: MoveLoc[0](Arg0: &RewarderGlobalVault)
	13: ImmBorrowField[1](RewarderGlobalVault.balances: Bag)
	14: MoveLoc[1](loc0: TypeName)
	15: Call bag::borrow<TypeName, Balance<Ty0>>(&Bag, TypeName): &Balance<Ty0>
	16: Call balance::value<Ty0>(&Balance<Ty0>): u64
	17: Ret
}

public balances(Arg0: &RewarderGlobalVault): &Bag {
B0:
	0: MoveLoc[0](Arg0: &RewarderGlobalVault)
	1: ImmBorrowField[1](RewarderGlobalVault.balances: Bag)
	2: Ret
}

public(friend) borrow_mut_rewarder<Ty0>(Arg0: &mut RewarderManager): &mut Rewarder {
L1:	loc0: u64
L2:	loc1: TypeName
B0:
	0: LdU64(0)
	1: StLoc[1](loc0: u64)
	2: Call type_name::get<Ty0>(): TypeName
	3: StLoc[2](loc1: TypeName)
B1:
	4: CopyLoc[1](loc0: u64)
	5: CopyLoc[0](Arg0: &mut RewarderManager)
	6: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	7: VecLen(21)
	8: Lt
	9: BrFalse(30)
B2:
	10: Branch(11)
B3:
	11: CopyLoc[0](Arg0: &mut RewarderManager)
	12: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	13: CopyLoc[1](loc0: u64)
	14: VecImmBorrow(21)
	15: ImmBorrowField[2](Rewarder.reward_coin: TypeName)
	16: ReadRef
	17: CopyLoc[2](loc1: TypeName)
	18: Eq
	19: BrFalse(25)
B4:
	20: MoveLoc[0](Arg0: &mut RewarderManager)
	21: MutBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	22: MoveLoc[1](loc0: u64)
	23: VecMutBorrow(21)
	24: Ret
B5:
	25: MoveLoc[1](loc0: u64)
	26: LdU64(1)
	27: Add
	28: StLoc[1](loc0: u64)
	29: Branch(4)
B6:
	30: MoveLoc[0](Arg0: &mut RewarderManager)
	31: Pop
	32: LdConst[4](u64: 5)
	33: Abort
}

public borrow_rewarder<Ty0>(Arg0: &RewarderManager): &Rewarder {
L1:	loc0: u64
L2:	loc1: TypeName
B0:
	0: LdU64(0)
	1: StLoc[1](loc0: u64)
	2: Call type_name::get<Ty0>(): TypeName
	3: StLoc[2](loc1: TypeName)
B1:
	4: CopyLoc[1](loc0: u64)
	5: CopyLoc[0](Arg0: &RewarderManager)
	6: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	7: VecLen(21)
	8: Lt
	9: BrFalse(30)
B2:
	10: Branch(11)
B3:
	11: CopyLoc[0](Arg0: &RewarderManager)
	12: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	13: CopyLoc[1](loc0: u64)
	14: VecImmBorrow(21)
	15: ImmBorrowField[2](Rewarder.reward_coin: TypeName)
	16: ReadRef
	17: CopyLoc[2](loc1: TypeName)
	18: Eq
	19: BrFalse(25)
B4:
	20: MoveLoc[0](Arg0: &RewarderManager)
	21: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	22: MoveLoc[1](loc0: u64)
	23: VecImmBorrow(21)
	24: Ret
B5:
	25: MoveLoc[1](loc0: u64)
	26: LdU64(1)
	27: Add
	28: StLoc[1](loc0: u64)
	29: Branch(4)
B6:
	30: MoveLoc[0](Arg0: &RewarderManager)
	31: Pop
	32: LdConst[4](u64: 5)
	33: Abort
}

public deposit_reward<Ty0>(Arg0: &GlobalConfig, Arg1: &mut RewarderGlobalVault, Arg2: Balance<Ty0>): u64 {
L3:	loc0: u64
L4:	loc1: u64
L5:	loc2: TypeName
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: Call type_name::get<Ty0>(): TypeName
	3: StLoc[5](loc2: TypeName)
	4: CopyLoc[1](Arg1: &mut RewarderGlobalVault)
	5: ImmBorrowField[1](RewarderGlobalVault.balances: Bag)
	6: CopyLoc[5](loc2: TypeName)
	7: Call bag::contains<TypeName>(&Bag, TypeName): bool
	8: Not
	9: BrFalse(15)
B1:
	10: CopyLoc[1](Arg1: &mut RewarderGlobalVault)
	11: MutBorrowField[1](RewarderGlobalVault.balances: Bag)
	12: CopyLoc[5](loc2: TypeName)
	13: Call balance::zero<Ty0>(): Balance<Ty0>
	14: Call bag::add<TypeName, Balance<Ty0>>(&mut Bag, TypeName, Balance<Ty0>)
B2:
	15: ImmBorrowLoc[2](Arg2: Balance<Ty0>)
	16: Call balance::value<Ty0>(&Balance<Ty0>): u64
	17: StLoc[4](loc1: u64)
	18: MoveLoc[1](Arg1: &mut RewarderGlobalVault)
	19: MutBorrowField[1](RewarderGlobalVault.balances: Bag)
	20: CopyLoc[5](loc2: TypeName)
	21: Call bag::borrow_mut<TypeName, Balance<Ty0>>(&mut Bag, TypeName): &mut Balance<Ty0>
	22: MoveLoc[2](Arg2: Balance<Ty0>)
	23: Call balance::join<Ty0>(&mut Balance<Ty0>, Balance<Ty0>): u64
	24: StLoc[3](loc0: u64)
	25: MoveLoc[5](loc2: TypeName)
	26: MoveLoc[4](loc1: u64)
	27: CopyLoc[3](loc0: u64)
	28: Pack[4](DepositEvent)
	29: Call event::emit<DepositEvent>(DepositEvent)
	30: MoveLoc[3](loc0: u64)
	31: Ret
}

public emergent_withdraw<Ty0>(Arg0: &AdminCap, Arg1: &GlobalConfig, Arg2: &mut RewarderGlobalVault, Arg3: u64): Balance<Ty0> {
B0:
	0: MoveLoc[1](Arg1: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: Call type_name::get<Ty0>(): TypeName
	3: CopyLoc[3](Arg3: u64)
	4: CopyLoc[2](Arg2: &mut RewarderGlobalVault)
	5: FreezeRef
	6: Call balance_of<Ty0>(&RewarderGlobalVault): u64
	7: Pack[5](EmergentWithdrawEvent)
	8: Call event::emit<EmergentWithdrawEvent>(EmergentWithdrawEvent)
	9: MoveLoc[2](Arg2: &mut RewarderGlobalVault)
	10: MoveLoc[3](Arg3: u64)
	11: Call withdraw_reward<Ty0>(&mut RewarderGlobalVault, u64): Balance<Ty0>
	12: Ret
}

public emissions_per_second(Arg0: &Rewarder): u128 {
B0:
	0: MoveLoc[0](Arg0: &Rewarder)
	1: ImmBorrowField[3](Rewarder.emissions_per_second: u128)
	2: ReadRef
	3: Ret
}

public growth_global(Arg0: &Rewarder): u128 {
B0:
	0: MoveLoc[0](Arg0: &Rewarder)
	1: ImmBorrowField[4](Rewarder.growth_global: u128)
	2: ReadRef
	3: Ret
}

init(Arg0: &mut TxContext) {
L1:	loc0: RewarderGlobalVault
L2:	loc1: ID
B0:
	0: CopyLoc[0](Arg0: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: MoveLoc[0](Arg0: &mut TxContext)
	3: Call bag::new(&mut TxContext): Bag
	4: Pack[2](RewarderGlobalVault)
	5: StLoc[1](loc0: RewarderGlobalVault)
	6: ImmBorrowLoc[1](loc0: RewarderGlobalVault)
	7: Call object::id<RewarderGlobalVault>(&RewarderGlobalVault): ID
	8: StLoc[2](loc1: ID)
	9: MoveLoc[1](loc0: RewarderGlobalVault)
	10: Call transfer::share_object<RewarderGlobalVault>(RewarderGlobalVault)
	11: MoveLoc[2](loc1: ID)
	12: Pack[3](RewarderInitEvent)
	13: Call event::emit<RewarderInitEvent>(RewarderInitEvent)
	14: Ret
}

public last_update_time(Arg0: &RewarderManager): u64 {
B0:
	0: MoveLoc[0](Arg0: &RewarderManager)
	1: ImmBorrowField[5](RewarderManager.last_updated_time: u64)
	2: ReadRef
	3: Ret
}

public points_growth_global(Arg0: &RewarderManager): u128 {
B0:
	0: MoveLoc[0](Arg0: &RewarderManager)
	1: ImmBorrowField[6](RewarderManager.points_growth_global: u128)
	2: ReadRef
	3: Ret
}

public points_released(Arg0: &RewarderManager): u128 {
B0:
	0: MoveLoc[0](Arg0: &RewarderManager)
	1: ImmBorrowField[7](RewarderManager.points_released: u128)
	2: ReadRef
	3: Ret
}

public reward_coin(Arg0: &Rewarder): TypeName {
B0:
	0: MoveLoc[0](Arg0: &Rewarder)
	1: ImmBorrowField[2](Rewarder.reward_coin: TypeName)
	2: ReadRef
	3: Ret
}

public rewarder_index<Ty0>(Arg0: &RewarderManager): Option<u64> {
L1:	loc0: u64
B0:
	0: LdU64(0)
	1: StLoc[1](loc0: u64)
B1:
	2: CopyLoc[1](loc0: u64)
	3: CopyLoc[0](Arg0: &RewarderManager)
	4: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	5: VecLen(21)
	6: Lt
	7: BrFalse(28)
B2:
	8: Branch(9)
B3:
	9: CopyLoc[0](Arg0: &RewarderManager)
	10: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	11: CopyLoc[1](loc0: u64)
	12: VecImmBorrow(21)
	13: ImmBorrowField[2](Rewarder.reward_coin: TypeName)
	14: ReadRef
	15: Call type_name::get<Ty0>(): TypeName
	16: Eq
	17: BrFalse(23)
B4:
	18: MoveLoc[0](Arg0: &RewarderManager)
	19: Pop
	20: MoveLoc[1](loc0: u64)
	21: Call option::some<u64>(u64): Option<u64>
	22: Ret
B5:
	23: MoveLoc[1](loc0: u64)
	24: LdU64(1)
	25: Add
	26: StLoc[1](loc0: u64)
	27: Branch(2)
B6:
	28: MoveLoc[0](Arg0: &RewarderManager)
	29: Pop
	30: Call option::none<u64>(): Option<u64>
	31: Ret
}

public rewarders(Arg0: &RewarderManager): vector<Rewarder> {
B0:
	0: MoveLoc[0](Arg0: &RewarderManager)
	1: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	2: ReadRef
	3: Ret
}

public rewards_growth_global(Arg0: &RewarderManager): vector<u128> {
L1:	loc0: u64
L2:	loc1: vector<u128>
B0:
	0: LdU64(0)
	1: StLoc[1](loc0: u64)
	2: VecPack(12, 0)
	3: StLoc[2](loc1: vector<u128>)
B1:
	4: CopyLoc[1](loc0: u64)
	5: CopyLoc[0](Arg0: &RewarderManager)
	6: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	7: VecLen(21)
	8: Lt
	9: BrFalse(24)
B2:
	10: Branch(11)
B3:
	11: MutBorrowLoc[2](loc1: vector<u128>)
	12: CopyLoc[0](Arg0: &RewarderManager)
	13: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	14: CopyLoc[1](loc0: u64)
	15: VecImmBorrow(21)
	16: ImmBorrowField[4](Rewarder.growth_global: u128)
	17: ReadRef
	18: VecPushBack(12)
	19: MoveLoc[1](loc0: u64)
	20: LdU64(1)
	21: Add
	22: StLoc[1](loc0: u64)
	23: Branch(4)
B4:
	24: MoveLoc[0](Arg0: &RewarderManager)
	25: Pop
	26: MoveLoc[2](loc1: vector<u128>)
	27: Ret
}

public(friend) settle(Arg0: &mut RewarderManager, Arg1: u128, Arg2: u64) {
L3:	loc0: bool
L4:	loc1: u64
L5:	loc2: u64
L6:	loc3: u64
L7:	loc4: u128
L8:	loc5: u128
B0:
	0: CopyLoc[0](Arg0: &mut RewarderManager)
	1: ImmBorrowField[5](RewarderManager.last_updated_time: u64)
	2: ReadRef
	3: StLoc[6](loc3: u64)
	4: CopyLoc[2](Arg2: u64)
	5: CopyLoc[0](Arg0: &mut RewarderManager)
	6: MutBorrowField[5](RewarderManager.last_updated_time: u64)
	7: WriteRef
	8: CopyLoc[6](loc3: u64)
	9: CopyLoc[2](Arg2: u64)
	10: Le
	11: BrFalse(13)
B1:
	12: Branch(17)
B2:
	13: MoveLoc[0](Arg0: &mut RewarderManager)
	14: Pop
	15: LdConst[2](u64: 3)
	16: Abort
B3:
	17: CopyLoc[1](Arg1: u128)
	18: LdU128(0)
	19: Eq
	20: BrFalse(24)
B4:
	21: LdTrue
	22: StLoc[3](loc0: bool)
	23: Branch(28)
B5:
	24: CopyLoc[6](loc3: u64)
	25: CopyLoc[2](Arg2: u64)
	26: Eq
	27: StLoc[3](loc0: bool)
B6:
	28: MoveLoc[3](loc0: bool)
	29: BrFalse(33)
B7:
	30: MoveLoc[0](Arg0: &mut RewarderManager)
	31: Pop
	32: Ret
B8:
	33: MoveLoc[2](Arg2: u64)
	34: MoveLoc[6](loc3: u64)
	35: Sub
	36: StLoc[4](loc1: u64)
	37: LdU64(0)
	38: StLoc[5](loc2: u64)
B9:
	39: CopyLoc[5](loc2: u64)
	40: CopyLoc[0](Arg0: &mut RewarderManager)
	41: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	42: VecLen(21)
	43: Lt
	44: BrFalse(77)
B10:
	45: CopyLoc[0](Arg0: &mut RewarderManager)
	46: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	47: CopyLoc[5](loc2: u64)
	48: VecImmBorrow(21)
	49: ImmBorrowField[4](Rewarder.growth_global: u128)
	50: ReadRef
	51: StLoc[8](loc5: u128)
	52: CopyLoc[0](Arg0: &mut RewarderManager)
	53: ImmBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	54: CopyLoc[5](loc2: u64)
	55: VecImmBorrow(21)
	56: ImmBorrowField[3](Rewarder.emissions_per_second: u128)
	57: ReadRef
	58: StLoc[7](loc4: u128)
	59: MoveLoc[8](loc5: u128)
	60: CopyLoc[4](loc1: u64)
	61: CastU128
	62: MoveLoc[7](loc4: u128)
	63: CopyLoc[1](Arg1: u128)
	64: Call full_math_u128::mul_div_floor(u128, u128, u128): u128
	65: Add
	66: CopyLoc[0](Arg0: &mut RewarderManager)
	67: MutBorrowField[0](RewarderManager.rewarders: vector<Rewarder>)
	68: CopyLoc[5](loc2: u64)
	69: VecMutBorrow(21)
	70: MutBorrowField[4](Rewarder.growth_global: u128)
	71: WriteRef
	72: MoveLoc[5](loc2: u64)
	73: LdU64(1)
	74: Add
	75: StLoc[5](loc2: u64)
	76: Branch(39)
B11:
	77: CopyLoc[0](Arg0: &mut RewarderManager)
	78: ImmBorrowField[7](RewarderManager.points_released: u128)
	79: ReadRef
	80: CopyLoc[4](loc1: u64)
	81: CastU128
	82: LdConst[5](u128: 1844..)
	83: Mul
	84: Add
	85: CopyLoc[0](Arg0: &mut RewarderManager)
	86: MutBorrowField[7](RewarderManager.points_released: u128)
	87: WriteRef
	88: CopyLoc[0](Arg0: &mut RewarderManager)
	89: ImmBorrowField[6](RewarderManager.points_growth_global: u128)
	90: ReadRef
	91: MoveLoc[4](loc1: u64)
	92: CastU128
	93: LdConst[5](u128: 1844..)
	94: MoveLoc[1](Arg1: u128)
	95: Call full_math_u128::mul_div_floor(u128, u128, u128): u128
	96: Add
	97: MoveLoc[0](Arg0: &mut RewarderManager)
	98: MutBorrowField[6](RewarderManager.points_growth_global: u128)
	99: WriteRef
	100: Ret
}

public(friend) update_emission<Ty0>(Arg0: &RewarderGlobalVault, Arg1: &mut RewarderManager, Arg2: u128, Arg3: u128, Arg4: u64) {
L5:	loc0: TypeName
B0:
	0: CopyLoc[1](Arg1: &mut RewarderManager)
	1: MoveLoc[2](Arg2: u128)
	2: MoveLoc[4](Arg4: u64)
	3: Call settle(&mut RewarderManager, u128, u64)
	4: CopyLoc[3](Arg3: u128)
	5: LdU128(0)
	6: Gt
	7: BrFalse(40)
B1:
	8: Call type_name::get<Ty0>(): TypeName
	9: StLoc[5](loc0: TypeName)
	10: CopyLoc[0](Arg0: &RewarderGlobalVault)
	11: ImmBorrowField[1](RewarderGlobalVault.balances: Bag)
	12: CopyLoc[5](loc0: TypeName)
	13: Call bag::contains<TypeName>(&Bag, TypeName): bool
	14: BrFalse(16)
B2:
	15: Branch(22)
B3:
	16: MoveLoc[0](Arg0: &RewarderGlobalVault)
	17: Pop
	18: MoveLoc[1](Arg1: &mut RewarderManager)
	19: Pop
	20: LdConst[4](u64: 5)
	21: Abort
B4:
	22: MoveLoc[0](Arg0: &RewarderGlobalVault)
	23: ImmBorrowField[1](RewarderGlobalVault.balances: Bag)
	24: MoveLoc[5](loc0: TypeName)
	25: Call bag::borrow<TypeName, Balance<Ty0>>(&Bag, TypeName): &Balance<Ty0>
	26: Call balance::value<Ty0>(&Balance<Ty0>): u64
	27: CastU128
	28: LdU8(64)
	29: Shl
	30: LdU128(86400)
	31: CopyLoc[3](Arg3: u128)
	32: Mul
	33: Ge
	34: BrFalse(36)
B5:
	35: Branch(42)
B6:
	36: MoveLoc[1](Arg1: &mut RewarderManager)
	37: Pop
	38: LdConst[3](u64: 4)
	39: Abort
B7:
	40: MoveLoc[0](Arg0: &RewarderGlobalVault)
	41: Pop
B8:
	42: MoveLoc[3](Arg3: u128)
	43: MoveLoc[1](Arg1: &mut RewarderManager)
	44: Call borrow_mut_rewarder<Ty0>(&mut RewarderManager): &mut Rewarder
	45: MutBorrowField[3](Rewarder.emissions_per_second: u128)
	46: WriteRef
	47: Ret
}

public(friend) withdraw_reward<Ty0>(Arg0: &mut RewarderGlobalVault, Arg1: u64): Balance<Ty0> {
L2:	loc0: TypeName
B0:
	0: Call type_name::get<Ty0>(): TypeName
	1: StLoc[2](loc0: TypeName)
	2: MoveLoc[0](Arg0: &mut RewarderGlobalVault)
	3: MutBorrowField[1](RewarderGlobalVault.balances: Bag)
	4: MoveLoc[2](loc0: TypeName)
	5: Call bag::borrow_mut<TypeName, Balance<Ty0>>(&mut Bag, TypeName): &mut Balance<Ty0>
	6: MoveLoc[1](Arg1: u64)
	7: Call balance::split<Ty0>(&mut Balance<Ty0>, u64): Balance<Ty0>
	8: Ret
}

Constants [
	0 => u64: 1
	1 => u64: 2
	2 => u64: 3
	3 => u64: 4
	4 => u64: 5
	5 => u128: 18446744073709551616000000
]
}

