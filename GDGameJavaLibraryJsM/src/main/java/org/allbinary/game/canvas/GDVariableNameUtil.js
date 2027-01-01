/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2022 AllBinary
        *
        *  By agreeing to this license you and any business entity you represent are
        *  legally bound to the AllBinary Open License Version 1 legal agreement.
        *
        *  You may obtain the AllBinary Open License Version 1 legal agreement from
        *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
        *
        *  Created By: Travis Berthelot
*/
/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
//not plain js import { NullUtil } 
const NullUtil = globalThis.org.allbinary.logic.NullUtil;
//Current folder imports from return types, extended types, and scope (deduplicated)
function jr$bool(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.booleanValue ? a.booleanValue() : a.valueOf(); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
const jr$fround = globalThis.Math.fround;
function jr$null() { throw new TypeError('null'); }
function jr$num(a) { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
export class GDVariableNameUtil extends Object {
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDVariableNameUtil.instance;
    }
    constructor() {
        super();
        this.NOT_FOUND = NullUtil.getInstance().NULL_OBJECT;
    }
    convert(...args) {
        if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.convert$overload1(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.convert$overload2(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.convert$overload3(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.convert$overload4(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'boolean')
            return this.convert$overload5(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'string')
            return this.convert$overload6(args[0], args[1]);
        throw new TypeError('No matching overload: convert');
    }
    convert$overload1(old, value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$d2i(jr$num(value)) : old);
    }
    convert$overload2(old, value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$num(value) : old);
    }
    convert$overload3(old, value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$fround(jr$num(value)) : old);
    }
    convert$overload4(old, value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (((value) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) ? jr$num(value) : old);
    }
    convert$overload5(old, value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (((value) => typeof value === 'boolean' || value instanceof Boolean)(value) ? jr$bool(value) : old);
    }
    arrayValue(current, value) {
        if (value !=
            null
            && current.constructor == value.constructor) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return value;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return current;
    }
    convert$overload6(old, value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value.toString();
        ;
    }
}
GDVariableNameUtil.instance = new GDVariableNameUtil();
