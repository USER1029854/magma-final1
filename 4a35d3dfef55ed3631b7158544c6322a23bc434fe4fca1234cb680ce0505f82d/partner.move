// Move bytecode v6
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.partner {
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config;
use 0000000000000000000000000000000000000000000000000000000000000001::ascii;
use 0000000000000000000000000000000000000000000000000000000000000001::string;
use 0000000000000000000000000000000000000000000000000000000000000001::type_name;
use 0000000000000000000000000000000000000000000000000000000000000002::bag;
use 0000000000000000000000000000000000000000000000000000000000000002::balance;
use 0000000000000000000000000000000000000000000000000000000000000002::clock;
use 0000000000000000000000000000000000000000000000000000000000000002::coin;
use 0000000000000000000000000000000000000000000000000000000000000002::event;
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::transfer;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;
use 0000000000000000000000000000000000000000000000000000000000000002::vec_map;

struct Partners has key {
	id: UID,
	partners: VecMap<String, ID>
}

struct PartnerCap has store, key {
	id: UID,
	name: String,
	partner_id: ID
}

struct Partner has store, key {
	id: UID,
	name: String,
	ref_fee_rate: u64,
	start_time: u64,
	end_time: u64,
	balances: Bag
}

struct InitPartnerEvent has copy, drop {
	partners_id: ID
}

struct CreatePartnerEvent has copy, drop {
	recipient: address,
	partner_id: ID,
	partner_cap_id: ID,
	ref_fee_rate: u64,
	name: String,
	start_time: u64,
	end_time: u64
}

struct UpdateRefFeeRateEvent has copy, drop {
	partner_id: ID,
	old_fee_rate: u64,
	new_fee_rate: u64
}

struct UpdateTimeRangeEvent has copy, drop {
	partner_id: ID,
	start_time: u64,
	end_time: u64
}

struct ReceiveRefFeeEvent has copy, drop {
	partner_id: ID,
	amount: u64,
	type_name: String
}

struct ClaimRefFeeEvent has copy, drop {
	partner_id: ID,
	amount: u64,
	type_name: String
}

public balances(Arg0: &Partner): &Bag {
B0:
	0: MoveLoc[0](Arg0: &Partner)
	1: ImmBorrowField[0](Partner.balances: Bag)
	2: Ret
}

public claim_ref_fee<Ty0>(Arg0: &GlobalConfig, Arg1: &PartnerCap, Arg2: &mut Partner, Arg3: &mut TxContext) {
L4:	loc0: u64
L5:	loc1: Balance<Ty0>
L6:	loc2: String
B0:
	0: MoveLoc[0](Arg0: &GlobalConfig)
	1: Call config::checked_package_version(&GlobalConfig)
	2: MoveLoc[1](Arg1: &PartnerCap)
	3: ImmBorrowField[1](PartnerCap.partner_id: ID)
	4: ReadRef
	5: CopyLoc[2](Arg2: &mut Partner)
	6: FreezeRef
	7: Call object::id<Partner>(&Partner): ID
	8: Eq
	9: BrFalse(11)
B1:
	10: Branch(17)
B2:
	11: MoveLoc[2](Arg2: &mut Partner)
	12: Pop
	13: MoveLoc[3](Arg3: &mut TxContext)
	14: Pop
	15: LdConst[2](u64: 3)
	16: Abort
B3:
	17: Call type_name::get<Ty0>(): TypeName
	18: Call type_name::into_string(TypeName): String
	19: Call string::from_ascii(String): String
	20: StLoc[6](loc2: String)
	21: CopyLoc[2](Arg2: &mut Partner)
	22: ImmBorrowField[0](Partner.balances: Bag)
	23: CopyLoc[6](loc2: String)
	24: Call bag::contains<String>(&Bag, String): bool
	25: BrFalse(27)
B4:
	26: Branch(33)
B5:
	27: MoveLoc[2](Arg2: &mut Partner)
	28: Pop
	29: MoveLoc[3](Arg3: &mut TxContext)
	30: Pop
	31: LdConst[3](u64: 4)
	32: Abort
B6:
	33: CopyLoc[2](Arg2: &mut Partner)
	34: MutBorrowField[0](Partner.balances: Bag)
	35: CopyLoc[6](loc2: String)
	36: Call bag::remove<String, Balance<Ty0>>(&mut Bag, String): Balance<Ty0>
	37: StLoc[5](loc1: Balance<Ty0>)
	38: ImmBorrowLoc[5](loc1: Balance<Ty0>)
	39: Call balance::value<Ty0>(&Balance<Ty0>): u64
	40: StLoc[4](loc0: u64)
	41: MoveLoc[5](loc1: Balance<Ty0>)
	42: CopyLoc[3](Arg3: &mut TxContext)
	43: Call coin::from_balance<Ty0>(Balance<Ty0>, &mut TxContext): Coin<Ty0>
	44: MoveLoc[3](Arg3: &mut TxContext)
	45: FreezeRef
	46: Call tx_context::sender(&TxContext): address
	47: Call transfer::public_transfer<Coin<Ty0>>(Coin<Ty0>, address)
	48: MoveLoc[2](Arg2: &mut Partner)
	49: FreezeRef
	50: Call object::id<Partner>(&Partner): ID
	51: MoveLoc[4](loc0: u64)
	52: MoveLoc[6](loc2: String)
	53: Pack[8](ClaimRefFeeEvent)
	54: Call event::emit<ClaimRefFeeEvent>(ClaimRefFeeEvent)
	55: Ret
}

public create_partner(Arg0: &GlobalConfig, Arg1: &mut Partners, Arg2: String, Arg3: u64, Arg4: u64, Arg5: u64, Arg6: address, Arg7: &Clock, Arg8: &mut TxContext) {
L9:	loc0: Partner
L10:	loc1: PartnerCap
L11:	loc2: ID
L12:	loc3: ID
B0:
	0: CopyLoc[5](Arg5: u64)
	1: CopyLoc[4](Arg4: u64)
	2: Gt
	3: BrFalse(5)
B1:
	4: Branch(15)
B2:
	5: MoveLoc[1](Arg1: &mut Partners)
	6: Pop
	7: MoveLoc[8](Arg8: &mut TxContext)
	8: Pop
	9: MoveLoc[7](Arg7: &Clock)
	10: Pop
	11: MoveLoc[0](Arg0: &GlobalConfig)
	12: Pop
	13: LdConst[5](u64: 6)
	14: Abort
B3:
	15: CopyLoc[4](Arg4: u64)
	16: MoveLoc[7](Arg7: &Clock)
	17: Call clock::timestamp_ms(&Clock): u64
	18: LdU64(1000)
	19: Div
	20: Ge
	21: BrFalse(23)
B4:
	22: Branch(31)
B5:
	23: MoveLoc[1](Arg1: &mut Partners)
	24: Pop
	25: MoveLoc[8](Arg8: &mut TxContext)
	26: Pop
	27: MoveLoc[0](Arg0: &GlobalConfig)
	28: Pop
	29: LdConst[6](u64: 7)
	30: Abort
B6:
	31: CopyLoc[3](Arg3: u64)
	32: LdU64(10000)
	33: Lt
	34: BrFalse(36)
B7:
	35: Branch(44)
B8:
	36: MoveLoc[1](Arg1: &mut Partners)
	37: Pop
	38: MoveLoc[8](Arg8: &mut TxContext)
	39: Pop
	40: MoveLoc[0](Arg0: &GlobalConfig)
	41: Pop
	42: LdConst[1](u64: 2)
	43: Abort
B9:
	44: ImmBorrowLoc[2](Arg2: String)
	45: Call string::is_empty(&String): bool
	46: Not
	47: BrFalse(49)
B10:
	48: Branch(57)
B11:
	49: MoveLoc[1](Arg1: &mut Partners)
	50: Pop
	51: MoveLoc[8](Arg8: &mut TxContext)
	52: Pop
	53: MoveLoc[0](Arg0: &GlobalConfig)
	54: Pop
	55: LdConst[4](u64: 5)
	56: Abort
B12:
	57: CopyLoc[1](Arg1: &mut Partners)
	58: ImmBorrowField[2](Partners.partners: VecMap<String, ID>)
	59: ImmBorrowLoc[2](Arg2: String)
	60: Call vec_map::contains<String, ID>(&VecMap<String, ID>, &String): bool
	61: Not
	62: BrFalse(64)
B13:
	63: Branch(72)
B14:
	64: MoveLoc[1](Arg1: &mut Partners)
	65: Pop
	66: MoveLoc[8](Arg8: &mut TxContext)
	67: Pop
	68: MoveLoc[0](Arg0: &GlobalConfig)
	69: Pop
	70: LdConst[4](u64: 5)
	71: Abort
B15:
	72: CopyLoc[0](Arg0: &GlobalConfig)
	73: Call config::checked_package_version(&GlobalConfig)
	74: MoveLoc[0](Arg0: &GlobalConfig)
	75: CopyLoc[8](Arg8: &mut TxContext)
	76: FreezeRef
	77: Call tx_context::sender(&TxContext): address
	78: Call config::check_partner_manager_role(&GlobalConfig, address)
	79: CopyLoc[8](Arg8: &mut TxContext)
	80: Call object::new(&mut TxContext): UID
	81: CopyLoc[2](Arg2: String)
	82: CopyLoc[3](Arg3: u64)
	83: CopyLoc[4](Arg4: u64)
	84: CopyLoc[5](Arg5: u64)
	85: CopyLoc[8](Arg8: &mut TxContext)
	86: Call bag::new(&mut TxContext): Bag
	87: Pack[2](Partner)
	88: StLoc[9](loc0: Partner)
	89: ImmBorrowLoc[9](loc0: Partner)
	90: Call object::id<Partner>(&Partner): ID
	91: StLoc[12](loc3: ID)
	92: MoveLoc[8](Arg8: &mut TxContext)
	93: Call object::new(&mut TxContext): UID
	94: CopyLoc[2](Arg2: String)
	95: CopyLoc[12](loc3: ID)
	96: Pack[1](PartnerCap)
	97: StLoc[10](loc1: PartnerCap)
	98: MoveLoc[1](Arg1: &mut Partners)
	99: MutBorrowField[2](Partners.partners: VecMap<String, ID>)
	100: CopyLoc[2](Arg2: String)
	101: CopyLoc[12](loc3: ID)
	102: Call vec_map::insert<String, ID>(&mut VecMap<String, ID>, String, ID)
	103: MoveLoc[9](loc0: Partner)
	104: Call transfer::share_object<Partner>(Partner)
	105: ImmBorrowLoc[10](loc1: PartnerCap)
	106: Call object::id<PartnerCap>(&PartnerCap): ID
	107: StLoc[11](loc2: ID)
	108: MoveLoc[10](loc1: PartnerCap)
	109: CopyLoc[6](Arg6: address)
	110: Call transfer::transfer<PartnerCap>(PartnerCap, address)
	111: MoveLoc[6](Arg6: address)
	112: MoveLoc[12](loc3: ID)
	113: MoveLoc[11](loc2: ID)
	114: MoveLoc[3](Arg3: u64)
	115: MoveLoc[2](Arg2: String)
	116: MoveLoc[4](Arg4: u64)
	117: MoveLoc[5](Arg5: u64)
	118: Pack[4](CreatePartnerEvent)
	119: Call event::emit<CreatePartnerEvent>(CreatePartnerEvent)
	120: Ret
}

public current_ref_fee_rate(Arg0: &Partner, Arg1: u64): u64 {
L2:	loc0: bool
B0:
	0: CopyLoc[0](Arg0: &Partner)
	1: ImmBorrowField[3](Partner.start_time: u64)
	2: ReadRef
	3: CopyLoc[1](Arg1: u64)
	4: Gt
	5: BrFalse(9)
B1:
	6: LdTrue
	7: StLoc[2](loc0: bool)
	8: Branch(15)
B2:
	9: CopyLoc[0](Arg0: &Partner)
	10: ImmBorrowField[4](Partner.end_time: u64)
	11: ReadRef
	12: MoveLoc[1](Arg1: u64)
	13: Le
	14: StLoc[2](loc0: bool)
B3:
	15: MoveLoc[2](loc0: bool)
	16: BrFalse(21)
B4:
	17: MoveLoc[0](Arg0: &Partner)
	18: Pop
	19: LdU64(0)
	20: Ret
B5:
	21: MoveLoc[0](Arg0: &Partner)
	22: ImmBorrowField[5](Partner.ref_fee_rate: u64)
	23: ReadRef
	24: Ret
}

public end_time(Arg0: &Partner): u64 {
B0:
	0: MoveLoc[0](Arg0: &Partner)
	1: ImmBorrowField[4](Partner.end_time: u64)
	2: ReadRef
	3: Ret
}

init(Arg0: &mut TxContext) {
L1:	loc0: Partners
L2:	loc1: ID
B0:
	0: MoveLoc[0](Arg0: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: Call vec_map::empty<String, ID>(): VecMap<String, ID>
	3: Pack[0](Partners)
	4: StLoc[1](loc0: Partners)
	5: ImmBorrowLoc[1](loc0: Partners)
	6: Call object::id<Partners>(&Partners): ID
	7: StLoc[2](loc1: ID)
	8: MoveLoc[1](loc0: Partners)
	9: Call transfer::share_object<Partners>(Partners)
	10: MoveLoc[2](loc1: ID)
	11: Pack[3](InitPartnerEvent)
	12: Call event::emit<InitPartnerEvent>(InitPartnerEvent)
	13: Ret
}

public name(Arg0: &Partner): String {
B0:
	0: MoveLoc[0](Arg0: &Partner)
	1: ImmBorrowField[6](Partner.name: String)
	2: ReadRef
	3: Ret
}

public receive_ref_fee<Ty0>(Arg0: &mut Partner, Arg1: Balance<Ty0>) {
L2:	loc0: u64
L3:	loc1: String
B0:
	0: Call type_name::get<Ty0>(): TypeName
	1: Call type_name::into_string(TypeName): String
	2: Call string::from_ascii(String): String
	3: StLoc[3](loc1: String)
	4: ImmBorrowLoc[1](Arg1: Balance<Ty0>)
	5: Call balance::value<Ty0>(&Balance<Ty0>): u64
	6: StLoc[2](loc0: u64)
	7: CopyLoc[0](Arg0: &mut Partner)
	8: ImmBorrowField[0](Partner.balances: Bag)
	9: CopyLoc[3](loc1: String)
	10: Call bag::contains<String>(&Bag, String): bool
	11: BrFalse(20)
B1:
	12: CopyLoc[0](Arg0: &mut Partner)
	13: MutBorrowField[0](Partner.balances: Bag)
	14: CopyLoc[3](loc1: String)
	15: Call bag::borrow_mut<String, Balance<Ty0>>(&mut Bag, String): &mut Balance<Ty0>
	16: MoveLoc[1](Arg1: Balance<Ty0>)
	17: Call balance::join<Ty0>(&mut Balance<Ty0>, Balance<Ty0>): u64
	18: Pop
	19: Branch(25)
B2:
	20: CopyLoc[0](Arg0: &mut Partner)
	21: MutBorrowField[0](Partner.balances: Bag)
	22: CopyLoc[3](loc1: String)
	23: MoveLoc[1](Arg1: Balance<Ty0>)
	24: Call bag::add<String, Balance<Ty0>>(&mut Bag, String, Balance<Ty0>)
B3:
	25: MoveLoc[0](Arg0: &mut Partner)
	26: FreezeRef
	27: Call object::id<Partner>(&Partner): ID
	28: MoveLoc[2](loc0: u64)
	29: MoveLoc[3](loc1: String)
	30: Pack[7](ReceiveRefFeeEvent)
	31: Call event::emit<ReceiveRefFeeEvent>(ReceiveRefFeeEvent)
	32: Ret
}

public ref_fee_rate(Arg0: &Partner): u64 {
B0:
	0: MoveLoc[0](Arg0: &Partner)
	1: ImmBorrowField[5](Partner.ref_fee_rate: u64)
	2: ReadRef
	3: Ret
}

public start_time(Arg0: &Partner): u64 {
B0:
	0: MoveLoc[0](Arg0: &Partner)
	1: ImmBorrowField[3](Partner.start_time: u64)
	2: ReadRef
	3: Ret
}

public update_ref_fee_rate(Arg0: &GlobalConfig, Arg1: &mut Partner, Arg2: u64, Arg3: &mut TxContext) {
L4:	loc0: u64
B0:
	0: CopyLoc[2](Arg2: u64)
	1: LdU64(10000)
	2: Lt
	3: BrFalse(5)
B1:
	4: Branch(13)
B2:
	5: MoveLoc[1](Arg1: &mut Partner)
	6: Pop
	7: MoveLoc[3](Arg3: &mut TxContext)
	8: Pop
	9: MoveLoc[0](Arg0: &GlobalConfig)
	10: Pop
	11: LdConst[1](u64: 2)
	12: Abort
B3:
	13: CopyLoc[0](Arg0: &GlobalConfig)
	14: Call config::checked_package_version(&GlobalConfig)
	15: MoveLoc[0](Arg0: &GlobalConfig)
	16: MoveLoc[3](Arg3: &mut TxContext)
	17: FreezeRef
	18: Call tx_context::sender(&TxContext): address
	19: Call config::check_partner_manager_role(&GlobalConfig, address)
	20: CopyLoc[1](Arg1: &mut Partner)
	21: ImmBorrowField[5](Partner.ref_fee_rate: u64)
	22: ReadRef
	23: StLoc[4](loc0: u64)
	24: CopyLoc[2](Arg2: u64)
	25: CopyLoc[1](Arg1: &mut Partner)
	26: MutBorrowField[5](Partner.ref_fee_rate: u64)
	27: WriteRef
	28: MoveLoc[1](Arg1: &mut Partner)
	29: FreezeRef
	30: Call object::id<Partner>(&Partner): ID
	31: MoveLoc[4](loc0: u64)
	32: MoveLoc[2](Arg2: u64)
	33: Pack[5](UpdateRefFeeRateEvent)
	34: Call event::emit<UpdateRefFeeRateEvent>(UpdateRefFeeRateEvent)
	35: Ret
}

public update_time_range(Arg0: &GlobalConfig, Arg1: &mut Partner, Arg2: u64, Arg3: u64, Arg4: &Clock, Arg5: &mut TxContext) {
B0:
	0: CopyLoc[3](Arg3: u64)
	1: CopyLoc[2](Arg2: u64)
	2: Gt
	3: BrFalse(5)
B1:
	4: Branch(15)
B2:
	5: MoveLoc[1](Arg1: &mut Partner)
	6: Pop
	7: MoveLoc[5](Arg5: &mut TxContext)
	8: Pop
	9: MoveLoc[4](Arg4: &Clock)
	10: Pop
	11: MoveLoc[0](Arg0: &GlobalConfig)
	12: Pop
	13: LdConst[5](u64: 6)
	14: Abort
B3:
	15: CopyLoc[3](Arg3: u64)
	16: MoveLoc[4](Arg4: &Clock)
	17: Call clock::timestamp_ms(&Clock): u64
	18: LdU64(1000)
	19: Div
	20: Gt
	21: BrFalse(23)
B4:
	22: Branch(31)
B5:
	23: MoveLoc[1](Arg1: &mut Partner)
	24: Pop
	25: MoveLoc[5](Arg5: &mut TxContext)
	26: Pop
	27: MoveLoc[0](Arg0: &GlobalConfig)
	28: Pop
	29: LdConst[5](u64: 6)
	30: Abort
B6:
	31: CopyLoc[0](Arg0: &GlobalConfig)
	32: Call config::checked_package_version(&GlobalConfig)
	33: MoveLoc[0](Arg0: &GlobalConfig)
	34: MoveLoc[5](Arg5: &mut TxContext)
	35: FreezeRef
	36: Call tx_context::sender(&TxContext): address
	37: Call config::check_partner_manager_role(&GlobalConfig, address)
	38: CopyLoc[2](Arg2: u64)
	39: CopyLoc[1](Arg1: &mut Partner)
	40: MutBorrowField[3](Partner.start_time: u64)
	41: WriteRef
	42: CopyLoc[3](Arg3: u64)
	43: CopyLoc[1](Arg1: &mut Partner)
	44: MutBorrowField[4](Partner.end_time: u64)
	45: WriteRef
	46: MoveLoc[1](Arg1: &mut Partner)
	47: FreezeRef
	48: Call object::id<Partner>(&Partner): ID
	49: MoveLoc[2](Arg2: u64)
	50: MoveLoc[3](Arg3: u64)
	51: Pack[6](UpdateTimeRangeEvent)
	52: Call event::emit<UpdateTimeRangeEvent>(UpdateTimeRangeEvent)
	53: Ret
}

Constants [
	0 => u64: 1
	1 => u64: 2
	2 => u64: 3
	3 => u64: 4
	4 => u64: 5
	5 => u64: 6
	6 => u64: 7
]
}

