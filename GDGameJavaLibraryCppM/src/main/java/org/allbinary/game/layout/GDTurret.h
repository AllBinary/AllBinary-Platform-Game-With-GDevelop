
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
class GDGameLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layout/GDObject.h") && __has_include("GDObject.h")
#include "GDObject.h"
#else
class GDObject;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Per-instance aiming and post-event movement from the Turret behavior. 
class GDTurret
            : public virtual Object
             {

    private: static double degrees(double value);

    public: using JavaTwoStep = void;
    public: explicit GDTurret(JavaBlank javaBlank);
        
    public: /*final*/std::string name = {};

    private: /*final*/double minimum = {};

    private: /*final*/double maximum = {};

    private: /*final*/double speedMax = {};

    private: /*final*/double acceleration = {};

    private: /*final*/double deceleration = {};

    private: /*final*/bool rotate = {};

    private: /*final*/double origin = {};

    private: double angle_ = {};

    private: double speed = {};

    private: bool clockwise = {};

    private: bool counterClockwise = {};

    private: bool moved = {};

public: GDTurret(std::string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate);
public: void javaConstruct(std::string name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate);

    private: double limit(double value);

    private: double target(GDObject* anyType, double x, double y);

    public: double angle();

    public: bool moving();

    public: void moveClockwise();

    public: void moveCounterClockwise();

    public: void moveToward(GDObject* anyType, double x, double y, double margin);

    public: void aimToward(GDGameLayer* layer, double x, double y);

    public: void aim(GDGameLayer* layer, double value);

    public: void step(GDGameLayer* layer, int64_t elapsedMillis);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H_COMPLETE
        #if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif

        #endif
    
