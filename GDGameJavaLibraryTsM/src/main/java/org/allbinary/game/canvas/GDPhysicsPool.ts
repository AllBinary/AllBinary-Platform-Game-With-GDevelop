
        /* Generated Code Do Not Modify */

        


            import { Object } from '../../../../java/lang/Object.js';
        
            import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
        
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const ArrayList

import { AABB } from '../../../../org/jbox2d/collision/AABB.js';
//not GWT import const AABB

import { Collision } from '../../../../org/jbox2d/collision/Collision.js';
//not GWT import const Collision

import { Distance } from '../../../../org/jbox2d/collision/Distance.js';
//not GWT import const Distance

import { TimeOfImpact } from '../../../../org/jbox2d/collision/TimeOfImpact.js';
//not GWT import const TimeOfImpact

import { Mat22 } from '../../../../org/jbox2d/common/Mat22.js';
//not GWT import const Mat22

import { Mat33 } from '../../../../org/jbox2d/common/Mat33.js';
//not GWT import const Mat33

import { Rot } from '../../../../org/jbox2d/common/Rot.js';
//not GWT import const Rot

import { Vec2 } from '../../../../org/jbox2d/common/Vec2.js';
//not GWT import const Vec2

import { Vec3 } from '../../../../org/jbox2d/common/Vec3.js';
//not GWT import const Vec3

import { World } from '../../../../org/jbox2d/dynamics/World.js';
//not GWT import const World

import { Contact } from '../../../../org/jbox2d/dynamics/contacts/Contact.js';
//not GWT import const Contact

import { IDynamicStack } from '../../../../org/jbox2d/pooling/IDynamicStack.js';
//not GWT import const IDynamicStack

import { IWorldPool } from '../../../../org/jbox2d/pooling/IWorldPool.js';
//not GWT import const IWorldPool

import { DefaultWorldPool } from '../../../../org/jbox2d/pooling/normal/DefaultWorldPool.js';
//not GWT import const DefaultWorldPool

















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Keep solver scratch objects scoped to one Box2D step. 
export class GDPhysicsPool
            extends Object
         implements IWorldPool {
        

    private readonly pool: DefaultWorldPool = new DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE);

    private readonly rotationStack: ArrayList<Rot> = new ArrayList<Rot>();

    private readonly vectorStack: ArrayList<Vec2> = new ArrayList<Vec2>();

    private rotations: number= 0;

    private vectors: number= 0;

    step(world: World, seconds: number, velocityIterations: number, positionIterations: number){

    let startRotations: number = this.rotations;;
    

    let startVectors: number = this.vectors;;
    
world.step(seconds, velocityIterations, positionIterations);
    

                        if(this.rotations > startRotations)
                        
                                    {
                                    this.pushRot((this.rotations -startRotations | 0));
    

                                    }
                                

                        if(this.vectors > startVectors)
                        
                                    {
                                    this.pushVec2((this.vectors -startVectors | 0));
    

                                    }
                                
}


    public popRot(): Rot{

                        if(this.rotations == this.rotationStack!.length)
                        
                                    {
                                    this.rotationStack!.add(new Rot());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.rotationStack!.get(((this.rotations= this.rotations +1 | 0) - 1 | 0));;
    
}


    public pushRot(count: number){

                        if(count < 0 || count > this.rotations)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Rotation pool underflow");
                    

                                    }
                                
this.rotations= this.rotations -count | 0;
    
}


    public popVec2(): Vec2{

                        if(this.vectors == this.vectorStack!.length)
                        
                                    {
                                    this.vectorStack!.add(new Vec2());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.vectorStack!.get(((this.vectors= this.vectors +1 | 0) - 1 | 0));;
    
}


    public popVec2Array(count: number): Vec2[]{

    let values: Vec2[] = new Array(count).fill(null);;
    




                        for (
    let index: number = 0;index < count; index++)
        {
values[index]= this.popVec2();
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        return values;
    
}


    public pushVec2(count: number){

                        if(count < 0 || count > this.vectors)
                        
                                    {
                                    


                            throw new IllegalArgumentException("Vector pool underflow");
                    

                                    }
                                
this.vectors= this.vectors -count | 0;
    
}


    public getPolyContactStack(): IDynamicStack<Contact>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getPolyContactStack();;
    
}


    public getCircleContactStack(): IDynamicStack<Contact>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getCircleContactStack();;
    
}


    public getPolyCircleContactStack(): IDynamicStack<Contact>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getPolyCircleContactStack();;
    
}


    public getEdgeCircleContactStack(): IDynamicStack<Contact>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getEdgeCircleContactStack();;
    
}


    public getEdgePolyContactStack(): IDynamicStack<Contact>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getEdgePolyContactStack();;
    
}


    public getChainCircleContactStack(): IDynamicStack<Contact>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getChainCircleContactStack();;
    
}


    public getChainPolyContactStack(): IDynamicStack<Contact>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getChainPolyContactStack();;
    
}


    public popVec3(): Vec3{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.popVec3();;
    
}


    public popVec3Array(count: number): Vec3[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.popVec3Array(count);;
    
}


    public pushVec3(count: number){
this.pool.pushVec3(count);
    
}


    public popMat22(): Mat22{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.popMat22();;
    
}


    public popMat22Array(count: number): Mat22[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.popMat22Array(count);;
    
}


    public pushMat22(count: number){
this.pool.pushMat22(count);
    
}


    public popMat33(): Mat33{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.popMat33();;
    
}


    public pushMat33(count: number){
this.pool.pushMat33(count);
    
}


    public popAABB(): AABB{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.popAABB();;
    
}


    public popAABBArray(count: number): AABB[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.popAABBArray(count);;
    
}


    public pushAABB(count: number){
this.pool.pushAABB(count);
    
}


    public getCollision(): Collision{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getCollision();;
    
}


    public getTimeOfImpact(): TimeOfImpact{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getTimeOfImpact();;
    
}


    public getDistance(): Distance{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getDistance();;
    
}


    public getFloatArray(count: number): number[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getFloatArray(count);;
    
}


    public getIntArray(count: number): number[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getIntArray(count);;
    
}


    public getVec2Array(count: number): Vec2[]{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        return this.pool.getVec2Array(count);;
    
}


}

