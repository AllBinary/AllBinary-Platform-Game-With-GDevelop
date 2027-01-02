
        /* Generated Code Do Not Modify */

        


            import { Exception } from '../../../../java/lang/Exception.js';
        
            //not plain js import { UnsupportedOperationException }
            const UnsupportedOperationException = (globalThis.java?.lang?.UnsupportedOperationException ?? class extends Error { override name = 'java.lang.UnsupportedOperationException'; }) as any;
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
        
            import { System } from '../../../../java/lang/System.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
            import { Integer } from '../../../../java/lang/Integer.js';
        
            import { StringBuilder } from '../../../../java/lang/StringBuilder.js';
        
            //import { Double } from '../../../../java/lang/Double.js';
            const Double = (globalThis.java?.lang?.Double ?? class {}) as typeof globalThis.java.lang.Double;
        
import { Array } from '../../../../java/lang/reflect/Array.js';
//not GWT import const Array

import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { Arrays } from '../../../../java/util/Arrays.js';
//not GWT import const Arrays

import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { Map } from '../../../../java/util/Map.js';
//not GWT import const Map

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDRichText } from '../../../../org/allbinary/game/layer/GDRichText.js';
//not GWT import const GDRichText

import { GDPrimitiveDrawing } from '../../../../org/allbinary/game/layer/GDPrimitiveDrawing.js';
//not GWT import const GDPrimitiveDrawing

import { BasicColorFactory } from '../../../../org/allbinary/graphics/color/BasicColorFactory.js';
//not GWT import const BasicColorFactory

import { GDNode } from '../../../../org/allbinary/game/layout/GDNode.js';
//not GWT import const GDNode

//not plain js import { BasicArrayList } 
const BasicArrayList = globalThis.org.allbinary.util.BasicArrayList;
type BasicArrayList<T = any, U = any> = typeof BasicArrayList extends abstract new (...args: any[]) => infer Instance ? Instance : typeof BasicArrayList;

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDGlobals } from './GDGlobals.js';
//sameFolderImports - not GWT import - same folder const GDGlobals
//import { Frame } from './Frame.js';
//sameFolderImports - not GWT import - same folder const Frame
import { GDSceneGlobals } from './GDSceneGlobals.js';
//sameFolderImports - not GWT import - same folder const GDSceneGlobals
import { Entry } from './Entry.js';
//sameFolderImports - not GWT import - same folder const Entry
import { GDInstruction } from './GDInstruction.js';
//sameFolderImports - not GWT import - same folder const GDInstruction
import { GDExtensionObjectList } from './GDExtensionObjectList.js';
//sameFolderImports - not GWT import - same folder const GDExtensionObjectList
import { GDInstructionVariables } from './GDInstructionVariables.js';
//sameFolderImports - not GWT import - same folder const GDInstructionVariables
import { GDInstructionOperands } from './GDInstructionOperands.js';
//sameFolderImports - not GWT import - same folder const GDInstructionOperands
import { GDShadowClones } from './GDShadowClones.js';
//sameFolderImports - not GWT import - same folder const GDShadowClones

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$d2i(a: number): number { return a > -2147483649 && a < 2147483648 ? a | 0 : a !== a ? 0 : a > 0 ? 2147483647 : -2147483648; }
function jr$d2l(a: number): any { return jr$safe(a) ? globalThis.Math.trunc(a) + 0 : a !== a ? 0 : a >= 9223372036854775807 ? jr$big('9223372036854775807') : a <= -9223372036854775808 ? jr$big('-9223372036854775808') : jr$big(globalThis.Math.trunc(a)); }
function jr$eq(a: any, b: any): boolean { if (a === null || a === undefined) jr$null(); if (typeof a === 'object') return typeof a.equals === 'function' ? a.equals(b) : a === b; return a === b || typeof a === 'number' && b !== null && typeof b === 'object' && typeof b.intValue === 'function' && b.intValue() === a; }
function jr$l2i(a: any): number { return typeof a === 'number' ? a | 0 : Number((globalThis as any).BigInt.asIntN(32, a)); }
function jr$nfe(a: any): never { const e: any = new Error(a === null || a === undefined ? 'Cannot parse null string' : a === '' ? 'empty String' : 'For input string: "' + a + '"'); e.name = 'java.lang.NumberFormatException'; throw e; }
function jr$null(): never { throw new TypeError('null'); }
function jr$num(a: any): any { return typeof a !== 'object' && a !== undefined ? a : a == null ? jr$null() : a.doubleValue ? a.doubleValue() : a.longValue ? a.longValue() : a.valueOf(); }
function jr$pd(a: any): number { if (a === null || a === undefined) jr$null(); const m = /^([+-]?(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fFdD]?$/.exec(a.trim()); if (m) return Number(m[1]); const b = a.trim(); return /^[+-]?NaN$/.test(b) ? NaN : /^[+-]?Infinity$/.test(b) ? Number(b) : jr$nfe(b); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$scmp(a: any, b: any): number { const size = globalThis.Math.min(a.length, b.length); for (let i = 0; i < size; i++) { const c = a.charCodeAt(i) - b.charCodeAt(i); if (c !== 0) return c; } return a.length - b.length; }
function jr$seqi(a: any, b: any): boolean { return b != null && a.length === b.length && (a === b || a.toUpperCase().toLowerCase() === b.toUpperCase().toLowerCase()); }
function jr$srep(a: any, b: any, c: any): string { const d = String(b); const e = String(c); return d === '' ? e + a.split('').join(e) + (a === '' ? '' : e) : a.split(d).join(e); }
// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
export class GDExtensionExpression extends GDNode {
        

//inner= member=true isStatic=static
static Frame = class Frame extends GDInstructionOperands {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly groups: HashMap<string, ArrayList> = new HashMap();

    private readonly factories: HashMap<string, GDExtensionObjectList> = new HashMap();

    private iterationCount: number= 0;

    public canContinue(): boolean{

                        if((this.iterationCount= this.iterationCount +1 | 0) > 1000000)
                        
                                    {
                                    


                            throw new IllegalStateException("Extension loop did not finish");
                    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


                //@Throws(Exception.constructor)
            
    public repetitions(expression: string): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(0, jr$d2i(this.number(expression)));;
    
}


                //@Throws(Exception.constructor)
            
    indexedPath(path: string): string{

    let start: number = path.indexOf('[')!;;
    

                        if(start < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return path;
    

                                    }
                                

    let result: StringBuilder = new StringBuilder(path.substring(0, start));;
    

        while(start >= 0)
        {

    let end: number = path.indexOf(']', (start +1 | 0))!;;
    

                        if(end < 0)
                        
                                    {
                                    


                            throw new IllegalArgumentException(path);
                    

                                    }
                                

    let key: string = path.substring((start +1 | 0), end)!;;
    

                        if(key.includes("GetArgumentAsString("))
                        
                                    {
                                    result.append('.')!.append(this.text(key));
    

                                    }
                                
                             else 
                        if(((value: any) => typeof value === 'string' || value instanceof String)(this.arguments.get(key)))
                        
                                    {
                                    result.append('.')!.append(this.arguments.get(key));
    

                                    }
                                
                        else {
                            result.append('.')!.append(jr$d2i(this.number(key)));
    

                        }
                            
start= path.indexOf('[', (end +1 | 0));
    
result.append(path, (end +1 | 0), (start < 0 ? path.length : start));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return result.toString();;
    
}


    private result: number= 0.0;

    private returned: any = 0;

    private hasReturn: boolean= false;

    private receiverDeleted: boolean= false;

    private readonly registry: any;

 constructor (scene: GDSceneGlobals, game: GDGlobals, registry: any){
            super(scene, game);
                    

                            //For kotlin this is before the body of the constructor.
                    
this.registry= registry;
    
}


    bind(name: string, value: any){

    let layers: ArrayList<GDGameLayer> = new ArrayList();;
    

                        if(value instanceof GDExtensionObjectList)
                        
                                    {
                                    
    let factory: GDExtensionObjectList = value as GDExtensionObjectList;;
    
this.factories.put(name, factory);
    
this.bind(name, factory.instances);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(value instanceof BasicArrayList)
                        
                                    {
                                    
    let group: BasicArrayList = value as BasicArrayList;;
    




                        for (
    let i: number = 0;i < group.size(); i++)
        {
layers.add(group.get(i) as GDGameLayer);
    
}


                                    }
                                
                             else 
                        if(((value: any) => globalThis.Array.isArray(value))(value))
                        
                                    {
                                    
                        for (const layer of value as GDGameLayer[])
        {

                        if(layer != 
                                    null
                                )
                        
                                    {
                                    layers.add(layer);
    

                                    }
                                
}


                                    }
                                
                             else 
                        if(value instanceof GDGameLayer)
                        
                                    {
                                    layers.add(value as GDGameLayer);
    

                                    }
                                
                        else {
                            this.arguments.put(name, value);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                        }
                            
this.groups.put(name, layers);
    

                        if(!layers.isEmpty())
                        
                                    {
                                    this.select(name, layers.get(0));
    

                                    }
                                
}


    public layers(name: string): ArrayList<GDGameLayer>{

                        if(!this.groups.containsKey(name))
                        
                                    {
                                    


                            throw new IllegalArgumentException("No object argument " +name);
                    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.groups.get(name);;
    
}


    public snapshot(name: string): ArrayList<GDGameLayer>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new ArrayList(this.layers(name));
    
}


    public select(name: string, layer: GDGameLayer){
this.arguments.put(name, layer);
    
}


                //@Throws(Exception.constructor)
            
    collect(name: string, list: ArrayList<GDGameLayer>){

                        if(this.groups.containsKey(name))
                        
                                    {
                                    list.clear();
    

                        if(this.arguments.get(name) instanceof GDGameLayer)
                        
                                    {
                                    list.add(this.arguments.get(name) as GDGameLayer);
    

                                    }
                                

                                    }
                                
                        else {
                            super.collect(name, list);
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    countInstances(name: string, picked: boolean): number{

                        if(this.groups.containsKey(name))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.groups.get(name)!.size();;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return super.countInstances(name, picked);;
    
}


                //@Throws(Exception.constructor)
            
    public childKeys(source: string): ArrayList<string>{

    let keys: ArrayList<string> = new ArrayList();;
    

    let container: any = this.variables.get(this.scene, source)!;;
    

                        if(container instanceof Map)
                        
                                    {
                                    
                        for (const key of (container as Map<any, any>).keySet())
        {
keys.add(String(key));
    
}


                                    }
                                
                             else 
                        if(globalThis.Array.isArray(container))
                        
                                    {
                                    



                        for (
    let i: number = 0;i < Array.getLength(container); i++)
        {
keys.add(i.toString());
    
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return keys;
    
}


                //@Throws(Exception.constructor)
            
    public bindChild(source: string, key: string, keyName: string, valueName: string){

    let container: any = this.variables.get(this.scene, source)!;;
    

    let child: any = (container instanceof Map ? (container as Map<any, any>).get(key) : Array.get(container, Integer.parseInt(key)));;
    

                        if(!(keyName.length === 0))
                        
                                    {
                                    this.arguments.put(keyName, key);
    

                                    }
                                

                        if(!(valueName.length === 0))
                        
                                    {
                                    this.arguments.put(valueName, child);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    public animateClones(){

    let source: GDGameLayer = this.target("Object")!;;
    

                        if(source.isDestroyed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let shadows: GDShadowClones = this.state.shadows.get(source)!;;
    

                        if(shadows == 
                                    null
                                )
                        
                                    {
                                    shadows= new GDShadowClones(source);
    
this.state.shadows.put(source, shadows);
    

                                    }
                                
shadows.animate(this.state, this.factories.get("Clone"), jr$d2i(this.number("ClonesCount")), jr$d2i(this.number("FramesGap")), this.number("OpacityStart"), this.number("OpacityEnd"), this.number("ScaleEnd"), jr$eq(true, this.behaviorField("MatchScaleX")), jr$eq(true, this.behaviorField("MatchScaleY")), jr$eq(true, this.behaviorField("MatchAngle")), jr$eq(true, this.behaviorField("MatchAnimation")), jr$eq(true, this.behaviorField("MatchAnimationFrame")), jr$eq(true, this.behaviorField("MatchHorizontalFlip")), jr$eq(true, this.behaviorField("MatchVerticalFlip")));
    
}


                //@Throws(Exception.constructor)
            
    public snapPointyGrid(){

    let width: number = this.number("CellWidth")!;;
    

    let height: number = this.number("CellHeight")!;;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let offsetX: number = this.number("OffsetX")!;;
    

    let offsetY: number = this.number("OffsetY")!;;
    

                        for (const layer of this.layers("Object"))
        {

    let z: number = (layer.gdObject!.Y() -offsetY) *4 /(3 *height);;
    

    let x: number = (layer.gdObject!.X() -offsetX) /width -0.5 *z;;
    

    let y: number =  -x -z;;
    

    let column: number = Math.floor(x +0.5)!;;
    

    let row: number = Math.floor(z +0.5)!;;
    

    let diagonal: number = Math.floor(y +0.5)!;;
    

    let dx: number = Math.abs(column -x)!;;
    

    let dy: number = Math.abs(diagonal -y)!;;
    

    let dz: number = Math.abs(row -z)!;;
    

                        if(dx > dy && dx > dz)
                        
                                    {
                                    column=  -diagonal -row;
    

                                    }
                                
                             else 
                        if(dy <= dz)
                        
                                    {
                                    row=  -column -diagonal;
    

                                    }
                                

    let px: number = jr$l2i(jr$d2l(Math.round((column +row *0.5) *width +offsetX)));;
    

    let py: number = jr$l2i(jr$d2l(Math.round(row *0.75 *height +offsetY)));;
    
layer.setPosition(px, py, layer.getZP());
    
layer.updateGDObject(0);
    
}

}


    public setNoiseFrequency(){

    let name: string = this.extension +"/" +this.arguments.get("Name");;
    
this.state.noiseFrequencies!.put(name, jr$pd(String(this.arguments.get("Frequency"))));
    
}


    public readNoiseFrequency(){

    let name: string = this.extension +"/" +this.arguments.get("Name");;
    
this.result= jr$num(this.state.noiseFrequencies!.getOrDefault(name, 0.0));
    
}

assign(...args: any[]): any {
   
   
    if (args.length === 3 && typeof args[0] === 'string' && typeof args[1] === 'string' && typeof args[2] === 'string') return this.assign$overload1(args[0], args[1], args[2]);
   
    if (args.length === 4 && typeof args[1] === 'string' && typeof args[2] === 'string' && typeof args[3] === 'string') return this.assign$overload2(args[0], args[1], args[2], args[3]);
   
   throw new TypeError('No matching overload: assign'); }
  
                //@Throws(Exception.constructor)
            
    public assign$overload1(path: string, op: string, source: string){
this.assign$overload2(this.scene, this.indexedPath(path), op, source);
    
}


                //@Throws(Exception.constructor)
            
    assign$overload2(owner: any, path: string, op: string, source: string){

    let right: number = this.number(source)!;;
    

                        if(("=" === op))
                        
                                    {
                                    this.variables.set(owner, path, right);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let left: number = (this.variables.has(owner, path) ? jr$num(this.variables.get(owner, path) as Number) : 0);;
    



        switch (op) {
            case "+": {this.variables.set(owner, path, left +right);
    
break;

                    
}
case "-": {this.variables.set(owner, path, left -right);
    
break;

                    
}
case "*": {this.variables.set(owner, path, left *right);
    
break;

                    
}
case "/": {this.variables.set(owner, path, left /right);
    
break;

                    
}
default: {


                            throw new IllegalArgumentException("Assignment " +op);
                    
}

        }       
        
    
}


                //@Throws(Exception.constructor)
            
    public firstStep(event: string): boolean{

    let layer: GDGameLayer = this.target("Object")!;;
    

    let key: string = this.propertyPath(String(this.arguments.get("Behavior")), "firstStep" +event)!;;
    

                        if(this.variables.has(layer.gdObject, key))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
this.variables.set(layer.gdObject, key, true);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


                //@Throws(Exception.constructor)
            
    timerSeconds(params: string[]): number{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.objectSeconds(this.target(params[0]!), this.text(params[1]!));;
    
}


                //@Throws(Exception.constructor)
            
    dispatch(type: string, parameters: string[]): any{

    let function_: GDNode = this.game.extensionNode(jr$srep(type, "::", "__") +"GDNode", this.registry)!;;
    

    let callerSlot: boolean = function_ instanceof GDExtensionExpression && type.indexOf("::") == type.lastIndexOf("::") && parameters.length > (function_ as GDExtensionExpression).names.length && this.arguments.get(parameters[0]!) instanceof GDGameLayer;;
    

    let start: number = (parameters.length > 0 && ((parameters[0].length === 0) || callerSlot) ? 1 : 0);;
    

    let args: any[] = new globalThis.Array((parameters.length +1 | 0)).fill(null);;
    




                        for (
    let i: number = start;i < parameters.length; i++)
        {

    let token: string = parameters[i]!;;
    

    let dot: number = token.indexOf('.')!;;
    

                        if(this.factories.containsKey(token))
                        
                                    {
                                    args[i -start +1]= this.factories.get(token);
    

                                    }
                                
                             else 
                        if(dot > 0 && this.arguments.get(token.substring(0, dot)) instanceof Map)
                        
                                    {
                                    args[i -start +1]= this.variables.get(this.arguments.get(token.substring(0, dot)), token.substring((dot +1 | 0)));
    

                                    }
                                
                             else 
                        if(this.arguments.containsKey(token))
                        
                                    {
                                    args[i -start +1]= this.arguments.get(token);
    

                                    }
                                
                             else 
                        if(function_ instanceof GDExtensionExpression && (function_ as GDExtensionExpression).numericParameter((i -start +1 | 0)) &&  !(token.length === 0))
                        
                                    {
                                    args[i -start +1]= this.number(token);
    

                                    }
                                
                             else 
                        if(token.includes("::"))
                        
                                    {
                                    args[i -start +1]= this.property(jr$srep(token, "::this.gdUtil.", "::"));
    

                                    }
                                
                        else {
                            args[i -start +1]= this.text(token);
    

                        }
                            
}


                        if(function_ instanceof GDExtensionExpression)
                        
                                    {
                                    
    let action: GDExtensionExpression = function_ as GDExtensionExpression;;
    

    let getterName: string = action.operatorGetter()!;;
    

                        if(!(getterName.length === 0) && args.length > 2 && parameters.length >= (start +2 | 0))
                        
                                    {
                                    
    let operator: string = parameters[start]!;;
    

    let operand: number = this.number(parameters[start +1]!)!;;
    

    let target: number = action.names.length -1;;
    
System.arraycopy(args, 3, args, 1, (target -1 | 0));
    

    let value: number = operand;;
    

                        if(!("=" === operator))
                        
                                    {
                                    
    let getter: GDNode = this.game.extensionNode(getterName, this.registry)!;;
    
getter.processExtensionParams(args, new globalThis.Array(args.length).fill(0), new globalThis.Array(args.length).fill(0), new globalThis.Array(args.length).fill(0));
    

    let previous: number = jr$num(getter.getReturnValue() as Number);;
    



        switch (operator) {
            case "+": {value= previous +operand;
    
break;

                    
}
case "-": {value= previous -operand;
    
break;

                    
}
case "*": {value= previous *operand;
    
break;

                    
}
case "/": {value= previous /operand;
    
break;

                    
}
default: {


                            throw new IllegalArgumentException("Unsupported operator " +operator);
                    
}

        }       
        
    

                                    }
                                
args[target]= value;
    

                                    }
                                

                                    }
                                
function_.processExtensionParams(args, new globalThis.Array(args.length).fill(0), new globalThis.Array(args.length).fill(0), new globalThis.Array(args.length).fill(0));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return function_.getReturnValue();;
    
}


                //@Throws(Exception.constructor)
            
    public condition(type: string, inverted: boolean, parameters: string[]): boolean{

                        if(this.receiverDeleted)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

                        if(type.startsWith("PlayingCard::PlayingCard::Check"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.checkCard(this.target(parameters[0]!), type, String(this.arguments.getOrDefault(parameters[1]!, parameters[1]!)), parameters[2]!);
    

                                    }
                                

                        if(("GlobalVolume" === type))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(this.game.masterVolume(), parameters[1]!, this.number(parameters[2]!));
    

                                    }
                                

                        if(("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" === type) || ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" === type))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.justSwitched(this.target(parameters[0]!), type.endsWith("BeenChecked"));
    

                                    }
                                

                        if(("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" === type))
                        
                                    {
                                    
    let button: GDGameLayer = this.target(parameters[0]!)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (button.isVisible() && this.state.hovered(button, this.util.MouseX$overload1(), this.util.MouseY$overload1()));
    

                                    }
                                

                        if(("ObjectTimer" === type))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (this.timerSeconds(parameters) > this.number(parameters[2]!));
    

                                    }
                                

                        if(("CompareObjectTimer" === type))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(this.timerSeconds(parameters), parameters[2]!, this.number(parameters[3]!));
    

                                    }
                                



        switch (type) {
            case "VarGlobal": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(this.numericVariable(this.game, this.indexedPath(parameters[0]!)), parameters[1]!, this.number(parameters[2]!));
    
}
case "NumberVariable":  case "BuiltinCommonInstructions::CompareNumbers": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(this.number(parameters[0]!), parameters[1]!, this.number(parameters[2]!));
    
}
case "BehaviorActivated": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.enabled(this.target(parameters[0]!), String(this.arguments.getOrDefault(parameters[1]!, parameters[1]!)));
    
}
case "Speed":  case "Vitesse": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(this.state.eventForces!.speed(this.target(parameters[0]!)), parameters[1]!, this.number(parameters[2]!));
    
}
case "MouseButtonPressed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.pointerDown$overload2();
    
}
case "IsCursorOnObject": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.hovered(this.target(parameters[0]!), this.util.MouseX$overload1(), this.util.MouseY$overload1());
    
}
case "CompareObjectText":  case "TextObject::String": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(jr$scmp(this.target(parameters[0]!)!.Text(), this.text(parameters[2]!)), parameters[1]!, 0);
    
}
case "VarObjet": {
    let layer: GDGameLayer = this.target(parameters[0]!)!;;
    

    let path: string = this.indexedPath(parameters[1]!)!;;
    

    let current: any = (this.variables.has(layer.gdObject, path) ? this.variables.get(layer.gdObject, path) : 0);;
    

    let numericText: string = String(current).trim()!;;
    

    var number: number = ((numericText.length === 0) ? 0 : jr$pd(numericText));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(number, parameters[2]!, this.number(parameters[3]!));
    
}
case "VariableChildExists2": {
                        if(this.arguments.containsKey(parameters[0]!))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.variables.has(this.arguments.get(parameters[0]!), this.text(parameters[1]!));
    

                                    }
                                
break;

                    
}
case "BooleanVariable": {
                        if(parameters[0]!.includes("["))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (jr$eq(true, this.variables.get(this.scene, this.indexedPath(parameters[0]!))) == this.truth(parameters[1]!));
    

                                    }
                                

                        if(this.arguments.containsKey(parameters[0]!))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (this.truth(String(this.arguments.get(parameters[0]!))) == this.truth(parameters[1]!));
    

                                    }
                                

                        if(this.hasBehaviorField(parameters[0]!))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (jr$eq(true, this.behaviorField(parameters[0]!)) == this.truth(parameters[1]!));
    

                                    }
                                
break;

                    
}
case "StringVariable": {
                        if(this.arguments.containsKey(parameters[0]!) || this.hasBehaviorField(parameters[0]!))
                        
                                    {
                                    
    let source: any = (this.arguments.containsKey(parameters[0]!) ? this.arguments.get(parameters[0]!) : this.behaviorField(parameters[0]!));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(jr$scmp(String(source), this.text(parameters[2]!)), parameters[1]!, 0);
    

                                    }
                                
break;

                    
}
case "CompareArgumentAsString": {
    let argument: string = String(this.arguments.getOrDefault(this.text(parameters[0]!), ""));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(jr$scmp(argument, this.text(parameters[2]!)), parameters[1]!, 0);
    
}
case "TiledSpriteObject::Opacity": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(this.target(parameters[0]!)!.gdObject!.opacity, parameters[1]!, this.number(parameters[2]!));
    
}
case "SceneVariableAsBoolean": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (jr$eq(true, this.variables.get(this.scene, parameters[0]!)) == this.truth(parameters[1]!));
    
}
case "DepartScene": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.sceneStarted;
    
}
case "KeyFromTextPressed": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.held(this.text(parameters[1]!));
    
}
case "KeyFromTextReleased": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.justReleased(this.text(parameters[1]!));
    
}
case "CollisionNP": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.collides(parameters[0]!, parameters[1]!);
    
}
case "FlippableCapability::FlippableBehavior::FlippedY":  case "FlippedY": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (this.target(parameters[0]!)!.gdObject!.scaleY < 0);
    
}
case "FlippableCapability::FlippableBehavior::FlippedX":  case "FlippedX": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (this.target(parameters[0]!)!.gdObject!.scaleX < 0);
    
}
case "Distance": {
    let dx: number = this.number(parameters[0] +".CenterX()") -this.number(parameters[1] +".CenterX()");;
    

    let dy: number = this.number(parameters[0] +".CenterY()") -this.number(parameters[1] +".CenterY()");;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (Math.hypot(dx, dy) <= this.number(parameters[2]!));
    
}
case "ObjectVariableAsBoolean": {
    let flag: any = this.variables.get(this.target(parameters[0]!)!.gdObject, parameters[1]!)!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (jr$eq(true, flag) == this.truth(parameters[2]!));
    
}
case "PosX":  case "PosY": {
    let position: number = this.number(parameters[0] +"." +type.substring(3) +"()")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(position, parameters[1]!, this.number(parameters[2]!));
    
}
case "BoundingBoxCenterX":  case "BoundingBoxLeft":  case "BoundingBoxRight":  case "BoundingBoxCenterY":  case "BoundingBoxTop":  case "BoundingBoxBottom": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(GDInstructionOperands.property(this.target(parameters[0]!)!.gdObject, type), parameters[1]!, this.number(parameters[2]!));
    
}
case "PickedInstancesCount": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(this.layers(parameters[0]!)!.size(), parameters[1]!, this.number(parameters[2]!));
    
}
case "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.scene.instructions.platforms.moving(this.target(parameters[0]!));
    
}
case "PlatformBehavior::CanJump": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.platforms.canJump(this.target(parameters[0]!));
    
}
case "PlatformBehavior::IsJumping": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.platforms.jumping(this.target(parameters[0]!));
    
}
case "GetArgumentAsBoolean": {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.truth(String(this.arguments.get(GDInstructionOperands.unquote(parameters[0]!))));
    
}
default: {break;

                    
}

        }       
        
    

                        if((type === "LayerVisible"))
                        
                                    {
                                    
    let layer: GDGameLayer = this.target("Object")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != (layer.isVisible() && (layer.gdObject!.gdLayerName === this.text(parameters[1]!)));
    

                                    }
                                

                        if((type === "Visible"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.target(parameters[0]!)!.isVisible();
    

                                    }
                                

                        if((type === "SourisX") || (type === "SourisY"))
                        
                                    {
                                    
    let layer: string = this.text(parameters[3]!)!;;
    

    let coordinate: number = ((type === "SourisX") ? (this.util.MouseX$overload1() +this.state.cameraLeft(layer) | 0) : (this.util.MouseY$overload1() +this.state.cameraTop(layer) | 0));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(coordinate, parameters[1]!, this.number(parameters[2]!));
    

                                    }
                                

                        if((type === "SourisBouton"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != this.state.touchStarted;
    

                                    }
                                

                        if((type === "Egal"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(this.number(parameters[0]!), parameters[1]!, this.number(parameters[2]!));
    

                                    }
                                

    let property: number = type.lastIndexOf("::Property")!;;
    

                        if(property > 0)
                        
                                    {
                                    
    let name: string = this.propertyPath(String(this.arguments.get(parameters[1]!)), type.substring((property +10 | 0)))!;;
    

    let value: any = this.variables.get(this.target(parameters[0]!)!.gdObject, name)!;;
    

                        if(parameters.length == 2)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != jr$eq(true, value);
    

                                    }
                                

                        if(((value: any) => typeof value === 'string' || value instanceof String)(value))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(jr$scmp((value as string), this.text(parameters[3]!)), parameters[2]!, 0);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(jr$num(value as Number), parameters[2]!, this.number(parameters[3]!));
    

                                    }
                                

                        if(type.startsWith(this.extension +"::"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != jr$eq(true, this.dispatch(type, parameters));
    

                                    }
                                

                        if(("VarScene" === type))
                        
                                    {
                                    
                        if(parameters[0]!.endsWith("]"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(this.number(parameters[0]!), parameters[1]!, this.number(parameters[2]!));
    

                                    }
                                

    let path: string = this.indexedPath(parameters[0]!)!;;
    

    let left: any = (this.variables.has(this.scene, path) ? this.variables.get(this.scene, path) : 0);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(jr$num(left as Number), parameters[1]!, this.number(parameters[2]!));
    

                                    }
                                

                        if(("Angle" === type))
                        
                                    {
                                    
    let layer: GDGameLayer = this.arguments.get(parameters[0]!) as GDGameLayer;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return inverted != GDInstructionOperands.compare(layer.gdObject!.Angle$overload2(), parameters[1]!, this.number(parameters[2]!));
    

                                    }
                                

    let instruction: GDInstruction = new GDInstruction(this.scene, this.game, [], type, inverted, parameters);;
    
instruction.arguments.putAll(this.arguments);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return instruction.execute$overload1();;
    
}


    truth(value: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$seqi("true", value) || jr$seqi("yes", value) || ("1" === value);
    
}


    overlap(a: GDGameLayer, b: GDGameLayer): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return a != b && a.gdObject!.X() < b.gdObject!.X2() && a.gdObject!.X2() > b.gdObject!.X() && a.gdObject!.Y() < b.gdObject!.Y2() && a.gdObject!.Y2() > b.gdObject!.Y();
    
}


    collides(first: string, second: string): boolean{

                        if(!this.arguments.containsKey(first))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                

    let a: GDGameLayer = this.target(first)!;;
    

                        for (const b of this.layers(second))
        {

                        if(this.overlap(a, b))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    separate(a: GDGameLayer, b: GDGameLayer){

                        if(!this.overlap(a, b))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let left: number = b.gdObject!.X() -a.gdObject!.X2() | 0;;
    

    let right: number = b.gdObject!.X2() -a.gdObject!.X() | 0;;
    

    let top: number = b.gdObject!.Y() -a.gdObject!.Y2() | 0;;
    

    let bottom: number = b.gdObject!.Y2() -a.gdObject!.Y() | 0;;
    

    let dx: number = ((Math.abs(left) | 0) < (Math.abs(right) | 0) ? left : right);;
    

    let dy: number = ((Math.abs(top) | 0) < (Math.abs(bottom) | 0) ? top : bottom);;
    

    let horizontal: boolean = (Math.abs(dx) | 0) < (Math.abs(dy) | 0);;
    
a.setPosition((a.gdObject!.X() +((horizontal ? dx : 0)) | 0), (a.gdObject!.Y() +((horizontal ? 0 : dy)) | 0), a.getZP());
    
a.updateGDObject(0);
    
}


    target(name: string): GDGameLayer{

    let value: any = this.arguments.get(name)!;;
    

                        if(!(value instanceof GDGameLayer))
                        
                                    {
                                    


                            throw new IllegalArgumentException("Missing object " +name);
                    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return value as GDGameLayer;
    
}


    propertyPath(behavior: string, property: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "__behavior." +behavior +"." +property;
    
}


    public extension: string = "";

    public behaviorType: string = "";

    private opacity: number = 255;

    private outlineOpacity: number = 255;

    private outlineWidth: number= 0;

    private fillColor: string = "255;255;255";

    private outlineColor: string = "0;0;0";

                //@Throws(Exception.constructor)
            
    public defaultValue(key: string, type: string, value: string){

    let path: string = this.propertyPath(String(this.arguments.get("Behavior")), key)!;;
    

    let owner: GDGameLayer = this.target("Object")!;;
    

                        if(!this.variables.has(owner.gdObject, path))
                        
                                    {
                                    
    let initial: any;;
    

                        if((type === "Number"))
                        
                                    {
                                    initial= ((value.length === 0) ? 0.0 : jr$pd(jr$srep(value, ',', '.')));
    

                                    }
                                
                             else 
                        if((type === "Boolean"))
                        
                                    {
                                    initial= ('true' === String(value).toLowerCase());
    

                                    }
                                
                        else {
                            initial= value;
    

                        }
                            
this.variables.set(owner.gdObject, path, initial);
    

                                    }
                                
}


    fieldPath(key: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.propertyPath(String(this.arguments.get("Behavior")), key);;
    
}


                //@Throws(Exception.constructor)
            
    hasBehaviorField(key: string): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.arguments.containsKey("Behavior") && this.arguments.get("Object") instanceof GDGameLayer && this.variables.has(this.target("Object")!.gdObject, this.fieldPath(key));
    
}


                //@Throws(Exception.constructor)
            
    behaviorField(key: string): any{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variables.get(this.target("Object")!.gdObject, this.fieldPath(key));;
    
}


                //@Throws(Exception.constructor)
            
    text(value: string): string{

    let expression: string = value.trim()!;;
    

                        if(!this.arguments.containsKey(expression) && this.hasBehaviorField(expression))
                        
                                    {
                                    
    let field: any = this.behaviorField(expression)!;;
    

                        if(((value: any) => typeof value === 'string' || value instanceof String)(field))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return field as string;
    

                                    }
                                

                                    }
                                

    let dot: number = expression.indexOf('.')!;;
    

    let separator: number = expression.indexOf("::")!;;
    

                        if(dot > 0 && separator > dot && expression.endsWith("()") && expression.indexOf('(') == (expression.length -2 | 0) && this.arguments.get(expression.substring(0, dot)) instanceof GDGameLayer && expression.indexOf(' ') < 0 && expression.indexOf('+') < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return String(this.property(jr$srep(expression, "::this.gdUtil.", "::")));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return super.text(value);;
    
}


                //@Throws(Exception.constructor)
            
    property(expression: string): any{

    let dot: number = expression.indexOf('.')!;;
    

    let marker: number = expression.indexOf("::")!;;
    

    let name: string = expression.substring((dot +1 | 0), marker)!;;
    

    let behavior: string = String(this.arguments.getOrDefault(name, name));;
    

    let owner: GDGameLayer = this.target(expression.substring(0, dot))!;;
    

    let member: string = expression.substring((marker +2 | 0), (expression.length -2 | 0))!;;
    

                        if(("PlayingCard" === behavior) || (("Behavior" === name) && ("PlayingCard" === this.behaviorType)))
                        
                                    {
                                    
                        if(("Value" === member) || ("SuiteId" === member) || ("Id" === member))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDInstructionOperands.cardNumber(this.cardId(owner, behavior), member);;
    

                                    }
                                

                                    }
                                

                        if((member === "MaxSpeed"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.state.platforms.maximumSpeed(owner);;
    

                                    }
                                

                        if(member.startsWith("Property"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.variables.get(owner.gdObject, this.propertyPath(behavior, member.substring(8)));;
    

                                    }
                                

    let type: string = (("Behavior" === name) &&  !(this.behaviorType.length === 0) ? this.behaviorType : behavior);;
    

    let node: GDNode = this.game.extensionNode(this.extension +"__" +type +"__" +member +"GDNode", this.registry)!;;
    
node.processExtensionParams([
this,owner,behavior
                                                ], new globalThis.Array(3).fill(0), new globalThis.Array(3).fill(0), new globalThis.Array(3).fill(0));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return node.getReturnValue();;
    
}


                //@Throws(Exception.constructor)
            
    number(source: string): number{

    let expression: string = jr$srep(jr$srep(source.trim(), "::this.gdUtil.", "::"), "this.gdUtil.", "")!;;
    

                        if(expression.startsWith("PlayingCard::"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return super.number(expression);;
    

                                    }
                                

                        if(this.hasBehaviorField(expression) && ((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(this.behaviorField(expression)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(this.behaviorField(expression) as Number);
    

                                    }
                                

                        if(expression.startsWith("Inventories["))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return super.number(this.structurePath(expression));;
    

                                    }
                                

                        if(expression.startsWith("round(") && expression.endsWith(")"))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Number(jr$d2l(Math.round(this.number(expression.substring(6, (expression.length -1 | 0))))));
    

                                    }
                                

                        if(expression.startsWith("RandomFloatInRange(") && expression.endsWith(")"))
                        
                                    {
                                    
    let args: string = expression.substring(19, (expression.length -1 | 0))!;;
    

    let split: number = GDInstructionOperands.operator(args, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.util.RandomFloatInRange$overload1(this.number(args.substring(0, split)), this.number(args.substring((split +1 | 0))));;
    

                                    }
                                

                        if(expression.startsWith("max(") && expression.endsWith(")"))
                        
                                    {
                                    
    let args: string = expression.substring(4, (expression.length -1 | 0))!;;
    

    let split: number = GDInstructionOperands.operator(args, ",")!;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return Math.max(this.number(args.substring(0, split)), this.number(args.substring((split +1 | 0))));;
    

                                    }
                                

    let dot: number = expression.indexOf('.')!;;
    

                        if(dot > 0 && expression.indexOf("::") > dot && this.arguments.get(expression.substring(0, dot)) instanceof GDGameLayer && expression.endsWith("()") && expression.indexOf('(') == (expression.length -2 | 0) && expression.indexOf('*') < 0 && expression.indexOf('/') < 0 && expression.indexOf('+') < 0 && expression.indexOf('-') < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$num(this.property(expression) as Number);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return super.number(expression);;
    
}


    paintColor(drawing: GDPrimitiveDrawing, color: string, alpha: number){

    let first: number = color.indexOf(';')!;;
    

    let last: number = color.lastIndexOf(';')!;;
    

    let rgb: number = Integer.parseInt(color.substring(0, first)) *65536 +Integer.parseInt(color.substring((first +1 | 0), last)) *256 +Integer.parseInt(color.substring((last +1 | 0))) | 0;;
    
drawing.addFillColor(BasicColorFactory.getInstance()!.createInstanceA(alpha<<24, rgb));
    
}


                //@Throws(Exception.constructor)
            
    draw(kind: string, args: string[]){

    let drawing: GDPrimitiveDrawing = this.target(args[0]!)!.primitiveDrawing as GDPrimitiveDrawing;;
    



        switch (kind) {
            case "FillOpacity": {this.opacity= jr$d2i(this.number(args[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "OutlineOpacity": {this.outlineOpacity= jr$d2i(this.number(args[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "OutlineSize": {this.outlineWidth= jr$d2i(this.number(args[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "FillColor": {this.fillColor= this.color(args[1]!);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "OutlineColor": {this.outlineColor= this.color(args[1]!);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "Rectangle": {
    let x: number = jr$d2i(this.number(args[1]!));;
    

    let y: number = jr$d2i(this.number(args[2]!));;
    

    let right: number = jr$d2i(this.number(args[3]!));;
    

    let bottom: number = jr$d2i(this.number(args[4]!));;
    

    let border: number = this.outlineWidth;;
    

                        if(border > 0)
                        
                                    {
                                    this.paintColor(drawing, this.outlineColor, this.outlineOpacity);
    
drawing.addFillRectangle(x, y, right, bottom);
    

                                    }
                                
this.paintColor(drawing, this.fillColor, this.opacity);
    
drawing.addFillRectangle((x +border | 0), (y +border | 0), (right -border | 0), (bottom -border | 0));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "Circle": {
    let cx: number = jr$d2i(this.number(args[1]!));;
    

    let cy: number = jr$d2i(this.number(args[2]!));;
    

    let radius: number = jr$d2i(this.number(args[3]!));;
    
this.paintColor(drawing, this.fillColor, this.opacity);
    




                        for (
    let row: number =  -radius | 0;row <= radius; row= row +1 | 0)
        {

    let chord: number = jr$d2i(Math.sqrt(radius *radius -row *row));;
    
drawing.addFillRectangle((cx -chord | 0), (cy +row | 0), (cx +chord +1 | 0), (cy +row +1 | 0));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
default: {


                            throw new UnsupportedOperationException("Primitive drawing " +kind);
                    
}

        }       
        
    
}


                //@Throws(Exception.constructor)
            
    color(arg: string): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (arg.includes("::") ? String(this.property(jr$srep(arg, "::this.gdUtil.", "::"))) : this.text(arg));
    
}


                //@Throws(Exception.constructor)
            
    public action(type: string, inverted: boolean, parameters: string[]){

                        if(this.receiverDeleted)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                



        switch (type) {
            case "PlayingCard::PlayingCard::SetCardId": {this.setCardId(this.target(parameters[0]!), String(this.arguments.getOrDefault(parameters[1]!, parameters[1]!)), this.number(parameters[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "Tween::TweenBehavior::AddObjectWidthTween2":  case "Tween::TweenBehavior::AddObjectHeightTween2": {this.state.tweens.startSize(this.target(parameters[0]!), this.text(parameters[2]!), type.endsWith("WidthTween2"), this.number(parameters[3]!), this.text(parameters[4]!), this.state.sceneTime(), jr$d2l(1000 *this.number(parameters[5]!)), this.truth(parameters[6]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "TextObject::ChangeColor": {this.target(parameters[0]!)!.textStyle()!.color= GDRichText.rgb(this.text(parameters[1]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "TextObject::ShowShadow": {this.target(parameters[0]!)!.textStyle()!.shadow= ("yes" === parameters[1]) || ('true' === String(parameters[1]).toLowerCase());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "TextObject::SetOutline": {
    let outline: GDRichText = this.target(parameters[0]!)!.textStyle()!;;
    
outline.outline= GDRichText.rgb(this.text(parameters[1]!));
    
outline.outlineWidth= jr$d2i(this.number(parameters[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "TextObject::SetShadow": {
    let shadow: GDRichText = this.target(parameters[0]!)!.textStyle()!;;
    
shadow.shadowColor= GDRichText.rgb(this.text(parameters[1]!));
    
shadow.distance= jr$d2i(this.number(parameters[3]!));
    
shadow.direction= this.number(parameters[4]!);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "TextObject::Text::SetFontSize": {this.target(parameters[0]!)!.textStyle()!.size= Math.max(1, jr$d2i(this.number(parameters[2]!)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "TextObject::String": {
    let label: GDGameLayer = this.target(parameters[0]!)!;;
    

    let content: string = this.text(parameters[2]!)!;;
    
label.setText$overload2((("+" === parameters[1]) ? label.Text() +content : content));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "TiledSpriteObject::Opacity":  case "SetX":  case "SetY": {
    let eventAction: string = ((type === "SetX") ? "MettreX" : ((type === "SetY") ? "MettreY" : ((type === "TiledSpriteObject::Opacity") ? "Opacity" : type)));;
    

    let actionArgs: string[] = Arrays.copyOf(parameters, parameters.length)!;;
    

                        if((type === "SetX") || (type === "SetY"))
                        
                                    {
                                    actionArgs[2]= Double.toString(this.number(parameters[2]!));
    

                                    }
                                

    let action: GDInstruction = new GDInstruction(this.scene, this.game, [], eventAction, false, actionArgs);;
    
action.arguments.putAll(this.arguments);
    
action.execute$overload1();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "RotateTowardAngle": {
    let turning: GDGameLayer = this.target(parameters[0]!)!;;
    

    let difference: number = Math.IEEEremainder(this.number(parameters[1]!) -turning.gdObject!.Angle$overload2(), 360.0)!;;
    

    let speedLimit: number = Math.abs(this.number(parameters[2]!))!;;
    

    let maxTurn: number = (speedLimit == 0 ? 180 : speedLimit *this.util.TimeDelta());;
    
this.state.eventForces!.rotate(turning, Math.max( -maxTurn, Math.min(maxTurn, difference)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SetAngle": {
    let rotated: GDGameLayer = this.target(parameters[0]!)!;;
    
rotated.gdObject!.setAngle$overload2((jr$l2i(jr$d2l(Math.round(this.number(parameters[2]!)))) << 16 >> 16), rotated);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "AddForceTowardPosition":  case "RotateTowardPosition": {
    let aimed: GDGameLayer = this.target(parameters[0]!)!;;
    

    let dx: number = this.number(parameters[1]!) -aimed.gdObject!.CenterX();;
    

    let dy: number = this.number(parameters[2]!) -aimed.gdObject!.CenterY();;
    

                        if(dx == 0 && dy == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let direction: number = Math.toDegrees(Math.atan2(dy, dx))!;;
    

                        if(("AddForceTowardPosition" === type))
                        
                                    {
                                    this.state.eventForces!.add(aimed, direction, this.number(parameters[3]!));
    

                                    }
                                
                        else {
                            
    let current: number = aimed.gdObject!.Angle$overload2()!;;
    

    let speed: number = Math.abs(this.number(parameters[3]!))!;;
    

    let limit: number = (speed == 0 ? 180 : speed *this.util.TimeDelta());;
    

    let turn: number = Math.IEEEremainder(direction -current, 360)!;;
    
aimed.gdObject!.setAngle$overload2((jr$l2i(jr$d2l(Math.round(current +Math.max( -limit, Math.min(limit, turn))))) << 16 >> 16), aimed);
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "AddForceAL": {this.state.eventForces!.add(this.target(parameters[0]!), this.number(parameters[1]!), this.number(parameters[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "ClearForces":  case "Arreter": {this.state.eventForces!.stop(this.target(parameters[0]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SetNumberVariable": {
                        if(this.hasBehaviorField(parameters[0]!))
                        
                                    {
                                    this.assign$overload2(this.target("Object")!.gdObject, this.fieldPath(parameters[0]!), parameters[1]!, parameters[2]!);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
this.assign$overload1(parameters[0]!, parameters[1]!, parameters[2]!);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SetBooleanVariable": {
                        if(this.hasBehaviorField(parameters[0]!))
                        
                                    {
                                    this.variables.set(this.target("Object")!.gdObject, this.fieldPath(parameters[0]!), this.truth(parameters[1]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
break;

                    
}
case "SetStringVariable": {
                        if(!this.hasBehaviorField(parameters[0]!) && ("=" === parameters[1]))
                        
                                    {
                                    this.variables.set(this.scene, this.indexedPath(parameters[0]!), this.text(parameters[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(this.hasBehaviorField(parameters[0]!))
                        
                                    {
                                    
    let prefix: string = (("+" === parameters[1]) ? String(this.behaviorField(parameters[0]!)) : "");;
    
this.variables.set(this.target("Object")!.gdObject, this.fieldPath(parameters[0]!), prefix +this.text(parameters[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                
break;

                    
}
case "PlaySound": {this.game.playExtensionSound$overload1(parameters[1]!);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SceneVariablePushNumber":  case "SceneVariableRemoveAt":  case "GlobalVariableRemoveAt":  case "GlobalVariablePushString":  case "PushStringToObjectVariable":  case "CopyVariableToArgument":  case "CopyVariableToArgument2":  case "CopyArgumentToVariable":  case "CopyArgumentToVariable2":  case "SetZOrder":  case "VariableRemoveChild": {
    let operation: string = (("CopyArgumentToVariable" === type) ? "CopyArgumentToVariable2" : type);;
    

    let copyOut: boolean = (type === "CopyVariableToArgument") || (type === "CopyVariableToArgument2");;
    

    let operands: string[] = (copyOut ? [
parameters[0],this.indexedPath(parameters[1]!)
                                                ] : parameters);;
    

    let instruction: GDInstruction = new GDInstruction(this.scene, this.game, [], operation, false, operands);;
    
instruction.arguments.putAll(this.arguments);
    
instruction.execute$overload1();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "ResetTimer": {this.state.resetTimer(this.text(parameters[1]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "RemoveTimer": {this.state.removeTimer(this.text(parameters[1]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "ModVarGlobal": {this.assign$overload2(this.game, this.indexedPath(parameters[0]!), parameters[1]!, parameters[2]!);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "ModVarGlobalTxt": 

                            {
                            
    let path: string = this.indexedPath(parameters[0]!)!;;
    

    let before: string = (("+" === parameters[1]) && this.variables.has(this.game, path) ? this.variables.get(this.game, path)!.toString() : "");;
    
this.variables.set(this.game, path, before +this.text(parameters[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                            }
                    

case "SetGlobalVariableAsBoolean": {this.variables.set(this.game, this.indexedPath(parameters[0]!), this.truth(parameters[1]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "ResetObjectTimer": {this.state.resetObjectTimer(this.target(parameters[0]!), this.text(parameters[1]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "RemoveObjectTimer": {this.state.removeObjectTimer(this.target(parameters[0]!), this.text(parameters[1]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SetReturnBoolean": {this.returned= this.truth(parameters[0]!);
    
this.hasReturn= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SetReturnString": {this.returned= this.text(parameters[0]!);
    
this.hasReturn= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "EnableEffect":  case "SetEffectStringParameter": {
    let effect: GDInstruction = new GDInstruction(this.scene, this.game, [], type, false, parameters);;
    
effect.arguments.putAll(this.arguments);
    
effect.execute$overload1();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SetSceneVariableAsBoolean": {this.variables.set(this.scene, this.indexedPath(parameters[0]!), this.truth(parameters[1]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "Create": {
    let name: string = parameters[1]!;;
    

                        if(!this.factories.containsKey(name))
                        
                                    {
                                    


                            throw new IllegalArgumentException("No creation binding for " +name);
                    

                                    }
                                

    let created: GDGameLayer = this.factories.get(name)!.create(this.state, jr$d2i(this.number(parameters[2]!)), jr$d2i(this.number(parameters[3]!)), this.text(parameters[4]!))!;;
    
this.layers(name)!.add(created);
    
this.select(name, created);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "ChangeWidth":  case "ChangeHeight": {
    var target: GDGameLayer = this.target(parameters[0]!)!;;
    

    let size: number = jr$d2i(this.number(parameters[2]!));;
    

                        if(!("=" === parameters[1]))
                        
                                    {
                                    


                            throw new UnsupportedOperationException(type +" " +parameters[1]);
                    

                                    }
                                
target.gdObject!.updateSize(((type === "ChangeWidth") ? size : target.gdObject!.width), ((type === "ChangeHeight") ? size : target.gdObject!.height));
    
target.updateSize();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "Delete": {
                        for (const anyType of this.layers(parameters[0]!))
        {

                        if(!anyType!.isDestroyed())
                        
                                    {
                                    anyType!.setDestroyed(true);
    

                                    }
                                
}

this.layers(parameters[0]!)!.clear();
    

                        if(("Object" === parameters[0]) && this.arguments.containsKey("Behavior"))
                        
                                    {
                                    this.receiverDeleted= true;
    

                                    }
                                
this.arguments.remove(parameters[0]!);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "TopDownMovementBehavior::SimulateLeftKey":  case "TopDownMovementBehavior::SimulateRightKey":  case "TopDownMovementBehavior::SimulateUpKey":  case "TopDownMovementBehavior::SimulateDownKey": {this.state.topDown!.control(this.target(parameters[0]!), type.substring((type.indexOf("::Simulate") +10 | 0), (type.length -3 | 0)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "PlatformBehavior::SimulateRightKey":  case "PlatformBehavior::SimulateLeftKey": {this.state.platforms.control(this.target(parameters[0]!), (type.endsWith("RightKey") ? "Right" : "Left"));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "PlatformBehavior::MaxSpeed": {this.state.platforms.setMaximumSpeed(this.target(parameters[0]!), this.number(parameters[3]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "PlatformBehavior::IgnoreDefaultControls": {this.state.platforms.ignoreControls(this.target(parameters[0]!), this.truth(parameters[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "PlatformBehavior::ChangePlatformType": {this.state.platforms.jumpThrough(this.target(parameters[0]!), ("Jumpthru" === this.text(parameters[2]!)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SetBooleanObjectVariable":  case "SetObjectVariableAsBoolean": {this.variables.set(this.target(parameters[0]!)!.gdObject, parameters[1]!, this.truth(parameters[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SeparateFromObjects": {
                        for (const other of this.layers(parameters[1]!))
        {
this.separate(this.target(parameters[0]!), other);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SetStringObjectVariable": {
    let ownerLayer: GDGameLayer = this.target(parameters[0]!)!;;
    

    let fieldName: string = this.indexedPath(parameters[1]!)!;;
    

    let prefix: string = (("+" === parameters[2]) && this.variables.has(ownerLayer!.gdObject, fieldName) ? String(this.variables.get(ownerLayer!.gdObject, fieldName)) : "");;
    
this.variables.set(ownerLayer!.gdObject, fieldName, prefix +this.text(parameters[3]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
case "SetNumberObjectVariable":  case "ModVarObjet": {this.assign$overload2(this.target(parameters[0]!)!.gdObject, parameters[1]!, parameters[2]!, parameters[3]!);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    
}
default: {break;

                    
}

        }       
        
    

                        if(type.startsWith("PrimitiveDrawing::"))
                        
                                    {
                                    this.draw(type.substring("PrimitiveDrawing::".length), parameters);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if((type === "Montre") || (type === "Cache") || (type === "Show") || (type === "Hide"))
                        
                                    {
                                    this.target(parameters[0]!)!.setVisible((type === "Montre") || (type === "Show"));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

    let separator: number = type.lastIndexOf("::")!;;
    

                        if(separator > 0)
                        
                                    {
                                    
    let member: string = type.substring((separator +2 | 0))!;;
    

                        if(member.startsWith("SetProperty") && parameters.length == 3)
                        
                                    {
                                    
    let behavior: string = String(this.arguments.getOrDefault(parameters[1]!, parameters[1]!));;
    

    let path: string = this.propertyPath(behavior, member.substring("SetProperty".length))!;;
    
this.variables.set(this.target(parameters[0]!)!.gdObject, path, this.truth(parameters[2]!));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(member.startsWith("SetProperty") && parameters.length == 4)
                        
                                    {
                                    
    let behavior: string = String(this.arguments.getOrDefault(parameters[1]!, parameters[1]!));;
    

    let path: string = this.propertyPath(behavior, member.substring("SetProperty".length))!;;
    

    let owner: any = this.target(parameters[0]!)!.gdObject;;
    

                        if(((value: any) => typeof value === 'string' || value instanceof String)(this.variables.get(owner, path)))
                        
                                    {
                                    this.variables.set(owner, path, this.text(parameters[3]!));
    

                                    }
                                
                        else {
                            this.assign$overload2(owner, path, parameters[2]!, parameters[3]!);
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                        if(parameters.length >= 4 && (parameters[2] === "="))
                        
                                    {
                                    
    let node: GDNode = this.game.extensionNode(jr$srep(type, "::", "__") +"GDNode", this.registry)!;;
    

    let objects: any[] = 
                                                        [
                                                            this,this.target(parameters[0]!), parameters[1],(this.number(parameters[3]!))
                                                        ];;
    
node.processExtensionParams(objects, new globalThis.Array(4).fill(0), new globalThis.Array(4).fill(0), new globalThis.Array(4).fill(0));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                

                                    }
                                

                        if(type.startsWith(this.extension +"::"))
                        
                                    {
                                    this.dispatch(type, parameters);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return ;
    

                                    }
                                



                            throw new UnsupportedOperationException("Extension action " +type);
                    
}


                //@Throws(Exception.constructor)
            
    public setResult(expression: string){
this.result= this.number(expression);
    
}


}
    static contains(picks: GDGameLayer[], layer: GDGameLayer): boolean{

                        for (const picked of picks)
        {

                        if(picked == layer)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    static hasSelection(picks: GDGameLayer[], layers: ArrayList<GDGameLayer>): boolean{

                        for (const picked of picks)
        {

                        if(layers.contains(picked))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


    private readonly game: GDGlobals;

    private readonly registry: any;

    private readonly names: string[];

    private result: any = 0;

public constructor (id: number, game: GDGlobals, registry: any, names: string[]){
            super(id);
                    

                            //For kotlin this is before the body of the constructor.
                    
this.game= game;
    
this.names= names;
    
this.registry= registry;
    
}


    public processExtensionParams(objects: any[], ints: number[], longs: number[], floats: number[]): boolean{

    let frame = new GDExtensionExpression.Frame(GDSceneGlobals.current(), this.game, this.registry);;
    

                        if(objects != 
                                    null
                                 && objects.length > 0 && objects[0]! instanceof HashMap)
                        
                                    {
                                    
                        for (const entry of (objects[0]! as HashMap<any, any>).entrySet())
        {

                        if(entry.getValue() instanceof GDGameLayer)
                        
                                    {
                                    frame.bind(String(entry.getKey()), entry.getValue());
    

                                    }
                                
}


                                    }
                                




                        for (
    let i: number = 1;i < this.names.length; i++)
        {

                        if(objects != 
                                    null
                                 && i < objects.length && objects[i] != 
                                    null
                                )
                        
                                    {
                                    frame.bind(this.names[i]!, objects[i]!);
    

                                    }
                                
                             else 
                        if(ints != 
                                    null
                                 && i < ints.length)
                        
                                    {
                                    frame.bind(this.names[i]!, ints[i]!);
    

                                    }
                                
}


 try { 
                        if(objects != 
                                    null
                                 && objects.length > 0 && ((value: any) => globalThis.Array.isArray(value))(objects[0]!))
                        
                                    {
                                    
                        for (const entry of objects[0]! as string[][])
        {
frame.defaultValue(entry[0]!, entry[1]!, entry[2]!);
    
}


                                    }
                                
this.evaluate(frame);
    
this.result= (frame.hasReturn ? frame.returned : (frame.result));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
 }
 catch (caught: any) {
 {
  const problem = caught;
  



                            throw new IllegalStateException(problem);
                    

 }
   }
 
}


                //@Throws(Exception.constructor)
            
    applyTo(caller: GDInstruction, layer: GDGameLayer, defaults: string[][]){

    let args: any[] = new globalThis.Array(this.names.length).fill(null);;
    
args[0]= defaults;
    
args[1]= layer;
    
args[2]= caller.p(1);
    




                        for (
    let i: number = 3;i < args.length; i++)
        {

    let argument: string = caller.p((i -1 | 0))!;;
    

                        if(this.numericParameter(i))
                        
                                    {
                                    args[i]= (caller.n((i -1 | 0)));
    

                                    }
                                
                        else {
                            args[i]= argument;
    

                        }
                            
}

this.processExtensionParams(args, new globalThis.Array(args.length).fill(0), new globalThis.Array(args.length).fill(0), new globalThis.Array(args.length).fill(0));
    
}


                //@Throws(Exception.constructor)
            
    public processBehavior(scene: GDSceneGlobals, params: string[], types: string[], index: number, picks: GDGameLayer[], factories: GDExtensionObjectList): boolean{

    let frame = new GDExtensionExpression.Frame(scene, this.game, this.registry);;
    

    let layers: ArrayList<GDGameLayer> = new ArrayList();;
    
frame.context= picks;
    
frame.collect(params[0]!, layers);
    




                        for (
    let i: number = 0;i < layers.size(); i++)
        {

    let layer: GDGameLayer = layers.get(i)!;;
    

                        if(index >= 0 && i != index)
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(picks.length > 0 &&  !GDExtensionExpression.contains(picks, layer) && GDExtensionExpression.hasSelection(picks, layers))
                        
                                    {
                                    

                        continue

                                    }
                                

    let args: any[] = new globalThis.Array(this.names.length).fill(null);;
    
args[1]= layer;
    




                        for (
    let p: number = 1;p < types.length && p < params.length; p= p +1 | 0)
        {

                        if((("objectListOrEmptyIfJustDeclared" === types[p]) || ("objectList" === types[p])) && factories.length > 0)
                        
                                    {
                                    args[p +1]= factories[0]!;
    

                                    }
                                
                             else 
                        if(("expression" === types[p]))
                        
                                    {
                                    args[p +1]= (frame.number(params[p]!));
    

                                    }
                                
                        else {
                            args[p +1]= frame.text(params[p]!);
    

                        }
                            
}


                        if(args.length == (types.length +2 | 0) && ("Value" === this.names[this.names.length -1]) && params.length > types.length)
                        
                                    {
                                    
    let valueIndex: number = (("=" === params[types.length -1]) ? types.length : (types.length +1 | 0));;
    

                        if(valueIndex < params.length)
                        
                                    {
                                    args[args.length -1]= frame.number(params[valueIndex]!);
    

                                    }
                                

                                    }
                                
this.processExtensionParams(args, new globalThis.Array(args.length).fill(0), new globalThis.Array(args.length).fill(0), new globalThis.Array(args.length).fill(0));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


                //@Throws(Exception.constructor)
            
    public initializeBehavior(layers: BasicArrayList, behavior: string, defaults: string[][]){

    let variables: GDInstructionVariables = GDSceneGlobals.current()!.instructions.variables;;
    

    let initialized: string = "__behavior." +behavior +".__initialized";;
    




                        for (
    let i: number = 0;i < layers.size(); i++)
        {

    let layer: GDGameLayer = layers.get(i) as GDGameLayer;;
    

                        if(variables.has(layer.gdObject, initialized))
                        
                                    {
                                    

                        continue

                                    }
                                

    let parameters: any[] = 
                                                        [
                                                            defaults,layer,behavior
                                                        ];;
    
this.processExtensionParams(parameters, new globalThis.Array(3).fill(0), new globalThis.Array(3).fill(0), new globalThis.Array(3).fill(0));
    
variables.set(layer.gdObject, initialized, true);
    
}

}


    public stepBehavior(layers: BasicArrayList, behavior: string, defaults: string[][]){




                        for (
    let i: number = 0;i < layers.size(); i++)
        {

    let layer: GDGameLayer = layers.get(i) as GDGameLayer;;
    

                        if(!GDSceneGlobals.current()!.instructions.enabled(layer, behavior))
                        
                                    {
                                    

                        continue

                                    }
                                

    let parameters: any[] = 
                                                        [
                                                            defaults,layer,behavior
                                                        ];;
    
this.processExtensionParams(parameters, new globalThis.Array(3).fill(0), new globalThis.Array(3).fill(0), new globalThis.Array(3).fill(0));
    
}

}


    operatorGetter(): string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return "";
    
}


    numericParameter(position: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


                //@Throws(Exception.constructor)
            
    evaluate(frame: Frame){



                            throw new UnsupportedOperationException("Missing expression body");
                    
}


    public getReturnValue(): any{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.result;
    
}


}

