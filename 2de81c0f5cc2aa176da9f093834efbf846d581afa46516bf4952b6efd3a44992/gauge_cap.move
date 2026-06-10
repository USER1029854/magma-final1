// Move bytecode v6
module 2de81c0f5cc2aa176da9f093834efbf846d581afa46516bf4952b6efd3a44992.gauge_cap {
use 0000000000000000000000000000000000000000000000000000000000000002::object;
use 0000000000000000000000000000000000000000000000000000000000000002::package;
use 0000000000000000000000000000000000000000000000000000000000000002::transfer;
use 0000000000000000000000000000000000000000000000000000000000000002::tx_context;

struct GAUGE_CAP has drop {
	dummy_field: bool
}

struct CreateCap has store, key {
	id: UID
}

struct GaugeCap has store, key {
	id: UID,
	gauge_id: ID,
	pool_id: ID
}

init(Arg0: GAUGE_CAP, Arg1: &mut TxContext) {
B0:
	0: MoveLoc[0](Arg0: GAUGE_CAP)
	1: CopyLoc[1](Arg1: &mut TxContext)
	2: Call package::claim_and_keep<GAUGE_CAP>(GAUGE_CAP, &mut TxContext)
	3: CopyLoc[1](Arg1: &mut TxContext)
	4: Call object::new(&mut TxContext): UID
	5: Pack[1](CreateCap)
	6: MoveLoc[1](Arg1: &mut TxContext)
	7: FreezeRef
	8: Call tx_context::sender(&TxContext): address
	9: Call transfer::public_transfer<CreateCap>(CreateCap, address)
	10: Ret
}

public grant_create_cap(Arg0: &Publisher, Arg1: address, Arg2: &mut TxContext) {
B0:
	0: MoveLoc[2](Arg2: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: Pack[1](CreateCap)
	3: MoveLoc[1](Arg1: address)
	4: Call transfer::public_transfer<CreateCap>(CreateCap, address)
	5: Ret
}

public get_gauge_id(Arg0: &GaugeCap): ID {
B0:
	0: MoveLoc[0](Arg0: &GaugeCap)
	1: ImmBorrowField[0](GaugeCap.gauge_id: ID)
	2: ReadRef
	3: Ret
}

public get_pool_id(Arg0: &GaugeCap): ID {
B0:
	0: MoveLoc[0](Arg0: &GaugeCap)
	1: ImmBorrowField[1](GaugeCap.pool_id: ID)
	2: ReadRef
	3: Ret
}

public create_gauge_cap(Arg0: &CreateCap, Arg1: ID, Arg2: ID, Arg3: &mut TxContext): GaugeCap {
B0:
	0: MoveLoc[3](Arg3: &mut TxContext)
	1: Call object::new(&mut TxContext): UID
	2: MoveLoc[2](Arg2: ID)
	3: MoveLoc[1](Arg1: ID)
	4: Pack[2](GaugeCap)
	5: Ret
}

}

