/*
        *
        *  AllBinary Open License Version 1
        *  Copyright (c) 2026 AllBinary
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
import { Math } from '../../../../java/lang/Math.js';
//import { Date } from '../../../../java/util/Date.js';
//not GWT import const Date
import { GDSceneGlobals } from '../../../../org/allbinary/game/canvas/GDSceneGlobals.js';
//not GWT import const BasicColor
import { BasicColorFactory } from '../../../../org/allbinary/graphics/color/BasicColorFactory.js';
//not GWT import const BasicColorFactory
import { GameGlobalsFactory } from '../../../../org/allbinary/canvas/GameGlobalsFactory.js';
//not GWT import const GDStructure
//not plain js import { MyRandomFactory } 
const MyRandomFactory = globalThis.org.allbinary.game.rand.MyRandomFactory;
import { GameTickDisplayInfoSingleton } from '../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.js';
//not GWT import const GameTickDisplayInfoSingleton
import { SmallIntegerSingletonFactory } from '../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.js';
//not GWT import const SmallIntegerSingletonFactory
//not plain js import { StringMaker } 
const StringMaker = globalThis.org.allbinary.logic.string.StringMaker;
//not plain js import { CommonSeps } 
const CommonSeps = globalThis.org.allbinary.string.CommonSeps;
import { GameTickTimeDelayHelper } from '../../../../org/allbinary/time/GameTickTimeDelayHelper.js';
//not GWT import const TimeDelayHelper
//Current folder imports from return types, extended types, and scope (deduplicated)
function jr$big(a) { return globalThis.BigInt(a); }
function jr$d2i(a) { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a) { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a) { return typeof a === 'number' ? a | 0 : Number(globalThis.BigInt.asIntN(32, a)); }
function jr$ladd(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a + b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) + jr$big(b)); }
function jr$ldiv(a, b) { if (b == 0)
    jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$lmul(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a * b + 0;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a) { const b = globalThis.BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a, b) { if (typeof a === 'number' && typeof b === 'number') {
    const c = a - b;
    if (jr$safe(c))
        return c;
} return jr$long(jr$big(a) - jr$big(b)); }
function jr$nfe(a) { const e = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null() { throw new TypeError('null'); }
function jr$pd(a) { if (a === null || a === undefined)
    jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m)
    return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$rem(a, b) { if (b === 0)
    jr$zero(); return a % b | 0; }
function jr$safe(a) { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$srep(a, b, c) { const d = String(b); const e = String(c); return d === '' ? e + a.split('').join(e) + (a === '' ? '' : e) : a.split(d).join(e); }
function jr$zero() { var _a, _b; const type = (_b = (_a = globalThis.java) === null || _a === void 0 ? void 0 : _a.lang) === null || _b === void 0 ? void 0 : _b.ArithmeticException; if (type)
    throw new type("/ by zero"); const e = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
export class GDUtil extends Object {
    constructor() {
        super(...arguments);
        this.commonSeps = CommonSeps.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.randomFactory = MyRandomFactory.getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.globalsGameTickTimeDelayHelper = new GameTickTimeDelayHelper(Date.now());
        this.adaptResolution = false;
        this.resizeMode = "";
        this.resolutionWidth = 0;
        this.resolutionHeight = 0;
        this.currentSceneName = "";
        this.fStringMaker = new StringMaker();
    }
    static getInstance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDUtil.instance;
    }
    TimeDelta() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Number(this.globalsGameTickTimeDelayHelper.timeDelta) * .001;
    }
    setAdaptResolution(enabled, projectWidth, projectHeight) {
        if (enabled && this.resolutionWidth == 0) {
            this.setResolution(projectWidth, projectHeight);
        }
        this.adaptResolution = enabled;
    }
    setResizeMode(mode) {
        this.resizeMode = mode;
    }
    mouseInsideCanvas() {
        let x = this.MouseX$overload1();
        ;
        let y = this.MouseY$overload1();
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton.getLastHeight();
    }
    setResolution(width, height) {
        if (width > 0 && height > 0) {
            this.resolutionWidth = width;
            this.resolutionHeight = height;
        }
    }
    resetResolution() {
        this.adaptResolution = false;
        this.resizeMode = "";
        this.resolutionWidth = 0;
        this.resolutionHeight = 0;
    }
    ScreenWidth() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.gameTickDisplayInfoSingleton.getLastWidth();
        ;
    }
    setCurrentSceneName(name) {
        this.currentSceneName = name;
    }
    CurrentSceneName() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.currentSceneName;
    }
    SceneWindowWidth() {
        let physical = this.gameTickDisplayInfoSingleton.getLastWidth();
        ;
        let other = this.gameTickDisplayInfoSingleton.getLastHeight();
        ;
        if (this.adaptResolution && this.resolutionHeight > 0 && physical > 0 && other > 0 && (("adaptWidth" === this.resizeMode) || (("scaleOuter" === this.resizeMode) && jr$lmul(physical, this.resolutionHeight) > jr$lmul(other, this.resolutionWidth)))) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return jr$l2i(jr$ldiv(jr$lmul(this.resolutionHeight, physical), other));
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.resolutionWidth > 0 ? this.resolutionWidth : physical);
    }
    getWindowHeightScale(designHeight) {
        let height = this.gameTickDisplayInfoSingleton.getLastHeight();
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return (height > 0 ? jr$fround((jr$fround(height)) / jr$fround(designHeight)) : 1.0);
    }
    SceneWindowHeight() {
        let physical = this.gameTickDisplayInfoSingleton.getLastHeight();
        ;
        let other = this.gameTickDisplayInfoSingleton.getLastWidth();
        ;
        if (this.adaptResolution && this.resolutionWidth > 0 && physical > 0 && other > 0 && (("adaptHeight" === this.resizeMode) || (("scaleOuter" === this.resizeMode) && jr$lmul(physical, this.resolutionWidth) > jr$lmul(other, this.resolutionHeight)))) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return jr$l2i(jr$ldiv(jr$lmul(this.resolutionWidth, physical), other));
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return (this.resolutionHeight > 0 ? this.resolutionHeight : physical);
    }
    createTint(argb) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return BasicColorFactory.getInstance().createInstanceA(argb & -16777216, argb & 0xffffff);
        ;
    }
    RandomInRange(a, b) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.min(a, b) + this.Random$overload1((Math.abs((b - a | 0)) | 0)) | 0;
    }
    CameraBorderLeft(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CameraBorderLeft$overload3(args[0], args[1]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.CameraBorderLeft$overload2(args[0]);
        if (args.length === 0)
            return this.CameraBorderLeft$overload1();
        throw new TypeError('No matching overload: CameraBorderLeft');
    }
    CameraBorderLeft$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraX$overload2("", 0) - (this.SceneWindowWidth() / 2 | 0) | 0;
    }
    CameraBorderLeft$overload2(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraBorderLeft$overload3(layer, 0);
        ;
    }
    CameraBorderTop(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CameraBorderTop$overload2(args[0], args[1]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.CameraBorderTop$overload1(args[0]);
        if (args.length === 0)
            return this.CameraBorderTop$overload3();
        throw new TypeError('No matching overload: CameraBorderTop');
    }
    CameraBorderTop$overload1(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraBorderTop$overload2(layer, 0);
        ;
    }
    CameraBorderBottom(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CameraBorderBottom$overload2(args[0], args[1]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.CameraBorderBottom$overload1(args[0]);
        if (args.length === 0)
            return this.CameraBorderBottom$overload3();
        throw new TypeError('No matching overload: CameraBorderBottom');
    }
    CameraBorderBottom$overload1(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraBorderBottom$overload2(layer, 0);
        ;
    }
    CameraZoom(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
    }
    CameraBorderLeft$overload3(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraX$overload2(layer, camera) - (this.SceneWindowWidth() / 2 | 0) | 0;
    }
    CameraBorderTop$overload2(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraY(layer, camera) - (this.SceneWindowHeight() / 2 | 0) | 0;
    }
    CameraBorderRight(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CameraBorderRight$overload1(args[0], args[1]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.CameraBorderRight$overload3(args[0]);
        if (args.length === 0)
            return this.CameraBorderRight$overload2();
        throw new TypeError('No matching overload: CameraBorderRight');
    }
    CameraBorderRight$overload1(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraBorderLeft$overload3(layer, camera) + this.SceneWindowWidth() | 0;
    }
    CameraBorderBottom$overload2(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraBorderTop$overload2(layer, camera) + this.SceneWindowHeight() | 0;
    }
    CameraBorderTop$overload3() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraY("", 0) - (this.SceneWindowHeight() / 2 | 0) | 0;
    }
    CameraBorderRight$overload2() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraBorderLeft$overload1() + this.SceneWindowWidth() | 0;
    }
    CameraBorderRight$overload3(layer) {
        let width = this.SceneWindowWidth();
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraX$overload2(layer, 0) - (width / 2 | 0) + width | 0;
    }
    CameraBorderBottom$overload3() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraBorderTop$overload3() + this.SceneWindowHeight() | 0;
    }
    CursorX(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CursorX$overload2(args[0], args[1]);
        if (args.length === 0)
            return this.CursorX$overload1();
        throw new TypeError('No matching overload: CursorX');
    }
    CursorX$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.MouseX$overload1() + this.CameraBorderLeft$overload1() | 0;
    }
    CursorY(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CursorY$overload2(args[0], args[1]);
        if (args.length === 0)
            return this.CursorY$overload1();
        throw new TypeError('No matching overload: CursorY');
    }
    CursorY$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.MouseY$overload1() + this.CameraBorderTop$overload3() | 0;
    }
    CursorX$overload2(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.MouseX$overload1() + this.CameraBorderLeft$overload3(layer, camera) | 0;
    }
    CursorY$overload2(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.MouseY$overload1() + this.CameraBorderTop$overload2(layer, camera) | 0;
    }
    Random(...args) {
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.Random$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.Random$overload2(args[0]);
        throw new TypeError('No matching overload: Random');
    }
    Random$overload1(range) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.randomFactory.getAbsoluteNextInt((range + 1 | 0));
        ;
    }
    DistanceBetweenPositions(x, y, otherX, otherY) {
        let dx = otherX - x;
        ;
        let dy = otherY - y;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.sqrt(dx * dx + dy * dy);
        ;
    }
    lerp(start, end, fraction) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$l2i(jr$d2l(Math.round(start + (end - start) * fraction)));
    }
    RandomWithStep(...args) {
        if (args.length === 3 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1]) && typeof args[2] === 'number' && !Number.isInteger(args[2]))
            return this.RandomWithStep$overload1(args[0], args[1], args[2]);
        if (args.length === 3 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1]) && typeof args[2] === 'number' && Number.isInteger(args[2]))
            return this.RandomWithStep$overload2(args[0], args[1], args[2]);
        throw new TypeError('No matching overload: RandomWithStep');
    }
    RandomWithStep$overload1(min, max, step) {
        if (max <= min || step <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return min;
        }
        let intervals = (max - min) / step;
        ;
        let choices = Math.floor(intervals + Math.ulp(intervals)) + 1;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.min(max, min + Math.floor(Math.random() * choices) * step);
        ;
    }
    RandomWithStep$overload2(min, max, step) {
        if (max <= min) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return min;
        }
        let stride = Math.max(1, step);
        ;
        let choices = jr$ladd(jr$ldiv((jr$lsub(max, min)), stride), 1);
        ;
        if (choices <= 2.147483647E9) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return jr$l2i(jr$ladd(min, jr$lmul(this.Random$overload1((jr$l2i(choices) - 1 | 0)), stride)));
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$l2i(jr$ladd(min, jr$lmul(jr$d2l(Math.random() * Number(choices)), stride)));
    }
    RandomFloat(range) {
        if (range <= 0) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return 0;
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.Random$overload2(range);
        ;
    }
    Random$overload2(range) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$fround((jr$fround(this.randomFactory.getAbsoluteNextInt(jr$d2i(range * 1000)))) / 1000);
    }
    RandomFloatInRange(...args) {
        if (args.length === 2 && typeof args[0] === 'number' && typeof args[1] === 'number')
            return this.RandomFloatInRange$overload1(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'number' && typeof args[1] === 'number')
            return this.RandomFloatInRange$overload2(args[0], args[1]);
        throw new TypeError('No matching overload: RandomFloatInRange');
    }
    RandomFloatInRange$overload1(min, max) {
        let next = (max - min);
        ;
        let nextF = jr$fround(jr$fround(next) * 1000);
        ;
        let nextI = Math.round(nextF);
        ;
        let random = this.randomFactory.getAbsoluteNextInt(nextI);
        ;
        let randomF = jr$fround(random);
        ;
        let result = jr$fround(jr$fround(min) + (jr$fround(randomF / 1000)));
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return result;
    }
    RandomFloatInRange$overload2(min, max) {
        let nextF = jr$fround((jr$fround(max - min)) * 1000);
        ;
        let nextI = Math.round(nextF);
        ;
        let random = this.randomFactory.getAbsoluteNextInt(nextI);
        ;
        let randomF = jr$fround(random);
        ;
        let result = jr$fround(min + (jr$fround(randomF / 1000)));
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return result;
    }
    Variable(...args) {
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.Variable$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.Variable$overload2(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.Variable$overload3(args[0]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.Variable$overload4(args[0]);
        throw new TypeError('No matching overload: Variable');
    }
    Variable$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    Variable$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    Variable$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    Variable$overload4(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    VariableString(...args) {
        if (args.length === 1 && typeof args[0] === 'string')
            return this.VariableString$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number')
            return this.VariableString$overload3(args[0]);
        if (args.length === 1)
            return this.VariableString$overload2(args[0]);
        throw new TypeError('No matching overload: VariableString');
    }
    VariableString$overload1(string) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return string;
    }
    VariableString$overload2(anyType) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return anyType.toString();
        ;
    }
    VariableString$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    VariableChildCount(...args) {
        if (args.length === 1)
            return this.VariableChildCount$overload1(args[0]);
        if (args.length === 1)
            return this.VariableChildCount$overload2(args[0]);
        throw new TypeError('No matching overload: VariableChildCount');
    }
    VariableChildCount$overload1(array) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return array.length;
    }
    VariableChildCount$overload2(array) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return array.length;
    }
    GlobalVariable(...args) {
        if (args.length === 1 && typeof args[0] === 'string')
            return this.GlobalVariable$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.GlobalVariable$overload2(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.GlobalVariable$overload3(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.GlobalVariable$overload4(args[0]);
        throw new TypeError('No matching overload: GlobalVariable');
    }
    GlobalVariable$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    GlobalVariable$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    GlobalVariable$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    GlobalVariable$overload4(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    GlobalVariableString(...args) {
        if (args.length === 1 && typeof args[0] === 'number')
            return this.GlobalVariableString$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number')
            return this.GlobalVariableString$overload2(args[0]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.GlobalVariableString$overload3(args[0]);
        throw new TypeError('No matching overload: GlobalVariableString');
    }
    GlobalVariableString$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value.toString();
        ;
    }
    GlobalVariableString$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (value).toString();
        ;
    }
    GlobalVariableString$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    GlobalVariableChildCount(...args) {
        if (args.length === 1)
            return this.GlobalVariableChildCount$overload1(args[0]);
        if (args.length === 1)
            return this.GlobalVariableChildCount$overload2(args[0]);
        if (args.length === 1)
            return this.GlobalVariableChildCount$overload3(args[0]);
        throw new TypeError('No matching overload: GlobalVariableChildCount');
    }
    GlobalVariableChildCount$overload1(array) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return array.length;
    }
    GlobalVariableChildCount$overload2(array) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return array.length;
    }
    GlobalVariableChildCount$overload3(array) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return array.length;
    }
    GlobalVarToJSON(...args) {
        if (args.length === 1 && typeof args[0] === 'string')
            return this.GlobalVarToJSON$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number')
            return this.GlobalVarToJSON$overload2(args[0]);
        if (args.length === 1 && typeof args[0] === 'number')
            return this.GlobalVarToJSON$overload3(args[0]);
        throw new TypeError('No matching overload: GlobalVarToJSON');
    }
    GlobalVarToJSON$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    GlobalVarToJSON$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value.toString();
        ;
    }
    GlobalVarToJSON$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (value).toString();
        ;
    }
    ToJSONType(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value.getJSONType();
        ;
    }
    ToJSON(...args) {
        if (args.length === 1 && typeof args[0] === 'string')
            return this.ToJSON$overload2(args[0]);
        if (args.length === 1 && typeof args[0] === 'number')
            return this.ToJSON$overload3(args[0]);
        if (args.length === 1 && typeof args[0] === 'number')
            return this.ToJSON$overload4(args[0]);
        if (args.length === 1)
            return this.ToJSON$overload1(args[0]);
        throw new TypeError('No matching overload: ToJSON');
    }
    ToJSON$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value.toJSONAsString();
        ;
    }
    ToJSON$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    ToJSON$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value.toString();
        ;
    }
    ToJSON$overload4(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (value).toString();
        ;
    }
    SceneInstancesCount(size) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return size;
    }
    MouseX(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.MouseX$overload2(args[0], args[1]);
        if (args.length === 0)
            return this.MouseX$overload1();
        throw new TypeError('No matching overload: MouseX');
    }
    MouseX$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.gameGlobalsFactory.point.getX();
        ;
    }
    MouseY(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.MouseY$overload2(args[0], args[1]);
        if (args.length === 0)
            return this.MouseY$overload1();
        throw new TypeError('No matching overload: MouseY');
    }
    MouseY$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.gameGlobalsFactory.point.getY();
        ;
    }
    MouseX$overload2(layer, camera) {
        let zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        ;
        let offset = this.MouseX$overload1() - (this.SceneWindowWidth() / 2 | 0) | 0;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraX$overload2(layer, camera) + jr$l2i(jr$d2l(Math.round(offset / zoom))) | 0;
    }
    MouseY$overload2(layer, camera) {
        let zoom = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraZoom(layer) : 1.0);
        ;
        let offset = this.MouseY$overload1() - (this.SceneWindowHeight() / 2 | 0) | 0;
        ;
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraY(layer, camera) + jr$l2i(jr$d2l(Math.round(offset / zoom))) | 0;
    }
    CameraCenterX(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CameraCenterX$overload3(args[0], args[1]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.CameraCenterX$overload2(args[0]);
        if (args.length === 0)
            return this.CameraCenterX$overload1();
        throw new TypeError('No matching overload: CameraCenterX');
    }
    CameraCenterX$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraX$overload2("", 0);
        ;
    }
    CameraCenterY(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CameraCenterY$overload3(args[0], args[1]);
        if (args.length === 1 && typeof args[0] === 'string')
            return this.CameraCenterY$overload2(args[0]);
        if (args.length === 0)
            return this.CameraCenterY$overload1();
        throw new TypeError('No matching overload: CameraCenterY');
    }
    CameraCenterY$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraY("", 0);
        ;
    }
    CameraCenterX$overload2(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraX$overload2(layer, 0);
        ;
    }
    CameraCenterY$overload2(layer) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraY(layer, 0);
        ;
    }
    CameraCenterX$overload3(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraX$overload2(layer, camera);
        ;
    }
    CameraCenterY$overload3(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraY(layer, camera);
        ;
    }
    CameraX(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CameraX$overload2(args[0], args[1]);
        if (args.length === 0)
            return this.CameraX$overload1();
        throw new TypeError('No matching overload: CameraX');
    }
    CameraX$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraX$overload2("", 0);
        ;
    }
    CameraX$overload2(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraLeft(layer) : 0)) + (this.SceneWindowWidth() / 2 | 0) | 0;
    }
    CameraY(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current().instructions.cameraTop(layer) : 0)) + (this.SceneWindowHeight() / 2 | 0) | 0;
    }
    CameraWidth(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CameraWidth$overload2(args[0], args[1]);
        if (args.length === 0)
            return this.CameraWidth$overload1();
        throw new TypeError('No matching overload: CameraWidth');
    }
    CameraWidth$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraWidth$overload2("", 0);
        ;
    }
    CameraHeight(...args) {
        if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number')
            return this.CameraHeight$overload2(args[0], args[1]);
        if (args.length === 0)
            return this.CameraHeight$overload1();
        throw new TypeError('No matching overload: CameraHeight');
    }
    CameraHeight$overload1() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.CameraHeight$overload2("", 0);
        ;
    }
    CameraWidth$overload2(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.SceneWindowWidth();
        ;
    }
    CameraHeight$overload2(layer, camera) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.SceneWindowHeight();
        ;
    }
    TimerElapsedTime(timeDelayHelper) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$ldiv(timeDelayHelper.getElapsed(this.globalsGameTickTimeDelayHelper.lastStartTime), 1000);
    }
    GetArgumentAsNumber(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    trunc(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$d2i(value);
    }
    floor(...args) {
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.floor$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.floor$overload2(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.floor$overload3(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.floor$overload4(args[0]);
        throw new TypeError('No matching overload: floor');
    }
    floor$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    floor$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$fround(Number(value));
    }
    floor$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$fround(Math.floor(value));
    }
    floor$overload4(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$d2i(Math.floor(value));
    }
    mod(...args) {
        if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1]))
            return this.mod$overload1(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1]))
            return this.mod$overload2(args[0], args[1]);
        throw new TypeError('No matching overload: mod');
    }
    mod$overload1(value, mod) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$fround(value % mod);
    }
    mod$overload2(value, mod) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$rem(value, mod);
    }
    XFromAngleAndDistance(degrees, distance) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return distance * Math.cos(Math.toRadians(degrees));
    }
    YFromAngleAndDistance(degrees, distance) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return distance * Math.sin(Math.toRadians(degrees));
    }
    AngleDifference(first, second) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.IEEEremainder(first - second, 360.0);
        ;
    }
    AngleBetweenPositions(x1, y1, x2, y2) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.toDegrees(Math.atan2(y2 - y1, x2 - x1));
        ;
    }
    clamp(value, minimum, maximum) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.min(maximum, Math.max(minimum, value));
        ;
    }
    round(...args) {
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.round$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.round$overload2(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.round$overload3(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.round$overload4(args[0]);
        throw new TypeError('No matching overload: round');
    }
    round$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    round$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    round$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$d2l(Math.round(value));
    }
    round$overload4(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$fround(Math.round(value));
    }
    abs(...args) {
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.abs$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.abs$overload2(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.abs$overload3(args[0]);
        throw new TypeError('No matching overload: abs');
    }
    abs$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.abs(value) | 0;
    }
    abs$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.abs(value);
        ;
    }
    abs$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.abs(value);
        ;
    }
    log2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.log(value);
        ;
    }
    sqrt(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.sqrt(value);
        ;
    }
    sin(angle) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.sin(angle);
        ;
    }
    cos(angle) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.cos(angle);
        ;
    }
    min(...args) {
        if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1]))
            return this.min$overload1(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1]))
            return this.min$overload2(args[0], args[1]);
        throw new TypeError('No matching overload: min');
    }
    min$overload1(first, second) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.min(first, second);
        ;
    }
    max(...args) {
        if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1]))
            return this.max$overload1(args[0], args[1]);
        if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1]))
            return this.max$overload2(args[0], args[1]);
        throw new TypeError('No matching overload: max');
    }
    max$overload1(first, second) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.max(first, second);
        ;
    }
    min$overload2(min, max) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.min(min, max);
        ;
    }
    max$overload2(min, max) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return Math.max(min, max);
        ;
    }
    ceil(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$d2i(Math.ceil(value));
    }
    ToRad(angdeg) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return angdeg;
    }
    Time(field) {
        let now = new Date();
        ;
        switch (field) {
            case "timestamp": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return now.getTime();
                ;
            }
            case "hour": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return now.getHours();
                ;
            }
            case "min": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return now.getMinutes();
                ;
            }
            case "sec": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return now.getSeconds();
                ;
            }
            case "mday": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return now.getDate();
                ;
            }
            case "mon": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return now.getMonth();
                ;
            }
            case "year": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return now.getYear();
                ;
            }
            case "wday": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return now.getDay();
                ;
            }
            case "yday": {
                //if statement needs to be on the same line and ternary does not work the same way.
                return jr$ldiv((jr$lsub(now.getTime(), new Date(now.getYear(), 0, 0).getTime())), 86400000);
            }
            default: {
                //if statement needs to be on the same line and ternary does not work the same way.
                return 0;
            }
        }
    }
    TimeFromStart() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$ldiv(this.globalsGameTickTimeDelayHelper.getTimeFromStart(), 100);
    }
    NewLine() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.commonSeps.NEW_LINE;
    }
    LastTouchId() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return 0;
    }
    LastEndedTouchId() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return 0;
    }
    StartedTouchCount() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDSceneGlobals.current().instructions.startedTouches();
        ;
    }
    StartedTouchId(index) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDSceneGlobals.current().instructions.startedId(index);
        ;
    }
    TouchX(...args) {
        if (args.length === 3 && typeof args[0] === 'number' && typeof args[1] === 'string' && typeof args[2] === 'number')
            return this.TouchX$overload2(args[0], args[1], args[2]);
        if (args.length === 1 && typeof args[0] === 'number')
            return this.TouchX$overload1(args[0]);
        throw new TypeError('No matching overload: TouchX');
    }
    TouchX$overload1(touchId) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, true);
        ;
    }
    TouchY(...args) {
        if (args.length === 3 && typeof args[0] === 'number' && typeof args[1] === 'string' && typeof args[2] === 'number')
            return this.TouchY$overload2(args[0], args[1], args[2]);
        if (args.length === 1 && typeof args[0] === 'number')
            return this.TouchY$overload1(args[0]);
        throw new TypeError('No matching overload: TouchY');
    }
    TouchY$overload1(touchId) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return GDSceneGlobals.current().instructions.touchCoordinate(touchId, false);
        ;
    }
    TouchX$overload2(touchId, name, unknown) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.TouchX$overload1(touchId) + GDSceneGlobals.current().instructions.cameraLeft(name) | 0;
    }
    TouchY$overload2(touchId, name, unknown) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.TouchY$overload1(touchId) + GDSceneGlobals.current().instructions.cameraTop(name) | 0;
    }
    ToNumber(string) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$fround(jr$pd(string));
    }
    StrLength(string) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return string.length;
        ;
    }
    StrFind(string, key) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return string.indexOf(key);
        ;
    }
    StrReplaceAll(string, find, replace) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return jr$srep(string, find, replace);
        ;
    }
    SubStr(string, startIndex, endIndex) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return string.substring(startIndex, endIndex);
        ;
    }
    ToString(...args) {
        if (args.length === 1 && typeof args[0] === 'string')
            return this.ToString$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.ToString$overload2(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.ToString$overload3(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.ToString$overload4(args[0]);
        throw new TypeError('No matching overload: ToString');
    }
    ToString$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
    ToString$overload2(value) {
        if (this.abs$overload1(value) > 499) {
            //if statement needs to be on the same line and ternary does not work the same way.
            return value.toString();
            ;
        }
        else {
            //if statement needs to be on the same line and ternary does not work the same way.
            return this.smallIntegerSingletonFactory.getString(value);
            ;
        }
    }
    ToString$overload3(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (value).toString();
        ;
    }
    LargeNumberToString(...args) {
        if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0]))
            return this.LargeNumberToString$overload1(args[0]);
        if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0]))
            return this.LargeNumberToString$overload2(args[0]);
        throw new TypeError('No matching overload: LargeNumberToString');
    }
    LargeNumberToString$overload1(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (value).toString();
        ;
    }
    LargeNumberToString$overload2(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return (jr$d2l(value)).toString();
        ;
    }
    ToString$overload4(value) {
        this.fStringMaker.delete(0, this.fStringMaker.length());
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.fStringMaker.appendfloat(value).toString();
        ;
    }
    ToNotString(value) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return value;
    }
}
GDUtil.instance = new GDUtil();
