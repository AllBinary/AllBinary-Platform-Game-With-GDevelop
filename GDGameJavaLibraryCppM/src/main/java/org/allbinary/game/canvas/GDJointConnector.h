
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>
class GDGameLayer;
class GDObject;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDInstruction.h") && __has_include("GDInstruction.h")
#include "GDInstruction.h"
#else
class GDInstruction;
#endif
#if !__has_include("org/allbinary/game/canvas/GDPhysicsJoints.h") && __has_include("GDPhysicsJoints.h")
#include "GDPhysicsJoints.h"
#else
class GDPhysicsJoints;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Converts the JointConnector extension's marker sprites into Physics2 constraints. 
class GDJointConnector
            : public virtual Object
             {

    private: static inline const /*final*/std::string ID = "JointID";

    private: static inline const /*final*/double WELD_FREQUENCY = 30;

    private: static inline const /*final*/double WELD_DAMPING = 1;

    public: static bool contains(GDObject* area, GDObject* point);

    private: static std::string number(double value);

                //@Throws(Exception.constructor)
            
    public: static bool execute(GDInstruction* data, std::string type, JavaArray<GDGameLayer*> picked, int32_t index);
    public: //array parameters by reference: temporaries


            
    public: GDJointConnector();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDJointConnector(JavaBlank javaBlank);
        
    private: int32_t joint = {};

    private: double distance = {};

    private: double frequency = {};

    private: double damping = {};

    private: double breakingForce = {};

    private: bool motor = {};

    private: double speed = {};

    private: double torque = {};

    private: bool limits = {};

    private: double lower = {};

    private: double upper = {};

    public: void configure(double distance, double frequency, double damping, double breakingForce, bool motor, double speed, double torque, bool limits, double lower, double upper);

                //@Throws(Exception.constructor)
            
    private: int32_t create(GDInstruction* data, std::string operation, GDGameLayer* marker, GDGameLayer* first, GDGameLayer* second, bool commonAnchor);

                //@Throws(Exception.constructor)
            
    private: void connect(GDInstruction* data, std::string operation, GDGameLayer* marker, ArrayList<GDGameLayer*>* bodies);

                //@Throws(Exception.constructor)
            
    private: bool update(GDInstruction* data, std::string operation);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsJoints.h")
#include "org/allbinary/game/canvas/GDPhysicsJoints.h"
#endif

        #endif
    
