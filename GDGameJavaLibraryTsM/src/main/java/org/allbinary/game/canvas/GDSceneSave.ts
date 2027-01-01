
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { HashMap } from '../../../../java/util/HashMap.js';
//not GWT import const HashMap

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

import { AbeClientInformationInterface } from '../../../../org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.js';
//not GWT import const AbeClientInformationInterface

import { JSONArray } from '../../../../org/json/me/JSONArray.js';
//not GWT import const JSONArray

import { JSONObject } from '../../../../org/json/me/JSONObject.js';
//not GWT import const JSONObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDExtensionObjectList } from './GDExtensionObjectList.js';
//sameFolderImports - not GWT import - same folder const GDExtensionObjectList
//import { Profiles } from './Profiles.js';
//sameFolderImports - not GWT import - same folder const Profiles
import { GDInstructionVariables } from './GDInstructionVariables.js';
//sameFolderImports - not GWT import - same folder const GDInstructionVariables
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDSceneGlobals } from './GDSceneGlobals.js';
//sameFolderImports - not GWT import - same folder const GDSceneGlobals
import { GDGlobals } from './GDGlobals.js';
//sameFolderImports - not GWT import - same folder const GDGlobals
//import { Definition } from './Definition.js';
//sameFolderImports - not GWT import - same folder const Definition

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$lsub(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a - b; if (jr$safe(c)) return c; } return jr$long(jr$big(a) - jr$big(b)); }
function jr$regex(a: string, flags: string, isWhole?: boolean): RegExp { const m = /^\(\?([ims]+)\)/.exec(a); const b = m ? a.substring(m[0]!.length) : a; return new RegExp(isWhole ? '^(?:' + b + ')$' : b, flags + (m ? m[1] : '')); }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$split(a: any, b: string, limit: number = 0): string[] { const c = jr$regex(b, 'g'); const d: string[] = []; let start = 0; let m; while ((limit <= 0 || d.length < limit - 1) && (m = c.exec(a)) !== null) { if (m[0]!.length === 0) { c.lastIndex++; if (m.index === 0 || m.index >= a.length) continue; } d.push(a.substring(start, m.index)); start = m.index + m[0]!.length; } if (d.length === 0) return [a]; d.push(a.substring(start)); if (limit === 0) while (d.length > 0 && d[d.length - 1] === '') d.pop(); return d; }
function jr$srep(a: any, b: any, c: any): string { const d = String(b); const e = String(c); return d === '' ? e + a.split('').join(e) + (a === '' ? '' : e) : a.split(d).join(e); }
// Local save slots for primitive scene variables and sprite placements. 
export class GDSceneSave
            extends Object
         {
        

//inner= member=true isStatic=static
static Profiles = class Profiles
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly standard: boolean;

    private readonly names: string[];

 constructor (standard: boolean, names: string){

            super();
        this.standard= standard;
    
this.names= jr$split(names, ",");
    
}


    allows(profile: string): boolean{

                        for (const candidate of jr$split(profile, ","))
        {

    let value: string = candidate.trim()!;;
    

                        if(((value.length === 0) || (GDSceneSave.DEFAULT === value)) && this.standard)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                

                        if((value.length === 0))
                        
                                    {
                                    

                        continue

                                    }
                                

                        for (const name of this.names)
        {

                        if((value === name.trim()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    
}


}
//inner= member=true isStatic=static
static Definition = class Definition
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private readonly profiles: HashMap<string, Profiles> = new HashMap();

    private readonly types: HashMap<string, GDExtensionObjectList> = new HashMap();

    private readonly globals: ArrayList<string> = new ArrayList();

    private readonly locals: ArrayList<string> = new ArrayList();

    variable(name: string, global: boolean){

                        if(global)
                        
                                    {
                                    this.globals.add(name);
    

                                    }
                                
                        else {
                            this.locals.add(name);
    

                        }
                            
}


    anyType(name: string, factory: GDExtensionObjectList, standard: boolean, profiles: string){
this.profiles.put(name, new GDSceneSave.Profiles(standard, profiles));
    
this.types.put(name, factory);
    
}


}
    private static readonly DEFAULT: string = "default";

                //@Throws(Exception.constructor)
            
    static capture(factory: GDExtensionObjectList): JSONArray{

    let records: JSONArray = new JSONArray();;
    




                        for (
    let i: number = 0;i < factory.instances.size(); i++)
        {

    let layer: GDGameLayer = factory.instances.get(i) as GDGameLayer;;
    

                        if(layer.isDestroyed())
                        
                                    {
                                    

                        continue

                                    }
                                

    let anyType: GDObject = layer.gdObject;;
    

    let row: JSONObject = new JSONObject();;
    
row.put$overload4("x", anyType!.X());
    
row.put$overload4("y", anyType!.Y());
    
row.put$overload4("angle", anyType!.Angle$overload2());
    
row.put$overload4("animation", anyType!.animation);
    
row.put$overload4("z", anyType!.zOrder);
    
row.put$overload7("layer", anyType!.gdLayerName);
    
row.put$overload2("visible", layer.isVisible());
    
records.put$overload6(row);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return records;
    
}


                //@Throws(Exception.constructor)
            
    static restore(state: GDInstructionState, factory: GDExtensionObjectList, records: JSONArray){




                        for (
    let i: number = factory.instances.size() -1 | 0;i >= records.length(); i--)
        {
(factory.instances.get(i) as GDGameLayer).setDestroyed(true);
    
}





                        for (
    let i: number = 0;i < records.length(); i++)
        {

    let row: JSONObject = records.getJSONObject(i)!;;
    

    let x: number = row.getInt("x")!;;
    

    let y: number = row.getInt("y")!;;
    

    let layerName: string = row.getString("layer")!;;
    

    let layer: GDGameLayer = (i < factory.instances.size() ? factory.instances.get(i) as GDGameLayer : factory.create(state, x, y, layerName));;
    

    let anyType: GDObject = layer.gdObject;;
    
anyType!.gdLayerName= layerName;
    
anyType!.zOrder= row.getInt("z");
    
layer.setPosition(x, y, anyType!.zOrder);
    
layer.updateGDObject(0);
    

                        if(anyType!.setAnimationByIndex(row.getInt("animation")))
                        
                                    {
                                    layer.resetAnimation();
    

                                    }
                                
anyType!.setAngle$overload2((row.getInt("angle") << 16 >> 16), layer);
    

                        if(state.hasPhysics())
                        
                                    {
                                    state.physics()!.restorePlacement(layer);
    

                                    }
                                
layer.setVisible(row.getBoolean("visible"));
    
}

}


    private readonly settings: HashMap<string, Profiles> = new HashMap();

    private saveFrame: number =  -1;

    private loadFrame: number =  -1;

    private lastSave: number =  -1;

    private lastLoad: number =  -1;

    private saved: boolean= false;

    private loaded: boolean= false;

    public clear(){
this.saveFrame=  -1;
    
this.loadFrame=  -1;
    
this.lastSave=  -1;
    
this.lastLoad=  -1;
    
this.settings.clear();
    
}


    configure(name: string, standard: boolean, profiles: string){
this.settings.put(name, new GDSceneSave.Profiles(standard, profiles));
    
}


    completed(save: boolean, success: boolean, frame: number): boolean{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (save ? this.saveFrame == frame && this.saved == success : this.loadFrame == frame && this.loaded == success);
    
}


    elapsed(save: boolean, now: number): number{

    let then: number = (save ? this.lastSave : this.lastLoad);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (then < 0 ?  -1 : Number(jr$lsub(now, then)) *0.001);
    
}


    allowed(variable: string, profile: string): boolean{

                        if(this.settings.containsKey(variable))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.settings.get(variable)!.allows(profile);;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (profile.length === 0) || (GDSceneSave.DEFAULT === profile);
    
}


                //@Throws(Exception.constructor)
            
    variables(vars: GDInstructionVariables, scope: any, names: ArrayList<string>, profile: string, data: JSONObject, save: boolean){

                        for (const name of names)
        {

                        if(!this.allowed(name, profile))
                        
                                    {
                                    

                        continue

                                    }
                                

                        if(save)
                        
                                    {
                                    
    let value: any = vars.get(scope, name)!;;
    

                        if(((value: any) => typeof value === 'number' || typeof value === 'bigint' || value instanceof globalThis.Object && typeof value.doubleValue === 'function')(value) || ((value: any) => typeof value === 'string' || value instanceof String)(value) || ((value: any) => typeof value === 'boolean' || value instanceof Boolean)(value))
                        
                                    {
                                    data.put$overload7(name, value);
    

                                    }
                                

                                    }
                                
                             else 
                        if(data.has(name))
                        
                                    {
                                    vars.set(scope, name, data.get(name));
    

                                    }
                                
}

}


    run(state: GDInstructionState, scene: GDSceneGlobals, globals: GDGlobals, definition: Definition, slot: string, profile: string, save: boolean, client: AbeClientInformationInterface): boolean{

    let name: string = "GDState_" +jr$srep(jr$srep(slot, '/', '_'), '\\', '_');;
    

 try { 
    let data: JSONObject;;
    

                        if(save)
                        
                                    {
                                    data= new JSONObject();
    
data.put$overload7("globals", new JSONObject());
    
data.put$overload7("scene", new JSONObject());
    
data.put$overload7("sprites", new JSONObject());
    

                                    }
                                
                        else {
                            data= state.load(name, client, false)!.getJSONObject("snapshot")!.getJSONObject("value");
    

                        }
                            
this.variables(state.variables, globals, definition.globals, profile, data.getJSONObject("globals"), save);
    
this.variables(state.variables, scene, definition.locals, profile, data.getJSONObject("scene"), save);
    

    let sprites: JSONObject = data.getJSONObject("sprites")!;;
    

                        for (const type of definition.types.keySet())
        {

                        if(!definition.profiles.get(type)!.allows(profile))
                        
                                    {
                                    

                        continue

                                    }
                                

    let factory: GDExtensionObjectList = definition.types.get(type)!;;
    

                        if(save)
                        
                                    {
                                    sprites.put$overload7(type, GDSceneSave.capture(factory));
    

                                    }
                                
                             else 
                        if(sprites.has(type))
                        
                                    {
                                    GDSceneSave.restore(state, factory, sprites.getJSONArray(type));
    

                                    }
                                
}


                        if(save)
                        
                                    {
                                    state.storeValue(name, new JSONObject(), "snapshot", data, client);
    
this.lastSave= state.sceneTime();
    
this.saved= true;
    

                                    }
                                
                        else {
                            this.lastLoad= state.sceneTime();
    
this.loaded= true;
    

                        }
                            
 }
 catch (caught: any) {
 {
  const failure = caught;
  

                        if(save)
                        
                                    {
                                    this.saved= false;
    

                                    }
                                
                        else {
                            this.loaded= false;
    

                        }
                            

 }
   }
 

                        if(save)
                        
                                    {
                                    this.saveFrame= state.frameIndex();
    

                                    }
                                
                        else {
                            this.loadFrame= state.frameIndex();
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return (save ? this.saved : this.loaded);
    
}


}

