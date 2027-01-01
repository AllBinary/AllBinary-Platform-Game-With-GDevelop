
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Boolean.h"
        
class Vec2;
class Body;
class DistanceJointDef;
class FrictionJointDef;
class JointDef;
class PrismaticJointDef;
class PulleyJointDef;
class RevoluteJointDef;
class RopeJointDef;
class WeldJointDef;
class WheelJointDef;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstruction.h") && __has_include("GDInstruction.h")
#include "GDInstruction.h"
#else
class GDInstruction;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Build a constraint from the two independent world-space anchors supplied by Physics2. 
class GDPhysicsJoints
            : public virtual Object
             {

    public: static bool enabled(std::string value);

    private: static float angle(double degrees);

    private: static Vec2* axis(Body* owner, double degrees);

                //@Throws(Exception.constructor)
            
    private: static Vec2* position(GDInstruction* action, int32_t index, float scale);

                //@Throws(Exception.constructor)
            
    public: static JointDef* create(std::string type, Body* a, Body* b, GDInstruction* data, float scale);

    public: using JavaTwoStep = void;
    public: explicit GDPhysicsJoints(JavaBlank javaBlank);
        
private: GDPhysicsJoints();
public: void javaConstruct();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H_COMPLETE
        #if __has_include(<org/jbox2d/common/Vec2.h>)
#include <org/jbox2d/common/Vec2.h>
#endif
#if __has_include(<org/jbox2d/dynamics/Body.h>)
#include <org/jbox2d/dynamics/Body.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/DistanceJointDef.h>)
#include <org/jbox2d/dynamics/joints/DistanceJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/FrictionJointDef.h>)
#include <org/jbox2d/dynamics/joints/FrictionJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/JointDef.h>)
#include <org/jbox2d/dynamics/joints/JointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/PrismaticJointDef.h>)
#include <org/jbox2d/dynamics/joints/PrismaticJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/PulleyJointDef.h>)
#include <org/jbox2d/dynamics/joints/PulleyJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/RevoluteJointDef.h>)
#include <org/jbox2d/dynamics/joints/RevoluteJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/RopeJointDef.h>)
#include <org/jbox2d/dynamics/joints/RopeJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/WeldJointDef.h>)
#include <org/jbox2d/dynamics/joints/WeldJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/WheelJointDef.h>)
#include <org/jbox2d/dynamics/joints/WheelJointDef.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif

        #endif
    
