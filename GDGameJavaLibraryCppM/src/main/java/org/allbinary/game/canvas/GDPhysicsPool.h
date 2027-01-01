
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
#include <java/util/ArrayList.h>
class AABB;
class Collision;
class Distance;
class TimeOfImpact;
class Mat22;
class Mat33;
class Rot;
class Vec2;
class Vec3;
class World;
class Contact;
template<typename T1> class IDynamicStack;
#include <org/jbox2d/pooling/IWorldPool.h>
class DefaultWorldPool;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Keep solver scratch objects scoped to one Box2D step. 
class GDPhysicsPool
            : public virtual Object
            , public virtual IWorldPool {


            
    public: GDPhysicsPool();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPhysicsPool(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<DefaultWorldPool*> pool = {};

    private: /*final*/JavaFin<ArrayList<Rot*>*> rotationStack = {};

    private: /*final*/JavaFin<ArrayList<Vec2*>*> vectorStack = {};

    private: int32_t rotations = {};

    private: int32_t vectors = {};

    public: void step(World* world, float seconds, int32_t velocityIterations, int32_t positionIterations);

    public: Rot* popRot();

    public: void pushRot(int32_t count);

    public: Vec2* popVec2();

    public: JavaArray<Vec2*> popVec2Array(int32_t count);

    public: void pushVec2(int32_t count);

    public: IDynamicStack<Contact*>* getPolyContactStack();

    public: IDynamicStack<Contact*>* getCircleContactStack();

    public: IDynamicStack<Contact*>* getPolyCircleContactStack();

    public: IDynamicStack<Contact*>* getEdgeCircleContactStack();

    public: IDynamicStack<Contact*>* getEdgePolyContactStack();

    public: IDynamicStack<Contact*>* getChainCircleContactStack();

    public: IDynamicStack<Contact*>* getChainPolyContactStack();

    public: Vec3* popVec3();

    public: JavaArray<Vec3*> popVec3Array(int32_t count);

    public: void pushVec3(int32_t count);

    public: Mat22* popMat22();

    public: JavaArray<Mat22*> popMat22Array(int32_t count);

    public: void pushMat22(int32_t count);

    public: Mat33* popMat33();

    public: void pushMat33(int32_t count);

    public: AABB* popAABB();

    public: JavaArray<AABB*> popAABBArray(int32_t count);

    public: void pushAABB(int32_t count);

    public: Collision* getCollision();

    public: TimeOfImpact* getTimeOfImpact();

    public: Distance* getDistance();

    public: JavaArray<float> getFloatArray(int32_t count);

    public: JavaArray<int32_t> getIntArray(int32_t count);

    public: JavaArray<Vec2*> getVec2Array(int32_t count);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<org/jbox2d/collision/AABB.h>)
#include <org/jbox2d/collision/AABB.h>
#endif
#if __has_include(<org/jbox2d/collision/Collision.h>)
#include <org/jbox2d/collision/Collision.h>
#endif
#if __has_include(<org/jbox2d/collision/Distance.h>)
#include <org/jbox2d/collision/Distance.h>
#endif
#if __has_include(<org/jbox2d/collision/TimeOfImpact.h>)
#include <org/jbox2d/collision/TimeOfImpact.h>
#endif
#if __has_include(<org/jbox2d/common/Mat22.h>)
#include <org/jbox2d/common/Mat22.h>
#endif
#if __has_include(<org/jbox2d/common/Mat33.h>)
#include <org/jbox2d/common/Mat33.h>
#endif
#if __has_include(<org/jbox2d/common/Rot.h>)
#include <org/jbox2d/common/Rot.h>
#endif
#if __has_include(<org/jbox2d/common/Vec2.h>)
#include <org/jbox2d/common/Vec2.h>
#endif
#if __has_include(<org/jbox2d/common/Vec3.h>)
#include <org/jbox2d/common/Vec3.h>
#endif
#if __has_include(<org/jbox2d/dynamics/World.h>)
#include <org/jbox2d/dynamics/World.h>
#endif
#if __has_include(<org/jbox2d/dynamics/contacts/Contact.h>)
#include <org/jbox2d/dynamics/contacts/Contact.h>
#endif
#if __has_include(<org/jbox2d/pooling/IDynamicStack.h>)
#include <org/jbox2d/pooling/IDynamicStack.h>
#endif
#if __has_include(<org/jbox2d/pooling/IWorldPool.h>)
#include <org/jbox2d/pooling/IWorldPool.h>
#endif
#if __has_include(<org/jbox2d/pooling/normal/DefaultWorldPool.h>)
#include <org/jbox2d/pooling/normal/DefaultWorldPool.h>
#endif

        #endif
    
