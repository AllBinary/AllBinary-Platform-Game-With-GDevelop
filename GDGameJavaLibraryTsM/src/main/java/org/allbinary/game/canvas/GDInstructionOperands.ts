
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            //not plain js import { UnsupportedOperationException }
            const UnsupportedOperationException = (globalThis.java?.lang?.UnsupportedOperationException ?? class extends Error { override name = 'java.lang.UnsupportedOperationException'; }) as any;
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            //import { NumberFormatException } from '../../../../java/lang/NumberFormatException.js';
            const NumberFormatException = (globalThis.java?.lang?.NumberFormatException ?? class {}) as typeof globalThis.java.lang.NumberFormatException;
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            import { StringBuilder } from '../../../../java/lang/StringBuilder.js';
        
            import { Long } from '../../../../java/lang/Long.js';
        
import { FileSystem } from '../../../../org/allbinary/logic/io/file/FileSystem.js';
//not GWT import const FileSystem

import { Array } from '../../../../java/lang/reflect/Array.js';
//not GWT import const Array

import { NumberFormat } from '../../../../java/text/NumberFormat.js';
//not GWT import const NumberFormat

import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDRichText } from '../../../../org/allbinary/game/layer/GDRichText.js';
//not GWT import const GDRichText

import { SoftJoystickInterface } from '../../../../org/allbinary/game/layer/SoftJoystickInterface.js';
//not GWT import const SoftJoystickInterface

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

import { GDUtil } from '../../../../org/allbinary/game/layout/GDUtil.js';
//not GWT import const GDUtil

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDSceneGlobals } from './GDSceneGlobals.js';
//sameFolderImports - not GWT import - same folder const GDSceneGlobals
import { GDGlobals } from './GDGlobals.js';
//sameFolderImports - not GWT import - same folder const GDGlobals
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDInstructionVariables } from './GDInstructionVariables.js';
//sameFolderImports - not GWT import - same folder const GDInstructionVariables
//import { PositionFilter } from './PositionFilter.js';
//sameFolderImports - not GWT import - same folder const PositionFilter
import { GDDialogueBox } from './GDDialogueBox.js';
//sameFolderImports - not GWT import - same folder const GDDialogueBox
import { GDCharacterSelector } from './GDCharacterSelector.js';
//sameFolderImports - not GWT import - same folder const GDCharacterSelector
import { GDShopDialog } from './GDShopDialog.js';
//sameFolderImports - not GWT import - same folder const GDShopDialog
import { GDDirectories } from './GDDirectories.js';
//sameFolderImports - not GWT import - same folder const GDDirectories
import { GDFieldPath } from './GDFieldPath.js';
//sameFolderImports - not GWT import - same folder const GDFieldPath
import { Hsl } from './Hsl.js';
//sameFolderImports - not GWT import - same folder const Hsl
import { GDRecolorizer } from './GDRecolorizer.js';
//sameFolderImports - not GWT import - same folder const GDRecolorizer
//A sub class is loaded after this module: a static import evaluates it before its base class is there
type GDInstruction = import('./GDInstruction.js').GDInstruction;
let GDInstruction: typeof import('./GDInstruction.js').GDInstruction;
import('./GDInstruction.js').then(module => { GDInstruction = module.GDInstruction; });
//sameFolderImports - not GWT import - same folder const GDInstruction
import { GDLinkedGrid } from './GDLinkedGrid.js';
//sameFolderImports - not GWT import - same folder const GDLinkedGrid
import { Channel } from './Channel.js';
//sameFolderImports - not GWT import - same folder const Channel
import { GDWeaponHud } from './GDWeaponHud.js';
//sameFolderImports - not GWT import - same folder const GDWeaponHud
import { GDUpgradePicker } from './GDUpgradePicker.js';
//sameFolderImports - not GWT import - same folder const GDUpgradePicker

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$eq(a: any, b: any): boolean { if (a === null || a === undefined) jr$null(); if (typeof a === 'object') return typeof a.equals === 'function' ? a.equals(b) : a === b; return a === b || typeof a === 'number' && b !== null && typeof b === 'object' && typeof b.intValue === 'function' && b.intValue() === a; }
const jr$fround = globalThis.Math.fround;
function jr$has(a: any, ...names: string[]): boolean { return a !== null && typeof a === 'object' && names.every((name) => typeof a[name] === 'function'); }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$ldiv(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$lmax(a: any, b: any): any { return a >= b ? a : b; }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lrem(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? a % b + 0 : jr$long(jr$big(a) % jr$big(b)); }
function jr$nfe(a: any): never { const e: any = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null(): never { throw new TypeError('null'); }
function jr$num(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$pd(a: any): number { if (a === null || a === undefined) jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m) return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$regex(a: string, flags: string, isWhole?: boolean): RegExp { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0]!.length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$split(a: any, b: string, limit: number = 0): string[] { const c = jr$regex(b, 'g'); const d: string[] = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) { if (m[0]!.length === 0) { c.lastIndex++; if (m.index === 0 || m.index >= a.length) continue; } d.push(a.substring(start, m.index)); start = m.index + m[0]!.length; } if (d.length === 0) return [a]; d.push(a.substring(start)); if (limit === 0) while (d.length > 0 && d[d.length - 1] === '') d.pop(); return d; }
function jr$srep(a: any, b: any, c: any): string { const d = String(b); const e = String(c); return d === '' ? e + a.split('').join(e) + (a === '' ? '' : e) : a.split(d).join(e); }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Resolve operands against the selected instance and the generated scene and game globals. 
export class GDInstructionOperands
            extends Object
         {
        

//inner= member=true isStatic=static
static PositionFilter = class PositionFilter
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    readonly target: string;

    readonly horizontal: boolean;

    readonly op: string;

    readonly threshold: string;

    readonly inverted: boolean;

 constructor (target: string, horizontal: boolean, op: string, threshold: string, inverted: boolean){

            super();
        this.target= target;
    
this.horizontal= horizontal;
    
this.op= op;
    
this.threshold= threshold;
    
this.inverted= inverted;
    
}


}
    private static readonly RANKS_PER_SUIT: number = 13;

    private static readonly SUITS: number = 4;

    static cardColor(id: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (id <= 2 *GDInstructionOperands.RANKS_PER_SUIT -1 ? "Red" : "Black");
    
}


    static cardNumber(id: number, member: string): number{

                        if(("Value" === member))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return id % GDInstructionOperands.RANKS_PER_SUIT;
    

                                    }
                                

                        if(("SuiteId" === member))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.floor(id /GDInstructionOperands.RANKS_PER_SUIT);;
    

                                    }
                                

                        if(("Id" === member))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return id;
    

                                    }
                                



                            throw new IllegalArgumentException("Unknown card property " +member);
                    
}


    static readonly GRID_NEIGHBORS: string = "__Minesweeper.Neighbors";

    private static readonly NO_FILTERS: number[] = [];

    static unquote(value: string): string{

                        if(value.length >= 2 && value.startsWith("\"") && value.endsWith("\""))
                        
                                    {
                                    
    let literal: string = value.substring(1, (value.length -1 | 0))!;;
    

                        if(literal.indexOf('\\') < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return literal;
    

                                    }
                                

    let text: StringBuilder = new StringBuilder();;
    




                        for (
    let i: number = 0;i < literal.length; i++)
        {

    let ch: string = literal[i]!;;
    

                        if(ch == '\\' && (i +1 | 0) < literal.length)
                        
                                    {
                                    
    let escaped: string = literal[(i= i +1 | 0)]!;;
    

                        if(escaped != '\\' && escaped != '"')
                        
                                    {
                                    text.append('\\');
    

                                    }
                                
text.append(escaped);
    

                                    }
                                
                        else {
                            text.append(ch);
    

                        }
                            
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return text.toString();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    static compare(left: number, op: string, right: number): boolean{



        switch (op) {
            case "=":  case "==": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left == right;
    
}
case "!=":  case "<>": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left != right;
    
}
case "<": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left < right;
    
}
case "<=": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left <= right;
    
}
case ">": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left > right;
    
}
case ">=": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left >= right;
    
}
default: {


                            throw new IllegalArgumentException("Comparison " +op);
                    
}

        }       
        
    
}


    static halfExtent(anyType: GDObject, horizontal: boolean): number{

    let width: number = (horizontal ? anyType!.width : anyType!.height);;
    

    let height: number = (horizontal ? anyType!.height : anyType!.width);;
    

    let angle: number = anyType!.Angle$overload2() % 180;;
    

                        if(angle == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return width *0.5;
    

                                    }
                                

                        if((Math.abs(angle) | 0) == 90)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return height *0.5;
    

                                    }
                                

    let radians: number = Math.toRadians(angle)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (Math.abs(Math.cos(radians)) *width +Math.abs(Math.sin(radians)) *height) *0.5;
    
}


    static edgeCoordinate(layer: GDGameLayer, side: string): number{

    let horizontal: boolean = ("BoundingBoxLeft" === side) || ("BoundingBoxRight" === side);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.property(layer.gdObject, side) -((horizontal ? layer.spriteOriginX() : layer.spriteOriginY()));
    
}


    static movingCenter(layer: GDGameLayer, horizontal: boolean): number{

    let origin: number = (horizontal ? layer.spriteOriginX() : layer.spriteOriginY());;
    

                        if(origin == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"));;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ((horizontal ? layer.gdObject!.X() +layer.gdObject!.width *0.5 : layer.gdObject!.Y() +layer.gdObject!.height *0.5)) -origin;
    
}


    static distanceToClosestEdge(center: GDGameLayer, moving: GDGameLayer): number{

    let x: number = GDInstructionOperands.movingCenter(moving, true)!;;
    

    let y: number = GDInstructionOperands.movingCenter(moving, false)!;;
    

    let left: number = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxLeft")!;;
    

    let right: number = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxRight")!;;
    

    let top: number = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxTop")!;;
    

    let bottom: number = GDInstructionOperands.edgeCoordinate(center, "BoundingBoxBottom")!;;
    

                        if(x >= left && x <= right && y >= top && y <= bottom)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.min(Math.min(x -left, right -x), Math.min(y -top, bottom -y));;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.hypot(x -Math.max(left, Math.min(right, x)), y -Math.max(top, Math.min(bottom, y)));;
    
}


    static property(anyType: GDObject, name: string): number{



        switch (name) {
            case "Opacity": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.opacity;
    
}
case "CurrentTime": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.video.time();;
    
}
case "Duration": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.video.duration();;
    
}
case "Volume": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.video.volume$overload2();;
    
}
case "PlaybackSpeed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 1;
    
}
case "Width": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.width;
    
}
case "Height": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.height;
    
}
case "X": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.X();;
    
}
case "Y": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.Y();;
    
}
case "BoundingBoxLeft": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.X() +anyType!.width *0.5 -GDInstructionOperands.halfExtent(anyType, true);
    
}
case "BoundingBoxTop": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.Y() +anyType!.height *0.5 -GDInstructionOperands.halfExtent(anyType, false);
    
}
case "CenterX":  case "BoundingBoxCenterX": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.X() +anyType!.width *(0.5 -anyType!.maskAnchorX);
    
}
case "CenterY":  case "BoundingBoxCenterY": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.Y() +anyType!.height *(0.5 -anyType!.maskAnchorY);
    
}
case "BoundingBoxRight": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.X() +anyType!.width *0.5 +GDInstructionOperands.halfExtent(anyType, true);
    
}
case "BoundingBoxBottom": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.Y() +anyType!.height *0.5 +GDInstructionOperands.halfExtent(anyType, false);
    
}
case "Animation": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.animation;
    
}
case "AnimationSpeedScale": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.timeScale;
    
}
case "SpineObject::Animation":  case "SpineObject::SpineObject::Animation": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.animationMixingDuration;
    
}
case "ZOrder": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.zOrder -anyType!.placementDepthBase | 0;
    
}
case "Direction": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.directionOrAngle();;
    
}
case "ScaleX": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.scaleX;
    
}
case "ScaleY": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.scaleY;
    
}
case "Angle": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.Angle$overload2();;
    
}
default: {


                            throw new IllegalArgumentException("Object property " +name);
                    
}

        }       
        
    
}


    static operator(expression: string, operators: string): number{

    let depth: number = 0;;
    

    let last: number =  -1;;
    

    let quoted: boolean = false;;
    




                        for (
    let i: number = 0;i < expression.length; i++)
        {

    let ch: string = expression[i]!;;
    

                        if(quoted && ch == '\\')
                        
                                    {
                                    i= i +1 | 0;
    


                        continue

                                    }
                                

                        if(ch == '"')
                        
                                    {
                                    quoted= !quoted;
    

                                    }
                                

                        if(quoted)
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(ch == '(' || ch == '[')
                        
                                    {
                                    depth= depth +1 | 0;
    

                                    }
                                

                        if(ch == ')' || ch == ']')
                        
                                    {
                                    depth= depth -1 | 0;
    

                                    }
                                

                        if(depth < 0)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Unbalanced expression " +expression);
                    

                                    }
                                

                        if(depth == 0 && operators.indexOf(ch) >= 0)
                        
                                    {
                                    
    let previous: number = i -1 | 0;;
    

        while(previous >= 0 && /[\t-\r\x1c-\x20\u1680\u2000-\u2006\u2008-\u200a\u2028\u2029\u205f\u3000]/.test(expression[previous]))
        {
previous= previous -1 | 0;
    
}


                        if(previous < 0 || "+-*/(".indexOf(expression[previous]) >= 0)
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(previous > 0 && "eE".indexOf(expression[previous]) >= 0 && /\p{Nd}/u.test(expression[(previous -1 | 0)]) && (ch == '+' || ch == '-'))
                        
                                    {
                                    

                        continue

                                    }
                                
last= i;
    

                                    }
                                
}


                        if(depth != 0 || quoted)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Unbalanced expression " +expression);
                    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return last;
    
}


    static term(value: string): string{

    let term: string = value.trim()!;;
    

                        if(term.startsWith("this.gdUtil."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return term.substring("this.gdUtil.".length);;
    

                                    }
                                

                        if(term.startsWith("gdUtil."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return term.substring("gdUtil.".length);;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return term;
    
}


    static path(value: string): string{

    let name: string = value.trim()!;;
    

                        if(name.startsWith("this.globals."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return name.substring("this.globals.".length);;
    

                                    }
                                

                        if(name.startsWith("this.gameGlobals."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return name.substring("this.gameGlobals.".length);;
    

                                    }
                                

                        if(name.startsWith("globals."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return name.substring("globals.".length);;
    

                                    }
                                

                        if(name.startsWith("gameGlobals."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return name.substring("gameGlobals.".length);;
    

                                    }
                                

                        if(name.startsWith("this."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return name.substring("this.".length);;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return name;
    
}


    static stringValue(value: any): string{

                        if(((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value))
                        
                                    {
                                    
    let number: Number = value as Number;;
    

                        if(jr$num(number) == jr$num(number))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (jr$num(number)).toString();;
    

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return String(value);
    
}


    static channel(hue: number, saturation: number, lightness: number, offset: number): number{

    let k: number = (offset +hue /30) % 12;;
    

    let amplitude: number = saturation *Math.min(lightness, 1 -lightness);;
    

    let factor: number = Math.max( -1, Math.min(1, Math.min(k -3, 9 -k)))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$d2l(Math.round(255 *(lightness -amplitude *factor))));
    
}


    static parseChoice(raw: string): number{

    let value: string = raw.trim()!;;
    

    let index: number = (value.startsWith("+") || value.startsWith("-") ? 1 : 0);;
    

    let start: number = index;;
    

        while(index < value.length && value[index] >= '0' && value[index] <= '9')
        {
index= index +1 | 0;
    
}


    let digits: number = index -start | 0;;
    

                        if(index < value.length && value[index] == '.')
                        
                                    {
                                    index= index +1 | 0;
    

        while(index < value.length && value[index] >= '0' && value[index] <= '9')
        {
index= index +1 | 0;
    
digits= digits +1 | 0;
    
}


                                    }
                                

                        if(digits == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return NaN;
    

                                    }
                                

                        if(index < value.length && (value[index] == 'E' || value[index] == 'e'))
                        
                                    {
                                    
    let exp: number = ((index= index +1 | 0) - 1 | 0);;
    

                        if(index < value.length && (value[index] == '-' || value[index] == '+'))
                        
                                    {
                                    index= index +1 | 0;
    

                                    }
                                

    let after: number = index;;
    

        while(index < value.length && value[index] >= '0' && value[index] <= '9')
        {
index= index +1 | 0;
    
}


                        if(index == after)
                        
                                    {
                                    index= exp;
    

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$pd(value.substring(0, index));;
    
}


                //@Throws(Exception.constructor)
            
    cardId(layer: GDGameLayer, behavior: string): number{

    let path: string = "__behavior." +behavior +".CardId";;
    

                        if(!this.variables.has(layer.gdObject, path))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(layer.gdObject, path);;
    
}


                //@Throws(Exception.constructor)
            
    setCardId(layer: GDGameLayer, behavior: string, id: number){
this.variables.set(layer.gdObject, "__behavior." +behavior +".CardId", id);
    
}


                //@Throws(Exception.constructor)
            
    checkCard(layer: GDGameLayer, type: string, behavior: string, expression: string): boolean{

    let id: number = this.cardId(layer, behavior)!;;
    

                        if(type.endsWith("::CheckColor"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (GDInstructionOperands.cardColor(id) === this.text(expression));;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.cardNumber(id, type.substring((type.lastIndexOf("::Check") +7 | 0))) == this.number(expression);
    
}


    readonly scene: GDSceneGlobals;

    readonly game: GDGlobals;

    readonly state: GDInstructionState;

    readonly variables: GDInstructionVariables;

    readonly util: GDUtil = GDUtil.getInstance()!;

    readonly arguments: HashMap<string, any> = new HashMap();

    readonly selection: ArrayList<GDGameLayer> = new ArrayList();

    private readonly other: ArrayList<GDGameLayer> = new ArrayList();

    context: GDGameLayer[] = [];

    selected: number= 0;

    nearestNode: number =  -1;

    instanceFilters: number[] = GDInstructionOperands.NO_FILTERS;

    pointerSource: boolean= false;

    pointerSelection: string = "";

    sourceLayer(candidates: ArrayList<GDGameLayer>): GDGameLayer{

                        if(this.pointerSource)
                        
                                    {
                                    
                        for (const candidate of candidates)
        {

                        if(this.state.overPointer(candidate, this.util.MouseX$overload1(), this.util.MouseY$overload1()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return candidate;
    

                                    }
                                
}


                                    }
                                

                        if(this.nearestNode >= 0 && this.state.nearestByNode!.containsKey(this.nearestNode))
                        
                                    {
                                    
    let nearest: GDGameLayer = this.state.nearestByNode!.get(this.nearestNode)!;;
    

                        if(candidates.contains(nearest))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return nearest;
    

                                    }
                                

                                    }
                                

                        if(this.selected < this.selection.length && candidates.contains(this.selection.get(this.selected)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.selection.get(this.selected);;
    

                                    }
                                

                        for (const candidate of this.context)
        {

                        if(candidate != 
                                    null
                                 && candidates.contains(candidate))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return candidate;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return candidates.get(0);;
    
}


    private readonly countLayers: ArrayList<GDGameLayer> = new ArrayList();

    private readonly positionFilters: ArrayList<PositionFilter> = new ArrayList();

    addPositionFilter(target: string, horizontal: boolean, op: string, threshold: string, inverted: boolean){
this.positionFilters!.add(new GDInstructionOperands.PositionFilter(target, horizontal, op, threshold, inverted));
    
}


                //@Throws(Exception.constructor)
            
    pickedCount(target: string, candidates: ArrayList<GDGameLayer>): number{

                        if(this.positionFilters!.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return candidates.length;;
    

                                    }
                                

    let count: number = 0;;
    

                        for (const candidate of candidates)
        {

    let picked: boolean = true;;
    

                        for (const filter of this.positionFilters)
        {

                        if((filter.target === target))
                        
                                    {
                                    
    let position: number = (filter.horizontal ? candidate.gdObject!.X() : candidate.gdObject!.Y());;
    

                        if(filter.inverted == GDInstructionOperands.compare(position, filter.op, this.number(filter.threshold)))
                        
                                    {
                                    picked= false;
    
break;

                    

                                    }
                                

                                    }
                                
}


                        if(picked)
                        
                                    {
                                    count= count +1 | 0;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return count;
    
}


                //@Throws(Exception.constructor)
            
    countInstances(target: string, picked: boolean): number{

                        if(picked)
                        
                                    {
                                    this.collect(target, this.countLayers);
    

                                    }
                                
                        else {
                            this.collectScene(target, this.countLayers);
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (picked ? this.pickedCount(target, this.countLayers) : this.countLayers!.size());
    
}


 constructor (scene: GDSceneGlobals, game: GDGlobals){

            super();
        this.scene= scene;
    
this.game= game;
    
this.state= scene.instructions;
    
this.variables= this.state.variables;
    
}


                //@Throws(Exception.constructor)
            
    collect(name: string, list: ArrayList<GDGameLayer>){
this.collectScene(name, list);
    

                        if(!(this.pointerSelection.length === 0) && (this.pointerSelection === name))
                        
                                    {
                                    



                        for (
    let n: number = list.length -1 | 0;n >= 0; n--)
        {

                        if(!this.state.overPointer(list.get(n), this.util.MouseX$overload1(), this.util.MouseY$overload1()))
                        
                                    {
                                    list.removeByIndex(n);
    

                                    }
                                
}


                                    }
                                

                        for (const node of this.instanceFilters)
        {
this.state.picks(node)!.restrict(list);
    
}

}


                //@Throws(Exception.constructor)
            
    public copyGridFields(source: GDGameLayer, target: GDGameLayer, fields: string[][]): boolean{

                        if(source == 
                                    null
                                 || target == 
                                    null
                                 || source.isDestroyed() || target.isDestroyed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

                        for (const field of fields)
        {

                        if(!(source.gdObject!.name === field[0]))
                        
                                    {
                                    

                        continue

                                    }
                                

    let path: string = field[1]!;;
    

    let value: any = (this.variables.has(source.gdObject, path) ? this.variables.get(source.gdObject, path) : field[2]);;
    
this.variables.set(target.gdObject, path, value);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


                //@Throws(Exception.constructor)
            
    collectScene(name: string, list: ArrayList<GDGameLayer>){
list.clear();
    

                        if(this.state.releasedGroups!.containsKey(name))
                        
                                    {
                                    
    let picked: GDGameLayer = this.state.releasedGroups!.get(name)!;;
    

                        if(!picked.isDestroyed())
                        
                                    {
                                    list.add(picked);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.variables.collect(this.scene, name, list);
    

                        if(list.isEmpty())
                        
                                    {
                                    this.variables.collect(this.game, name, list);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    owner(path: string): any{

    let dot: number = path.indexOf('.')!;;
    

    let bracket: number = path.indexOf('[')!;;
    

    let end: number = (bracket < 0 ? dot : (dot < 0 ? bracket : Math.min(dot, bracket)));;
    

    let root: string = (end < 0 ? path : path.substring(0, end));;
    

                        if(!this.variables.has(this.scene, root) && this.variables.has(this.game, root))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.game;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.scene;
    
}


    pointOffsetX: number= 0;

    pointOffsetY: number= 0;

    expressionProperty(anyType: GDObject, name: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.property(anyType, name);;
    
}


                //@Throws(Exception.constructor)
            
    rectangleObjects(name: string){

                        if(this.arguments.get(name) instanceof GDGameLayer)
                        
                                    {
                                    this.other.clear();
    
this.other.add(this.arguments.get(name) as GDGameLayer);
    

                                    }
                                
                        else {
                            this.collect(name, this.other);
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    scope(expression: string): any{

                        if(expression.startsWith("this.gameGlobals.") || expression.startsWith("gameGlobals."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.game;
    

                                    }
                                

                        if(expression.startsWith("this.") || expression.startsWith("globals."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.scene;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.owner(expression);;
    
}


                //@Throws(Exception.constructor)
            
    variableText(owner: any, path: string): string{

    let open: number = path.indexOf('[')!;;
    

                        if(open > 0 && path.endsWith("]") &&  !path.includes("]["))
                        
                                    {
                                    
    let base: string = path.substring(0, open)!;;
    

                        if(this.variables.has(owner, base))
                        
                                    {
                                    
    let array: any = this.variables.get(owner, base)!;;
    

                        if(globalThis.Array.isArray(array))
                        
                                    {
                                    
    let index: number = jr$d2i(this.number(path.substring((open +1 | 0), (path.length -1 | 0))));;
    

                        if(index < 0 || index >= Array.getLength(array))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.stringValue(Array.get(array, index));;
    

                                    }
                                

                                    }
                                

                                    }
                                

                        if(!this.variables.has(owner, path))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.stringValue(this.variables.get(owner, path));;
    
}


                //@Throws(Exception.constructor)
            
    rgbMean(arguments_: string): string{

    let last: number = GDInstructionOperands.operator(arguments_, ",")!;;
    

    let first: number = GDInstructionOperands.operator(arguments_.substring(0, last), ",")!;;
    

    let low: number = GDRichText.rgb(this.text(arguments_.substring(0, first)))!;;
    

    let high: number = GDRichText.rgb(this.text(arguments_.substring((first +1 | 0), last)))!;;
    

    let ratio: number = this.number(arguments_.substring((last +1 | 0)))!;;
    

    let color: StringBuilder = new StringBuilder();;
    




                        for (
    let shift: number = 16;shift >= 0; shift= shift -8 | 0)
        {

                        if(shift < 16)
                        
                                    {
                                    color.append(';');
    

                                    }
                                

    let a: number = (low>>>shift)&255;;
    

    let b: number = (high>>>shift)&255;;
    
color.append(Math.max(0, Math.min(255, jr$l2i(jr$d2l(Math.round(a +ratio *(b -a | 0)))))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return color.toString();;
    
}


                //@Throws(Exception.constructor)
            
    hslToRgb(arguments_: string): string{

    let last: number = GDInstructionOperands.operator(arguments_, ",")!;;
    

                        if(last <= 0)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Expected HSL components");
                    

                                    }
                                

    let first: number = GDInstructionOperands.operator(arguments_.substring(0, last), ",")!;;
    

                        if(first <= 0 || GDInstructionOperands.operator(arguments_.substring(0, first), ",") >= 0)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Expected three HSL components");
                    

                                    }
                                

    let hue: number = (this.number(arguments_.substring(0, first)) % 360 +360) % 360;;
    

    let saturation: number = Math.max(0, Math.min(100, this.number(arguments_.substring((first +1 | 0), last)))) /100;;
    

    let lightness: number = Math.max(0, Math.min(100, this.number(arguments_.substring((last +1 | 0))))) /100;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.channel(hue, saturation, lightness, 0) +";" +GDInstructionOperands.channel(hue, saturation, lightness, 8) +";" +GDInstructionOperands.channel(hue, saturation, lightness, 4);
    
}


                //@Throws(Exception.constructor)
            
    cameraLayer(arguments_: string): string{

    let comma: number = GDInstructionOperands.operator(arguments_, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.text((comma < 0 ? arguments_ : arguments_.substring(0, comma)));;
    
}


                //@Throws(Exception.constructor)
            
    structurePath(raw: string): string{

    let path: string = GDInstructionOperands.path(raw)!;;
    

    let result: StringBuilder = new StringBuilder();;
    

    let start: number = 0;;
    

    let open: number = path.indexOf('[')!;;
    

        while(open >= 0)
        {

    let end: number = path.indexOf(']', open)!;;
    

                        if(end ==   -1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return path;
    

                                    }
                                

    let identifier: string = path.substring((open +1 | 0), end)!;;
    

    let base: string = path.substring(0, open)!;;
    

    let arrayOwner: any = this.owner(base)!;;
    

                        if(start == 0 && this.variables.has(arrayOwner, base) && globalThis.Array.isArray(this.variables.get(arrayOwner, base)))
                        
                                    {
                                    result.append(base)!.append('.')!.append(jr$d2i(this.number(identifier)));
    

                                    }
                                
                             else 
                        if(identifier.indexOf('.') > 0 &&  !identifier.startsWith("\""))
                        
                                    {
                                    result.append(path, start, open)!.append('.')!.append(this.text(identifier));
    

                                    }
                                
                             else 
                        if(this.arguments.containsKey(identifier))
                        
                                    {
                                    result.append(path, start, open)!.append('.')!.append(this.arguments.get(identifier));
    

                                    }
                                
                             else 
                        if(identifier.startsWith("\"") || identifier.endsWith(")"))
                        
                                    {
                                    result.append(path, start, open)!.append('.')!.append(this.text(identifier));
    

                                    }
                                
                        else {
                            result.append(path, start, open)!.append('.')!.append(identifier);
    

                        }
                            
start= end +1 | 0;
    
open= path.indexOf('[', start);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return result.append(path.substring(start))!.toString();;
    
}


                //@Throws(Exception.constructor)
            
    objectText(name: string, field: string): string{
this.collect(name, this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                

    let owner: GDObject = this.sourceLayer(this.other)!.gdObject;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.variables.has(owner, field) ? this.variableText(owner, field) : "");
    
}


                //@Throws(Exception.constructor)
            
    choose(argument: string): string{

    let choices: string[] = jr$split(this.text(argument), ",",  -1)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return choices[this.util.Random$overload1(choices.length -1)]!;
    
}


    digits(value: number, size: number): string{

    let text: string = (value).toString()!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (text.length < size ? "000".substring(0, (size -text.length | 0)) +text : text);
    
}


                //@Throws(Exception.constructor)
            
    text(value: string): string{

    let expression: string = GDInstructionOperands.term(value)!;;
    

                        if((expression.length === 0) || (expression === "EMPTY_STRING"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                

    let plus: number = GDInstructionOperands.operator(expression, "+")!;;
    

                        if(plus > 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.text(expression.substring(0, plus)) +this.text(expression.substring((plus +1 | 0)));
    

                                    }
                                

                        if(expression.startsWith("\""))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.unquote(expression);;
    

                                    }
                                

                        if(expression.endsWith(".ClickedButtonId()"))
                        
                                    {
                                    
    let objectName: string = GDInstructionOperands.path(expression.substring(0, expression.indexOf(".ClickedButtonId()")))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.titleClicks!.getOrDefault(objectName, "");;
    

                                    }
                                

    let open: number = expression.indexOf('(')!;;
    

                        if(open >= 0 && expression.endsWith(")"))
                        
                                    {
                                    
    let function_: string = expression.substring(0, open)!;;
    

    let arg: string = expression.substring((open +1 | 0), (expression.length -1 | 0))!.trim()!;;
    

                        if(function_.startsWith("DialogueTree::"))
                        
                                    {
                                    
    let operation: string = GDInstructionOperands.term(function_.substring("DialogueTree::".length))!;;
    

                        if(("Option" === operation))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.dialogue.option(jr$d2i(this.number(arg)));;
    

                                    }
                                

                        if(("OptionsCount" === operation))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Integer.toString(this.state.dialogue.optionCount());;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.dialogue.expression(operation, GDInstructionOperands.unquote(arg));;
    

                                    }
                                

                        if(function_.endsWith(".PickedChoice") || function_.endsWith(".FocusedChoice") || function_.endsWith(".Speaker") || function_.endsWith(".Portrait"))
                        
                                    {
                                    this.collect(function_.substring(0, function_.indexOf('.')), this.other);
    

                        if(!this.other.isEmpty())
                        
                                    {
                                    
    let box: GDDialogueBox = this.sourceLayer(this.other)!.dialogueBox;;
    

                        if(box != GDDialogueBox.EMPTY)
                        
                                    {
                                    
                        if(function_.endsWith(".PickedChoice"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return box.picked(this.state.frameIndex());;
    

                                    }
                                

                        if(function_.endsWith(".FocusedChoice"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return box.focusedChoice();;
    

                                    }
                                

                        if(function_.endsWith(".Speaker"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return box.speaker();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return box.portrait();;
    

                                    }
                                

                                    }
                                

                                    }
                                

                        if(function_.endsWith(".SelectedItem") || function_.endsWith(".LockedItemChoice") || function_.endsWith(".FocusedItem"))
                        
                                    {
                                    this.collect(function_.substring(0, function_.indexOf('.')), this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                

    let owner: GDGameLayer = this.sourceLayer(this.other)!;;
    

                        if(owner.characterSelector != GDCharacterSelector.EMPTY)
                        
                                    {
                                    
                        if(function_.endsWith(".LockedItemChoice"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return owner.characterSelector!.lockedChoice();;
    

                                    }
                                

                        if(function_.endsWith(".FocusedItem"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return owner.characterSelector!.focused();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return owner.characterSelector!.selected();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variableText(owner.gdObject, "SelectedItemId");;
    

                                    }
                                

                        if(function_.endsWith(".ItemIcon") || function_.endsWith(".EquippedItem") || function_.endsWith(".FailureReason"))
                        
                                    {
                                    this.collect(function_.substring(0, function_.indexOf('.')), this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                

    let shop: GDShopDialog = this.other.get(0)!.shop;;
    

                        if(function_.endsWith(".FailureReason"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return shop.failure();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (function_.endsWith(".ItemIcon") ? shop.image(this.text(arg)) : shop.equipped(this.text(arg)));
    

                                    }
                                

                        if((function_ === "SettingsDialog::ChoiceValue") || (function_ === "SettingsDialog::this.gdUtil.ChoiceValue"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.dialogs.label(this.text(arg));;
    

                                    }
                                

                        if(function_.includes(".Swipe::") && function_.endsWith("Average4Direction"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.objectSwipe!.average(false);;
    

                                    }
                                

                        if(function_.includes(".Swipe::") && function_.endsWith("Average8Direction"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.objectSwipe!.average(true);;
    

                                    }
                                



        switch (function_) {
            case "": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.text(arg);;
    
}
case "FileSystem.DesktopPath":  case "FileSystem::DesktopPath":  case "FileSystem::this.gdUtil.DesktopPath": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDDirectories.getInstance()!.desktopPath();;
    
}
case "FileSystem.DocumentsPath":  case "FileSystem::DocumentsPath":  case "FileSystem::this.gdUtil.DocumentsPath": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDDirectories.getInstance()!.documentsPath();;
    
}
case "FileSystem.PathDelimiter":  case "FileSystem::PathDelimiter":  case "FileSystem::this.gdUtil.PathDelimiter": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (FileSystem.PathDelimiter());
    
}
case "FileSystem.UserHomePath":  case "FileSystem::UserHomePath":  case "FileSystem::this.gdUtil.UserHomePath": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return FileSystem.UserHomePath();;
    
}
case "FileSystem.DirectoryName":  case "FileSystem::DirectoryName":  case "FileSystem::this.gdUtil.DirectoryName": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return FileSystem.DirectoryName(this.text(arg));;
    
}
case "FileSystem.ExtensionName":  case "FileSystem::ExtensionName":  case "FileSystem::this.gdUtil.ExtensionName": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return FileSystem.ExtensionName(this.text(arg));;
    
}
case "LastPressedKey": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.lastPressedKey();;
    
}
case "Toolbar::SelectedTool":  case "Toolbar::this.gdUtil.SelectedTool": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.selectedTool;
    
}
case "NewLine": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "\n";
    
}
case "GetArgumentAsString": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.stringValue(this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), ""));;
    
}
case "VariableString": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variableText(this.scope(arg), (arg.includes("[") ? this.structurePath(arg) : GDInstructionOperands.path(arg)));;
    
}
case "GlobalVariableString": {
    let globalTextPath: string = (arg.includes("][") || arg.includes(".") ? this.structurePath(arg) : GDInstructionOperands.path(arg));;
    

                        if(this.game.implicitStructureStrings!.containsKey(globalTextPath))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.game.implicitStructureStrings!.get(globalTextPath);;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variableText(this.game, globalTextPath);;
    
}
case "Choose::RandomString":  case "Choose::this.gdUtil.RandomString": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.choose(arg);;
    
}
case "ArrayTools::Join":  case "ArrayTools::this.gdUtil.Join": {
    let comma: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let source: string = arg.substring(0, comma)!.trim()!;;
    

    let values: any = this.variables.get(this.scope(source), GDInstructionOperands.path(source))!;;
    

                        if(!(((value: any) => globalThis.Array.isArray(value))(values)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return string.join(this.text(arg.substring((comma +1 | 0))), values as string[]);;
    
}
case "StrReplaceAll":  case "StrReplaceOne": {
    let last: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let first: number = GDInstructionOperands.operator(arg.substring(0, last), ",")!;;
    

    let whole: string = this.text(arg.substring(0, first))!;;
    

    let find: string = this.text(arg.substring((first +1 | 0), last))!;;
    

    let replacement: string = this.text(arg.substring((last +1 | 0)))!;;
    

                        if((function_ === "StrReplaceAll"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$srep(whole, find, replacement);;
    

                                    }
                                

    let found: number = whole.indexOf(find)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (found < 0 ? whole : whole.substring(0, found) +replacement +whole.substring((found +find.length | 0)));
    
}
case "SubStr": {
    let end: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let split: number = GDInstructionOperands.operator(arg.substring(0, end), ",")!;;
    

    let original: string = this.text(arg.substring(0, split))!;;
    

    let begin: number = Math.min(original.length, Math.max(0, jr$d2i(this.number(arg.substring((split +1 | 0), end)))))!;;
    

    var length: number = Math.max(0, jr$d2i(this.number(arg.substring((end +1 | 0)))))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return original.substring(begin, (begin +Math.min(length, (original.length -begin | 0)) | 0));;
    
}
case "VoiceRecognition::RetrieveStatus":  case "VoiceRecognition::this.gdUtil.RetrieveStatus": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.voiceRecognition!.status();;
    
}
case "VoiceRecognition::RetrieveError":  case "VoiceRecognition::this.gdUtil.RetrieveError": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.voiceRecognition!.error();;
    
}
case "VoiceRecognition::RetrievetResultText":  case "VoiceRecognition::this.gdUtil.RetrievetResultText": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.voiceRecognition!.result();;
    
}
case "Gamepads::this.gdUtil.GamepadType": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.gamepadType(jr$d2i(this.number(arg)));;
    
}
case "Gamepads::this.gdUtil.LastButtonString": {
    let layoutComma: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.lastGamepadButton(jr$d2i(this.number(arg.substring(0, layoutComma))), this.text(arg.substring((layoutComma +1 | 0))));;
    
}
case "CommonUtils::this.gdUtil.ToLocaleString": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return NumberFormat.getNumberInstance()!.format(this.number(arg));;
    
}
case "TimeFormatter::ClipTime":  case "TimeFormatter::this.gdUtil.ClipTime": 

                            {
                            
    let seconds: number = jr$lmax(0, jr$d2l(Math.round(this.number(arg))));;
    

    let partial: string = this.digits(jr$lrem(jr$ldiv(seconds, 60), 60), 2) +":" +this.digits(jr$lrem(seconds, 60), 2);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (seconds < 3600 ? partial : this.digits(jr$ldiv(seconds, 3600), 2) +":" +partial);
    

                            }
                    

case "TimeFormatter::this.gdUtil.SecondsToHHMMSS000": {
    let millis: number = Math.floorMod(jr$d2l(this.number(arg) *1000), 86400000)!;;
    

    let clock: string = this.digits(jr$ldiv(millis, 3600000), 2) +":" +this.digits(jr$lrem(jr$ldiv(millis, 60000), 60), 2) +":" +this.digits(jr$lrem(jr$ldiv(millis, 1000), 60), 2) +"." +this.digits(jr$lrem(millis, 1000), 3);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (millis < 3600000 ? clock.substring(3) : clock);
    
}
case "PlayerAuthentication::this.gdUtil.Username": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    
}
case "SwipeGesture::Layer":  case "SwipeGesture::this.gdUtil.Layer": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.swipe.layer;
    
}
case "LargeNumberToString":  case "ToString": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.stringValue(this.number(arg));;
    
}
case "PlayingCard::Color":  case "PlayingCard::this.gdUtil.Color": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.cardColor(this.number(arg));;
    
}
case "ColorConversion::HslToRgb":  case "ColorConversion::this.gdUtil.HslToRgb": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.hslToRgb(arg);;
    
}
case "ColorConversion::RgbMean":  case "ColorConversion::this.gdUtil.RgbMean": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.rgbMean(arg);;
    
}
default: {
                        if(function_.endsWith(".VariableString") && this.selected < this.selection.length)
                        
                                    {
                                    
    let anyType: GDObject = this.selection.get(this.selected)!.gdObject;;
    

                        if((function_ === anyType!.name +".VariableString"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variableText(anyType, GDInstructionOperands.path(arg));;
    

                                    }
                                

                                    }
                                

                        if(function_.endsWith(".AnimationName"))
                        
                                    {
                                    this.collect(function_.substring(0, (function_.length -".AnimationName".length | 0)), this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                

    let anyType: GDObject = this.sourceLayer(this.other)!.gdObject;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.getAnimationFromIndex(anyType!.animation);;
    

                                    }
                                

                        if(function_.endsWith(".ObjectName"))
                        
                                    {
                                    this.collect(function_.substring(0, (function_.length -".ObjectName".length | 0)), this.other);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.other.isEmpty() ? "" : this.other.get(0)!.gdObject!.name);
    

                                    }
                                

                        if(function_.endsWith(".String"))
                        
                                    {
                                    this.collect(function_.substring(0, (function_.length -".String".length | 0)), this.other);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.other.isEmpty() ? "" : this.other.get(0)!.Text());
    

                                    }
                                

                        if(function_.endsWith("GDGameLayer.Text"))
                        
                                    {
                                    this.collect(function_.substring(0, (function_.length -"GDGameLayer.Text".length | 0)), this.other);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.other.isEmpty() ? "" : this.sourceLayer(this.other)!.Text());
    

                                    }
                                

                        if(function_.endsWith(".VariableString"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.objectText(function_.substring(0, function_.indexOf('.')), arg);;
    

                                    }
                                

                        if(function_.endsWith(".Animation::Name") || function_.endsWith(".Animation::this.gdUtil.Name"))
                        
                                    {
                                    this.collect(function_.substring(0, function_.indexOf('.')), this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                

    let animated: GDObject = this.sourceLayer(this.other)!.gdObject;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return animated.getAnimationFromIndex(animated.animation);;
    

                                    }
                                

                        if(function_.endsWith(".AnimationName"))
                        
                                    {
                                    this.collect(function_.substring(0, (function_.length -".AnimationName".length | 0)), this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    

                                    }
                                

    let anyType: GDObject = this.sourceLayer(this.other)!.gdObject;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.getAnimationFromIndex(anyType!.animation);;
    

                                    }
                                

                        if(function_.endsWith(".ObjectName"))
                        
                                    {
                                    
                        if(!(this.state.clickedObject.length === 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.clickedObject;
    

                                    }
                                
this.collect(function_.substring(0, (function_.length -11 | 0)), this.other);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.other.isEmpty() ? "" : this.other.get(0)!.gdObject!.name);
    

                                    }
                                

                        if(function_.endsWith(".Layer"))
                        
                                    {
                                    
    let name: string = function_.substring(0, (function_.length -6 | 0))!;;
    

                        if(this.arguments.get(name) instanceof GDGameLayer)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.arguments.get(name) as GDGameLayer).gdObject!.gdLayerName;
    

                                    }
                                

                        if(this.selected < this.selection.length && (name === this.selection.get(this.selected)!.gdObject!.name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.selection.get(this.selected)!.gdObject!.gdLayerName;
    

                                    }
                                
this.collect(name, this.other);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.other.isEmpty() ? "" : this.other.get(0)!.gdObject!.gdLayerName);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.stringValue(this.number(expression));;
    
}

        }       
        
    

                                    }
                                

                        if(this.state.eventNumbers!.containsKey(expression))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.stringValue(this.state.eventNumbers!.get(expression));;
    

                                    }
                                

                        if(this.arguments.containsKey(expression))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.stringValue(this.arguments.get(expression));;
    

                                    }
                                

    let name: string = GDInstructionOperands.path(expression)!;;
    

    let separator: number = expression.indexOf('.')!;;
    

                        if(separator > 0 &&  !expression.startsWith("this.") &&  !expression.startsWith("globals.") &&  !expression.startsWith("gameGlobals."))
                        
                                    {
                                    this.collect(expression.substring(0, separator), this.other);
    

                        if(!this.other.isEmpty())
                        
                                    {
                                    
    let data: GDObject = this.sourceLayer(this.other)!.gdObject;;
    

    let property: string = expression.substring((separator +1 | 0))!;;
    

    let arrayStart: number = property.indexOf('[')!;;
    

                        if(arrayStart > 0 && property.endsWith("]") && this.variables.has(data, property.substring(0, arrayStart)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variableText(data, property);;
    

                                    }
                                

                        if(this.variables.has(data, property))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variableText(data, property);;
    

                                    }
                                

                                    }
                                

                                    }
                                

    let bracket: number = name.indexOf('[')!;;
    

                        if(bracket > 0 && name.endsWith("]") && this.variables.has(this.owner(name), name.substring(0, bracket)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variableText(this.owner(name), name);;
    

                                    }
                                

    let close: number = name.indexOf("].", (bracket +1 | 0))!;;
    

                        if(bracket > 0 && close > bracket)
                        
                                    {
                                    
    let index: number = jr$d2i(this.number(name.substring((bracket +1 | 0), close)));;
    

    let field: string = name.substring(0, (bracket +1 | 0)) +index +name.substring(close);;
    

                        if(this.state.structureStrings!.containsKey(field))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.structureStrings!.get(field);;
    

                                    }
                                

    let childPath: string = this.structurePath(field)!;;
    

    let childOwner: any = this.scope(expression)!;;
    

                        if(this.variables.has(childOwner, childPath))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variableText(childOwner, childPath);;
    

                                    }
                                

                                    }
                                

    let scope: any = this.scope(expression)!;;
    

                        if(this.variables.has(scope, name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variableText(scope, name);;
    

                                    }
                                

    let field: number = expression.indexOf('.')!;;
    

                        if(field > 0 && /[\p{L}\p{Nl}\p{Sc}\p{Pc}]/u.test(expression[0]))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.objectText(expression.substring(0, field), expression.substring((field +1 | 0)));;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return expression;
    
}


                //@Throws(Exception.constructor)
            
    numericVariable(scope: any, path: string): number{

                        if(scope == this.scene && this.state.sliderNumbers!.containsKey(path))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(this.state.sliderNumbers!.get(path));
    

                                    }
                                

                        if(!this.variables.has(scope, path))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let value: any = this.variables.get(scope, path)!;;
    

                        if(((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(value as Number);
    

                                    }
                                

                        if(((value: any) => typeof value === 'boolean' || value instanceof Boolean)(value))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (jr$eq(true, value) ? 1 : 0);
    

                                    }
                                

    let literal: string = value.toString()!.trim()!;;
    

                        if((literal.length === 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$pd(literal);;
    
}


                //@Throws(Exception.constructor)
            
    behaviorValue(layer: GDGameLayer, function_: string, argument: string): number{

    let method: string = jr$srep(function_, "::this.gdUtil.", "::")!;;
    

                        if(method.includes(".PlayingCard::"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.cardNumber(this.cardId(layer, "PlayingCard"), method.substring((method.lastIndexOf("::") +2 | 0)));;
    

                                    }
                                

                        if(method.endsWith("::AimingAngle"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.gdObject!.turret(method.substring((method.indexOf('.') +1 | 0), method.indexOf("::")))!.angle();;
    

                                    }
                                

                        if(method.endsWith(".PathPainter::IntersectionX") || method.endsWith(".PathPainter::IntersectionY"))
                        
                                    {
                                    
                        if(this.state.fieldPaths!.containsKey(layer))
                        
                                    {
                                    
    let path: GDFieldPath = this.state.fieldPaths!.get(layer)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (method.endsWith("IntersectionX") ? path.hitX : path.hitY);
    

                                    }
                                

    let field: string = "__behavior.PathPainter.MarchingSquare" +method.substring((method.indexOf("::") +2 | 0));;
    

                        if(this.variables.has(layer.gdObject, field))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(layer.gdObject, field);;
    

                                    }
                                

                                    }
                                



                            throw new IllegalArgumentException("Unknown behavior expression " +function_);
                    
}


                //@Throws(Exception.constructor)
            
    groupCenter(group: string, horizontal: boolean): number{

    let layers: ArrayList<GDGameLayer> = new ArrayList();;
    
this.collect(group.trim(), layers);
    

    let min: number = Infinity;;
    

    let max: number = (-1 / 0);;
    

                        for (const layer of layers)
        {

                        if(layer.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                
min= Math.min(min, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")));
    
max= Math.max(max, GDInstructionOperands.property(layer.gdObject, (horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (min <= max ? (min +max) *0.5 : 0);
    
}


                //@Throws(Exception.constructor)
            
    betweenPositions(coordinates: string, distance: boolean): number{

    let third: number = GDInstructionOperands.operator(coordinates, ",")!;;
    

    let second: number = GDInstructionOperands.operator(coordinates.substring(0, third), ",")!;;
    

    let first: number = GDInstructionOperands.operator(coordinates.substring(0, second), ",")!;;
    

    let x1: number = this.number(coordinates.substring(0, first))!;;
    

    let y1: number = this.number(coordinates.substring((first +1 | 0), second))!;;
    

    let x2: number = this.number(coordinates.substring((second +1 | 0), third))!;;
    

    let y2: number = this.number(coordinates.substring((third +1 | 0)))!;;
    

                        if(distance)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.hypot(x2 -x1, y2 -y1);;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(Math.atan2(y2 -y1, x2 -x1));;
    
}


                //@Throws(Exception.constructor)
            
    number(value: string): number{

    let expression: string = GDInstructionOperands.term(value)!;;
    

                        if((expression.length === 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if((expression === "gameTickTimeDelayHelper.startTime") || (expression === "this.gameTickTimeDelayHelper.startTime"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Number(this.util.globalsGameTickTimeDelayHelper!.startTime);
    

                                    }
                                

 try { 


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$pd(expression);;
    
 }
 catch (caught: any) {
 if (caught instanceof NumberFormatException || caught?.name === 'java.lang.NumberFormatException') {
  const notLiteral = caught;
  

 }
  else { throw caught; } }
 

    let split: number = GDInstructionOperands.operator(expression, "+-")!;;
    

                        if(split < 0)
                        
                                    {
                                    split= GDInstructionOperands.operator(expression, "*/");
    

                                    }
                                

                        if(split > 0)
                        
                                    {
                                    
    let left: number = this.number(expression.substring(0, split))!;;
    

    let right: number = this.number(expression.substring((split +1 | 0)))!;;
    



        switch (expression[split]) {
            case '+': {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left +right;
    
}
case '-': {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left -right;
    
}
case '*': {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left *right;
    
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return left /right;
    
}

        }       
        
    

                                    }
                                

                        if(expression.startsWith("-"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -this.number(expression.substring(1));
    

                                    }
                                

    let open: number = expression.indexOf('(')!;;
    

                        if(open >= 0 && expression.endsWith(")"))
                        
                                    {
                                    
    let function_: string = expression.substring(0, open)!;;
    

    let arg: string = expression.substring((open +1 | 0), (expression.length -1 | 0))!;;
    

                        if(function_.includes(".Swipe::"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.objectSwipe!.measure(function_);;
    

                                    }
                                

                        if(function_.startsWith("SwipeGesture::"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.swipe.value(function_, this.state.sceneTime());;
    

                                    }
                                



        switch (function_) {
            case "Gamepads::GamepadCount":  case "Gamepads::this.gdUtil.GamepadCount": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.gamepadCount();;
    
}
case "SpriteMultitouchJoystick::StickAngle":  case "SpriteMultitouchJoystick::this.gdUtil.StickAngle":  case "SpriteMultitouchJoystick::StickForce":  case "SpriteMultitouchJoystick::this.gdUtil.StickForce": 

                            {
                            
    let separator: number = GDInstructionOperands.operator(arg, ",")!;;
    

                        if(separator < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.touchStick(jr$d2i(this.number(arg.substring(0, separator))), this.text(arg.substring((separator +1 | 0))), function_.endsWith("StickAngle"));;
    

                            }
                    

case "Gamepads::StickAngle":  case "Gamepads::this.gdUtil.StickAngle":  case "Gamepads::StickForce":  case "Gamepads::this.gdUtil.StickForce": 

                            {
                            
    let stickComma: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.stick$overload1(jr$d2i(this.number(arg.substring(0, stickComma))), this.text(arg.substring((stickComma +1 | 0))), function_.endsWith("StickAngle"));;
    

                            }
                    

case "Gamepads::LastButtonID":  case "Gamepads::this.gdUtil.LastButtonID": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.lastButtonId(jr$d2i(this.number(arg)));;
    
}
case "Gamepads::AxisValue":  case "Gamepads::this.gdUtil.AxisValue": 

                            {
                            
    let lastComma: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let firstComma: number = GDInstructionOperands.operator(arg.substring(0, lastComma), ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.axisValue(jr$d2i(this.number(arg.substring(0, firstComma))), this.text(arg.substring((firstComma +1 | 0), lastComma)), this.text(arg.substring((lastComma +1 | 0))));;
    

                            }
                    

case "SettingsDialog::NumberValue":  case "SettingsDialog::this.gdUtil.NumberValue": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.dialogs.number(this.text(arg));;
    
}
case "StrFind": 

                            {
                            
    let separator: number = GDInstructionOperands.operator(arg, ",")!;;
    

                        if(separator < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -1;
    

                                    }
                                

    let searched: string = this.text(arg.substring(0, separator))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return searched.indexOf(this.text(arg.substring((separator +1 | 0))));;
    

                            }
                    

case "StrLength": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.text(arg)!.length;;
    
}
case "DistanceBetweenPositions": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.betweenPositions(arg, true);;
    
}
case "DeviceSensors::OrientationAlpha":  case "DeviceSensors::this.gdUtil.OrientationAlpha": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.orientationAlpha();;
    
}
case "DeviceSensors::OrientationBeta":  case "DeviceSensors::this.gdUtil.OrientationBeta": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.orientationBeta();;
    
}
case "DeviceSensors::OrientationGamma":  case "DeviceSensors::this.gdUtil.OrientationGamma": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.orientationGamma();;
    
}
case "SaveState::TimeSinceLastSave":  case "SaveState::this.gdUtil.TimeSinceLastSave": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.saves.elapsed(true, this.state.sceneTime());;
    
}
case "SaveState::TimeSinceLastLoad":  case "SaveState::this.gdUtil.TimeSinceLastLoad": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.saves.elapsed(false, this.state.sceneTime());;
    
}
case "ToRad": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toRadians(this.number(arg));;
    
}
case "ToDeg": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(this.number(arg));;
    
}
case "cos": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.cos(this.number(arg));;
    
}
case "sign": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.signum(this.number(arg));;
    
}
case "sin": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.sin(this.number(arg));;
    
}
case "atan2": {
    let axes: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.atan2(this.number(arg.substring(0, axes)), this.number(arg.substring((axes +1 | 0))));;
    
}
case "AngleBetweenPositions": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.betweenPositions(arg, false);;
    
}
case "FindCenterOfObjects::CenterOfObjectsX":  case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX":  case "FindCenterOfObjects::CenterOfObjectsY":  case "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY": 

                            {
                            this.collect(GDInstructionOperands.path(arg), this.other);
    

    let horizontal: boolean = function_.endsWith("X")!;;
    

    let min: number = 2.147483647E9;;
    

    let max: number = -2.147483648E9;;
    

                        for (const item of this.other)
        {

                        if(!item.isDestroyed())
                        
                                    {
                                    min= Math.min(min, (horizontal ? item.getXP() : item.getYP()));
    
max= Math.max(max, (horizontal ? item.getX2() : item.getY2()));
    

                                    }
                                
}


                        if(max < min)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ((horizontal ? (this.state.cameraLeft("") +(this.util.SceneWindowWidth() /2 | 0) | 0) : (this.state.cameraTop("") +(this.util.SceneWindowHeight() /2 | 0) | 0)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (max +min) /2;
    

                            }
                    

case "DungeonGenerator::RoomID":  case "DungeonGenerator::this.gdUtil.RoomID":  case "DungeonGenerator::NeighborCount":  case "DungeonGenerator::this.gdUtil.NeighborCount": {this.collect(GDInstructionOperands.path(arg), this.other);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other)!.gdObject, (function_.endsWith("RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")));
    
}
case "MinesweeperFunctions::NeighborCount":  case "MinesweeperFunctions::this.gdUtil.NeighborCount": {this.collect(GDInstructionOperands.path(arg), this.other);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.other.isEmpty() ? 0 : this.numericVariable(this.sourceLayer(this.other)!.gdObject, GDInstructionOperands.GRID_NEIGHBORS));
    
}
case "Count": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.countInstances(GDInstructionOperands.path(arg), true);;
    
}
case "":  case "Variable":  case "VariableNumber": {
                        if(arg.includes("][") || arg.includes("].") || arg.includes(".VariableString(") || arg.includes("[\""))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(this.scope(arg), this.structurePath(arg));;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.number(arg);;
    
}
case "GlobalVariable": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(this.game, GDInstructionOperands.path(arg));;
    
}
case "GetArgumentAsNumber": 

                            {
                            
    let argument: string = this.arguments.getOrDefault(GDInstructionOperands.unquote(arg), 0)!.toString()!.trim()!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ((argument.length === 0) ? 0.0 : jr$pd(argument));
    

                            }
                    

case "SceneWindowWidth":  case "CameraWidth": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.util.SceneWindowWidth();;
    
}
case "ScreenHeight":  case "SceneWindowHeight":  case "CameraHeight": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.util.SceneWindowHeight();;
    
}
case "MouseX":  case "CursorX": {
    let centerX: number = this.util.SceneWindowWidth() /2.0;;
    

    let mouseLayerX: string = this.cameraLayer(arg)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.projectedOrigin(mouseLayerX, true) +centerX +(this.util.MouseX$overload1() -centerX) /this.state.cameraZoom(mouseLayerX);
    
}
case "MouseY":  case "CursorY": {
    let centerY: number = this.util.SceneWindowHeight() /2.0;;
    

    let mouseLayerY: string = this.cameraLayer(arg)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.projectedOrigin(mouseLayerY, false) +centerY +(this.util.MouseY$overload1() -centerY) /this.state.cameraZoom(mouseLayerY);
    
}
case "min":  case "max": {
    let divider: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let lhs: number = this.number(arg.substring(0, divider))!;;
    

    let rhs: number = this.number(arg.substring((divider +1 | 0)))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (("min" === function_) ? Math.min(lhs, rhs) : Math.max(lhs, rhs));
    
}
case "lerp": {
    let weight: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let boundary: number = GDInstructionOperands.operator(arg.substring(0, weight), ",")!;;
    

    let from: number = this.number(arg.substring(0, boundary))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return from +(this.number(arg.substring((boundary +1 | 0), weight)) -from) *this.number(arg.substring((weight +1 | 0)));
    
}
case "clamp": {
    let last: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let first: number = GDInstructionOperands.operator(arg.substring(0, last), ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(this.number(arg.substring((first +1 | 0), last)), Math.min(this.number(arg.substring((last +1 | 0))), this.number(arg.substring(0, first))));;
    
}
case "PinchGesture::CurrentCenterX":  case "PinchGesture::this.gdUtil.CurrentCenterX": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.pinchCenter(true, this.text(arg));;
    
}
case "PinchGesture::CurrentCenterY":  case "PinchGesture::this.gdUtil.CurrentCenterY": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.pinchCenter(false, this.text(arg));;
    
}
case "StartedTouchOrMouseCount":  case "StartedTouchCount": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.startedTouches();;
    
}
case "StartedTouchOrMouseId":  case "StartedTouchId": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.startedId(jr$d2i(this.number(arg)));;
    
}
case "TouchX":  case "TouchY": {
    let idExpression: string = arg;;
    

    let touchSeparator: number = GDInstructionOperands.operator(idExpression, ",")!;;
    

        while(touchSeparator >= 0)
        {
idExpression= idExpression!.substring(0, touchSeparator);
    
touchSeparator= GDInstructionOperands.operator(idExpression, ",");
    
}


    let touchId: number = jr$d2i(this.number(idExpression));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.touchCoordinate(touchId, ("TouchX" === function_));;
    
}
case "ToNumber": {
 try { 


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$pd(this.text(arg));;
    
 }
 catch (caught: any) {
 if (caught instanceof NumberFormatException || caught?.name === 'java.lang.NumberFormatException') {
  const invalid = caught;
  



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

 }
  else { throw caught; } }
 
}
case "sqrt": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.sqrt(this.number(arg));;
    
}
case "mod": {
    let moduloComma: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let divisor: number = this.number(arg.substring((moduloComma +1 | 0)))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (divisor == 0 ? 0 : this.number(arg.substring(0, moduloComma)) % divisor);
    
}
case "pow": {
    let powerComma: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.pow(this.number(arg.substring(0, powerComma)), this.number(arg.substring((powerComma +1 | 0))));;
    
}
case "floor": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.floor(this.number(arg));;
    
}
case "ReadPixels::this.gdUtil.ReadPixelRed":  case "ReadPixels::this.gdUtil.ReadPixelGreen":  case "ReadPixels::this.gdUtil.ReadPixelBlue":  case "ReadPixels::this.gdUtil.ReadPixelAlpha":  case "ReadPixels::ReadPixelRed":  case "ReadPixels::ReadPixelGreen":  case "ReadPixels::ReadPixelBlue":  case "ReadPixels::ReadPixelAlpha": {
    let pixelComma: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let px: number = jr$d2i(this.number(arg.substring(0, pixelComma)));;
    

    let py: number = jr$d2i(this.number(arg.substring((pixelComma +1 | 0))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.channel$overload1(function_, px, py);;
    
}
case "roundTo": {
    let roundSeparator: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let precision: number = Math.pow(10, this.number(arg.substring((roundSeparator +1 | 0))))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.floor(this.number(arg.substring(0, roundSeparator)) *precision +0.5) /precision;
    
}
case "round": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.floor(this.number(arg) +0.5);;
    
}
case "ceil": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.ceil(this.number(arg));;
    
}
case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX":  case "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY":  case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX":  case "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.groupCenter(arg, function_.endsWith("X"));;
    
}
case "PlayingCard::Value":  case "PlayingCard::this.gdUtil.Value":  case "PlayingCard::SuiteId":  case "PlayingCard::this.gdUtil.SuiteId": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.cardNumber(this.number(arg), jr$srep(function_.substring((function_.lastIndexOf("::") +2 | 0)), "this.gdUtil.", ""));;
    
}
case "PlayingCard::Count":  case "PlayingCard::this.gdUtil.Count": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.RANKS_PER_SUIT *GDInstructionOperands.SUITS;
    
}
case "RectangleMovement::DistanceToClosestEdge":  case "RectangleMovement::this.gdUtil.DistanceToClosestEdge": 

                            {
                            
    let edgeSeparator: number = GDInstructionOperands.operator(arg, ",")!;;
    

                        if(edgeSeparator < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                
this.rectangleObjects(arg.substring(0, edgeSeparator)!.trim());
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let center: GDGameLayer = this.sourceLayer(this.other)!;;
    
this.rectangleObjects(arg.substring((edgeSeparator +1 | 0))!.trim());
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.distanceToClosestEdge(center, this.sourceLayer(this.other));;
    

                            }
                    

case "PlayingCard::MaxValue":  case "PlayingCard::this.gdUtil.MaxValue": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.RANKS_PER_SUIT -1;
    
}
case "CurvedMovement::PathEndX":  case "CurvedMovement::PathEndY":  case "CurvedMovement::this.gdUtil.PathEndX":  case "CurvedMovement::this.gdUtil.PathEndY": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.curves.endpoint(this.text(arg), function_.endsWith("X"));;
    
}
case "XFromAngleAndDistance":  case "YFromAngleAndDistance": 

                            {
                            
    let splitAt: number = GDInstructionOperands.operator(arg, ",")!;;
    

                        if(splitAt < 0)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Expected angle and distance");
                    

                                    }
                                

    let radians: number = Math.toRadians(this.number(arg.substring(0, splitAt)))!;;
    

    let distance: number = this.number(arg.substring((splitAt +1 | 0)))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return distance *((function_.startsWith("X") ? Math.cos(radians) : Math.sin(radians)));
    

                            }
                    

case "Choose::RandomNumber":  case "Choose::this.gdUtil.RandomNumber": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.parseChoice(this.choose(arg));;
    
}
case "RandomWithStep": {
    let stepSeparator: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let limitSeparator: number = GDInstructionOperands.operator(arg.substring(0, stepSeparator), ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.util.RandomWithStep$overload2(jr$d2i(this.number(arg.substring(0, limitSeparator))), jr$d2i(this.number(arg.substring((limitSeparator +1 | 0), stepSeparator))), jr$d2i(this.number(arg.substring((stepSeparator +1 | 0)))));;
    
}
case "Noise::Seed":  case "Noise::this.gdUtil.Seed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.noise.seed();;
    
}
case "Noise::Simplex2":  case "Noise::this.gdUtil.Simplex2": 

                            {
                            
    let noiseSeparator: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.noise2d("", this.number(arg.substring(0, noiseSeparator)), this.number(arg.substring((noiseSeparator +1 | 0))));;
    

                            }
                    

case "Noise::Noise2d":  case "Noise::this.gdUtil.Noise2d": 

                            {
                            
    let noiseSecondComma: number = GDInstructionOperands.operator(arg, ",")!;;
    

    let noiseFirstComma: number = GDInstructionOperands.operator(arg.substring(0, noiseSecondComma), ",")!;;
    

    let generator: string = this.text(arg.substring(0, noiseFirstComma))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.noise2d(generator, this.number(arg.substring((noiseFirstComma +1 | 0), noiseSecondComma)), this.number(arg.substring((noiseSecondComma +1 | 0))));;
    

                            }
                    

case "ExtendedMath::Map":  case "ExtendedMath::this.gdUtil.Map": 

                            {
                            
    let numbers: number[] = new globalThis.Array(5).fill(0);;
    

    let end: number = arg.length!;;
    




                        for (
    let index: number = 4;index >= 0; index--)
        {

    let start: number = GDInstructionOperands.operator(arg.substring(0, end), ",")!;;
    
numbers[index]= this.number(arg.substring((start +1 | 0), end));
    
end= start;
    
}


                        if(numbers[2] == numbers[1])
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return numbers[3]!;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return numbers[3] +(numbers[0] -numbers[1]) *(numbers[4] -numbers[3]) /(numbers[2] -numbers[1]);
    

                            }
                    

case "RandomFloat": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.util.RandomFloat(this.number(arg));;
    
}
case "RandomFloatInRange": {
    let floatComma: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.util.RandomFloatInRange$overload1(this.number(arg.substring(0, floatComma)), this.number(arg.substring((floatComma +1 | 0))));;
    
}
case "RandomInRange": {
    let comma: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.util.RandomInRange(jr$d2i(this.number(arg.substring(0, comma))), jr$d2i(this.number(arg.substring((comma +1 | 0)))));;
    
}
case "Random": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.util.Random$overload1(jr$d2i(this.number(arg)));;
    
}
case "DialogueTree::OptionsCount":  case "DialogueTree::this.gdUtil.OptionsCount": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.dialogue.optionCount();;
    
}
case "AngleDifference": {
    let angleSeparator: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.IEEEremainder(this.number(arg.substring(0, angleSeparator)) -this.number(arg.substring((angleSeparator +1 | 0))), 360.0);;
    
}
case "exp": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.exp(this.number(arg));;
    
}
case "abs": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.abs(this.number(arg));;
    
}
case "MousePointerLock::MovementX":  case "MousePointerLock::this.gdUtil.MovementX":  case "MousePointerLock::MovementY":  case "MousePointerLock::this.gdUtil.MovementY": {this.state.relativePointer!.hover(this.util.MouseX$overload1(), this.util.MouseY$overload1());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (function_.endsWith("MovementX") ? this.state.relativePointer!.dx : this.state.relativePointer!.dy);
    
}
case "MousePointerLock::TouchSpeedFactor":  case "MousePointerLock::this.gdUtil.TouchSpeedFactor": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.relativePointer!.touchSpeed;
    
}
case "MousePointerLock::TouchX":  case "MousePointerLock::this.gdUtil.TouchX":  case "MousePointerLock::TouchY":  case "MousePointerLock::this.gdUtil.TouchY": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.touchCoordinate(jr$d2i(this.number(arg)), function_.endsWith("TouchX"));;
    
}
case "WithThreeJS::this.gdUtil.CameraAngle": {
    let axis: string = this.text(arg)!;;
    

                        if(("X" === axis))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -Math.IEEEremainder(this.state.cameraPitch, 360);
    

                                    }
                                

                        if(("Y" === axis))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.IEEEremainder(this.state.cameraYaw, 360);;
    

                                    }
                                



                            throw new UnsupportedOperationException("Camera axis " +axis);
                    
}
case "TimerElapsedTime": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.timerSeconds(this.text(arg));;
    
}
case "Raycaster3D::IntersectionX":  case "Raycaster3D::this.gdUtil.IntersectionX": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.intersectionX;
    
}
case "Raycaster3D::IntersectionY":  case "Raycaster3D::this.gdUtil.IntersectionY": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.intersectionY;
    
}
case "ColorConversion::Hue":  case "ColorConversion::this.gdUtil.Hue": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).hue *360;
    
}
case "ColorConversion::Saturation":  case "ColorConversion::this.gdUtil.Saturation": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).saturation *100;
    
}
case "ColorConversion::Lightness":  case "ColorConversion::this.gdUtil.Lightness": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDRecolorizer.Hsl(GDInstruction.tintColor(this.text(arg))).lightness *100;
    
}
case "LinkTools::CostSum":  case "LinkTools::this.gdUtil.CostSum": {this.collect(arg.trim(), this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(this.sourceLayer(this.other)!.gdObject, "__linkTools.weightSum");;
    
}
case "FPS::FPS":  case "FPS::PreciseFPS": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.frameRate();;
    
}
case "TimeDelta": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.util.TimeDelta();;
    
}
case "SoundChannelVolume":  case "MusicChannelVolume": 

                            {
                            
    let volumeChannel: GDGlobals.Channel = (("SoundChannelVolume" === function_) ? this.game.soundChannels : this.game.musicChannels).get(jr$d2i(this.number(arg)))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (volumeChannel == 
                                    null
                                 ? 0 : volumeChannel!.volume +volumeChannel!.volumeFraction);
    

                            }
                    

case "MusicChannelPlayingOffset": {
    let music: GDGlobals.Channel = this.game.musicChannels!.get(jr$d2i(this.number(arg)))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (music == 
                                    null
                                 ? 0 : Number(music.player.getMediaTime()) /1000000.0);
    
}
case "TimeFromStart": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Number(this.state.sceneTime()) *0.001;
    
}
case "TimeScale": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.timeScale;
    
}
case "LayerTimeScale": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(this.state.layerTimeScale!.getOrDefault(this.text(arg), 1.0));
    
}
case "Time": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Number(this.util.Time(this.text(arg)));
    
}
case "CameraZoom": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.cameraZoom(this.cameraLayer(arg));;
    
}
case "CameraX":  case "CameraCenterX": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.cameraLeft(this.cameraLayer(arg)) +this.util.SceneWindowWidth() /2.0;
    
}
case "CameraY":  case "CameraCenterY": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.cameraTop(this.cameraLayer(arg)) +this.util.SceneWindowHeight() /2.0;
    
}
case "CameraRotation":  case "VueRotation":  case "CameraAngle": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(this.state.cameraAngles!.getOrDefault(this.cameraLayer(arg), 0.0));
    
}
case "CameraBorderLeft": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.cameraLeft(this.cameraLayer(arg));;
    
}
case "CameraBorderTop": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.cameraTop(this.cameraLayer(arg));;
    
}
case "CameraBorderRight": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.cameraLeft(this.cameraLayer(arg)) +this.util.SceneWindowWidth() | 0;
    
}
case "CameraBorderBottom": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.cameraTop(this.cameraLayer(arg)) +this.util.SceneWindowHeight() | 0;
    
}
case "ArrayTools::IndexOf":  case "ArrayTools::this.gdUtil.IndexOf": {
    let splitAt: number = GDInstructionOperands.operator(arg, ",")!;;
    

                        if(splitAt < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -1;
    

                                    }
                                

    let sourceName: string = GDInstructionOperands.path(arg.substring(0, splitAt)!.trim())!;;
    

    let items: any = this.variables.get(this.scope(sourceName), sourceName)!;;
    

                        if(!globalThis.Array.isArray(items))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -1;
    

                                    }
                                

    let sought: number = this.number(arg.substring((splitAt +1 | 0)))!;;
    




                        for (
    let at: number = 0;at < Array.getLength(items); at++)
        {

    let item: any = Array.get(items, at)!;;
    

                        if(((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(item) && jr$num(item as Number) == sought)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return at;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return  -1;
    
}
case "Inventory::Count":  case "Inventories::ItemCount":  case "Inventories::this.gdUtil.ItemCount":  case "Inventories::ItemCapacity":  case "Inventories::this.gdUtil.ItemCapacity": {
    let separator: number = GDInstructionOperands.operator(arg, ",")!;;
    

                        if(separator < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let inventoryName: string = this.text(arg.substring(0, separator))!;;
    

    let itemName: string = this.text(arg.substring((separator +1 | 0)))!;;
    

                        if((itemName.length === 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(this.scene, "Inventories." +inventoryName +"." +itemName +((function_.endsWith("ItemCapacity") ? ".Capacity" : ".Count")));;
    
}
case "SceneInstancesCount": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.countInstances(GDInstructionOperands.path(arg), false);;
    
}
case "PickedInstancesCount": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.countInstances(GDInstructionOperands.path(arg), true);;
    
}
case "VariableChildCount": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variables.count(this.scope(arg), (arg.includes("][") ? this.structurePath(arg) : GDInstructionOperands.path(arg)));;
    
}
case "GlobalVariableChildCount": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variables.count(this.game, GDInstructionOperands.path(arg));;
    
}
default: {
    let dot: number = function_.indexOf('.')!;;
    

                        if(dot > 0)
                        
                                    {
                                    
    let name: string = function_.substring(0, dot)!;;
    

    let method: string = function_.substring((dot +1 | 0))!;;
    

    let layer: GDGameLayer;;
    

                        if(this.selected < this.selection.length && (name === this.selection.get(this.selected)!.gdObject!.name))
                        
                                    {
                                    layer= this.selection.get(this.selected);
    

                                    }
                                
                        else {
                            this.collect(name, this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                
layer= this.sourceLayer(this.other);
    

                        }
                            

    let behaviorSeparator: number = method.indexOf("::")!;;
    

                        if(layer.dialogueBox != GDDialogueBox.EMPTY)
                        
                                    {
                                    
                        if((method === "LineCount"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.dialogueBox!.lineCount();;
    

                                    }
                                

                        if((method === "CurrentLineIndex"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.dialogueBox!.lineIndex();;
    

                                    }
                                

                                    }
                                

                        if(layer.weaponHud != GDWeaponHud.EMPTY && (method === "ActiveSlot"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.weaponHud!.selected();;
    

                                    }
                                

                        if(method.startsWith("FireBullet::"))
                        
                                    {
                                    
    let stat: string = GDInstructionOperands.term(method.substring("FireBullet::".length))!;;
    

                        if((stat === "ReloadTimeLeft"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(0, this.numericVariable(layer.gdObject, "__behavior.FireBullet.ReloadDuration") -this.state.readObjectTimer(layer, "__FireBullet.ReloadingTimer"));;
    

                                    }
                                

                        if((stat === "ShotsPerReload") || (stat === "ShotsBeforeNextReload") || (stat === "AmmoQuantity") || (stat === "ReloadDuration"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(layer.gdObject, "__behavior.FireBullet." +stat);;
    

                                    }
                                

                                    }
                                

                        if(layer.upgradePicker != GDUpgradePicker.EMPTY)
                        
                                    {
                                    
                        if((method === "RerollCount") || (method === "this.gdUtil.RerollCount"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.upgradePicker!.rerolls;
    

                                    }
                                

                        if((method === "CardCount") || (method === "this.gdUtil.CardCount"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.upgradePicker!.count();;
    

                                    }
                                

                                    }
                                

                        if(method.startsWith("PlayingCard::"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.behaviorValue(layer, function_, arg);;
    

                                    }
                                

                        if(behaviorSeparator > 0 && method.endsWith("Id") && (arg.length === 0))
                        
                                    {
                                    
    let behavior: string = method.substring(0, (behaviorSeparator +2 | 0))!;;
    

    let property: string = GDInstructionOperands.term(method.substring((behaviorSeparator +2 | 0)))!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(layer.gdObject, behavior +property);;
    

                                    }
                                

                        if((method === "TweenBehavior::Progress") || (method === "TweenBehavior::this.gdUtil.Progress"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.tweens.progress(layer, this.text(arg), this.state.sceneTime());;
    

                                    }
                                

                        if(("JoystickAngle" === method) || ("JoystickForce" === method) || ("StickAngle" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.joystick(layer, !("JoystickForce" === method));;
    

                                    }
                                

                        if(("StickForce" === method) && jr$has(layer.gdObject, 'StickForceX', 'StickForceY', 'getId', 'getPoint', 'setId', 'setPoint', 'setStickForceX', 'setStickForceY'))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.joystick(layer, false);;
    

                                    }
                                

                        if((method === "PlatformerObject::MaxSpeed") || (method === "PlatformerObject::this.gdUtil.MaxSpeed"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.platforms.maximumSpeed(layer);;
    

                                    }
                                

                        if(method.startsWith("PlatformerObject::"))
                        
                                    {
                                    
    let setting: string = jr$srep(method.substring((behaviorSeparator +2 | 0)), "this.gdUtil.", "")!;;
    



        switch (setting) {
            case "Gravity": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.platforms.gravity$overload1(layer);;
    
}
case "MaxFallingSpeed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.platforms.maxFall$overload1(layer);;
    
}
case "JumpSustainTime": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.platforms.sustain$overload1(layer);;
    
}
case "JumpSpeed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.platforms.jumpSpeed$overload1(layer);;
    
}

        }       
        
    

                                    }
                                

                        if(method.startsWith("PlatformerEvaluator::"))
                        
                                    {
                                    
    let measurement: string = jr$srep(method.substring((behaviorSeparator +2 | 0)), "this.gdUtil.", "")!;;
    

    let jumpSeparator: number = GDInstructionOperands.operator(arg, ",")!;;
    

                        if((measurement === "JumpPeakY") || (measurement === "JumpPeakTime"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.platforms.evaluateJump(layer, measurement, 0, this.number(arg));;
    

                                    }
                                

                        if(jumpSeparator >= 0 && ((measurement === "JumpY") || (measurement === "JumpUpTime") || (measurement === "JumpDownTime")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.platforms.evaluateJump(layer, measurement, this.number(arg.substring(0, jumpSeparator)), this.number(arg.substring((jumpSeparator +1 | 0))));;
    

                                    }
                                

                                    }
                                

                        if(method.endsWith("::CurrentSpeed") || method.endsWith("::this.gdUtil.CurrentSpeed"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.platforms.horizontalSpeed(layer);;
    

                                    }
                                

                        if(method.startsWith("Physics2::") || method.startsWith("Physics2Behavior::"))
                        
                                    {
                                    
    let property: string = jr$srep(method.substring((method.indexOf("::") +2 | 0)), "this.gdUtil.", "")!;;
    

                        if((property === "TimeScale"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.physics()!.timeScale$overload1();;
    

                                    }
                                

                        if(property.includes("Joint") &&  !(property === "JointReactionForce"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.physics()!.jointValue(property, jr$d2i(this.number(arg)));;
    

                                    }
                                

                        if((property === "Mass"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.physics()!.mass(layer);;
    

                                    }
                                

                        if((property === "MassCenterX"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.physics()!.massCenter(layer, true);;
    

                                    }
                                

                        if((property === "MassCenterY"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.physics()!.massCenter(layer, false);;
    

                                    }
                                

                        if((property === "LinearVelocityAngle"))
                        
                                    {
                                    
                        if(!this.state.physics()!.ready())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(Math.atan2(this.state.physics()!.velocity$overload1(layer, false), this.state.physics()!.velocity$overload1(layer, true)));;
    

                                    }
                                

                        if((property === "LinearVelocity") || (property === "LinearVelocityLength"))
                        
                                    {
                                    
                        if(!this.state.physics()!.ready())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.hypot(this.state.physics()!.velocity$overload1(layer, true), this.state.physics()!.velocity$overload1(layer, false));;
    

                                    }
                                

                        if((property === "LinearVelocityX") || (property === "LinearVelocityY"))
                        
                                    {
                                    
                        if(this.state.physics()!.ready())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.physics()!.velocity$overload1(layer, property.endsWith("X"));;
    

                                    }
                                

                                    }
                                

                                    }
                                

                        if(method.endsWith("::JointReactionForce") || method.endsWith("::this.gdUtil.JointReactionForce"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.physics()!.reactionForce(jr$d2i(this.number(arg)));;
    

                                    }
                                

                        if(method.startsWith("RectangleMovement::"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.rectanglePath!.value(jr$srep(method.substring((method.lastIndexOf(':') +1 | 0)), "this.gdUtil.", ""));;
    

                                    }
                                

                        if(method.startsWith("SpeedPathMovement::") && method.endsWith("MovementAngle"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.curves.angle(layer);;
    

                                    }
                                

                        if(method.startsWith("SpeedPathMovement::") && method.endsWith("Speed"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.curves.speed(layer);;
    

                                    }
                                

                        if(("TopDownMovement::Angle" === method) || ("TopDownMovement::this.gdUtil.Angle" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.topDown!.angle(layer);;
    

                                    }
                                

                        if((method === "Territory::Completion") || (method === "Territory::this.gdUtil.Completion"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.completion();;
    

                                    }
                                

                        if(method.startsWith("MarchingSquaresBehavior::"))
                        
                                    {
                                    
    let fieldMethod: string = GDInstructionOperands.term(method.substring((method.indexOf("::") +2 | 0)))!;;
    

                        if(("CellWidth" === fieldMethod))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.cellWidth();;
    

                                    }
                                

                        if(("CellHeight" === fieldMethod))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.cellHeight();;
    

                                    }
                                

                        if(("ContourThreshold" === fieldMethod))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.threshold();;
    

                                    }
                                

                        if(("DimensionX" === fieldMethod))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.columns();;
    

                                    }
                                

                        if(("DimensionY" === fieldMethod))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.rows();;
    

                                    }
                                

                        if(("AreaLeft" === fieldMethod) || ("AreaTop" === fieldMethod))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(("AreaRight" === fieldMethod))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.width();;
    

                                    }
                                

                        if(("AreaBottom" === fieldMethod))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.height();;
    

                                    }
                                

                        if(("NormalX" === fieldMethod) || ("NormalY" === fieldMethod) || ("NormalZ" === fieldMethod))
                        
                                    {
                                    
    let normalSeparator: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.normal(this.number(arg.substring(0, normalSeparator)), this.number(arg.substring((normalSeparator +1 | 0))), fieldMethod[6].charCodeAt(0) -88);;
    

                                    }
                                

                        if(("FieldValue" === fieldMethod))
                        
                                    {
                                    
    let pointComma: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.field.valueAt(this.number(arg.substring(0, pointComma)), this.number(arg.substring((pointComma +1 | 0))));;
    

                                    }
                                

                                    }
                                

                        if(method.includes("::") &&  !method.startsWith("DraggableSliderControl::") &&  !method.startsWith("Physics2::this.gdUtil.LinearVelocity"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.behaviorValue(layer, function_, arg);;
    

                                    }
                                

                        if((method === "Charges") || (method === "this.gdUtil.Charges"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.abilities.charges(this.text(arg));;
    

                                    }
                                

                        if((method === "ForceLength"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.eventForces!.speed(layer);;
    

                                    }
                                

                        if((method === "ForceX") || (method === "ForceY"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.eventForces!.component(layer, (method === "ForceX"), this.state.frameIndex());;
    

                                    }
                                

                        if((method === "ForceAngle"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.eventForces!.angle(layer);;
    

                                    }
                                

                        if((method === "ObjectTimerElapsedTime"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.readObjectTimer(layer, this.text(arg));;
    

                                    }
                                

                        if((method === "AngleToObject"))
                        
                                    {
                                    this.collect(arg.trim(), this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let center: GDObject = this.sourceLayer(this.other)!.gdObject;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(Math.atan2((center.CenterY() -layer.gdObject!.CenterY() | 0), (center.CenterX() -layer.gdObject!.CenterX() | 0)));;
    

                                    }
                                

                        if((method === "AngleToPosition"))
                        
                                    {
                                    
    let angleSeparatorForPoint: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(Math.atan2(this.number(arg.substring((angleSeparatorForPoint +1 | 0))) -layer.gdObject!.CenterY(), this.number(arg.substring(0, angleSeparatorForPoint)) -layer.gdObject!.CenterX()));;
    

                                    }
                                

                        if((method === "VariableChildCount"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variables.count(layer.gdObject, GDInstructionOperands.path(arg));;
    

                                    }
                                

                        if((method === "Sprite"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.getIndexedAnimationInterface()!.getFrame();;
    

                                    }
                                

                        if((method === "XOffset"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.textureOffsetX;
    

                                    }
                                

                        if((method === "YOffset"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.textureOffsetY;
    

                                    }
                                

                        if((method === "ClaimedReward"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(layer.gdObject, "ClaimedAmount");;
    

                                    }
                                

                        if((method === "ActiveSlot"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(layer.gdObject, "ActiveSlotNum");;
    

                                    }
                                

                        if((method === "Variable"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(layer.gdObject, arg);;
    

                                    }
                                

                        if(("Physics2::this.gdUtil.LinearVelocityX" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.isMovingX();;
    

                                    }
                                

                        if(("Physics2::this.gdUtil.LinearVelocityY" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.isMovingY();;
    

                                    }
                                

                        if(("DistanceToPosition" === method))
                        
                                    {
                                    
    let distanceComma: number = GDInstructionOperands.operator(arg, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.hypot(this.number(arg.substring(0, distanceComma)) -layer.gdObject!.CenterX(), this.number(arg.substring((distanceComma +1 | 0))) -layer.gdObject!.CenterY());;
    

                                    }
                                

                        if(("Distance" === method))
                        
                                    {
                                    this.collect(arg, this.other);
    

                        if(this.other.isEmpty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let target: GDObject = this.other.get(0)!.gdObject;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.hypot((target.CenterX() -layer.gdObject!.CenterX() | 0), (target.CenterY() -layer.gdObject!.CenterY() | 0));;
    

                                    }
                                

                        if(("ChosenLevel" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.selector.chosen;
    

                                    }
                                

                        if(("ItemLevel" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.shop.level(this.text(arg));;
    

                                    }
                                

                        if(("Money" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.shop.money$overload1(this.text(arg));;
    

                                    }
                                

                        if(("Scale::Value" === method) || ("Scale::this.gdUtil.Value" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return layer.gdObject!.scaleX;
    

                                    }
                                

                        if(("Value" === method) || ("this.gdUtil.Value" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.panelControls!.get(layer);;
    

                                    }
                                

                        if(("DraggableSliderControl::this.gdUtil.Value" === method) || ("DraggableSliderControl::Value" === method))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(this.state.sliderValues!.getOrDefault(layer, 0.0));
    

                                    }
                                

                        if((("PointX" === method) || ("PointY" === method)) && this.state.hasPhysics() && this.state.physics()!.hasAnchor(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.physics()!.anchorValue(layer, GDInstructionOperands.path(GDInstructionOperands.unquote(arg)), ("PointX" === method));;
    

                                    }
                                

                        if(("PointX" === method) || ("PointY" === method))
                        
                                    {
                                    
    let horizontal: boolean = ("PointX" === method)!;;
    

    let point: string = GDInstructionOperands.path(GDInstructionOperands.unquote(arg))!;;
    

                        if(this.state.hasOffsetOrigin(layer.gdObject, point) &&  !this.state.platforms.usesLayerBounds(layer))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.spriteWorldPoint(layer.gdObject, point, horizontal);;
    

                                    }
                                

    let coordinate: number = this.state.pointOffset(layer, point, (horizontal ? 0 : 1), (horizontal ? this.pointOffsetX : this.pointOffsetY))!;;
    

    let scale: number = (horizontal ? layer.gdObject!.scaleX : layer.gdObject!.scaleY);;
    

    let offset: number = Math.round(jr$fround(Math.abs(scale) *jr$fround(coordinate)))!;;
    

    let dimension: number = (horizontal ? layer.gdObject!.width : layer.gdObject!.height);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ((horizontal ? layer.getXP() : layer.getYP())) +((scale < 0 ? (dimension -offset | 0) : offset)) | 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.expressionProperty(layer.gdObject, method);;
    

                                    }
                                
}

        }       
        
    



                            throw new IllegalArgumentException("Unsupported numeric expression " +expression);
                    

                                    }
                                

                        if(this.arguments.containsKey(expression))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$pd(this.arguments.get(expression)!.toString());;
    

                                    }
                                

                        if(this.state.eventNumbers!.containsKey(expression))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(this.state.eventNumbers!.get(expression));
    

                                    }
                                

    let arrayStart: number = expression.indexOf('[')!;;
    

    let arrayEnd: number = expression.indexOf("].", (arrayStart +1 | 0))!;;
    

                        if(arrayStart > 0 && arrayEnd > arrayStart &&  !this.state.structureStrings!.isEmpty())
                        
                                    {
                                    
    let arrayName: string = GDInstructionOperands.path(expression.substring(0, arrayStart))!;;
    

    let item: number = jr$d2i(this.number(expression.substring((arrayStart +1 | 0), arrayEnd)));;
    

    let key: string = arrayName +'[' +item +expression.substring(arrayEnd);;
    

                        if(this.state.structureStrings!.containsKey(key))
                        
                                    {
                                    
    let valueText: string = this.state.structureStrings!.get(key)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ((valueText.length === 0) ? 0 : jr$pd(valueText));
    

                                    }
                                

                                    }
                                

    let dot: number = expression.indexOf('.')!;;
    

                        if(dot > 0 &&  !expression.startsWith("this."))
                        
                                    {
                                    this.collect(expression.substring(0, dot), this.other);
    

                        if(!this.other.isEmpty())
                        
                                    {
                                    
    let owner: GDObject = this.sourceLayer(this.other)!.gdObject;;
    

    let path: string = expression.substring((dot +1 | 0))!;;
    

    let bracket: number = path.indexOf('[')!;;
    

                        if(bracket > 0 && path.endsWith("]"))
                        
                                    {
                                    
    let fieldName: string = path.substring(0, bracket)!;;
    

                        if(!this.variables.has(owner, fieldName))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let array: any = this.variables.get(owner, fieldName)!;;
    

    let index: number = jr$d2i(this.number(path.substring((bracket +1 | 0), (path.length -1 | 0))));;
    

                        if(!globalThis.Array.isArray(array) || index < 0 || index >= Array.getLength(array))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$pd(Array.get(array, index)!.toString());;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(owner, path);;
    

                                    }
                                

                                    }
                                

    let bracketStart: number = expression.indexOf('[')!;;
    

                        if(bracketStart > 0 && expression.endsWith("]"))
                        
                                    {
                                    
    let container: string = expression.substring(0, bracketStart)!;;
    

    let parent: any = this.scope(container)!;;
    

    let field: string = GDInstructionOperands.path(container)!;;
    

                        if(!this.variables.has(parent, field))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let values: any = this.variables.get(parent, field)!;;
    

                        if(!globalThis.Array.isArray(values) && expression.substring(bracketStart)!.includes("."))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(parent, this.structurePath(expression));;
    

                                    }
                                

    let nested: number = expression.indexOf("][", (bracketStart +1 | 0))!;;
    

                        if(nested > 0 && ((value: any) => globalThis.Array.isArray(value))(values))
                        
                                    {
                                    
    let row: number = jr$d2i(this.number(expression.substring((bracketStart +1 | 0), nested)));;
    

    let col: number = jr$d2i(this.number(expression.substring((nested +2 | 0), (expression.length -1 | 0))));;
    

    let rows: string[][] = values as string[][];;
    

                        if(row < 0 || row >= rows.length || col < 0 || col >= rows[row]!.length)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$pd(rows[row]![col]!);;
    

                                    }
                                

    let index: number = jr$d2i(this.number(expression.substring((bracketStart +1 | 0), (expression.length -1 | 0))));;
    

                        if(!globalThis.Array.isArray(values) || index < 0 || index >= Array.getLength(values))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

    let entry: any = Array.get(values, index)!;;
    

                        if(entry == 
                                    null
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                

                        if(((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(entry))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(entry as Number);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$pd(entry.toString());;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.numericVariable(this.scope(expression), GDInstructionOperands.path(expression));;
    
}


}

