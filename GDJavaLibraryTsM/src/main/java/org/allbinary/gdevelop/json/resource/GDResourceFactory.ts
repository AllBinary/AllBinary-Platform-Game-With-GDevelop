
        /*
                *  
                *  GDevelop to AllBinary Core 
                *  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  reserved. This project is released under the MIT License.  
        */
        
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../../java/lang/Object.js';
        
            import { RuntimeException } from '../../../../../java/lang/RuntimeException.js';
        
import { GDProjectStrings } from '../../../../../org/allbinary/gdevelop/json/GDProjectStrings.js';
//not GWT import const GDProjectStrings

//not plain js import { CommonStrings } 
const CommonStrings = globalThis.org.allbinary.string.CommonStrings;
type CommonStrings<T = any, U = any> = typeof CommonStrings extends abstract new (...args: any[]) => infer Instance ? Instance : typeof CommonStrings;

//not plain js import { LogUtil } 
const LogUtil = globalThis.org.allbinary.logic.communication.log.LogUtil;
type LogUtil<T = any, U = any> = typeof LogUtil extends abstract new (...args: any[]) => infer Instance ? Instance : typeof LogUtil;

import { JSONObject } from '../../../../../org/json/JSONObject.js';
//not GWT import const JSONObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        import { GDResource } from './GDResource.js';
//sameFolderImports - not GWT import - same folder const GDResource
import { GDBitmapFontResource } from './GDBitmapFontResource.js';
//sameFolderImports - not GWT import - same folder const GDBitmapFontResource
import { GDJsonResource } from './GDJsonResource.js';
//sameFolderImports - not GWT import - same folder const GDJsonResource
import { GDVideoResource } from './GDVideoResource.js';
//sameFolderImports - not GWT import - same folder const GDVideoResource
import { GDFontResource } from './GDFontResource.js';
//sameFolderImports - not GWT import - same folder const GDFontResource
import { GDAudioResource } from './GDAudioResource.js';
//sameFolderImports - not GWT import - same folder const GDAudioResource
import { GDImageResource } from './GDImageResource.js';
//sameFolderImports - not GWT import - same folder const GDImageResource

function jr$scmp(a: any, b: any): number { const size = globalThis.Math.min(a.length, b.length); for (let i = 0; i < size; i++) { const c = a.charCodeAt(i) - b.charCodeAt(i); if (c !== 0) return c; } return a.length - b.length; }

export class GDResourceFactory
            extends Object
         {
        

    private static readonly instance: GDResourceFactory = new GDResourceFactory();

    public static getInstance(): GDResourceFactory{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return GDResourceFactory.instance;
    
}


    readonly logUtil: LogUtil = LogUtil.getInstance()!;

    public readonly KIND: string = "kind";

    public readonly IMAGE: string = "image";

    public readonly AUDIO: string = "audio";

    public readonly ATLAS: string = "atlas";

    public readonly SPINE: string = "spine";

    public readonly MODEL_3D: string = "model3D";

    public readonly FONT: string = "font";

    public readonly VIDEO: string = "video";

    public readonly JSON: string = "json";

    public readonly BITMAP_FONT: string = "bitmapFont";

    public readonly TILE_MAP: string = "tilemap";

    public readonly TILE_SET: string = "tileset";

    public get(kind: string): string{

                        if((this.ATLAS === kind))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.ATLAS;
    

                                    }
                                

                        if((this.SPINE === kind))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.SPINE;
    

                                    }
                                

                        if((this.MODEL_3D === kind))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.MODEL_3D;
    

                                    }
                                

                        if(jr$scmp(kind, this.IMAGE) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.IMAGE;
    

                                    }
                                
                             else 
                        if(jr$scmp(kind, this.AUDIO) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.AUDIO;
    

                                    }
                                
                             else 
                        if(jr$scmp(kind, this.FONT) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.FONT;
    

                                    }
                                
                             else 
                        if(jr$scmp(kind, this.VIDEO) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.VIDEO;
    

                                    }
                                
                             else 
                        if(jr$scmp(kind, this.JSON) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.JSON;
    

                                    }
                                
                             else 
                        if(jr$scmp(kind, this.TILE_MAP) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.TILE_MAP;
    

                                    }
                                
                             else 
                        if(jr$scmp(kind, this.TILE_SET) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.TILE_SET;
    

                                    }
                                
                             else 
                        if(jr$scmp(kind, this.BITMAP_FONT) == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.BITMAP_FONT;
    

                                    }
                                
                        else {
                            
    let commonStrings: CommonStrings = CommonStrings.getInstance()!;;
    
this.logUtil!.putF(kind, this, commonStrings!.CONSTRUCTOR);
    



                            throw new RuntimeException(kind);
                    

                        }
                            
}


    public create(jsonObject: JSONObject): GDResource{

    let kind: string = this.get(jsonObject!.getString(this.KIND))!;;
    

                        if(kind == this.ATLAS || kind == this.SPINE || kind == this.MODEL_3D)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDResource(kind, jsonObject);
    

                                    }
                                

                        if(kind == this.IMAGE)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDImageResource(kind, jsonObject);
    

                                    }
                                
                             else 
                        if(kind == this.AUDIO)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDAudioResource(kind, jsonObject);
    

                                    }
                                
                             else 
                        if(kind == this.FONT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDFontResource(kind, jsonObject);
    

                                    }
                                
                             else 
                        if(kind == this.VIDEO)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDVideoResource(kind, jsonObject);
    

                                    }
                                
                             else 
                        if(kind == this.JSON)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDJsonResource(kind, jsonObject);
    

                                    }
                                
                             else 
                        if(kind == this.TILE_MAP)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDJsonResource(kind, jsonObject);
    

                                    }
                                
                             else 
                        if(kind == this.TILE_SET)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDJsonResource(kind, jsonObject);
    

                                    }
                                
                             else 
                        if(kind == this.BITMAP_FONT)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return new GDBitmapFontResource(kind, jsonObject);
    

                                    }
                                
                        else {
                            


                            throw new RuntimeException(kind);
                    

                        }
                            
}


}

