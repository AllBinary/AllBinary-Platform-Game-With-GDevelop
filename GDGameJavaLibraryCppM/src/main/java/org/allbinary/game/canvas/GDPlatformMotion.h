
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H

        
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
        
#include <java/util/ArrayList.h>
#include <java/util/IdentityHashMap.h>
#include <java/util/WeakHashMap.h>
class GDGameLayer;
class GDMutableGrid;
class GDPrimitiveDrawing;
class GDMarchingField;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Body;
#if !__has_include("org/allbinary/game/canvas/GDPlatformerTrajectory.h") && __has_include("GDPlatformerTrajectory.h")
#include "GDPlatformerTrajectory.h"
#else
class GDPlatformerTrajectory;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
class GDPlatformMotion
            : public virtual Object
             {
private: class Body;

//inner= member=true isStatic=static
private: class Body
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Body();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Body(JavaBlank javaBlank);
        
    public: JavaArray<std::string> controls = {};

    public: double vx = {};

    public: double vy = {};

    public: double remainderX = {};

    public: double remainderY = {};

    public: bool grounded_ = {};

    public: bool footOrigin = {};

    public: int64_t graceMillis = {};

    public: int64_t remainingMillis = {};

    public: bool initialStep = {};

    public: bool paused = {};

    public: bool canJump_ = {};

    public: bool jump = {};

    public: bool jumpHeld = {};

    public: bool touchJumpHeld = {};

    public: double jumpSpeed_ = {};

    public: bool customJumpSpeed = {};

    public: bool evaluator = {};

    public: bool customSustain = {};

    public: double gravity_ = {};

    public: double maxFall_ = {};

    public: bool customGravity = {};

    public: bool customMaxFall = {};

    public: double flightTime = {};

    public: double flightSpeed = {};

    public: double flightSustain = {};

    public: double sustainLeft = {};

    public: double sustainDuration = {};

    public: bool diving = {};

    public: bool requestDive = {};

    public: bool dashHeld = {};

    public: bool dashing = {};

    public: bool dashReady = {};

    public: int32_t facing = {};

    public: double dashTime = {};

    public: double dashInitial = {};

    public: double dashAcceleration = {};

    public: double dashMax = {};

    public: double dashGravity = {};

    public: double minDuration = {};

    public: double maxDuration = {};

    public: double diveSpeed = {};

    public: double diveGravity = {};

    public: double diveLimit = {};

    public: int32_t move = {};

    public: double speedLimit = {};

    public: double maxSpeed = {};

    public: bool ignoreControls_ = {};

    public: bool jumpThrough_ = {};

    public: bool climbing = {};

    public: bool grabLadder = {};

    public: int32_t climb = {};

    public: void javaFields();

};

            
    private: static /*final*/JavaFin<JavaArray<int32_t>> WHOLE_OBJECT;


            
    public: GDPlatformMotion();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPlatformMotion(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, Body*>*> bodies = {};

    private: /*final*/JavaFin<IdentityHashMap<BasicArrayList*, JavaArray<int32_t>>*> bounds = {};

    private: /*final*/JavaFin<ArrayList<BasicArrayList*>*> surfaces = {};

    private: /*final*/JavaFin<ArrayList<BasicArrayList*>*> ladders = {};

    private: Body* body(GDGameLayer* layer);

    public: void reset();

    public: void beginFrame();

    public: void addLadders(BasicArrayList* platforms);

    public: void addLadders(BasicArrayList* platforms, JavaArray<int32_t> rectangles);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: void addJumpThroughTiles(BasicArrayList* platforms, JavaArray<int32_t> rectangles);
    public: //array parameters by reference: temporaries

    public: bool onLadder(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    private: bool nearLadder(GDGameLayer* layer);

    public: void addSurfaces(BasicArrayList* platforms);

    public: bool contains(GDGameLayer* target, int32_t x, int32_t y);

    public: void addSurfaces(BasicArrayList* platforms, JavaArray<int32_t> rectangles);
    public: //array parameters by reference: temporaries

    public: bool falling(GDGameLayer* layer);

    public: bool grounded(GDGameLayer* layer);

    public: void markFootOrigin(GDGameLayer* layer);

    public: bool canJump(GDGameLayer* layer);

    public: void allowJump(GDGameLayer* layer);

    public: double jumpSpeed(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: void configureEvaluator(BasicArrayList* characters, double gravity_, double maxFall_, double maxSpeed, double sustain, double height);

    public: double gravity(GDGameLayer* layer);

    public: double maxFall(GDGameLayer* layer);

    public: double sustain(GDGameLayer* layer);

    public: void gravity(GDGameLayer* layer, double value);

    public: void maxFall(GDGameLayer* layer, double value);

    public: void sustain(GDGameLayer* layer, double value);

    public: void jumpHeight(GDGameLayer* layer, double height);

    public: void drawJump(GDGameLayer* layer, GDPrimitiveDrawing* painter);

    public: double evaluateJump(GDGameLayer* layer, std::string property, double value, double sustain);

    public: void jumpSpeed(GDGameLayer* layer, double value);

    public: void coyoteTime(GDGameLayer* layer, double seconds);

    public: bool canCoyoteJump(GDGameLayer* layer);

    public: bool jumping(GDGameLayer* layer);

    public: bool hasBodies();

    public: bool usesLayerBounds(GDGameLayer* layer);

    public: double horizontalSpeed(GDGameLayer* layer);

    public: bool moving(GDGameLayer* layer);

    public: bool movingEvenALittle(GDGameLayer* layer);

    public: void setMaximumSpeed(GDGameLayer* layer, double value);

    public: double maximumSpeed(GDGameLayer* layer);

    public: void ignoreControls(GDGameLayer* layer, bool ignore);

    public: void jumpThrough(GDGameLayer* layer, bool jumpThrough_);

    public: void active(GDGameLayer* layer, bool active);

    public: void configureDive(GDGameLayer* layer, double speed, double gravity_, double limit);

    public: void configureDash(GDGameLayer* layer, double initial, double acceleration, double maximum, double gravity_, double minimumTime, double maximumTime);

    public: void dash(GDGameLayer* layer);

    public: void dive(GDGameLayer* layer);

    public: void setJumpSustain(GDGameLayer* layer, double seconds);

    public: void mapControls(GDGameLayer* layer, std::string up, std::string left, std::string down, std::string right, std::string jump);

    public: void remappedControls(GDGameLayer* layer, GDInstructionState* state, bool defaults);

    public: void defaultControls(GDGameLayer* layer, GDInstructionState* state);

    public: void touchControls(GDGameLayer* layer, GDInstructionState* state, std::string mapper, BasicArrayList* sticks, BasicArrayList* buttons);

    public: void control(GDGameLayer* layer, std::string command);

                //@Throws(Exception.constructor)
            
    public: void step(GDGameLayer* layer, int64_t elapsed, double gravity_, double maxFall_, double jump, double maxSpeed, double acceleration, double deceleration);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/IdentityHashMap.h>)
#include <java/util/IdentityHashMap.h>
#endif
#if __has_include(<java/util/WeakHashMap.h>)
#include <java/util/WeakHashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDMutableGrid.h>)
#include <org/allbinary/game/layer/GDMutableGrid.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDPrimitiveDrawing.h>)
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDMarchingField.h>)
#include <org/allbinary/game/layer/GDMarchingField.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDPlatformerTrajectory.h")
#include "org/allbinary/game/canvas/GDPlatformerTrajectory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif

        #endif
    
