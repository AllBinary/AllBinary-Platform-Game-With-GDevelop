
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/HashMap.h>
class Vec2;
class Joint;
class DistanceJoint;
class FrictionJoint;
class GearJoint;
class MouseJoint;
class PrismaticJoint;
class PulleyJoint;
class RevoluteJoint;
class RopeJoint;
class WeldJoint;
class WheelJoint;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
class GDPhysicsJointSettings
            : public virtual Object
             {

    private: static double axisAngle(Vec2* axis);

    private: static int32_t id(HashMap<int32_t, Joint*>* joints, Joint* joint);

    public: static double read(HashMap<int32_t, Joint*>* joints, Joint* joint, std::string property, float scale, float inverseDt);

    public: static void update(Joint* joint, std::string property, double value, float scale);


            
    public: GDPhysicsJointSettings();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPhysicsJointSettings(JavaBlank javaBlank);
        
};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H_COMPLETE
        #if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<org/jbox2d/common/Vec2.h>)
#include <org/jbox2d/common/Vec2.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/Joint.h>)
#include <org/jbox2d/dynamics/joints/Joint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/DistanceJoint.h>)
#include <org/jbox2d/dynamics/joints/DistanceJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/FrictionJoint.h>)
#include <org/jbox2d/dynamics/joints/FrictionJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/GearJoint.h>)
#include <org/jbox2d/dynamics/joints/GearJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/MouseJoint.h>)
#include <org/jbox2d/dynamics/joints/MouseJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/PrismaticJoint.h>)
#include <org/jbox2d/dynamics/joints/PrismaticJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/PulleyJoint.h>)
#include <org/jbox2d/dynamics/joints/PulleyJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/RevoluteJoint.h>)
#include <org/jbox2d/dynamics/joints/RevoluteJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/RopeJoint.h>)
#include <org/jbox2d/dynamics/joints/RopeJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/WeldJoint.h>)
#include <org/jbox2d/dynamics/joints/WeldJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/WheelJoint.h>)
#include <org/jbox2d/dynamics/joints/WheelJoint.h>
#endif

        #endif
    
