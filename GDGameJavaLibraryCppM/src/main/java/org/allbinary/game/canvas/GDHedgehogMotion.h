
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>
#include <java/util/IdentityHashMap.h>
class GDGameLayer;
class GDObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Body;
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
//class Profile;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Fixed-step ground and air motion on a Tiled polygon profile. 
class GDHedgehogMotion
            : public virtual Object
             {
private: class Body;
public: class Profile;

//inner= member=true isStatic=static
private: class Body
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Body(JavaBlank javaBlank);
        
    public: double x = {};

    public: double y = {};

    public: double vx = {};

    public: double vy = {};

    public: bool grounded = {};

    public: bool placed = {};

    public: bool left = {};

    public: bool right = {};

    public: bool jump = {};

    public: bool previousJump = {};

public: Body(GDGameLayer* layer);
public: void javaConstruct(GDGameLayer* layer);

};

            
//inner= member=true isStatic=static
public: class Profile
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Profile(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<ArrayList<JavaArray<int32_t>>*> edges = {};

public: Profile(std::string encoded);
public: void javaConstruct(std::string encoded);

    public: double support(double x, double bottom, double above, double below);

    public: void javaFields();

};

            
    private: static double approach(double value, double target, double change);


            
    public: GDHedgehogMotion();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDHedgehogMotion(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<IdentityHashMap<GDGameLayer*, Body*>*> bodies = {};

    private: Body* body(GDGameLayer* layer);

    public: void reset();

    public: void control(GDGameLayer* layer, std::string control);

                //@Throws(Exception.constructor)
            
    public: void step(GDGameLayer* layer, GDInstructionState* state, Profile* profile, int64_t milliseconds, std::string name, bool controls, double gravity, double jump, double maxSpeed, double fallLimit, double acceleration, double airAcceleration, double friction, double braking, double jumpReducer, double originToFoot, double sensor);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/IdentityHashMap.h>)
#include <java/util/IdentityHashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
