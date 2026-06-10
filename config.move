// Move bytecode v7
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.config {
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::acl;
use 0000000000000000000000000000000000000000000000000000000000000002::event;
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::transfer;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;
use 0000000000000000000000000000000000000000000000000000000000000002::vec_map;
use 0000000000000000000000000000000000000000000000000000000000000002::vec_set;

struct AdminCap has store, key {
	id: UID
}

struct ProtocolFeeClaimCap has store, key {
	id: UID
}

struct FeeTier has copy, drop, store {
	tick_spacing: u32,
	fee_rate: u64
}

struct GlobalConfig has store, key {
	id: UID,
	protocol_fee_rate: u64,
	unstaked_liquidity_fee_rate: u64,
	fee_tiers: VecMap<u32, FeeTier>,
	acl: ACL,
	package_version: u64,
	alive_gauges: VecSet<ID>
}

struct InitConfigEvent has copy, drop {
	admin_cap_id: ID,
	global_config_id: ID
}

struct UpdateFeeRateEvent has copy, drop {
	old_fee_rate: u64,
	new_fee_rate: u64
}

struct UpdateUnstakedLiquidityFeeRateEvent has copy, drop {
	old_fee_rate: u64,
	new_fee_rate: u64
}

struct AddFeeTierEvent has copy, drop {
	tick_spacing: u32,
	fee_rate: u64
}

struct UpdateFeeTierEvent has copy, drop {
	tick_spacing: u32,
	old_fee_rate: u64,
	new_fee_rate: u64
}

struct DeleteFeeTierEvent has copy, drop {
	tick_spacing: u32,
	fee_rate: u64
}

struct SetRolesEvent has copy, drop {
	member: address,
	roles: u128
}

struct AddRoleEvent has copy, drop {
	member: address,
	role: u8
}

struct RemoveRoleEvent has copy, drop {
	member: address,
	role: u8
}

struct RemoveMemberEvent has copy, drop {
	member: address
}

struct SetPackageVersion has copy, drop {
	new_version: u64,
	old_version: u64
}

public week(): u64 {
B0:
	0: LdConst[16](u64: 604800)
	1: Ret
}

public default_unstaked_fee_rate(): u64 {
B0:
	0: LdConst[17](u64: 7205..)
	1: Ret
}

public epoch_next(Arg0: u64): u64 {
B0:
	0: CopyLoc[0](Arg0: u64)
	1: MoveLoc[0](Arg0: u64)
	2: LdConst[16](u64: 604800)
	3: Mod
	4: Sub
	5: LdConst[16](u64: 604800)
	6: Add
	7: Ret
}

public epoch_start(Arg0: u64): u64 {
B0:
	0: CopyLoc[0](Arg0: u64)
	1: MoveLoc[0](Arg0: u64)
	2: LdConst[16](u64: 604800)
	3: Mod
	4: Sub
	5: Ret
}

public epoch(Arg0: u64): u64 {
B0:
	0: MoveLoc[0](Arg0: u64)
	1: LdConst[16](u64: 604800)
	2: Div
	3: Ret
}

public acl(Arg0: &GlobalConfig): &ACL {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[0](GlobalConfig.acl: ACL)
	2: Ret
}

public add_role(Arg0: &AdminCap, Arg1: &mut GlobalConfig, Arg2: address, Arg3: u8) {
B0:
	0: CopyLoc[1](Arg1: &mut GlobalConfig)
	1: FreezeRef
	2: Call checked_package_version(&GlobalConfig)
	3: MoveLoc[1](Arg1: &mut GlobalConfig)
	4: MutBorrowField[0](GlobalConfig.acl: ACL)
	5: CopyLoc[2](Arg2: address)
	6: CopyLoc[3](Arg3: u8)
	7: Call acl::add_role(&mut ACL, address, u8)
	8: MoveLoc[2](Arg2: address)
	9: MoveLoc[3](Arg3: u8)
	10: Pack[11](AddRoleEvent)
	11: Call event::emit<AddRoleEvent>(AddRoleEvent)
	12: Ret
}

public get_members(Arg0: &GlobalConfig): vector<Member> {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[0](GlobalConfig.acl: ACL)
	2: Call acl::get_members(&ACL): vector<Member>
	3: Ret
}

public remove_member(Arg0: &AdminCap, Arg1: &mut GlobalConfig, Arg2: address) {
B0:
	0: CopyLoc[1](Arg1: &mut GlobalConfig)
	1: FreezeRef
	2: Call checked_package_version(&GlobalConfig)
	3: MoveLoc[1](Arg1: &mut GlobalConfig)
	4: MutBorrowField[0](GlobalConfig.acl: ACL)
	5: CopyLoc[2](Arg2: address)
	6: Call acl::remove_member(&mut ACL, address)
	7: MoveLoc[2](Arg2: address)
	8: Pack[13](RemoveMemberEvent)
	9: Call event::emit<RemoveMemberEvent>(RemoveMemberEvent)
	10: Ret
}

public remove_role(Arg0: &AdminCap, Arg1: &mut GlobalConfig, Arg2: address, Arg3: u8) {
B0:
	0: CopyLoc[1](Arg1: &mut GlobalConfig)
	1: FreezeRef
	2: Call checked_package_version(&GlobalConfig)
	3: MoveLoc[1](Arg1: &mut GlobalConfig)
	4: MutBorrowField[0](GlobalConfig.acl: ACL)
	5: CopyLoc[2](Arg2: address)
	6: CopyLoc[3](Arg3: u8)
	7: Call acl::remove_role(&mut ACL, address, u8)
	8: MoveLoc[2](Arg2: address)
	9: MoveLoc[3](Arg3: u8)
	10: Pack[12](RemoveRoleEvent)
	11: Call event::emit<RemoveRoleEvent>(RemoveRoleEvent)
	12: Ret
}

public set_roles(Arg0: &AdminCap, Arg1: &mut GlobalConfig, Arg2: address, Arg3: u128) {
B0:
	0: CopyLoc[1](Arg1: &mut GlobalConfig)
	1: FreezeRef
	2: Call checked_package_version(&GlobalConfig)
	3: MoveLoc[1](Arg1: &mut GlobalConfig)
	4: MutBorrowField[0](GlobalConfig.acl: ACL)
	5: CopyLoc[2](Arg2: address)
	6: CopyLoc[3](Arg3: u128)
	7: Call acl::set_roles(&mut ACL, address, u128)
	8: MoveLoc[2](Arg2: address)
	9: MoveLoc[3](Arg3: u128)
	10: Pack[10](SetRolesEvent)
	11: Call event::emit<SetRolesEvent>(SetRolesEvent)
	12: Ret
}

public add_fee_tier(Arg0: &mut GlobalConfig, Arg1: u32, Arg2: u64, Arg3: &mut TxContext) {
B0:
	0: CopyLoc[2](Arg2: u64)
	1: Call max_fee_rate(): u64
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(11)
B2:
	5: MoveLoc[3](Arg3: &mut TxContext)
	6: Pop
	7: MoveLoc[0](Arg0: &mut GlobalConfig)
	8: Pop
	9: LdConst[2](u64: 3)
	10: Abort
B3:
	11: CopyLoc[0](Arg0: &mut GlobalConfig)
	12: ImmBorrowField[1](GlobalConfig.fee_tiers: VecMap<u32, FeeTier>)
	13: ImmBorrowLoc[1](Arg1: u32)
	14: Call vec_map::contains<u32, FeeTier>(&VecMap<u32, FeeTier>, &u32): bool
	15: Not
	16: BrFalse(18)
B4:
	17: Branch(24)
B5:
	18: MoveLoc[3](Arg3: &mut TxContext)
	19: Pop
	20: MoveLoc[0](Arg0: &mut GlobalConfig)
	21: Pop
	22: LdConst[0](u64: 1)
	23: Abort
B6:
	24: CopyLoc[0](Arg0: &mut GlobalConfig)
	25: FreezeRef
	26: Call checked_package_version(&GlobalConfig)
	27: CopyLoc[0](Arg0: &mut GlobalConfig)
	28: FreezeRef
	29: MoveLoc[3](Arg3: &mut TxContext)
	30: FreezeRef
	31: Call tx_context::sender(&TxContext): address
	32: Call check_fee_tier_manager_role(&GlobalConfig, address)
	33: MoveLoc[0](Arg0: &mut GlobalConfig)
	34: MutBorrowField[1](GlobalConfig.fee_tiers: VecMap<u32, FeeTier>)
	35: CopyLoc[1](Arg1: u32)
	36: CopyLoc[1](Arg1: u32)
	37: CopyLoc[2](Arg2: u64)
	38: Pack[2](FeeTier)
	39: Call vec_map::insert<u32, FeeTier>(&mut VecMap<u32, FeeTier>, u32, FeeTier)
	40: MoveLoc[1](Arg1: u32)
	41: MoveLoc[2](Arg2: u64)
	42: Pack[7](AddFeeTierEvent)
	43: Call event::emit<AddFeeTierEvent>(AddFeeTierEvent)
	44: Ret
}

public check_fee_tier_manager_role(Arg0: &GlobalConfig, Arg1: address) {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[0](GlobalConfig.acl: ACL)
	2: MoveLoc[1](Arg1: address)
	3: LdConst[11](u8: 1)
	4: Call acl::has_role(&ACL, address, u8): bool
	5: BrFalse(7)
B1:
	6: Branch(9)
B2:
	7: LdConst[5](u64: 6)
	8: Abort
B3:
	9: Ret
}

public check_partner_manager_role(Arg0: &GlobalConfig, Arg1: address) {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[0](GlobalConfig.acl: ACL)
	2: MoveLoc[1](Arg1: address)
	3: LdConst[12](u8: 3)
	4: Call acl::has_role(&ACL, address, u8): bool
	5: BrFalse(7)
B1:
	6: Branch(9)
B2:
	7: LdConst[6](u64: 7)
	8: Abort
B3:
	9: Ret
}

public check_pool_manager_role(Arg0: &GlobalConfig, Arg1: address) {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[0](GlobalConfig.acl: ACL)
	2: MoveLoc[1](Arg1: address)
	3: LdConst[13](u8: 0)
	4: Call acl::has_role(&ACL, address, u8): bool
	5: BrFalse(7)
B1:
	6: Branch(9)
B2:
	7: LdConst[4](u64: 5)
	8: Abort
B3:
	9: Ret
}

public check_protocol_fee_claim_role(Arg0: &GlobalConfig, Arg1: address) {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[0](GlobalConfig.acl: ACL)
	2: MoveLoc[1](Arg1: address)
	3: LdConst[14](u8: 2)
	4: Call acl::has_role(&ACL, address, u8): bool
	5: BrFalse(7)
B1:
	6: Branch(9)
B2:
	7: LdConst[8](u64: 9)
	8: Abort
B3:
	9: Ret
}

public check_rewarder_manager_role(Arg0: &GlobalConfig, Arg1: address) {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[0](GlobalConfig.acl: ACL)
	2: MoveLoc[1](Arg1: address)
	3: LdConst[15](u8: 4)
	4: Call acl::has_role(&ACL, address, u8): bool
	5: BrFalse(7)
B1:
	6: Branch(9)
B2:
	7: LdConst[7](u64: 8)
	8: Abort
B3:
	9: Ret
}

public checked_package_version(Arg0: &GlobalConfig) {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[2](GlobalConfig.package_version: u64)
	2: ReadRef
	3: LdU64(4)
	4: Eq
	5: BrFalse(7)
B1:
	6: Branch(9)
B2:
	7: LdConst[9](u64: 10)
	8: Abort
B3:
	9: Ret
}

public delete_fee_tier(Arg0: &mut GlobalConfig, Arg1: u32, Arg2: &mut TxContext) {
L3:	loc0: FeeTier
B0:
	0: CopyLoc[0](Arg0: &mut GlobalConfig)
	1: ImmBorrowField[1](GlobalConfig.fee_tiers: VecMap<u32, FeeTier>)
	2: ImmBorrowLoc[1](Arg1: u32)
	3: Call vec_map::contains<u32, FeeTier>(&VecMap<u32, FeeTier>, &u32): bool
	4: BrFalse(6)
B1:
	5: Branch(12)
B2:
	6: MoveLoc[2](Arg2: &mut TxContext)
	7: Pop
	8: MoveLoc[0](Arg0: &mut GlobalConfig)
	9: Pop
	10: LdConst[1](u64: 2)
	11: Abort
B3:
	12: CopyLoc[0](Arg0: &mut GlobalConfig)
	13: FreezeRef
	14: Call checked_package_version(&GlobalConfig)
	15: CopyLoc[0](Arg0: &mut GlobalConfig)
	16: FreezeRef
	17: MoveLoc[2](Arg2: &mut TxContext)
	18: FreezeRef
	19: Call tx_context::sender(&TxContext): address
	20: Call check_fee_tier_manager_role(&GlobalConfig, address)
	21: MoveLoc[0](Arg0: &mut GlobalConfig)
	22: MutBorrowField[1](GlobalConfig.fee_tiers: VecMap<u32, FeeTier>)
	23: ImmBorrowLoc[1](Arg1: u32)
	24: Call vec_map::remove<u32, FeeTier>(&mut VecMap<u32, FeeTier>, &u32): u32 * FeeTier
	25: StLoc[3](loc0: FeeTier)
	26: Pop
	27: MoveLoc[1](Arg1: u32)
	28: ImmBorrowLoc[3](loc0: FeeTier)
	29: ImmBorrowField[3](FeeTier.fee_rate: u64)
	30: ReadRef
	31: Pack[9](DeleteFeeTierEvent)
	32: Call event::emit<DeleteFeeTierEvent>(DeleteFeeTierEvent)
	33: Ret
}

public fee_rate(Arg0: &FeeTier): u64 {
B0:
	0: MoveLoc[0](Arg0: &FeeTier)
	1: ImmBorrowField[3](FeeTier.fee_rate: u64)
	2: ReadRef
	3: Ret
}

public fee_tiers(Arg0: &GlobalConfig): &VecMap<u32, FeeTier> {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[1](GlobalConfig.fee_tiers: VecMap<u32, FeeTier>)
	2: Ret
}

public get_fee_rate(Arg0: u32, Arg1: &GlobalConfig): u64 {
B0:
	0: CopyLoc[1](Arg1: &GlobalConfig)
	1: ImmBorrowField[1](GlobalConfig.fee_tiers: VecMap<u32, FeeTier>)
	2: ImmBorrowLoc[0](Arg0: u32)
	3: Call vec_map::contains<u32, FeeTier>(&VecMap<u32, FeeTier>, &u32): bool
	4: BrFalse(6)
B1:
	5: Branch(10)
B2:
	6: MoveLoc[1](Arg1: &GlobalConfig)
	7: Pop
	8: LdConst[1](u64: 2)
	9: Abort
B3:
	10: MoveLoc[1](Arg1: &GlobalConfig)
	11: ImmBorrowField[1](GlobalConfig.fee_tiers: VecMap<u32, FeeTier>)
	12: ImmBorrowLoc[0](Arg0: u32)
	13: Call vec_map::get<u32, FeeTier>(&VecMap<u32, FeeTier>, &u32): &FeeTier
	14: ImmBorrowField[3](FeeTier.fee_rate: u64)
	15: ReadRef
	16: Ret
}

public get_protocol_fee_rate(Arg0: &GlobalConfig): u64 {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[4](GlobalConfig.protocol_fee_rate: u64)
	2: ReadRef
	3: Ret
}

init(Arg0: &mut TxContext) {
L1:	loc0: UID
L2:	loc1: VecMap<u32, FeeTier>
L3:	loc2: ACL
L4:	loc3: VecSet<ID>
L5:	loc4: AdminCap
L6:	loc5: GlobalConfig
L7:	loc6: InitConfigEvent
B0:
	0: CopyLoc[0](Arg0: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: StLoc[1](loc0: UID)
	3: Call vec_map::empty<u32, FeeTier>(): VecMap<u32, FeeTier>
	4: StLoc[2](loc1: VecMap<u32, FeeTier>)
	5: CopyLoc[0](Arg0: &mut TxContext)
	6: Call acl::new(&mut TxContext): ACL
	7: StLoc[3](loc2: ACL)
	8: Call vec_set::empty<ID>(): VecSet<ID>
	9: StLoc[4](loc3: VecSet<ID>)
	10: MoveLoc[1](loc0: UID)
	11: LdU64(2000)
	12: LdU64(0)
	13: MoveLoc[2](loc1: VecMap<u32, FeeTier>)
	14: MoveLoc[3](loc2: ACL)
	15: LdU64(1)
	16: MoveLoc[4](loc3: VecSet<ID>)
	17: Pack[3](GlobalConfig)
	18: StLoc[6](loc5: GlobalConfig)
	19: CopyLoc[0](Arg0: &mut TxContext)
	20: Call object::new(&mut TxContext): UID
	21: Pack[0](AdminCap)
	22: StLoc[5](loc4: AdminCap)
	23: ImmBorrowLoc[5](loc4: AdminCap)
	24: MutBorrowLoc[6](loc5: GlobalConfig)
	25: CopyLoc[0](Arg0: &mut TxContext)
	26: FreezeRef
	27: Call tx_context::sender(&TxContext): address
	28: LdU128(27)
	29: Call set_roles(&AdminCap, &mut GlobalConfig, address, u128)
	30: ImmBorrowLoc[5](loc4: AdminCap)
	31: Call object::id<AdminCap>(&AdminCap): ID
	32: ImmBorrowLoc[6](loc5: GlobalConfig)
	33: Call object::id<GlobalConfig>(&GlobalConfig): ID
	34: Pack[4](InitConfigEvent)
	35: StLoc[7](loc6: InitConfigEvent)
	36: MoveLoc[5](loc4: AdminCap)
	37: MoveLoc[0](Arg0: &mut TxContext)
	38: FreezeRef
	39: Call tx_context::sender(&TxContext): address
	40: Call transfer::transfer<AdminCap>(AdminCap, address)
	41: MoveLoc[6](loc5: GlobalConfig)
	42: Call transfer::share_object<GlobalConfig>(GlobalConfig)
	43: MoveLoc[7](loc6: InitConfigEvent)
	44: Call event::emit<InitConfigEvent>(InitConfigEvent)
	45: Ret
}

public fee_rate_denom(): u64 {
B0:
	0: LdU64(1000000)
	1: Ret
}

public max_fee_rate(): u64 {
B0:
	0: LdU64(200000)
	1: Ret
}

public max_protocol_fee_rate(): u64 {
B0:
	0: LdU64(3000)
	1: Ret
}

public protocol_fee_rate_denom(): u64 {
B0:
	0: LdU64(10000)
	1: Ret
}

public max_unstaked_liquidity_fee_rate(): u64 {
B0:
	0: LdU64(10000)
	1: Ret
}

public unstaked_liquidity_fee_rate_denom(): u64 {
B0:
	0: LdU64(10000)
	1: Ret
}

public protocol_fee_rate(Arg0: &GlobalConfig): u64 {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[4](GlobalConfig.protocol_fee_rate: u64)
	2: ReadRef
	3: Ret
}

public unstaked_liquidity_fee_rate(Arg0: &GlobalConfig): u64 {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[5](GlobalConfig.unstaked_liquidity_fee_rate: u64)
	2: ReadRef
	3: Ret
}

public tick_spacing(Arg0: &FeeTier): u32 {
B0:
	0: MoveLoc[0](Arg0: &FeeTier)
	1: ImmBorrowField[6](FeeTier.tick_spacing: u32)
	2: ReadRef
	3: Ret
}

public is_gauge_alive(Arg0: &GlobalConfig, Arg1: ID): bool {
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: ImmBorrowField[7](GlobalConfig.alive_gauges: VecSet<ID>)
	2: ImmBorrowLoc[1](Arg1: ID)
	3: Call vec_set::contains<ID>(&VecSet<ID>, &ID): bool
	4: Ret
}

public update_gauge_liveness(Arg0: &mut GlobalConfig, Arg1: vector<ID>, Arg2: bool, Arg3: &mut TxContext) {
L4:	loc0: u64
L5:	loc1: u64
B0:
	0: LdU64(0)
	1: StLoc[4](loc0: u64)
	2: ImmBorrowLoc[1](Arg1: vector<ID>)
	3: VecLen(45)
	4: StLoc[5](loc1: u64)
	5: CopyLoc[0](Arg0: &mut GlobalConfig)
	6: FreezeRef
	7: Call checked_package_version(&GlobalConfig)
	8: CopyLoc[0](Arg0: &mut GlobalConfig)
	9: FreezeRef
	10: MoveLoc[3](Arg3: &mut TxContext)
	11: FreezeRef
	12: Call tx_context::sender(&TxContext): address
	13: Call check_pool_manager_role(&GlobalConfig, address)
	14: CopyLoc[5](loc1: u64)
	15: LdU64(0)
	16: Gt
	17: BrFalse(19)
B1:
	18: Branch(23)
B2:
	19: MoveLoc[0](Arg0: &mut GlobalConfig)
	20: Pop
	21: LdU64(13906835454243635199)
	22: Abort
B3:
	23: MoveLoc[2](Arg2: bool)
	24: BrFalse(53)
B4:
	25: CopyLoc[4](loc0: u64)
	26: CopyLoc[5](loc1: u64)
	27: Lt
	28: BrFalse(50)
B5:
	29: CopyLoc[0](Arg0: &mut GlobalConfig)
	30: ImmBorrowField[7](GlobalConfig.alive_gauges: VecSet<ID>)
	31: ImmBorrowLoc[1](Arg1: vector<ID>)
	32: CopyLoc[4](loc0: u64)
	33: VecImmBorrow(45)
	34: Call vec_set::contains<ID>(&VecSet<ID>, &ID): bool
	35: Not
	36: BrFalse(45)
B6:
	37: CopyLoc[0](Arg0: &mut GlobalConfig)
	38: MutBorrowField[7](GlobalConfig.alive_gauges: VecSet<ID>)
	39: ImmBorrowLoc[1](Arg1: vector<ID>)
	40: CopyLoc[4](loc0: u64)
	41: VecImmBorrow(45)
	42: ReadRef
	43: Call vec_set::insert<ID>(&mut VecSet<ID>, ID)
	44: Branch(45)
B7:
	45: MoveLoc[4](loc0: u64)
	46: LdU64(1)
	47: Add
	48: StLoc[4](loc0: u64)
	49: Branch(25)
B8:
	50: MoveLoc[0](Arg0: &mut GlobalConfig)
	51: Pop
	52: Branch(78)
B9:
	53: CopyLoc[4](loc0: u64)
	54: CopyLoc[5](loc1: u64)
	55: Lt
	56: BrFalse(75)
B10:
	57: CopyLoc[0](Arg0: &mut GlobalConfig)
	58: ImmBorrowField[7](GlobalConfig.alive_gauges: VecSet<ID>)
	59: ImmBorrowLoc[1](Arg1: vector<ID>)
	60: CopyLoc[4](loc0: u64)
	61: VecImmBorrow(45)
	62: Call vec_set::contains<ID>(&VecSet<ID>, &ID): bool
	63: BrFalse(70)
B11:
	64: CopyLoc[0](Arg0: &mut GlobalConfig)
	65: MutBorrowField[7](GlobalConfig.alive_gauges: VecSet<ID>)
	66: ImmBorrowLoc[1](Arg1: vector<ID>)
	67: CopyLoc[4](loc0: u64)
	68: VecImmBorrow(45)
	69: Call vec_set::remove<ID>(&mut VecSet<ID>, &ID)
B12:
	70: MoveLoc[4](loc0: u64)
	71: LdU64(1)
	72: Add
	73: StLoc[4](loc0: u64)
	74: Branch(53)
B13:
	75: MoveLoc[0](Arg0: &mut GlobalConfig)
	76: Pop
	77: Branch(78)
B14:
	78: Ret
}

public update_fee_tier(Arg0: &mut GlobalConfig, Arg1: u32, Arg2: u64, Arg3: &mut TxContext) {
L4:	loc0: u32
L5:	loc1: u64
L6:	loc2: u64
L7:	loc3: &mut FeeTier
L8:	loc4: u64
B0:
	0: CopyLoc[0](Arg0: &mut GlobalConfig)
	1: ImmBorrowField[1](GlobalConfig.fee_tiers: VecMap<u32, FeeTier>)
	2: ImmBorrowLoc[1](Arg1: u32)
	3: Call vec_map::contains<u32, FeeTier>(&VecMap<u32, FeeTier>, &u32): bool
	4: BrFalse(6)
B1:
	5: Branch(12)
B2:
	6: MoveLoc[3](Arg3: &mut TxContext)
	7: Pop
	8: MoveLoc[0](Arg0: &mut GlobalConfig)
	9: Pop
	10: LdConst[1](u64: 2)
	11: Abort
B3:
	12: CopyLoc[2](Arg2: u64)
	13: Call max_fee_rate(): u64
	14: Le
	15: BrFalse(17)
B4:
	16: Branch(23)
B5:
	17: MoveLoc[3](Arg3: &mut TxContext)
	18: Pop
	19: MoveLoc[0](Arg0: &mut GlobalConfig)
	20: Pop
	21: LdConst[2](u64: 3)
	22: Abort
B6:
	23: CopyLoc[0](Arg0: &mut GlobalConfig)
	24: FreezeRef
	25: Call checked_package_version(&GlobalConfig)
	26: CopyLoc[0](Arg0: &mut GlobalConfig)
	27: FreezeRef
	28: MoveLoc[3](Arg3: &mut TxContext)
	29: FreezeRef
	30: Call tx_context::sender(&TxContext): address
	31: Call check_fee_tier_manager_role(&GlobalConfig, address)
	32: MoveLoc[0](Arg0: &mut GlobalConfig)
	33: MutBorrowField[1](GlobalConfig.fee_tiers: VecMap<u32, FeeTier>)
	34: ImmBorrowLoc[1](Arg1: u32)
	35: Call vec_map::get_mut<u32, FeeTier>(&mut VecMap<u32, FeeTier>, &u32): &mut FeeTier
	36: StLoc[7](loc3: &mut FeeTier)
	37: CopyLoc[7](loc3: &mut FeeTier)
	38: ImmBorrowField[3](FeeTier.fee_rate: u64)
	39: ReadRef
	40: StLoc[8](loc4: u64)
	41: CopyLoc[2](Arg2: u64)
	42: MoveLoc[7](loc3: &mut FeeTier)
	43: MutBorrowField[3](FeeTier.fee_rate: u64)
	44: WriteRef
	45: MoveLoc[1](Arg1: u32)
	46: StLoc[4](loc0: u32)
	47: MoveLoc[2](Arg2: u64)
	48: StLoc[5](loc1: u64)
	49: MoveLoc[8](loc4: u64)
	50: StLoc[6](loc2: u64)
	51: MoveLoc[4](loc0: u32)
	52: MoveLoc[6](loc2: u64)
	53: MoveLoc[5](loc1: u64)
	54: Pack[8](UpdateFeeTierEvent)
	55: Call event::emit<UpdateFeeTierEvent>(UpdateFeeTierEvent)
	56: Ret
}

public update_package_version(Arg0: &AdminCap, Arg1: &mut GlobalConfig, Arg2: u64) {
L3:	loc0: u64
B0:
	0: CopyLoc[1](Arg1: &mut GlobalConfig)
	1: ImmBorrowField[2](GlobalConfig.package_version: u64)
	2: ReadRef
	3: StLoc[3](loc0: u64)
	4: CopyLoc[2](Arg2: u64)
	5: MoveLoc[1](Arg1: &mut GlobalConfig)
	6: MutBorrowField[2](GlobalConfig.package_version: u64)
	7: WriteRef
	8: MoveLoc[2](Arg2: u64)
	9: MoveLoc[3](loc0: u64)
	10: Pack[14](SetPackageVersion)
	11: Call event::emit<SetPackageVersion>(SetPackageVersion)
	12: Ret
}

public update_protocol_fee_rate(Arg0: &mut GlobalConfig, Arg1: u64, Arg2: &mut TxContext) {
L3:	loc0: u64
B0:
	0: CopyLoc[1](Arg1: u64)
	1: LdU64(3000)
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(11)
B2:
	5: MoveLoc[2](Arg2: &mut TxContext)
	6: Pop
	7: MoveLoc[0](Arg0: &mut GlobalConfig)
	8: Pop
	9: LdConst[3](u64: 4)
	10: Abort
B3:
	11: CopyLoc[0](Arg0: &mut GlobalConfig)
	12: FreezeRef
	13: Call checked_package_version(&GlobalConfig)
	14: CopyLoc[0](Arg0: &mut GlobalConfig)
	15: FreezeRef
	16: MoveLoc[2](Arg2: &mut TxContext)
	17: FreezeRef
	18: Call tx_context::sender(&TxContext): address
	19: Call check_pool_manager_role(&GlobalConfig, address)
	20: CopyLoc[0](Arg0: &mut GlobalConfig)
	21: ImmBorrowField[4](GlobalConfig.protocol_fee_rate: u64)
	22: ReadRef
	23: StLoc[3](loc0: u64)
	24: CopyLoc[1](Arg1: u64)
	25: MoveLoc[0](Arg0: &mut GlobalConfig)
	26: MutBorrowField[4](GlobalConfig.protocol_fee_rate: u64)
	27: WriteRef
	28: MoveLoc[3](loc0: u64)
	29: MoveLoc[1](Arg1: u64)
	30: Pack[5](UpdateFeeRateEvent)
	31: Call event::emit<UpdateFeeRateEvent>(UpdateFeeRateEvent)
	32: Ret
}

public update_unstaked_liquidity_fee_rate(Arg0: &mut GlobalConfig, Arg1: u64, Arg2: &mut TxContext) {
L3:	loc0: u64
B0:
	0: CopyLoc[1](Arg1: u64)
	1: Call max_unstaked_liquidity_fee_rate(): u64
	2: Le
	3: BrFalse(5)
B1:
	4: Branch(11)
B2:
	5: MoveLoc[2](Arg2: &mut TxContext)
	6: Pop
	7: MoveLoc[0](Arg0: &mut GlobalConfig)
	8: Pop
	9: LdConst[10](u64: 11)
	10: Abort
B3:
	11: CopyLoc[0](Arg0: &mut GlobalConfig)
	12: FreezeRef
	13: Call checked_package_version(&GlobalConfig)
	14: CopyLoc[0](Arg0: &mut GlobalConfig)
	15: FreezeRef
	16: MoveLoc[2](Arg2: &mut TxContext)
	17: FreezeRef
	18: Call tx_context::sender(&TxContext): address
	19: Call check_pool_manager_role(&GlobalConfig, address)
	20: CopyLoc[0](Arg0: &mut GlobalConfig)
	21: ImmBorrowField[5](GlobalConfig.unstaked_liquidity_fee_rate: u64)
	22: ReadRef
	23: StLoc[3](loc0: u64)
	24: CopyLoc[1](Arg1: u64)
	25: MoveLoc[0](Arg0: &mut GlobalConfig)
	26: MutBorrowField[5](GlobalConfig.unstaked_liquidity_fee_rate: u64)
	27: WriteRef
	28: MoveLoc[3](loc0: u64)
	29: MoveLoc[1](Arg1: u64)
	30: Pack[6](UpdateUnstakedLiquidityFeeRateEvent)
	31: Call event::emit<UpdateUnstakedLiquidityFeeRateEvent>(UpdateUnstakedLiquidityFeeRateEvent)
	32: Ret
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
	11 => u8: 1
	12 => u8: 3
	13 => u8: 0
	14 => u8: 2
	15 => u8: 4
	16 => u64: 604800
	17 => u64: 72057594037927935
]
}

