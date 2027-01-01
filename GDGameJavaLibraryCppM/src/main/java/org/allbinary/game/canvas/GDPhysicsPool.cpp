
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPhysicsPool.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
#include <java/util/ArrayList.h>

      
#include <org/jbox2d/collision/AABB.h>

      
#include <org/jbox2d/collision/Collision.h>

      
#include <org/jbox2d/collision/Distance.h>

      
#include <org/jbox2d/collision/TimeOfImpact.h>

      
#include <org/jbox2d/common/Mat22.h>

      
#include <org/jbox2d/common/Mat33.h>

      
#include <org/jbox2d/common/Rot.h>

      
#include <org/jbox2d/common/Vec2.h>

      
#include <org/jbox2d/common/Vec3.h>

      
#include <org/jbox2d/dynamics/World.h>

      
#include <org/jbox2d/dynamics/contacts/Contact.h>

      
#include <org/jbox2d/pooling/IDynamicStack.h>

      
#include <org/jbox2d/pooling/IWorldPool.h>

      
#include <org/jbox2d/pooling/normal/DefaultWorldPool.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Keep solver scratch objects scoped to one Box2D step. 

GDPhysicsPool::GDPhysicsPool() : GDPhysicsPool(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPhysicsPool::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDPhysicsPool::GDPhysicsPool(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDPhysicsPool::step(World* world, float seconds, int32_t velocityIterations, int32_t positionIterations) -> void{

    int32_t startRotations = this->rotations;;
    

    int32_t startVectors = this->vectors;;
    
(JavaTemps(), javaHere(world)->step(seconds, velocityIterations, positionIterations));
    

                        if(this->rotations > startRotations)
                        
                                    {
                                    (JavaTemps(), this->pushRot(this->rotations -startRotations));
    

                                    }
                                

                        if(this->vectors > startVectors)
                        
                                    {
                                    (JavaTemps(), this->pushVec2(this->vectors -startVectors));
    

                                    }
                                
}


    auto GDPhysicsPool::popRot() -> Rot*{

                        if((JavaTemps(), this->rotations == javaHere(this->rotationStack)->size()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->rotationStack)->add(JavaTemps().keep(JavaNew<Rot>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->rotationStack)->get(this->rotations++));;
}


    auto GDPhysicsPool::pushRot(int32_t count) -> void{

                        if(count < 0 || count > this->rotations)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Rotation pool underflow"));

                                    }
                                
this->rotations -= count;
    
}


    auto GDPhysicsPool::popVec2() -> Vec2*{

                        if((JavaTemps(), this->vectors == javaHere(this->vectorStack)->size()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->vectorStack)->add(JavaTemps().keep(JavaNew<Vec2>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->vectorStack)->get(this->vectors++));;
}


    auto GDPhysicsPool::popVec2Array(int32_t count) -> JavaArray<Vec2*>{

    JavaArray<Vec2*> values = (JavaTemps(), JavaArray<Vec2*>(count));;
    



        
                        for (
    int32_t index = 0;index < count; index++)
        {
(JavaTemps(), values[index]= javaFresh(this->popVec2()));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return values;
}


    auto GDPhysicsPool::pushVec2(int32_t count) -> void{

                        if(count < 0 || count > this->vectors)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Vector pool underflow"));

                                    }
                                
this->vectors -= count;
    
}


    auto GDPhysicsPool::getPolyContactStack() -> IDynamicStack<Contact*>*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getPolyContactStack());;
}


    auto GDPhysicsPool::getCircleContactStack() -> IDynamicStack<Contact*>*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getCircleContactStack());;
}


    auto GDPhysicsPool::getPolyCircleContactStack() -> IDynamicStack<Contact*>*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getPolyCircleContactStack());;
}


    auto GDPhysicsPool::getEdgeCircleContactStack() -> IDynamicStack<Contact*>*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getEdgeCircleContactStack());;
}


    auto GDPhysicsPool::getEdgePolyContactStack() -> IDynamicStack<Contact*>*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getEdgePolyContactStack());;
}


    auto GDPhysicsPool::getChainCircleContactStack() -> IDynamicStack<Contact*>*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getChainCircleContactStack());;
}


    auto GDPhysicsPool::getChainPolyContactStack() -> IDynamicStack<Contact*>*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getChainPolyContactStack());;
}


    auto GDPhysicsPool::popVec3() -> Vec3*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->popVec3());;
}


    auto GDPhysicsPool::popVec3Array(int32_t count) -> JavaArray<Vec3*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->popVec3Array(count));;
}


    auto GDPhysicsPool::pushVec3(int32_t count) -> void{
(JavaTemps(), javaHere(this->pool)->pushVec3(count));
    
}


    auto GDPhysicsPool::popMat22() -> Mat22*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->popMat22());;
}


    auto GDPhysicsPool::popMat22Array(int32_t count) -> JavaArray<Mat22*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->popMat22Array(count));;
}


    auto GDPhysicsPool::pushMat22(int32_t count) -> void{
(JavaTemps(), javaHere(this->pool)->pushMat22(count));
    
}


    auto GDPhysicsPool::popMat33() -> Mat33*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->popMat33());;
}


    auto GDPhysicsPool::pushMat33(int32_t count) -> void{
(JavaTemps(), javaHere(this->pool)->pushMat33(count));
    
}


    auto GDPhysicsPool::popAABB() -> AABB*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->popAABB());;
}


    auto GDPhysicsPool::popAABBArray(int32_t count) -> JavaArray<AABB*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->popAABBArray(count));;
}


    auto GDPhysicsPool::pushAABB(int32_t count) -> void{
(JavaTemps(), javaHere(this->pool)->pushAABB(count));
    
}


    auto GDPhysicsPool::getCollision() -> Collision*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getCollision());;
}


    auto GDPhysicsPool::getTimeOfImpact() -> TimeOfImpact*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getTimeOfImpact());;
}


    auto GDPhysicsPool::getDistance() -> Distance*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getDistance());;
}


    auto GDPhysicsPool::getFloatArray(int32_t count) -> JavaArray<float>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getFloatArray(count));;
}


    auto GDPhysicsPool::getIntArray(int32_t count) -> JavaArray<int32_t>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getIntArray(count));;
}


    auto GDPhysicsPool::getVec2Array(int32_t count) -> JavaArray<Vec2*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->pool)->getVec2Array(count));;
}


    auto GDPhysicsPool::javaFields() -> void{
(JavaTemps(), this->pool= javaFresh(JavaNew<DefaultWorldPool>(javaRaw(World::WORLD_POOL_SIZE), javaRaw(World::WORLD_POOL_CONTAINER_SIZE)).get()));
    
(JavaTemps(), this->rotationStack= javaFresh(JavaNew<ArrayList<Rot*>>().get()));
    
(JavaTemps(), this->vectorStack= javaFresh(JavaNew<ArrayList<Vec2*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_CPP
