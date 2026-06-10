// Move bytecode v6
module 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d.clmm_math {
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::full_math_u128;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::full_math_u64;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i32;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::math_u128;
use 659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::math_u256;
use 4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick_math;

public compute_swap_step(Arg0: u128, Arg1: u128, Arg2: u128, Arg3: u64, Arg4: u64, Arg5: bool, Arg6: bool): u64 * u64 * u128 * u64 {
L7:	loc0: bool
L8:	loc1: u64
L9:	loc2: u128
L10:	loc3: u64
L11:	loc4: u64
L12:	loc5: u128
L13:	loc6: u64
L14:	loc7: u128
L15:	loc8: bool
L16:	loc9: u64
L17:	loc10: u64
L18:	loc11: u64
L19:	loc12: u64
L20:	loc13: u64
L21:	loc14: u128
L22:	loc15: u128
L23:	loc16: u128
L24:	loc17: u64
L25:	loc18: u64
L26:	loc19: u64
L27:	loc20: u256
L28:	loc21: u256
B0:
	0: CopyLoc[2](Arg2: u128)
	1: LdU128(0)
	2: Eq
	3: BrFalse(9)
B1:
	4: LdU64(0)
	5: LdU64(0)
	6: MoveLoc[1](Arg1: u128)
	7: LdU64(0)
	8: Ret
B2:
	9: CopyLoc[5](Arg5: bool)
	10: BrFalse(18)
B3:
	11: CopyLoc[0](Arg0: u128)
	12: CopyLoc[1](Arg1: u128)
	13: Ge
	14: BrFalse(16)
B4:
	15: Branch(25)
B5:
	16: LdConst[4](u64: 4)
	17: Abort
B6:
	18: CopyLoc[0](Arg0: u128)
	19: CopyLoc[1](Arg1: u128)
	20: Lt
	21: BrFalse(23)
B7:
	22: Branch(25)
B8:
	23: LdConst[4](u64: 4)
	24: Abort
B9:
	25: MoveLoc[6](Arg6: bool)
	26: BrFalse(106)
B10:
	27: CopyLoc[3](Arg3: u64)
	28: LdU64(1000000)
	29: CopyLoc[4](Arg4: u64)
	30: Sub
	31: LdU64(1000000)
	32: Call full_math_u64::mul_div_floor(u64, u64, u64): u64
	33: StLoc[19](loc12: u64)
	34: CopyLoc[4](Arg4: u64)
	35: LdU64(0)
	36: Gt
	37: BrFalse(43)
B11:
	38: CopyLoc[19](loc12: u64)
	39: CopyLoc[3](Arg3: u64)
	40: Eq
	41: StLoc[7](loc0: bool)
	42: Branch(45)
B12:
	43: LdFalse
	44: StLoc[7](loc0: bool)
B13:
	45: MoveLoc[7](loc0: bool)
	46: BrFalse(51)
B14:
	47: MoveLoc[19](loc12: u64)
	48: LdU64(1)
	49: Sub
	50: StLoc[19](loc12: u64)
B15:
	51: CopyLoc[0](Arg0: u128)
	52: CopyLoc[1](Arg1: u128)
	53: CopyLoc[2](Arg2: u128)
	54: CopyLoc[5](Arg5: bool)
	55: Call get_delta_up_from_input(u128, u128, u128, bool): u256
	56: StLoc[27](loc20: u256)
	57: CopyLoc[27](loc20: u256)
	58: CopyLoc[19](loc12: u64)
	59: CastU256
	60: Gt
	61: BrFalse(75)
B16:
	62: CopyLoc[19](loc12: u64)
	63: MoveLoc[3](Arg3: u64)
	64: CopyLoc[19](loc12: u64)
	65: Sub
	66: CopyLoc[0](Arg0: u128)
	67: CopyLoc[2](Arg2: u128)
	68: MoveLoc[19](loc12: u64)
	69: CopyLoc[5](Arg5: bool)
	70: Call get_next_sqrt_price_from_input(u128, u128, u64, bool): u128
	71: StLoc[12](loc5: u128)
	72: StLoc[11](loc4: u64)
	73: StLoc[10](loc3: u64)
	74: Branch(88)
B17:
	75: CopyLoc[27](loc20: u256)
	76: CastU64
	77: MoveLoc[27](loc20: u256)
	78: CastU64
	79: CopyLoc[4](Arg4: u64)
	80: LdU64(1000000)
	81: MoveLoc[4](Arg4: u64)
	82: Sub
	83: Call full_math_u64::mul_div_ceil(u64, u64, u64): u64
	84: MoveLoc[1](Arg1: u128)
	85: StLoc[12](loc5: u128)
	86: StLoc[11](loc4: u64)
	87: StLoc[10](loc3: u64)
B18:
	88: MoveLoc[10](loc3: u64)
	89: MoveLoc[11](loc4: u64)
	90: MoveLoc[12](loc5: u128)
	91: StLoc[21](loc14: u128)
	92: StLoc[24](loc17: u64)
	93: MoveLoc[0](Arg0: u128)
	94: CopyLoc[21](loc14: u128)
	95: MoveLoc[2](Arg2: u128)
	96: MoveLoc[5](Arg5: bool)
	97: Call get_delta_down_from_output(u128, u128, u128, bool): u256
	98: CastU64
	99: MoveLoc[24](loc17: u64)
	100: MoveLoc[21](loc14: u128)
	101: StLoc[9](loc2: u128)
	102: StLoc[8](loc1: u64)
	103: StLoc[17](loc10: u64)
	104: StLoc[16](loc9: u64)
	105: Branch(172)
B19:
	106: CopyLoc[0](Arg0: u128)
	107: CopyLoc[1](Arg1: u128)
	108: CopyLoc[2](Arg2: u128)
	109: CopyLoc[5](Arg5: bool)
	110: Call get_delta_down_from_output(u128, u128, u128, bool): u256
	111: StLoc[28](loc21: u256)
	112: CopyLoc[28](loc21: u256)
	113: CopyLoc[3](Arg3: u64)
	114: CastU256
	115: Gt
	116: BrFalse(126)
B20:
	117: CopyLoc[3](Arg3: u64)
	118: CopyLoc[0](Arg0: u128)
	119: CopyLoc[2](Arg2: u128)
	120: MoveLoc[3](Arg3: u64)
	121: CopyLoc[5](Arg5: bool)
	122: Call get_next_sqrt_price_from_output(u128, u128, u64, bool): u128
	123: StLoc[14](loc7: u128)
	124: StLoc[13](loc6: u64)
	125: Branch(131)
B21:
	126: MoveLoc[28](loc21: u256)
	127: CastU64
	128: MoveLoc[1](Arg1: u128)
	129: StLoc[14](loc7: u128)
	130: StLoc[13](loc6: u64)
B22:
	131: MoveLoc[13](loc6: u64)
	132: MoveLoc[14](loc7: u128)
	133: StLoc[22](loc15: u128)
	134: StLoc[20](loc13: u64)
	135: MoveLoc[0](Arg0: u128)
	136: CopyLoc[22](loc15: u128)
	137: MoveLoc[2](Arg2: u128)
	138: MoveLoc[5](Arg5: bool)
	139: Call get_delta_up_from_input(u128, u128, u128, bool): u256
	140: CastU64
	141: StLoc[18](loc11: u64)
	142: CopyLoc[18](loc11: u64)
	143: CopyLoc[4](Arg4: u64)
	144: LdU64(1000000)
	145: CopyLoc[4](Arg4: u64)
	146: Sub
	147: Call full_math_u64::mul_div_ceil(u64, u64, u64): u64
	148: StLoc[25](loc18: u64)
	149: MoveLoc[4](Arg4: u64)
	150: LdU64(0)
	151: Gt
	152: BrFalse(158)
B23:
	153: CopyLoc[25](loc18: u64)
	154: LdU64(0)
	155: Eq
	156: StLoc[15](loc8: bool)
	157: Branch(160)
B24:
	158: LdFalse
	159: StLoc[15](loc8: bool)
B25:
	160: MoveLoc[15](loc8: bool)
	161: BrFalse(164)
B26:
	162: LdU64(1)
	163: StLoc[25](loc18: u64)
B27:
	164: MoveLoc[18](loc11: u64)
	165: MoveLoc[20](loc13: u64)
	166: MoveLoc[25](loc18: u64)
	167: MoveLoc[22](loc15: u128)
	168: StLoc[9](loc2: u128)
	169: StLoc[8](loc1: u64)
	170: StLoc[17](loc10: u64)
	171: StLoc[16](loc9: u64)
B28:
	172: MoveLoc[16](loc9: u64)
	173: MoveLoc[17](loc10: u64)
	174: MoveLoc[8](loc1: u64)
	175: MoveLoc[9](loc2: u128)
	176: StLoc[23](loc16: u128)
	177: StLoc[26](loc19: u64)
	178: MoveLoc[23](loc16: u128)
	179: MoveLoc[26](loc19: u64)
	180: Ret
}

public fee_rate_denominator(): u64 {
B0:
	0: LdU64(1000000)
	1: Ret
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
	17: Call get_delta_a(u128, u128, u128, bool): u64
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
	31: Call get_delta_a(u128, u128, u128, bool): u64
	32: MoveLoc[0](Arg0: I32)
	33: Call tick_math::get_sqrt_price_at_tick(I32): u128
	34: MoveLoc[3](Arg3: u128)
	35: MoveLoc[4](Arg4: u128)
	36: MoveLoc[5](Arg5: bool)
	37: Call get_delta_b(u128, u128, u128, bool): u64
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
	48: Call get_delta_b(u128, u128, u128, bool): u64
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

public get_delta_a(Arg0: u128, Arg1: u128, Arg2: u128, Arg3: bool): u64 {
L4:	loc0: u128
L5:	loc1: bool
L6:	loc2: u256
L7:	loc3: bool
L8:	loc4: u128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: CopyLoc[1](Arg1: u128)
	2: Gt
	3: BrFalse(9)
B1:
	4: CopyLoc[0](Arg0: u128)
	5: CopyLoc[1](Arg1: u128)
	6: Sub
	7: StLoc[4](loc0: u128)
	8: Branch(13)
B2:
	9: CopyLoc[1](Arg1: u128)
	10: CopyLoc[0](Arg0: u128)
	11: Sub
	12: StLoc[4](loc0: u128)
B3:
	13: MoveLoc[4](loc0: u128)
	14: StLoc[8](loc4: u128)
	15: CopyLoc[8](loc4: u128)
	16: LdU128(0)
	17: Eq
	18: BrFalse(22)
B4:
	19: LdTrue
	20: StLoc[5](loc1: bool)
	21: Branch(26)
B5:
	22: CopyLoc[2](Arg2: u128)
	23: LdU128(0)
	24: Eq
	25: StLoc[5](loc1: bool)
B6:
	26: MoveLoc[5](loc1: bool)
	27: BrFalse(30)
B7:
	28: LdU64(0)
	29: Ret
B8:
	30: MoveLoc[2](Arg2: u128)
	31: MoveLoc[8](loc4: u128)
	32: Call full_math_u128::full_mul(u128, u128): u256
	33: Call math_u256::checked_shlw(u256): u256 * bool
	34: StLoc[7](loc3: bool)
	35: StLoc[6](loc2: u256)
	36: MoveLoc[7](loc3: bool)
	37: BrFalse(40)
B9:
	38: LdConst[2](u64: 2)
	39: Abort
B10:
	40: MoveLoc[6](loc2: u256)
	41: MoveLoc[0](Arg0: u128)
	42: MoveLoc[1](Arg1: u128)
	43: Call full_math_u128::full_mul(u128, u128): u256
	44: MoveLoc[3](Arg3: bool)
	45: Call math_u256::div_round(u256, u256, bool): u256
	46: CastU64
	47: Ret
}

public get_delta_b(Arg0: u128, Arg1: u128, Arg2: u128, Arg3: bool): u64 {
L4:	loc0: u128
L5:	loc1: bool
L6:	loc2: bool
L7:	loc3: u256
L8:	loc4: u128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: CopyLoc[1](Arg1: u128)
	2: Gt
	3: BrFalse(9)
B1:
	4: MoveLoc[0](Arg0: u128)
	5: MoveLoc[1](Arg1: u128)
	6: Sub
	7: StLoc[4](loc0: u128)
	8: Branch(13)
B2:
	9: MoveLoc[1](Arg1: u128)
	10: MoveLoc[0](Arg0: u128)
	11: Sub
	12: StLoc[4](loc0: u128)
B3:
	13: MoveLoc[4](loc0: u128)
	14: StLoc[8](loc4: u128)
	15: CopyLoc[8](loc4: u128)
	16: LdU128(0)
	17: Eq
	18: BrFalse(22)
B4:
	19: LdTrue
	20: StLoc[5](loc1: bool)
	21: Branch(26)
B5:
	22: CopyLoc[2](Arg2: u128)
	23: LdU128(0)
	24: Eq
	25: StLoc[5](loc1: bool)
B6:
	26: MoveLoc[5](loc1: bool)
	27: BrFalse(30)
B7:
	28: LdU64(0)
	29: Ret
B8:
	30: MoveLoc[2](Arg2: u128)
	31: MoveLoc[8](loc4: u128)
	32: Call full_math_u128::full_mul(u128, u128): u256
	33: StLoc[7](loc3: u256)
	34: MoveLoc[3](Arg3: bool)
	35: BrFalse(43)
B9:
	36: CopyLoc[7](loc3: u256)
	37: LdConst[7](u256: 1844..)
	38: BitAnd
	39: LdU256(0)
	40: Gt
	41: StLoc[6](loc2: bool)
	42: Branch(45)
B10:
	43: LdFalse
	44: StLoc[6](loc2: bool)
B11:
	45: MoveLoc[6](loc2: bool)
	46: BrFalse(54)
B12:
	47: MoveLoc[7](loc3: u256)
	48: LdU8(64)
	49: Shr
	50: LdU256(1)
	51: Add
	52: CastU64
	53: Ret
B13:
	54: MoveLoc[7](loc3: u256)
	55: LdU8(64)
	56: Shr
	57: CastU64
	58: Ret
}

public get_delta_down_from_output(Arg0: u128, Arg1: u128, Arg2: u128, Arg3: bool): u256 {
L4:	loc0: u128
L5:	loc1: bool
L6:	loc2: u256
L7:	loc3: u256
L8:	loc4: bool
L9:	loc5: u128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: CopyLoc[1](Arg1: u128)
	2: Gt
	3: BrFalse(9)
B1:
	4: CopyLoc[0](Arg0: u128)
	5: CopyLoc[1](Arg1: u128)
	6: Sub
	7: StLoc[4](loc0: u128)
	8: Branch(13)
B2:
	9: CopyLoc[1](Arg1: u128)
	10: CopyLoc[0](Arg0: u128)
	11: Sub
	12: StLoc[4](loc0: u128)
B3:
	13: MoveLoc[4](loc0: u128)
	14: StLoc[9](loc5: u128)
	15: CopyLoc[9](loc5: u128)
	16: LdU128(0)
	17: Eq
	18: BrFalse(22)
B4:
	19: LdTrue
	20: StLoc[5](loc1: bool)
	21: Branch(26)
B5:
	22: CopyLoc[2](Arg2: u128)
	23: LdU128(0)
	24: Eq
	25: StLoc[5](loc1: bool)
B6:
	26: MoveLoc[5](loc1: bool)
	27: BrFalse(30)
B7:
	28: LdU256(0)
	29: Ret
B8:
	30: MoveLoc[3](Arg3: bool)
	31: BrFalse(39)
B9:
	32: MoveLoc[2](Arg2: u128)
	33: MoveLoc[9](loc5: u128)
	34: Call full_math_u128::full_mul(u128, u128): u256
	35: LdU8(64)
	36: Shr
	37: StLoc[6](loc2: u256)
	38: Branch(56)
B10:
	39: MoveLoc[2](Arg2: u128)
	40: MoveLoc[9](loc5: u128)
	41: Call full_math_u128::full_mul(u128, u128): u256
	42: Call math_u256::checked_shlw(u256): u256 * bool
	43: StLoc[8](loc4: bool)
	44: StLoc[7](loc3: u256)
	45: MoveLoc[8](loc4: bool)
	46: BrFalse(49)
B11:
	47: LdConst[2](u64: 2)
	48: Abort
B12:
	49: MoveLoc[7](loc3: u256)
	50: MoveLoc[0](Arg0: u128)
	51: MoveLoc[1](Arg1: u128)
	52: Call full_math_u128::full_mul(u128, u128): u256
	53: LdFalse
	54: Call math_u256::div_round(u256, u256, bool): u256
	55: StLoc[6](loc2: u256)
B13:
	56: MoveLoc[6](loc2: u256)
	57: Ret
}

public get_delta_up_from_input(Arg0: u128, Arg1: u128, Arg2: u128, Arg3: bool): u256 {
L4:	loc0: u128
L5:	loc1: bool
L6:	loc2: u256
L7:	loc3: u256
L8:	loc4: u256
L9:	loc5: u256
L10:	loc6: bool
L11:	loc7: u128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: CopyLoc[1](Arg1: u128)
	2: Gt
	3: BrFalse(9)
B1:
	4: CopyLoc[0](Arg0: u128)
	5: CopyLoc[1](Arg1: u128)
	6: Sub
	7: StLoc[4](loc0: u128)
	8: Branch(13)
B2:
	9: CopyLoc[1](Arg1: u128)
	10: CopyLoc[0](Arg0: u128)
	11: Sub
	12: StLoc[4](loc0: u128)
B3:
	13: MoveLoc[4](loc0: u128)
	14: StLoc[11](loc7: u128)
	15: CopyLoc[11](loc7: u128)
	16: LdU128(0)
	17: Eq
	18: BrFalse(22)
B4:
	19: LdTrue
	20: StLoc[5](loc1: bool)
	21: Branch(26)
B5:
	22: CopyLoc[2](Arg2: u128)
	23: LdU128(0)
	24: Eq
	25: StLoc[5](loc1: bool)
B6:
	26: MoveLoc[5](loc1: bool)
	27: BrFalse(30)
B7:
	28: LdU256(0)
	29: Ret
B8:
	30: MoveLoc[3](Arg3: bool)
	31: BrFalse(50)
B9:
	32: MoveLoc[2](Arg2: u128)
	33: MoveLoc[11](loc7: u128)
	34: Call full_math_u128::full_mul(u128, u128): u256
	35: Call math_u256::checked_shlw(u256): u256 * bool
	36: StLoc[10](loc6: bool)
	37: StLoc[8](loc4: u256)
	38: MoveLoc[10](loc6: bool)
	39: BrFalse(42)
B10:
	40: LdConst[2](u64: 2)
	41: Abort
B11:
	42: MoveLoc[8](loc4: u256)
	43: MoveLoc[0](Arg0: u128)
	44: MoveLoc[1](Arg1: u128)
	45: Call full_math_u128::full_mul(u128, u128): u256
	46: LdTrue
	47: Call math_u256::div_round(u256, u256, bool): u256
	48: StLoc[7](loc3: u256)
	49: Branch(73)
B12:
	50: MoveLoc[2](Arg2: u128)
	51: MoveLoc[11](loc7: u128)
	52: Call full_math_u128::full_mul(u128, u128): u256
	53: StLoc[9](loc5: u256)
	54: CopyLoc[9](loc5: u256)
	55: LdConst[7](u256: 1844..)
	56: BitAnd
	57: LdU256(0)
	58: Gt
	59: BrFalse(67)
B13:
	60: MoveLoc[9](loc5: u256)
	61: LdU8(64)
	62: Shr
	63: LdU256(1)
	64: Add
	65: StLoc[6](loc2: u256)
	66: Branch(71)
B14:
	67: MoveLoc[9](loc5: u256)
	68: LdU8(64)
	69: Shr
	70: StLoc[6](loc2: u256)
B15:
	71: MoveLoc[6](loc2: u256)
	72: StLoc[7](loc3: u256)
B16:
	73: MoveLoc[7](loc3: u256)
	74: Ret
}

public get_liquidity_by_amount(Arg0: I32, Arg1: I32, Arg2: I32, Arg3: u128, Arg4: u64, Arg5: bool): u128 * u64 * u64 {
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
	12: Call get_liquidity_from_a(u128, u128, u64, bool): u128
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
	24: LdConst[6](u64: 3018)
	25: Abort
B6:
	26: CopyLoc[3](Arg3: u128)
	27: MoveLoc[1](Arg1: I32)
	28: Call tick_math::get_sqrt_price_at_tick(I32): u128
	29: CopyLoc[4](Arg4: u64)
	30: LdFalse
	31: Call get_liquidity_from_a(u128, u128, u64, bool): u128
	32: StLoc[17](loc11: u128)
	33: MoveLoc[3](Arg3: u128)
	34: MoveLoc[0](Arg0: I32)
	35: Call tick_math::get_sqrt_price_at_tick(I32): u128
	36: CopyLoc[17](loc11: u128)
	37: LdTrue
	38: Call get_delta_b(u128, u128, u128, bool): u64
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
	63: Call get_liquidity_from_b(u128, u128, u64, bool): u128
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
	75: LdConst[6](u64: 3018)
	76: Abort
B13:
	77: MoveLoc[0](Arg0: I32)
	78: Call tick_math::get_sqrt_price_at_tick(I32): u128
	79: CopyLoc[3](Arg3: u128)
	80: CopyLoc[4](Arg4: u64)
	81: LdFalse
	82: Call get_liquidity_from_b(u128, u128, u64, bool): u128
	83: StLoc[18](loc12: u128)
	84: MoveLoc[3](Arg3: u128)
	85: MoveLoc[1](Arg1: I32)
	86: Call tick_math::get_sqrt_price_at_tick(I32): u128
	87: CopyLoc[18](loc12: u128)
	88: LdTrue
	89: Call get_delta_a(u128, u128, u128, bool): u64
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

public get_liquidity_from_a(Arg0: u128, Arg1: u128, Arg2: u64, Arg3: bool): u128 {
L4:	loc0: u128
L5:	loc1: u128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: CopyLoc[1](Arg1: u128)
	2: Gt
	3: BrFalse(9)
B1:
	4: CopyLoc[0](Arg0: u128)
	5: CopyLoc[1](Arg1: u128)
	6: Sub
	7: StLoc[4](loc0: u128)
	8: Branch(13)
B2:
	9: CopyLoc[1](Arg1: u128)
	10: CopyLoc[0](Arg0: u128)
	11: Sub
	12: StLoc[4](loc0: u128)
B3:
	13: MoveLoc[4](loc0: u128)
	14: StLoc[5](loc1: u128)
	15: MoveLoc[0](Arg0: u128)
	16: MoveLoc[1](Arg1: u128)
	17: Call full_math_u128::full_mul(u128, u128): u256
	18: LdU8(64)
	19: Shr
	20: MoveLoc[2](Arg2: u64)
	21: CastU256
	22: Mul
	23: MoveLoc[5](loc1: u128)
	24: CastU256
	25: MoveLoc[3](Arg3: bool)
	26: Call math_u256::div_round(u256, u256, bool): u256
	27: CastU128
	28: Ret
}

public get_liquidity_from_b(Arg0: u128, Arg1: u128, Arg2: u64, Arg3: bool): u128 {
L4:	loc0: u128
L5:	loc1: u128
B0:
	0: CopyLoc[0](Arg0: u128)
	1: CopyLoc[1](Arg1: u128)
	2: Gt
	3: BrFalse(9)
B1:
	4: MoveLoc[0](Arg0: u128)
	5: MoveLoc[1](Arg1: u128)
	6: Sub
	7: StLoc[4](loc0: u128)
	8: Branch(13)
B2:
	9: MoveLoc[1](Arg1: u128)
	10: MoveLoc[0](Arg0: u128)
	11: Sub
	12: StLoc[4](loc0: u128)
B3:
	13: MoveLoc[4](loc0: u128)
	14: StLoc[5](loc1: u128)
	15: MoveLoc[2](Arg2: u64)
	16: CastU256
	17: LdU8(64)
	18: Shl
	19: MoveLoc[5](loc1: u128)
	20: CastU256
	21: MoveLoc[3](Arg3: bool)
	22: Call math_u256::div_round(u256, u256, bool): u256
	23: CastU128
	24: Ret
}

public get_next_sqrt_price_a_up(Arg0: u128, Arg1: u128, Arg2: u64, Arg3: bool): u128 {
L4:	loc0: u128
L5:	loc1: u256
L6:	loc2: bool
L7:	loc3: u128
B0:
	0: CopyLoc[2](Arg2: u64)
	1: LdU64(0)
	2: Eq
	3: BrFalse(6)
B1:
	4: MoveLoc[0](Arg0: u128)
	5: Ret
B2:
	6: CopyLoc[0](Arg0: u128)
	7: CopyLoc[1](Arg1: u128)
	8: Call full_math_u128::full_mul(u128, u128): u256
	9: Call math_u256::checked_shlw(u256): u256 * bool
	10: StLoc[6](loc2: bool)
	11: StLoc[5](loc1: u256)
	12: MoveLoc[6](loc2: bool)
	13: BrFalse(16)
B3:
	14: LdConst[2](u64: 2)
	15: Abort
B4:
	16: MoveLoc[3](Arg3: bool)
	17: BrFalse(33)
B5:
	18: MoveLoc[5](loc1: u256)
	19: MoveLoc[1](Arg1: u128)
	20: CastU256
	21: LdU8(64)
	22: Shl
	23: MoveLoc[0](Arg0: u128)
	24: MoveLoc[2](Arg2: u64)
	25: CastU128
	26: Call full_math_u128::full_mul(u128, u128): u256
	27: Add
	28: LdTrue
	29: Call math_u256::div_round(u256, u256, bool): u256
	30: CastU128
	31: StLoc[4](loc0: u128)
	32: Branch(47)
B6:
	33: MoveLoc[5](loc1: u256)
	34: MoveLoc[1](Arg1: u128)
	35: CastU256
	36: LdU8(64)
	37: Shl
	38: MoveLoc[0](Arg0: u128)
	39: MoveLoc[2](Arg2: u64)
	40: CastU128
	41: Call full_math_u128::full_mul(u128, u128): u256
	42: Sub
	43: LdTrue
	44: Call math_u256::div_round(u256, u256, bool): u256
	45: CastU128
	46: StLoc[4](loc0: u128)
B7:
	47: MoveLoc[4](loc0: u128)
	48: StLoc[7](loc3: u128)
	49: CopyLoc[7](loc3: u128)
	50: Call tick_math::max_sqrt_price(): u128
	51: Gt
	52: BrFalse(55)
B8:
	53: LdConst[0](u64: 0)
	54: Abort
B9:
	55: CopyLoc[7](loc3: u128)
	56: Call tick_math::min_sqrt_price(): u128
	57: Lt
	58: BrFalse(61)
B10:
	59: LdConst[1](u64: 1)
	60: Abort
B11:
	61: MoveLoc[7](loc3: u128)
	62: Ret
}

public get_next_sqrt_price_b_down(Arg0: u128, Arg1: u128, Arg2: u64, Arg3: bool): u128 {
L4:	loc0: u128
L5:	loc1: u128
B0:
	0: CopyLoc[3](Arg3: bool)
	1: BrFalse(14)
B1:
	2: MoveLoc[0](Arg0: u128)
	3: MoveLoc[2](Arg2: u64)
	4: CastU128
	5: LdU8(64)
	6: Shl
	7: MoveLoc[1](Arg1: u128)
	8: MoveLoc[3](Arg3: bool)
	9: Not
	10: Call math_u128::checked_div_round(u128, u128, bool): u128
	11: Add
	12: StLoc[4](loc0: u128)
	13: Branch(25)
B2:
	14: MoveLoc[0](Arg0: u128)
	15: MoveLoc[2](Arg2: u64)
	16: CastU128
	17: LdU8(64)
	18: Shl
	19: MoveLoc[1](Arg1: u128)
	20: MoveLoc[3](Arg3: bool)
	21: Not
	22: Call math_u128::checked_div_round(u128, u128, bool): u128
	23: Sub
	24: StLoc[4](loc0: u128)
B3:
	25: MoveLoc[4](loc0: u128)
	26: StLoc[5](loc1: u128)
	27: CopyLoc[5](loc1: u128)
	28: Call tick_math::max_sqrt_price(): u128
	29: Gt
	30: BrFalse(33)
B4:
	31: LdConst[0](u64: 0)
	32: Abort
B5:
	33: CopyLoc[5](loc1: u128)
	34: Call tick_math::min_sqrt_price(): u128
	35: Lt
	36: BrFalse(39)
B6:
	37: LdConst[1](u64: 1)
	38: Abort
B7:
	39: MoveLoc[5](loc1: u128)
	40: Ret
}

public get_next_sqrt_price_from_input(Arg0: u128, Arg1: u128, Arg2: u64, Arg3: bool): u128 {
L4:	loc0: u128
B0:
	0: MoveLoc[3](Arg3: bool)
	1: BrFalse(9)
B1:
	2: MoveLoc[0](Arg0: u128)
	3: MoveLoc[1](Arg1: u128)
	4: MoveLoc[2](Arg2: u64)
	5: LdTrue
	6: Call get_next_sqrt_price_a_up(u128, u128, u64, bool): u128
	7: StLoc[4](loc0: u128)
	8: Branch(15)
B2:
	9: MoveLoc[0](Arg0: u128)
	10: MoveLoc[1](Arg1: u128)
	11: MoveLoc[2](Arg2: u64)
	12: LdTrue
	13: Call get_next_sqrt_price_b_down(u128, u128, u64, bool): u128
	14: StLoc[4](loc0: u128)
B3:
	15: MoveLoc[4](loc0: u128)
	16: Ret
}

public get_next_sqrt_price_from_output(Arg0: u128, Arg1: u128, Arg2: u64, Arg3: bool): u128 {
L4:	loc0: u128
B0:
	0: MoveLoc[3](Arg3: bool)
	1: BrFalse(9)
B1:
	2: MoveLoc[0](Arg0: u128)
	3: MoveLoc[1](Arg1: u128)
	4: MoveLoc[2](Arg2: u64)
	5: LdFalse
	6: Call get_next_sqrt_price_b_down(u128, u128, u64, bool): u128
	7: StLoc[4](loc0: u128)
	8: Branch(15)
B2:
	9: MoveLoc[0](Arg0: u128)
	10: MoveLoc[1](Arg1: u128)
	11: MoveLoc[2](Arg2: u64)
	12: LdFalse
	13: Call get_next_sqrt_price_a_up(u128, u128, u64, bool): u128
	14: StLoc[4](loc0: u128)
B3:
	15: MoveLoc[4](loc0: u128)
	16: Ret
}

Constants [
	0 => u64: 0
	1 => u64: 1
	2 => u64: 2
	3 => u64: 3
	4 => u64: 4
	5 => u64: 5
	6 => u64: 3018
	7 => u256: 18446744073709551615
]
}

