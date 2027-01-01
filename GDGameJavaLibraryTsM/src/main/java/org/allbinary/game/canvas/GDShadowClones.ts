
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { Exception } from '../../../../java/lang/Exception.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
            import { Math } from '../../../../java/lang/Math.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { GDGameLayer } from '../../../../org/allbinary/game/layer/GDGameLayer.js';
//not GWT import const GDGameLayer

import { GDObject } from '../../../../org/allbinary/game/layout/GDObject.js';
//not GWT import const GDObject

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //import { Pose } from './Pose.js';
//sameFolderImports - not GWT import - same folder const Pose
import { GDInstructionState } from './GDInstructionState.js';
//sameFolderImports - not GWT import - same folder const GDInstructionState
import { GDExtensionObjectList } from './GDExtensionObjectList.js';
//sameFolderImports - not GWT import - same folder const GDExtensionObjectList

function jr$big(a: any): any { return (globalThis as any).BigInt(a); }
const jr$fround = globalThis.Math.fround;
const jr$imul = globalThis.Math.imul;
function jr$lmul(a: any, b: any): any { if (typeof a === 'number' && typeof b === 'number') { const c = a * b + 0; if (jr$safe(c)) return c; } return jr$long(jr$big(a) * jr$big(b)); }
function jr$long(a: any): any { const b = (globalThis as any).BigInt.asIntN(64, a); return b >= -9007199254740991 && b <= 9007199254740991 ? Number(b) : b; }
function jr$rem(a: number, b: number): number { if (b === 0) jr$zero(); return a % b | 0; }
function jr$safe(a: number): boolean { return a >= -9007199254740991 && a <= 9007199254740991; }
function jr$zero(): never { const type: any = (globalThis as any).java?.lang?.ArithmeticException; if (type) throw new type("/ by zero"); const e: any = new Error("/ by zero"); e.name = "java.lang.ArithmeticException"; throw e; }
// Per-emitter history in update frames, independent of render frequency. 
export class GDShadowClones
            extends Object
         {
        

//inner= member=true isStatic=static
static Pose = class Pose
            extends Object
         {
        
/*Static stuff is not allowed for TypeScript inner classes*//**/


    private x: number= 0;

    private y: number= 0;

    private angle: number= 0;

    private scaleX: number= 0.0;

    private scaleY: number= 0.0;

    private animation: number= 0;

    private frame: number= 0;

    read(owner: GDGameLayer){

    let anyType: GDObject = owner.gdObject;;
    
this.x= anyType!.X();
    
this.y= anyType!.Y();
    
this.angle= anyType!.Angle$overload2();
    
this.scaleX= anyType!.scaleX;
    
this.scaleY= anyType!.scaleY;
    
this.animation= anyType!.animation;
    
this.frame= owner.getIndexedAnimationInterface()!.getFrame();
    
}


}
    static scale(value: number, end: number, ratio: number, copyScale: boolean, copyFlip: boolean): number{

    let magnitude: number = (end != 1 ? Math.abs(value) *(1 -ratio) +end *ratio : (copyScale ? Math.abs(value) : 1));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return jr$fround((copyFlip && value < 0 ?  -magnitude : magnitude));
    
}


    private readonly owner: GDGameLayer;

    private readonly clones: ArrayList<GDGameLayer> = new ArrayList();

    private readonly history: ArrayList<Pose> = new ArrayList();

    private head: number= 0;

 constructor (owner: GDGameLayer){

            super();
        this.owner= owner;
    
}


                //@Throws(Exception.constructor)
            
    trim(count: number){

        while(this.clones.length > count)
        {

    let clone: GDGameLayer = this.clones.removeByIndex((this.clones.length -1 | 0))!;;
    
this.owner.linkedGDGameLayerList!.remove(clone);
    
clone.linkedGDGameLayerList!.remove(this.owner);
    

                        if(!clone.isDestroyed())
                        
                                    {
                                    clone.setDestroyed(true);
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    expired(): boolean{

                        if(!this.owner.isDestroyed())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        return false;
    

                                    }
                                
this.trim(0);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return true;
    
}


                //@Throws(Exception.constructor)
            
    animate(state: GDInstructionState, factory: GDExtensionObjectList, count: number, gap: number, start: number, end: number, targetScale: number, scaleX: boolean, scaleY: boolean, angle: boolean, animation: boolean, frame: boolean, horizontal: boolean, vertical: boolean){

                        if(count < 0 || gap < 0 || jr$lmul(count, Math.max(gap, 1)) >= 2.147483647E9)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Invalid shadow history size");
                    

                                    }
                                

    let source: GDObject = this.owner.gdObject;;
    

    let size: number = jr$imul(count, gap) +1 | 0;;
    

                        if(this.history.length != size)
                        
                                    {
                                    this.history.clear();
    
this.head= 0;
    




                        for (
    let i: number = 0;i < size; i++)
        {

    let initial = new GDShadowClones.Pose();;
    
initial.read(this.owner);
    
this.history.add(initial);
    
}


                                    }
                                
this.history.get(this.head)!.read(this.owner);
    
this.trim(count);
    

    let lastOpacity: number = Math.max(end, (start -end) /(count +1 | 0))!;;
    

    let lastScale: number = Math.max(targetScale, 1.0 /(count +1 | 0))!;;
    




                        for (
    let i: number = 0;i < count; i++)
        {

    let pose = this.history.get(jr$rem((this.head +size -jr$imul((i +1), gap)) | 0, size))!;;
    

                        if(this.clones.length == i || this.clones.get(i)!.isDestroyed())
                        
                                    {
                                    
    let next: GDGameLayer = factory.create(state, pose.x, pose.y, source.gdLayerName)!;;
    

                        if(this.clones.length == i)
                        
                                    {
                                    this.clones.add(next);
    

                                    }
                                
                        else {
                            this.owner.linkedGDGameLayerList!.remove(this.clones.set(i, next));
    

                        }
                            
this.owner.linkedGDGameLayerList!.add(next);
    
next.linkedGDGameLayerList!.add(this.owner);
    
next.gdObject!.zOrder= source.zOrder -1 | 0;
    
next.moveDXYZ(0, 0, (next.gdObject!.zOrder -next.getZP() | 0));
    
state.updateDepth(next);
    

                                    }
                                

    let clone: GDGameLayer = this.clones.get(i)!;;
    

    let anyType: GDObject = clone.gdObject;;
    

    let ratio: number = (i +1.0) /count;;
    
clone.setPosition(pose.x, pose.y, anyType!.zOrder);
    
anyType!.opacity= jr$fround(source.opacity *(start *(1 -ratio) +lastOpacity *ratio));
    
anyType!.scaleX= GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal);
    
anyType!.scaleY= GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical);
    

                        if(angle)
                        
                                    {
                                    anyType!.setAngle$overload2(pose.angle, clone);
    

                                    }
                                

                        if(animation && anyType!.setAnimationByIndex(pose.animation))
                        
                                    {
                                    clone.resetAnimation();
    

                                    }
                                

                        if(frame)
                        
                                    {
                                    clone.pauseAnimation();
    
clone.changeFrame(pose.frame);
    

                                    }
                                
clone.updateGDObject(0);
    
}

this.head= jr$rem((this.head +1) | 0, size);
    
}


}

