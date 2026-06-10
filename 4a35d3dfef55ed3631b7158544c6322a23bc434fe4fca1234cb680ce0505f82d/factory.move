// Move bytecode v6
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.factory {
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::position;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick_math;
use 682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::linked_table;
use 0000000000000000000000000000000000000000000000000000000000000001::ascii;
use 0000000000000000000000000000000000000000000000000000000000000001::option;
use 0000000000000000000000000000000000000000000000000000000000000001::string;
use 0000000000000000000000000000000000000000000000000000000000000001::type_name;
use 0000000000000000000000000000000000000000000000000000000000000001::vector;
use 0000000000000000000000000000000000000000000000000000000000000002::balance;
use 0000000000000000000000000000000000000000000000000000000000000002::bcs;
use 0000000000000000000000000000000000000000000000000000000000000002::clock;
use 0000000000000000000000000000000000000000000000000000000000000002::coin;
use 0000000000000000000000000000000000000000000000000000000000000002::event;
use 0000000000000000000000000000000000000000000000000000000000000002::hash;
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::package;
use 0000000000000000000000000000000000000000000000000000000000000002::transfer;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct FACTORY has drop {
	dummy_field: bool
}

struct PoolSimpleInfo has copy, drop, store {
	pool_id: ID,
	pool_key: ID,
	coin_type_a: TypeName,
	coin_type_b: TypeName,
	tick_spacing: u32
}

struct Pools has store, key {
	id: UID,
	list: LinkedTable<ID, PoolSimpleInfo>,
	index: u64
}

struct InitFactoryEvent has copy, drop {
	pools_id: ID
}

struct CreatePoolEvent has copy, drop {
	pool_id: ID,
	coin_type_a: String,
	coin_type_b: String,
	tick_spacing: u32
}

public create_pool<Ty0, Ty1>(Arg0: &mut Pools, Arg1: &GlobalConfig, Arg2: u32, Arg3: u128, Arg4: String, Arg5: &Clock, Arg6: &mut TxContext): ID {
L7:	loc0: Pool<Ty0, Ty1>
L8:	loc1: ID
B0:
	0: CopyLoc[1](Arg1: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: MoveLoc[0](Arg0: &mut Pools)
	3: MoveLoc[1](Arg1: &GlobalConfig)
	4: MoveLoc[2](Arg2: u32)
	5: MoveLoc[3](Arg3: u128)
	6: MoveLoc[4](Arg4: String)
	7: MoveLoc[5](Arg5: &Clock)
	8: MoveLoc[6](Arg6: &mut TxContext)
	9: Call create_pool_internal<Ty0, Ty1>(&mut Pools, &GlobalConfig, u32, u128, String, &Clock, &mut TxContext): Pool<Ty0, Ty1>
	10: StLoc[7](loc0: Pool<Ty0, Ty1>)
	11: ImmBorrowLoc[7](loc0: Pool<Ty0, Ty1>)
	12: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	13: StLoc[8](loc1: ID)
	14: MoveLoc[7](loc0: Pool<Ty0, Ty1>)
	15: Call transfer::public_share_object<Pool<Ty0, Ty1>>(Pool<Ty0, Ty1>)
	16: MoveLoc[8](loc1: ID)
	17: Ret
}

public create_pool_<Ty0, Ty1>(Arg0: &mut Pools, Arg1: &GlobalConfig, Arg2: u32, Arg3: u128, Arg4: String, Arg5: &Clock, Arg6: &mut TxContext): Pool<Ty0, Ty1> {
B0:
	0: CopyLoc[1](Arg1: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: MoveLoc[0](Arg0: &mut Pools)
	3: MoveLoc[1](Arg1: &GlobalConfig)
	4: MoveLoc[2](Arg2: u32)
	5: MoveLoc[3](Arg3: u128)
	6: MoveLoc[4](Arg4: String)
	7: MoveLoc[5](Arg5: &Clock)
	8: MoveLoc[6](Arg6: &mut TxContext)
	9: Call create_pool_internal<Ty0, Ty1>(&mut Pools, &GlobalConfig, u32, u128, String, &Clock, &mut TxContext): Pool<Ty0, Ty1>
	10: Ret
}

create_pool_internal<Ty0, Ty1>(Arg0: &mut Pools, Arg1: &GlobalConfig, Arg2: u32, Arg3: u128, Arg4: String, Arg5: &Clock, Arg6: &mut TxContext): Pool<Ty0, Ty1> {
L7:	loc0: bool
L8:	loc1: String
L9:	loc2: TypeName
L10:	loc3: TypeName
L11:	loc4: Pool<Ty0, Ty1>
L12:	loc5: ID
L13:	loc6: PoolSimpleInfo
L14:	loc7: ID
L15:	loc8: String
B0:
	0: CopyLoc[3](Arg3: u128)
	1: Call tick_math::min_sqrt_price(): u128
	2: Ge
	3: BrFalse(9)
B1:
	4: CopyLoc[3](Arg3: u128)
	5: Call tick_math::max_sqrt_price(): u128
	6: Le
	7: StLoc[7](loc0: bool)
	8: Branch(11)
B2:
	9: LdFalse
	10: StLoc[7](loc0: bool)
B3:
	11: MoveLoc[7](loc0: bool)
	12: BrFalse(14)
B4:
	13: Branch(24)
B5:
	14: MoveLoc[0](Arg0: &mut Pools)
	15: Pop
	16: MoveLoc[6](Arg6: &mut TxContext)
	17: Pop
	18: MoveLoc[5](Arg5: &Clock)
	19: Pop
	20: MoveLoc[1](Arg1: &GlobalConfig)
	21: Pop
	22: LdConst[1](u64: 2)
	23: Abort
B6:
	24: Call type_name::get<Ty0>(): TypeName
	25: StLoc[9](loc2: TypeName)
	26: Call type_name::get<Ty1>(): TypeName
	27: StLoc[10](loc3: TypeName)
	28: CopyLoc[9](loc2: TypeName)
	29: CopyLoc[10](loc3: TypeName)
	30: Neq
	31: BrFalse(33)
B7:
	32: Branch(43)
B8:
	33: MoveLoc[0](Arg0: &mut Pools)
	34: Pop
	35: MoveLoc[6](Arg6: &mut TxContext)
	36: Pop
	37: MoveLoc[5](Arg5: &Clock)
	38: Pop
	39: MoveLoc[1](Arg1: &GlobalConfig)
	40: Pop
	41: LdConst[2](u64: 3)
	42: Abort
B9:
	43: CopyLoc[2](Arg2: u32)
	44: Call new_pool_key<Ty0, Ty1>(u32): ID
	45: StLoc[14](loc7: ID)
	46: CopyLoc[0](Arg0: &mut Pools)
	47: ImmBorrowField[0](Pools.list: LinkedTable<ID, PoolSimpleInfo>)
	48: CopyLoc[14](loc7: ID)
	49: Call linked_table::contains<ID, PoolSimpleInfo>(&LinkedTable<ID, PoolSimpleInfo>, ID): bool
	50: BrFalse(61)
B10:
	51: MoveLoc[0](Arg0: &mut Pools)
	52: Pop
	53: MoveLoc[6](Arg6: &mut TxContext)
	54: Pop
	55: MoveLoc[5](Arg5: &Clock)
	56: Pop
	57: MoveLoc[1](Arg1: &GlobalConfig)
	58: Pop
	59: LdConst[0](u64: 1)
	60: Abort
B11:
	61: ImmBorrowLoc[4](Arg4: String)
	62: Call string::length(&String): u64
	63: LdU64(0)
	64: Eq
	65: BrFalse(70)
B12:
	66: LdConst[6](vector<u8>: "" /..)
	67: Call string::utf8(vector<u8>): String
	68: StLoc[8](loc1: String)
	69: Branch(72)
B13:
	70: MoveLoc[4](Arg4: String)
	71: StLoc[8](loc1: String)
B14:
	72: MoveLoc[8](loc1: String)
	73: StLoc[15](loc8: String)
	74: CopyLoc[2](Arg2: u32)
	75: MoveLoc[3](Arg3: u128)
	76: CopyLoc[2](Arg2: u32)
	77: MoveLoc[1](Arg1: &GlobalConfig)
	78: Call config::get_fee_rate(u32, &GlobalConfig): u64
	79: MoveLoc[15](loc8: String)
	80: CopyLoc[0](Arg0: &mut Pools)
	81: ImmBorrowField[1](Pools.index: u64)
	82: ReadRef
	83: MoveLoc[5](Arg5: &Clock)
	84: MoveLoc[6](Arg6: &mut TxContext)
	85: Call pool::new<Ty0, Ty1>(u32, u128, u64, String, u64, &Clock, &mut TxContext): Pool<Ty0, Ty1>
	86: StLoc[11](loc4: Pool<Ty0, Ty1>)
	87: CopyLoc[0](Arg0: &mut Pools)
	88: ImmBorrowField[1](Pools.index: u64)
	89: ReadRef
	90: LdU64(1)
	91: Add
	92: CopyLoc[0](Arg0: &mut Pools)
	93: MutBorrowField[1](Pools.index: u64)
	94: WriteRef
	95: ImmBorrowLoc[11](loc4: Pool<Ty0, Ty1>)
	96: Call object::id<Pool<Ty0, Ty1>>(&Pool<Ty0, Ty1>): ID
	97: StLoc[12](loc5: ID)
	98: CopyLoc[12](loc5: ID)
	99: CopyLoc[14](loc7: ID)
	100: CopyLoc[9](loc2: TypeName)
	101: CopyLoc[10](loc3: TypeName)
	102: CopyLoc[2](Arg2: u32)
	103: Pack[1](PoolSimpleInfo)
	104: StLoc[13](loc6: PoolSimpleInfo)
	105: MoveLoc[0](Arg0: &mut Pools)
	106: MutBorrowField[0](Pools.list: LinkedTable<ID, PoolSimpleInfo>)
	107: MoveLoc[14](loc7: ID)
	108: MoveLoc[13](loc6: PoolSimpleInfo)
	109: Call linked_table::push_back<ID, PoolSimpleInfo>(&mut LinkedTable<ID, PoolSimpleInfo>, ID, PoolSimpleInfo)
	110: MoveLoc[12](loc5: ID)
	111: MoveLoc[9](loc2: TypeName)
	112: Call type_name::into_string(TypeName): String
	113: Call string::from_ascii(String): String
	114: MoveLoc[10](loc3: TypeName)
	115: Call type_name::into_string(TypeName): String
	116: Call string::from_ascii(String): String
	117: MoveLoc[2](Arg2: u32)
	118: Pack[4](CreatePoolEvent)
	119: Call event::emit<CreatePoolEvent>(CreatePoolEvent)
	120: MoveLoc[11](loc4: Pool<Ty0, Ty1>)
	121: Ret
}

public create_pool_with_liquidity<Ty0, Ty1>(Arg0: &mut Pools, Arg1: &GlobalConfig, Arg2: u32, Arg3: u128, Arg4: String, Arg5: u32, Arg6: u32, Arg7: Coin<Ty0>, Arg8: Coin<Ty1>, Arg9: u64, Arg10: u64, Arg11: bool, Arg12: &Clock, Arg13: &mut TxContext): Position * Coin<Ty0> * Coin<Ty1> {
L14:	loc0: u64
L15:	loc1: AddLiquidityReceipt<Ty0, Ty1>
L16:	loc2: u64
L17:	loc3: u64
L18:	loc4: u64
L19:	loc5: Pool<Ty0, Ty1>
L20:	loc6: Position
B0:
	0: CopyLoc[1](Arg1: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: MoveLoc[0](Arg0: &mut Pools)
	3: CopyLoc[1](Arg1: &GlobalConfig)
	4: MoveLoc[2](Arg2: u32)
	5: MoveLoc[3](Arg3: u128)
	6: MoveLoc[4](Arg4: String)
	7: CopyLoc[12](Arg12: &Clock)
	8: CopyLoc[13](Arg13: &mut TxContext)
	9: Call create_pool_internal<Ty0, Ty1>(&mut Pools, &GlobalConfig, u32, u128, String, &Clock, &mut TxContext): Pool<Ty0, Ty1>
	10: StLoc[19](loc5: Pool<Ty0, Ty1>)
	11: CopyLoc[1](Arg1: &GlobalConfig)
	12: MutBorrowLoc[19](loc5: Pool<Ty0, Ty1>)
	13: MoveLoc[5](Arg5: u32)
	14: MoveLoc[6](Arg6: u32)
	15: CopyLoc[13](Arg13: &mut TxContext)
	16: Call pool::open_position<Ty0, Ty1>(&GlobalConfig, &mut Pool<Ty0, Ty1>, u32, u32, &mut TxContext): Position
	17: StLoc[20](loc6: Position)
	18: CopyLoc[11](Arg11: bool)
	19: BrFalse(23)
B1:
	20: CopyLoc[9](Arg9: u64)
	21: StLoc[14](loc0: u64)
	22: Branch(25)
B2:
	23: CopyLoc[10](Arg10: u64)
	24: StLoc[14](loc0: u64)
B3:
	25: MoveLoc[14](loc0: u64)
	26: StLoc[16](loc2: u64)
	27: CopyLoc[1](Arg1: &GlobalConfig)
	28: MutBorrowLoc[19](loc5: Pool<Ty0, Ty1>)
	29: MutBorrowLoc[20](loc6: Position)
	30: MoveLoc[16](loc2: u64)
	31: CopyLoc[11](Arg11: bool)
	32: MoveLoc[12](Arg12: &Clock)
	33: CopyLoc[13](Arg13: &mut TxContext)
	34: Call pool::add_liquidity_fix_coin<Ty0, Ty1>(&GlobalConfig, &mut Pool<Ty0, Ty1>, &mut Position, u64, bool, &Clock, &mut TxContext): AddLiquidityReceipt<Ty0, Ty1>
	35: StLoc[15](loc1: AddLiquidityReceipt<Ty0, Ty1>)
	36: ImmBorrowLoc[15](loc1: AddLiquidityReceipt<Ty0, Ty1>)
	37: Call pool::add_liquidity_pay_amount<Ty0, Ty1>(&AddLiquidityReceipt<Ty0, Ty1>): u64 * u64
	38: StLoc[18](loc4: u64)
	39: StLoc[17](loc3: u64)
	40: MoveLoc[11](Arg11: bool)
	41: BrFalse(53)
B4:
	42: CopyLoc[18](loc4: u64)
	43: MoveLoc[10](Arg10: u64)
	44: Le
	45: BrFalse(47)
B5:
	46: Branch(64)
B6:
	47: MoveLoc[13](Arg13: &mut TxContext)
	48: Pop
	49: MoveLoc[1](Arg1: &GlobalConfig)
	50: Pop
	51: LdConst[3](u64: 4)
	52: Abort
B7:
	53: CopyLoc[17](loc3: u64)
	54: MoveLoc[9](Arg9: u64)
	55: Le
	56: BrFalse(58)
B8:
	57: Branch(64)
B9:
	58: MoveLoc[13](Arg13: &mut TxContext)
	59: Pop
	60: MoveLoc[1](Arg1: &GlobalConfig)
	61: Pop
	62: LdConst[4](u64: 5)
	63: Abort
B10:
	64: MoveLoc[1](Arg1: &GlobalConfig)
	65: MutBorrowLoc[19](loc5: Pool<Ty0, Ty1>)
	66: MutBorrowLoc[7](Arg7: Coin<Ty0>)
	67: MoveLoc[17](loc3: u64)
	68: CopyLoc[13](Arg13: &mut TxContext)
	69: Call coin::split<Ty0>(&mut Coin<Ty0>, u64, &mut TxContext): Coin<Ty0>
	70: Call coin::into_balance<Ty0>(Coin<Ty0>): Balance<Ty0>
	71: MutBorrowLoc[8](Arg8: Coin<Ty1>)
	72: MoveLoc[18](loc4: u64)
	73: MoveLoc[13](Arg13: &mut TxContext)
	74: Call coin::split<Ty1>(&mut Coin<Ty1>, u64, &mut TxContext): Coin<Ty1>
	75: Call coin::into_balance<Ty1>(Coin<Ty1>): Balance<Ty1>
	76: MoveLoc[15](loc1: AddLiquidityReceipt<Ty0, Ty1>)
	77: Call pool::repay_add_liquidity<Ty0, Ty1>(&GlobalConfig, &mut Pool<Ty0, Ty1>, Balance<Ty0>, Balance<Ty1>, AddLiquidityReceipt<Ty0, Ty1>)
	78: MoveLoc[19](loc5: Pool<Ty0, Ty1>)
	79: Call transfer::public_share_object<Pool<Ty0, Ty1>>(Pool<Ty0, Ty1>)
	80: MoveLoc[20](loc6: Position)
	81: MoveLoc[7](Arg7: Coin<Ty0>)
	82: MoveLoc[8](Arg8: Coin<Ty1>)
	83: Ret
}

public fetch_pools(Arg0: &Pools, Arg1: vector<ID>, Arg2: u64): vector<PoolSimpleInfo> {
L3:	loc0: Option<ID>
L4:	loc1: bool
L5:	loc2: u64
L6:	loc3: Option<ID>
L7:	loc4: &Node<ID, PoolSimpleInfo>
L8:	loc5: vector<PoolSimpleInfo>
B0:
	0: VecPack(47, 0)
	1: StLoc[8](loc5: vector<PoolSimpleInfo>)
	2: ImmBorrowLoc[1](Arg1: vector<ID>)
	3: Call vector::is_empty<ID>(&vector<ID>): bool
	4: BrFalse(10)
B1:
	5: CopyLoc[0](Arg0: &Pools)
	6: ImmBorrowField[0](Pools.list: LinkedTable<ID, PoolSimpleInfo>)
	7: Call linked_table::head<ID, PoolSimpleInfo>(&LinkedTable<ID, PoolSimpleInfo>): Option<ID>
	8: StLoc[3](loc0: Option<ID>)
	9: Branch(16)
B2:
	10: ImmBorrowLoc[1](Arg1: vector<ID>)
	11: LdU64(0)
	12: VecImmBorrow(1)
	13: ReadRef
	14: Call option::some<ID>(ID): Option<ID>
	15: StLoc[3](loc0: Option<ID>)
B3:
	16: MoveLoc[3](loc0: Option<ID>)
	17: StLoc[6](loc3: Option<ID>)
	18: LdU64(0)
	19: StLoc[5](loc2: u64)
B4:
	20: ImmBorrowLoc[6](loc3: Option<ID>)
	21: Call option::is_some<ID>(&Option<ID>): bool
	22: BrFalse(29)
B5:
	23: Branch(24)
B6:
	24: CopyLoc[5](loc2: u64)
	25: CopyLoc[2](Arg2: u64)
	26: Lt
	27: StLoc[4](loc1: bool)
	28: Branch(31)
B7:
	29: LdFalse
	30: StLoc[4](loc1: bool)
B8:
	31: MoveLoc[4](loc1: bool)
	32: BrFalse(53)
B9:
	33: CopyLoc[0](Arg0: &Pools)
	34: ImmBorrowField[0](Pools.list: LinkedTable<ID, PoolSimpleInfo>)
	35: ImmBorrowLoc[6](loc3: Option<ID>)
	36: Call option::borrow<ID>(&Option<ID>): &ID
	37: ReadRef
	38: Call linked_table::borrow_node<ID, PoolSimpleInfo>(&LinkedTable<ID, PoolSimpleInfo>, ID): &Node<ID, PoolSimpleInfo>
	39: StLoc[7](loc4: &Node<ID, PoolSimpleInfo>)
	40: CopyLoc[7](loc4: &Node<ID, PoolSimpleInfo>)
	41: Call linked_table::next<ID, PoolSimpleInfo>(&Node<ID, PoolSimpleInfo>): Option<ID>
	42: StLoc[6](loc3: Option<ID>)
	43: MutBorrowLoc[8](loc5: vector<PoolSimpleInfo>)
	44: MoveLoc[7](loc4: &Node<ID, PoolSimpleInfo>)
	45: Call linked_table::borrow_value<ID, PoolSimpleInfo>(&Node<ID, PoolSimpleInfo>): &PoolSimpleInfo
	46: ReadRef
	47: VecPushBack(47)
	48: MoveLoc[5](loc2: u64)
	49: LdU64(1)
	50: Add
	51: StLoc[5](loc2: u64)
	52: Branch(20)
B10:
	53: MoveLoc[0](Arg0: &Pools)
	54: Pop
	55: MoveLoc[8](loc5: vector<PoolSimpleInfo>)
	56: Ret
}

public index(Arg0: &Pools): u64 {
B0:
	0: MoveLoc[0](Arg0: &Pools)
	1: ImmBorrowField[1](Pools.index: u64)
	2: ReadRef
	3: Ret
}

init(Arg0: FACTORY, Arg1: &mut TxContext) {
L2:	loc0: Pools
L3:	loc1: ID
B0:
	0: CopyLoc[1](Arg1: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: CopyLoc[1](Arg1: &mut TxContext)
	3: Call linked_table::new<ID, PoolSimpleInfo>(&mut TxContext): LinkedTable<ID, PoolSimpleInfo>
	4: LdU64(0)
	5: Pack[2](Pools)
	6: StLoc[2](loc0: Pools)
	7: ImmBorrowLoc[2](loc0: Pools)
	8: Call object::id<Pools>(&Pools): ID
	9: StLoc[3](loc1: ID)
	10: MoveLoc[2](loc0: Pools)
	11: Call transfer::share_object<Pools>(Pools)
	12: MoveLoc[3](loc1: ID)
	13: Pack[3](InitFactoryEvent)
	14: Call event::emit<InitFactoryEvent>(InitFactoryEvent)
	15: MoveLoc[0](Arg0: FACTORY)
	16: MoveLoc[1](Arg1: &mut TxContext)
	17: Call package::claim_and_keep<FACTORY>(FACTORY, &mut TxContext)
	18: Ret
}

public new_pool_key<Ty0, Ty1>(Arg0: u32): ID {
L1:	loc0: String
L2:	loc1: String
L3:	loc2: bool
L4:	loc3: u8
L5:	loc4: u8
L6:	loc5: vector<u8>
L7:	loc6: &vector<u8>
L8:	loc7: u64
L9:	loc8: bool
B0:
	0: Call type_name::get<Ty0>(): TypeName
	1: Call type_name::into_string(TypeName): String
	2: StLoc[1](loc0: String)
	3: ImmBorrowLoc[1](loc0: String)
	4: Call ascii::as_bytes(&String): &vector<u8>
	5: ReadRef
	6: StLoc[6](loc5: vector<u8>)
	7: Call type_name::get<Ty1>(): TypeName
	8: Call type_name::into_string(TypeName): String
	9: StLoc[2](loc1: String)
	10: ImmBorrowLoc[2](loc1: String)
	11: Call ascii::as_bytes(&String): &vector<u8>
	12: StLoc[7](loc6: &vector<u8>)
	13: LdU64(0)
	14: StLoc[8](loc7: u64)
	15: LdFalse
	16: StLoc[9](loc8: bool)
B1:
	17: CopyLoc[8](loc7: u64)
	18: CopyLoc[7](loc6: &vector<u8>)
	19: VecLen(65)
	20: Lt
	21: BrFalse(68)
B2:
	22: Branch(23)
B3:
	23: CopyLoc[7](loc6: &vector<u8>)
	24: CopyLoc[8](loc7: u64)
	25: VecImmBorrow(65)
	26: ReadRef
	27: StLoc[5](loc4: u8)
	28: CopyLoc[9](loc8: bool)
	29: Not
	30: BrFalse(37)
B4:
	31: CopyLoc[8](loc7: u64)
	32: ImmBorrowLoc[6](loc5: vector<u8>)
	33: VecLen(65)
	34: Lt
	35: StLoc[3](loc2: bool)
	36: Branch(39)
B5:
	37: LdFalse
	38: StLoc[3](loc2: bool)
B6:
	39: MoveLoc[3](loc2: bool)
	40: BrFalse(60)
B7:
	41: ImmBorrowLoc[6](loc5: vector<u8>)
	42: CopyLoc[8](loc7: u64)
	43: VecImmBorrow(65)
	44: ReadRef
	45: StLoc[4](loc3: u8)
	46: CopyLoc[4](loc3: u8)
	47: CopyLoc[5](loc4: u8)
	48: Lt
	49: BrFalse(54)
B8:
	50: MoveLoc[7](loc6: &vector<u8>)
	51: Pop
	52: LdConst[5](u64: 6)
	53: Abort
B9:
	54: MoveLoc[4](loc3: u8)
	55: CopyLoc[5](loc4: u8)
	56: Gt
	57: BrFalse(60)
B10:
	58: LdTrue
	59: StLoc[9](loc8: bool)
B11:
	60: MutBorrowLoc[6](loc5: vector<u8>)
	61: MoveLoc[5](loc4: u8)
	62: VecPushBack(65)
	63: MoveLoc[8](loc7: u64)
	64: LdU64(1)
	65: Add
	66: StLoc[8](loc7: u64)
	67: Branch(17)
B12:
	68: MoveLoc[9](loc8: bool)
	69: Not
	70: BrFalse(79)
B13:
	71: ImmBorrowLoc[6](loc5: vector<u8>)
	72: VecLen(65)
	73: MoveLoc[7](loc6: &vector<u8>)
	74: VecLen(65)
	75: Lt
	76: BrFalse(81)
B14:
	77: LdConst[5](u64: 6)
	78: Abort
B15:
	79: MoveLoc[7](loc6: &vector<u8>)
	80: Pop
B16:
	81: MutBorrowLoc[6](loc5: vector<u8>)
	82: ImmBorrowLoc[0](Arg0: u32)
	83: Call bcs::to_bytes<u32>(&u32): vector<u8>
	84: Call vector::append<u8>(&mut vector<u8>, vector<u8>)
	85: ImmBorrowLoc[6](loc5: vector<u8>)
	86: Call hash::blake2b256(&vector<u8>): vector<u8>
	87: Call object::id_from_bytes(vector<u8>): ID
	88: Ret
}

public pool_id(Arg0: &PoolSimpleInfo): ID {
B0:
	0: MoveLoc[0](Arg0: &PoolSimpleInfo)
	1: ImmBorrowField[2](PoolSimpleInfo.pool_id: ID)
	2: ReadRef
	3: Ret
}

public pool_key(Arg0: &PoolSimpleInfo): ID {
B0:
	0: MoveLoc[0](Arg0: &PoolSimpleInfo)
	1: ImmBorrowField[3](PoolSimpleInfo.pool_key: ID)
	2: ReadRef
	3: Ret
}

public pool_simple_info(Arg0: &Pools, Arg1: ID): &PoolSimpleInfo {
B0:
	0: MoveLoc[0](Arg0: &Pools)
	1: ImmBorrowField[0](Pools.list: LinkedTable<ID, PoolSimpleInfo>)
	2: MoveLoc[1](Arg1: ID)
	3: Call linked_table::borrow<ID, PoolSimpleInfo>(&LinkedTable<ID, PoolSimpleInfo>, ID): &PoolSimpleInfo
	4: Ret
}

public tick_spacing(Arg0: &PoolSimpleInfo): u32 {
B0:
	0: MoveLoc[0](Arg0: &PoolSimpleInfo)
	1: ImmBorrowField[4](PoolSimpleInfo.tick_spacing: u32)
	2: ReadRef
	3: Ret
}

public coin_types(Arg0: &PoolSimpleInfo): TypeName * TypeName {
B0:
	0: CopyLoc[0](Arg0: &PoolSimpleInfo)
	1: ImmBorrowField[5](PoolSimpleInfo.coin_type_a: TypeName)
	2: ReadRef
	3: MoveLoc[0](Arg0: &PoolSimpleInfo)
	4: ImmBorrowField[6](PoolSimpleInfo.coin_type_b: TypeName)
	5: ReadRef
	6: Ret
}

Constants [
	0 => u64: 1
	1 => u64: 2
	2 => u64: 3
	3 => u64: 4
	4 => u64: 5
	5 => u64: 6
	6 => vector<u8>: "" // interpreted as UTF8 string
]
}

