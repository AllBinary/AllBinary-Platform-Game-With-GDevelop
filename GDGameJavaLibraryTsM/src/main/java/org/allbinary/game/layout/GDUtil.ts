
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
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            import { Long } from '../../../../java/lang/Long.js';
        
//import { Date } from '../../../../java/util/Date.js';
//not GWT import const Date

import { GDSceneGlobals } from '../../../../org/allbinary/game/canvas/GDSceneGlobals.js';
//not GWT import const GDSceneGlobals

import { BasicColor } from '../../../../org/allbinary/graphics/color/BasicColor.js';
//not GWT import const BasicColor

import { BasicColorFactory } from '../../../../org/allbinary/graphics/color/BasicColorFactory.js';
//not GWT import const BasicColorFactory

import { GameGlobalsFactory } from '../../../../org/allbinary/canvas/GameGlobalsFactory.js';
//not GWT import const GameGlobalsFactory

import { GDStructure } from '../../../../org/allbinary/game/configuration/persistance/GDStructure.js';
//not GWT import const GDStructure

//not plain js import { MyRandomFactory } 
const MyRandomFactory = globalThis.org.allbinary.game.rand.MyRandomFactory;
type MyRandomFactory<T = any, U = any> = typeof MyRandomFactory extends abstract new (...args: any[]) => infer Instance ? Instance : typeof MyRandomFactory;

import { GameTickDisplayInfoSingleton } from '../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.js';
//not GWT import const GameTickDisplayInfoSingleton

import { SmallIntegerSingletonFactory } from '../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.js';
//not GWT import const SmallIntegerSingletonFactory

//not plain js import { StringMaker } 
const StringMaker = globalThis.org.allbinary.logic.string.StringMaker;
type StringMaker<T = any, U = any> = typeof StringMaker extends abstract new (...args: any[]) => infer Instance ? Instance : typeof StringMaker;

//not plain js import { CommonSeps } 
const CommonSeps = globalThis.org.allbinary.string.CommonSeps;
type CommonSeps<T = any, U = any> = typeof CommonSeps extends abstract new (...args: any[]) => infer Instance ? Instance : typeof CommonSeps;

import { GameTickTimeDelayHelper } from '../../../../org/allbinary/time/GameTickTimeDelayHelper.js';
//not GWT import const GameTickTimeDelayHelper

import { TimeDelayHelper } from '../../../../org/allbinary/time/TimeDelayHelper.js';
//not GWT import const TimeDelayHelper

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
const jr$fround = globalThis.Math.fround;
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$ladd(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a + b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) + jr$big(b)); }
function jr$ldiv(a: any, b: any): any { if (b == 0) jr$zero(); return typeof a === 'number' && typeof b === 'number' ? globalThis.Math.trunc(a / b) + 0 : jr$long(jr$big(a) / jr$big(b)); }
function jr$lmul(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a * b + 0; if (jr$safe(c)) return c; } return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$nfe(a: any): never { const e: any = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null(): never { throw new TypeError('null'); }
function jr$pd(a: any): number { if (a === null || a === undefined) jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m) return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$srep(a: any, b: any, c: any): string { const d = String(b); const e = String(c); return d === '' ? e + a.split('').join(e) + (a === '' ? '' : e) : a.split(d).join(e); }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }

export class GDUtil
            extends Object
         {
        

    private static readonly instance: GDUtil = new GDUtil();

    public static getInstance(): GDUtil{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDUtil.instance;
    
}


    private readonly commonSeps: CommonSeps = CommonSeps.getInstance()!;

    private readonly smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()!;

    private readonly randomFactory: MyRandomFactory = MyRandomFactory.getInstance()!;

    private readonly gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()!;

    private readonly gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()!;

    public readonly globalsGameTickTimeDelayHelper: GameTickTimeDelayHelper = new GameTickTimeDelayHelper(Date.now());

    public TimeDelta(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Number(this.globalsGameTickTimeDelayHelper!.timeDelta) *.001;
    
}


    private adaptResolution: boolean= false;

    private resizeMode: string = "";

    public setAdaptResolution(enabled: boolean, projectWidth: number, projectHeight: number){

                        if(enabled && this.resolutionWidth == 0)
                        
                                    {
                                    this.setResolution(projectWidth, projectHeight);
    

                                    }
                                
this.adaptResolution= enabled;
    
}


    public setResizeMode(mode: string){
this.resizeMode= mode;
    
}


    public mouseInsideCanvas(): boolean{

    let x: number = this.MouseX$overload1()!;;
    

    let y: number = this.MouseY$overload1()!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return x >= 0 && y >= 0 && x < this.ScreenWidth() && y < this.gameTickDisplayInfoSingleton!.getLastHeight();
    
}


    private resolutionWidth: number= 0;

    private resolutionHeight: number= 0;

    public setResolution(width: number, height: number){

                        if(width > 0 && height > 0)
                        
                                    {
                                    this.resolutionWidth= width;
    
this.resolutionHeight= height;
    

                                    }
                                
}


    public resetResolution(){
this.adaptResolution= false;
    
this.resizeMode= "";
    
this.resolutionWidth= 0;
    
this.resolutionHeight= 0;
    
}


    public ScreenWidth(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.gameTickDisplayInfoSingleton!.getLastWidth();;
    
}


    private currentSceneName: string = "";

    public setCurrentSceneName(name: string){
this.currentSceneName= name;
    
}


    public CurrentSceneName(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.currentSceneName;
    
}


    public SceneWindowWidth(): number{

    let physical: number = this.gameTickDisplayInfoSingleton!.getLastWidth()!;;
    

    let other: number = this.gameTickDisplayInfoSingleton!.getLastHeight()!;;
    

                        if(this.adaptResolution && this.resolutionHeight > 0 && physical > 0 && other > 0 && (("adaptWidth" === this.resizeMode) || (("scaleOuter" === this.resizeMode) && jr$lmul(physical, this.resolutionHeight) > jr$lmul(other, this.resolutionWidth))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$ldiv(jr$lmul(this.resolutionHeight, physical), other));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.resolutionWidth > 0 ? this.resolutionWidth : physical);
    
}


    public getWindowHeightScale(designHeight: number): number{

    let height: number = this.gameTickDisplayInfoSingleton!.getLastHeight()!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (height > 0 ? jr$fround((jr$fround(height)) /jr$fround(designHeight)) : 1.0);
    
}


    public SceneWindowHeight(): number{

    let physical: number = this.gameTickDisplayInfoSingleton!.getLastHeight()!;;
    

    let other: number = this.gameTickDisplayInfoSingleton!.getLastWidth()!;;
    

                        if(this.adaptResolution && this.resolutionWidth > 0 && physical > 0 && other > 0 && (("adaptHeight" === this.resizeMode) || (("scaleOuter" === this.resizeMode) && jr$lmul(physical, this.resolutionWidth) > jr$lmul(other, this.resolutionHeight))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$ldiv(jr$lmul(this.resolutionWidth, physical), other));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (this.resolutionHeight > 0 ? this.resolutionHeight : physical);
    
}


    public createTint(argb: number): BasicColor{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return BasicColorFactory.getInstance()!.createInstanceA(argb&-16777216, argb&0xffffff);;
    
}


    public RandomInRange(a: number, b: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.min(a, b) +this.Random$overload1((Math.abs((b -a | 0)) | 0)) | 0;
    
}

CameraBorderLeft(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CameraBorderLeft$overload3(args[0], args[1]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.CameraBorderLeft$overload2(args[0]);
   
    if (args.length === 0) return this.CameraBorderLeft$overload1();
   
   throw new TypeError('No matching overload: CameraBorderLeft'); }
  
    public CameraBorderLeft$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraX$overload2("", 0) -(this.SceneWindowWidth() /2 | 0) | 0;
    
}


    public CameraBorderLeft$overload2(layer: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraBorderLeft$overload3(layer, 0);;
    
}

CameraBorderTop(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CameraBorderTop$overload2(args[0], args[1]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.CameraBorderTop$overload1(args[0]);
   
    if (args.length === 0) return this.CameraBorderTop$overload3();
   
   throw new TypeError('No matching overload: CameraBorderTop'); }
  
    public CameraBorderTop$overload1(layer: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraBorderTop$overload2(layer, 0);;
    
}

CameraBorderBottom(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CameraBorderBottom$overload2(args[0], args[1]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.CameraBorderBottom$overload1(args[0]);
   
    if (args.length === 0) return this.CameraBorderBottom$overload3();
   
   throw new TypeError('No matching overload: CameraBorderBottom'); }
  
    public CameraBorderBottom$overload1(layer: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraBorderBottom$overload2(layer, 0);;
    
}


    public CameraZoom(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current()!.instructions.cameraZoom(layer) : 1.0);
    
}


    public CameraBorderLeft$overload3(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraX$overload2(layer, camera) -(this.SceneWindowWidth() /2 | 0) | 0;
    
}


    public CameraBorderTop$overload2(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraY(layer, camera) -(this.SceneWindowHeight() /2 | 0) | 0;
    
}

CameraBorderRight(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CameraBorderRight$overload1(args[0], args[1]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.CameraBorderRight$overload3(args[0]);
   
    if (args.length === 0) return this.CameraBorderRight$overload2();
   
   throw new TypeError('No matching overload: CameraBorderRight'); }
  
    public CameraBorderRight$overload1(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraBorderLeft$overload3(layer, camera) +this.SceneWindowWidth() | 0;
    
}


    public CameraBorderBottom$overload2(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraBorderTop$overload2(layer, camera) +this.SceneWindowHeight() | 0;
    
}


    public CameraBorderTop$overload3(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraY("", 0) -(this.SceneWindowHeight() /2 | 0) | 0;
    
}


    public CameraBorderRight$overload2(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraBorderLeft$overload1() +this.SceneWindowWidth() | 0;
    
}


    public CameraBorderRight$overload3(layer: string): number{

    let width: number = this.SceneWindowWidth()!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraX$overload2(layer, 0) -(width /2 | 0) +width | 0;
    
}


    public CameraBorderBottom$overload3(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraBorderTop$overload3() +this.SceneWindowHeight() | 0;
    
}

CursorX(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CursorX$overload2(args[0], args[1]);
   
    if (args.length === 0) return this.CursorX$overload1();
   
   throw new TypeError('No matching overload: CursorX'); }
  
    public CursorX$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.MouseX$overload1() +this.CameraBorderLeft$overload1() | 0;
    
}

CursorY(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CursorY$overload2(args[0], args[1]);
   
    if (args.length === 0) return this.CursorY$overload1();
   
   throw new TypeError('No matching overload: CursorY'); }
  
    public CursorY$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.MouseY$overload1() +this.CameraBorderTop$overload3() | 0;
    
}


    public CursorX$overload2(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.MouseX$overload1() +this.CameraBorderLeft$overload3(layer, camera) | 0;
    
}


    public CursorY$overload2(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.MouseY$overload1() +this.CameraBorderTop$overload2(layer, camera) | 0;
    
}

Random(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.Random$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.Random$overload2(args[0]);
   
   throw new TypeError('No matching overload: Random'); }
  
    public Random$overload1(range: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.randomFactory!.getAbsoluteNextInt((range +1 | 0));;
    
}


    public DistanceBetweenPositions(x: number, y: number, otherX: number, otherY: number): number{

    let dx: number = otherX -x;;
    

    let dy: number = otherY -y;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.sqrt(dx *dx +dy *dy);;
    
}


    public lerp(start: number, end: number, fraction: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$d2l(Math.round(start +(end -start) *fraction)));
    
}

RandomWithStep(...args: any[]): any {
   
   
    if (args.length === 3 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1]) && typeof args[2] === 'number' && !Number.isInteger(args[2])) return this.RandomWithStep$overload1(args[0], args[1], args[2]);
   
    if (args.length === 3 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1]) && typeof args[2] === 'number' && Number.isInteger(args[2])) return this.RandomWithStep$overload2(args[0], args[1], args[2]);
   
   throw new TypeError('No matching overload: RandomWithStep'); }
  
    public RandomWithStep$overload1(min: number, max: number, step: number): number{

                        if(max <= min || step <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return min;
    

                                    }
                                

    let intervals: number = (max -min) /step;;
    

    let choices: number = Math.floor(intervals +Math.ulp(intervals)) +1;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.min(max, min +Math.floor(Math.random() *choices) *step);;
    
}


    public RandomWithStep$overload2(min: number, max: number, step: number): number{

                        if(max <= min)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return min;
    

                                    }
                                

    let stride: number = Math.max(1, step)!;;
    

    let choices: number = jr$ladd(jr$ldiv((jr$lsub(max, min)), stride), 1);;
    

                        if(choices <= 2.147483647E9)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$ladd(min, jr$lmul(this.Random$overload1((jr$l2i(choices) -1 | 0)), stride)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$l2i(jr$ladd(min, jr$lmul(jr$d2l(Math.random() *Number(choices)), stride)));
    
}


    public RandomFloat(range: number): number{

                        if(range <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.Random$overload2(range);;
    
}


    public Random$overload2(range: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround((jr$fround(this.randomFactory!.getAbsoluteNextInt(jr$d2i(range *1000)))) /1000);
    
}

RandomFloatInRange(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'number' && typeof args[1] === 'number') return this.RandomFloatInRange$overload1(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'number' && typeof args[1] === 'number') return this.RandomFloatInRange$overload2(args[0], args[1]);
   
   throw new TypeError('No matching overload: RandomFloatInRange'); }
  
    public RandomFloatInRange$overload1(min: number, max: number): number{

    let next: number = (max -min);;
    

    let nextF: number = jr$fround(jr$fround(next) *1000);;
    

    let nextI: number = Math.round(nextF)!;;
    

    let random: number = this.randomFactory!.getAbsoluteNextInt(nextI)!;;
    

    let randomF: number = jr$fround(random);;
    

    let result: number = jr$fround(jr$fround(min) +(jr$fround(randomF /1000)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return result;
    
}


    public RandomFloatInRange$overload2(min: number, max: number): number{

    let nextF: number = jr$fround((jr$fround(max -min)) *1000);;
    

    let nextI: number = Math.round(nextF)!;;
    

    let random: number = this.randomFactory!.getAbsoluteNextInt(nextI)!;;
    

    let randomF: number = jr$fround(random);;
    

    let result: number = jr$fround(min +(jr$fround(randomF /1000)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return result;
    
}

Variable(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.Variable$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.Variable$overload2(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.Variable$overload3(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.Variable$overload4(args[0]);
   
   throw new TypeError('No matching overload: Variable'); }
  
    public Variable$overload1(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public Variable$overload2(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public Variable$overload3(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public Variable$overload4(value: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}

VariableString(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'string') return this.VariableString$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number') return this.VariableString$overload3(args[0]);
   
    if (args.length === 1) return this.VariableString$overload2(args[0]);
   
   throw new TypeError('No matching overload: VariableString'); }
  
    public VariableString$overload1(string: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return string;
    
}


    public VariableString$overload2(anyType: any): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return anyType!.toString();;
    
}


    public VariableString$overload3(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}

VariableChildCount(...args: any[]): any {
   
   
    if (args.length === 1) return this.VariableChildCount$overload1(args[0]);
   
    if (args.length === 1) return this.VariableChildCount$overload2(args[0]);
   
   throw new TypeError('No matching overload: VariableChildCount'); }
  
    public VariableChildCount$overload1(array: string[]): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return array.length;
    
}


    public VariableChildCount$overload2(array: number[]): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return array.length;
    
}

GlobalVariable(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'string') return this.GlobalVariable$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.GlobalVariable$overload2(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.GlobalVariable$overload3(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.GlobalVariable$overload4(args[0]);
   
   throw new TypeError('No matching overload: GlobalVariable'); }
  
    public GlobalVariable$overload1(value: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public GlobalVariable$overload2(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public GlobalVariable$overload3(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public GlobalVariable$overload4(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}

GlobalVariableString(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number') return this.GlobalVariableString$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number') return this.GlobalVariableString$overload2(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.GlobalVariableString$overload3(args[0]);
   
   throw new TypeError('No matching overload: GlobalVariableString'); }
  
    public GlobalVariableString$overload1(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value.toString();;
    
}


    public GlobalVariableString$overload2(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (value).toString();;
    
}


    public GlobalVariableString$overload3(value: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}

GlobalVariableChildCount(...args: any[]): any {
   
   
    if (args.length === 1) return this.GlobalVariableChildCount$overload1(args[0]);
   
    if (args.length === 1) return this.GlobalVariableChildCount$overload2(args[0]);
   
    if (args.length === 1) return this.GlobalVariableChildCount$overload3(args[0]);
   
   throw new TypeError('No matching overload: GlobalVariableChildCount'); }
  
    public GlobalVariableChildCount$overload1(array: string[]): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return array.length;
    
}


    public GlobalVariableChildCount$overload2(array: number[]): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return array.length;
    
}


    public GlobalVariableChildCount$overload3(array: number[]): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return array.length;
    
}

GlobalVarToJSON(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'string') return this.GlobalVarToJSON$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number') return this.GlobalVarToJSON$overload2(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number') return this.GlobalVarToJSON$overload3(args[0]);
   
   throw new TypeError('No matching overload: GlobalVarToJSON'); }
  
    public GlobalVarToJSON$overload1(value: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public GlobalVarToJSON$overload2(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value.toString();;
    
}


    public GlobalVarToJSON$overload3(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (value).toString();;
    
}


    public ToJSONType(value: GDStructure): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value.getJSONType();;
    
}

ToJSON(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'string') return this.ToJSON$overload2(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number') return this.ToJSON$overload3(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number') return this.ToJSON$overload4(args[0]);
   
    if (args.length === 1) return this.ToJSON$overload1(args[0]);
   
   throw new TypeError('No matching overload: ToJSON'); }
  
    public ToJSON$overload1(value: GDStructure): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value.toJSONAsString();;
    
}


    public ToJSON$overload2(value: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public ToJSON$overload3(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value.toString();;
    
}


    public ToJSON$overload4(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (value).toString();;
    
}


    public SceneInstancesCount(size: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return size;
    
}

MouseX(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.MouseX$overload2(args[0], args[1]);
   
    if (args.length === 0) return this.MouseX$overload1();
   
   throw new TypeError('No matching overload: MouseX'); }
  
    public MouseX$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.gameGlobalsFactory!.point.getX();;
    
}

MouseY(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.MouseY$overload2(args[0], args[1]);
   
    if (args.length === 0) return this.MouseY$overload1();
   
   throw new TypeError('No matching overload: MouseY'); }
  
    public MouseY$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.gameGlobalsFactory!.point.getY();;
    
}


    public MouseX$overload2(layer: string, camera: number): number{

    let zoom: number = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current()!.instructions.cameraZoom(layer) : 1.0);;
    

    let offset: number = this.MouseX$overload1() -(this.SceneWindowWidth() /2 | 0) | 0;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraX$overload2(layer, camera) +jr$l2i(jr$d2l(Math.round(offset /zoom))) | 0;
    
}


    public MouseY$overload2(layer: string, camera: number): number{

    let zoom: number = (GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current()!.instructions.cameraZoom(layer) : 1.0);;
    

    let offset: number = this.MouseY$overload1() -(this.SceneWindowHeight() /2 | 0) | 0;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraY(layer, camera) +jr$l2i(jr$d2l(Math.round(offset /zoom))) | 0;
    
}

CameraCenterX(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CameraCenterX$overload3(args[0], args[1]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.CameraCenterX$overload2(args[0]);
   
    if (args.length === 0) return this.CameraCenterX$overload1();
   
   throw new TypeError('No matching overload: CameraCenterX'); }
  
    public CameraCenterX$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraX$overload2("", 0);;
    
}

CameraCenterY(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CameraCenterY$overload3(args[0], args[1]);
   
    if (args.length === 1 && typeof args[0] === 'string') return this.CameraCenterY$overload2(args[0]);
   
    if (args.length === 0) return this.CameraCenterY$overload1();
   
   throw new TypeError('No matching overload: CameraCenterY'); }
  
    public CameraCenterY$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraY("", 0);;
    
}


    public CameraCenterX$overload2(layer: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraX$overload2(layer, 0);;
    
}


    public CameraCenterY$overload2(layer: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraY(layer, 0);;
    
}


    public CameraCenterX$overload3(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraX$overload2(layer, camera);;
    
}


    public CameraCenterY$overload3(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraY(layer, camera);;
    
}

CameraX(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CameraX$overload2(args[0], args[1]);
   
    if (args.length === 0) return this.CameraX$overload1();
   
   throw new TypeError('No matching overload: CameraX'); }
  
    public CameraX$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraX$overload2("", 0);;
    
}


    public CameraX$overload2(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current()!.instructions.cameraLeft(layer) : 0)) +(this.SceneWindowWidth() /2 | 0) | 0;
    
}


    public CameraY(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ((GDSceneGlobals.hasCurrent() ? GDSceneGlobals.current()!.instructions.cameraTop(layer) : 0)) +(this.SceneWindowHeight() /2 | 0) | 0;
    
}

CameraWidth(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CameraWidth$overload2(args[0], args[1]);
   
    if (args.length === 0) return this.CameraWidth$overload1();
   
   throw new TypeError('No matching overload: CameraWidth'); }
  
    public CameraWidth$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraWidth$overload2("", 0);;
    
}

CameraHeight(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'string' && typeof args[1] === 'number') return this.CameraHeight$overload2(args[0], args[1]);
   
    if (args.length === 0) return this.CameraHeight$overload1();
   
   throw new TypeError('No matching overload: CameraHeight'); }
  
    public CameraHeight$overload1(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.CameraHeight$overload2("", 0);;
    
}


    public CameraWidth$overload2(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.SceneWindowWidth();;
    
}


    public CameraHeight$overload2(layer: string, camera: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.SceneWindowHeight();;
    
}


    public TimerElapsedTime(timeDelayHelper: TimeDelayHelper): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$ldiv(timeDelayHelper!.getElapsed(this.globalsGameTickTimeDelayHelper!.lastStartTime), 1000);
    
}


    public GetArgumentAsNumber(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public trunc(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$d2i(value);
    
}

floor(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.floor$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.floor$overload2(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.floor$overload3(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.floor$overload4(args[0]);
   
   throw new TypeError('No matching overload: floor'); }
  
    public floor$overload1(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public floor$overload2(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(Number(value));
    
}


    public floor$overload3(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(Math.floor(value));
    
}


    public floor$overload4(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$d2i(Math.floor(value));
    
}

mod(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1])) return this.mod$overload1(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1])) return this.mod$overload2(args[0], args[1]);
   
   throw new TypeError('No matching overload: mod'); }
  
    public mod$overload1(value: number, mod: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(value % mod);
    
}


    public mod$overload2(value: number, mod: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$rem(value, mod);
    
}


    public XFromAngleAndDistance(degrees: number, distance: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return distance *Math.cos(Math.toRadians(degrees));
    
}


    public YFromAngleAndDistance(degrees: number, distance: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return distance *Math.sin(Math.toRadians(degrees));
    
}


    public AngleDifference(first: number, second: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.IEEEremainder(first -second, 360.0);;
    
}


    public AngleBetweenPositions(x1: number, y1: number, x2: number, y2: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.toDegrees(Math.atan2(y2 -y1, x2 -x1));;
    
}


    public clamp(value: number, minimum: number, maximum: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.min(maximum, Math.max(minimum, value));;
    
}

round(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.round$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.round$overload2(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.round$overload3(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.round$overload4(args[0]);
   
   throw new TypeError('No matching overload: round'); }
  
    public round$overload1(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public round$overload2(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public round$overload3(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$d2l(Math.round(value));
    
}


    public round$overload4(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(Math.round(value));
    
}

abs(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.abs$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.abs$overload2(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.abs$overload3(args[0]);
   
   throw new TypeError('No matching overload: abs'); }
  
    public abs$overload1(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.abs(value) | 0;
    
}


    public abs$overload2(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.abs(value);;
    
}


    public abs$overload3(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.abs(value);;
    
}


    public log2(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.log(value);;
    
}


    public sqrt(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.sqrt(value);;
    
}


    public sin(angle: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.sin(angle);;
    
}


    public cos(angle: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.cos(angle);;
    
}

min(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1])) return this.min$overload1(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1])) return this.min$overload2(args[0], args[1]);
   
   throw new TypeError('No matching overload: min'); }
  
    public min$overload1(first: number, second: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.min(first, second);;
    
}

max(...args: any[]): any {
   
   
    if (args.length === 2 && typeof args[0] === 'number' && !Number.isInteger(args[0]) && typeof args[1] === 'number' && !Number.isInteger(args[1])) return this.max$overload1(args[0], args[1]);
   
    if (args.length === 2 && typeof args[0] === 'number' && Number.isInteger(args[0]) && typeof args[1] === 'number' && Number.isInteger(args[1])) return this.max$overload2(args[0], args[1]);
   
   throw new TypeError('No matching overload: max'); }
  
    public max$overload1(first: number, second: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(first, second);;
    
}


    public min$overload2(min: number, max: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.min(min, max);;
    
}


    public max$overload2(min: number, max: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(min, max);;
    
}


    public ceil(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$d2i(Math.ceil(value));
    
}


    public ToRad(angdeg: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return angdeg;
    
}


    public Time(field: string): number{

    let now: Date = new Date();;
    



        switch (field) {
            case "timestamp": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return now.getTime();;
    
}
case "hour": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return now.getHours();;
    
}
case "min": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return now.getMinutes();;
    
}
case "sec": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return now.getSeconds();;
    
}
case "mday": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return now.getDate();;
    
}
case "mon": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return now.getMonth();;
    
}
case "year": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return now.getYear();;
    
}
case "wday": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return now.getDay();;
    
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


    public TimeFromStart(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$ldiv(this.globalsGameTickTimeDelayHelper!.getTimeFromStart(), 100);
    
}


    public NewLine(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.commonSeps!.NEW_LINE;
    
}


    public LastTouchId(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}


    public LastEndedTouchId(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return 0;
    
}


    public StartedTouchCount(): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDSceneGlobals.current()!.instructions.startedTouches();;
    
}


    public StartedTouchId(index: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDSceneGlobals.current()!.instructions.startedId(index);;
    
}

TouchX(...args: any[]): any {
   
   
    if (args.length === 3 && typeof args[0] === 'number' && typeof args[1] === 'string' && typeof args[2] === 'number') return this.TouchX$overload2(args[0], args[1], args[2]);
   
    if (args.length === 1 && typeof args[0] === 'number') return this.TouchX$overload1(args[0]);
   
   throw new TypeError('No matching overload: TouchX'); }
  
    public TouchX$overload1(touchId: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDSceneGlobals.current()!.instructions.touchCoordinate(touchId, true);;
    
}

TouchY(...args: any[]): any {
   
   
    if (args.length === 3 && typeof args[0] === 'number' && typeof args[1] === 'string' && typeof args[2] === 'number') return this.TouchY$overload2(args[0], args[1], args[2]);
   
    if (args.length === 1 && typeof args[0] === 'number') return this.TouchY$overload1(args[0]);
   
   throw new TypeError('No matching overload: TouchY'); }
  
    public TouchY$overload1(touchId: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDSceneGlobals.current()!.instructions.touchCoordinate(touchId, false);;
    
}


    public TouchX$overload2(touchId: number, name: string, unknown: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.TouchX$overload1(touchId) +GDSceneGlobals.current()!.instructions.cameraLeft(name) | 0;
    
}


    public TouchY$overload2(touchId: number, name: string, unknown: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.TouchY$overload1(touchId) +GDSceneGlobals.current()!.instructions.cameraTop(name) | 0;
    
}


    public ToNumber(string: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround(jr$pd(string));
    
}


    public StrLength(string: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return string.length;;
    
}


    public StrFind(string: string, key: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return string.indexOf(key);;
    
}


    public StrReplaceAll(string: string, find: string, replace: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$srep(string, find, replace);;
    
}


    public SubStr(string: string, startIndex: number, endIndex: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return string.substring(startIndex, endIndex);;
    
}

ToString(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'string') return this.ToString$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.ToString$overload2(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.ToString$overload3(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.ToString$overload4(args[0]);
   
   throw new TypeError('No matching overload: ToString'); }
  
    public ToString$overload1(value: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


    public ToString$overload2(value: number): string{

                        if(this.abs$overload1(value) > 499)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value.toString();;
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.smallIntegerSingletonFactory!.getString(value);;
    

                        }
                            
}


    public ToString$overload3(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (value).toString();;
    
}

LargeNumberToString(...args: any[]): any {
   
   
    if (args.length === 1 && typeof args[0] === 'number' && Number.isInteger(args[0])) return this.LargeNumberToString$overload1(args[0]);
   
    if (args.length === 1 && typeof args[0] === 'number' && !Number.isInteger(args[0])) return this.LargeNumberToString$overload2(args[0]);
   
   throw new TypeError('No matching overload: LargeNumberToString'); }
  
    public LargeNumberToString$overload1(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (value).toString();;
    
}


    public LargeNumberToString$overload2(value: number): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (jr$d2l(value)).toString();;
    
}


    private readonly fStringMaker: StringMaker = new StringMaker();

    public ToString$overload4(value: number): string{
this.fStringMaker!.delete(0, this.fStringMaker!.length());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.fStringMaker!.appendfloat(value)!.toString();;
    
}


    public ToNotString(value: number): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value;
    
}


}

