
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>
#include <java/util/HashMap.h>
#include <java/util/IdentityHashMap.h>
#include <java/util/Iterator.h>
class GDGameLayer;
class GDObject;
class GDUtil;
class BasicArrayList;
class CircleShape;
class PolygonShape;
class Vec2;
class Body;
class BodyDef;
class BodyType;
class FixtureDef;
class World;
class FrictionJointDef;
class GearJointDef;
class Joint;
class PrismaticJoint;
class RevoluteJoint;
class WheelJoint;
class MouseJoint;
class MouseJointDef;
class RevoluteJointDef;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDPhysicsPool.h") && __has_include("GDPhysicsPool.h")
#include "GDPhysicsPool.h"
#else
class GDPhysicsPool;
#endif
//class Entry;
//class Config;
#if !__has_include("org/allbinary/game/canvas/GDPhysicsContacts.h") && __has_include("GDPhysicsContacts.h")
#include "GDPhysicsContacts.h"
#else
class GDPhysicsContacts;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstruction.h") && __has_include("GDInstruction.h")
#include "GDInstruction.h"
#else
class GDInstruction;
#endif
//class Drive;
#if !__has_include("org/allbinary/game/canvas/GDPhysicsJoints.h") && __has_include("GDPhysicsJoints.h")
#include "GDPhysicsJoints.h"
#else
class GDPhysicsJoints;
#endif
#if !__has_include("org/allbinary/game/canvas/GDPhysicsJointSettings.h") && __has_include("GDPhysicsJointSettings.h")
#include "GDPhysicsJointSettings.h"
#else
class GDPhysicsJointSettings;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // One Box2D world per active scene. Only layouts with Physics2 request this class. 
class GDPhysicsWorld
            : public virtual Object
             {
private: class Config;
private: class Entry;
private: class Drive;

//inner= member=true isStatic=static
private: class Config
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Config();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Config(JavaBlank javaBlank);
        
    public: std::string activationName = {};

    public: /*final*/JavaFin<BodyDef*> body_ = {};

    public: /*final*/JavaFin<FixtureDef*> fixture = {};

    public: /*final*/JavaFin<HashMap<std::string, Vec2*>*> anchors = {};

    public: bool circle = {};

    public: double width = {};

    public: double height = {};

    public: double offsetX = {};

    public: double offsetY = {};

    public: bool draggable = {};

    public: std::string button = {};

    public: double force_ = {};

    public: double frequency = {};

    public: double damping_ = {};

    public: void javaFields();

};

            
//inner= member=true isStatic=static
private: class Entry
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Entry(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<Body*> body_ = {};

    public: /*final*/JavaFin<Config*> config = {};

    public: int32_t x = {};

    public: int32_t y = {};

    public: int16_t angle = {};

    public: int32_t seen = {};

    public: int32_t dragId = {};

    public: int32_t dragPointer = {};

    public: bool trackingContacts = {};

    public: /*final*/JavaFin<GDPhysicsContacts*> contacts = {};

public: Entry(Body* body_, Config* config, GDObject* anyType);
public: void javaConstruct(Body* body_, Config* config, GDObject* anyType);

    public: void javaFields();

};

            // collision filtering, while a bounded impulse follows the requested relative pose.
//inner= member=true isStatic=static
private: class Drive
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Drive(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<Vec2*> offset = {};

    public: float angle = {};

    public: float force_ = {};

    public: float torque_ = {};

    public: float correction = {};

public: Drive(GDInstruction* data, float scale);
public: void javaConstruct(GDInstruction* data, float scale);

    public: void step(Joint* joint, float dt);

};

            

            
    public: GDPhysicsWorld();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPhysicsWorld(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<GDPhysicsPool*> pool = {};

    private: /*final*/JavaFin<World*> world = {};

    private: /*final*/JavaFin<Body*> fixed = {};

    private: /*final*/JavaFin<IdentityHashMap<GDGameLayer*, Entry*>*> bodies = {};

    private: /*final*/JavaFin<ArrayList<Entry*>*> contactQueries = {};

    private: /*final*/JavaFin<HashMap<int32_t, Joint*>*> joints = {};

    private: /*final*/JavaFin<HashMap<std::string, GDGameLayer*>*> cameraTargets = {};

    public: void followCamera(std::string name, GDGameLayer* layer);

    private: /*final*/JavaFin<HashMap<std::string, Config*>*> templates = {};

    private: int32_t sequence = {};

    private: float scale = {};

    private: double rate = {};

    public: double timeScale();

    public: void timeScale(double rate);

    public: void gravity(double x, double y);

    private: int32_t frame = {};

    public: bool ready();

    public: void restorePlacement(GDGameLayer* layer);

    public: void begin(double scale, double gravityX, double gravityY);

                //@Throws(Exception.constructor)
            
    public: void bind(BasicArrayList* layers, std::string name, std::string bodyType, std::string shape, double width, double height, double offsetX, double offsetY, double density, double friction, double restitution, double gravityScale, double linearDamping, double angularDamping, bool fixedRotation, bool bullet, bool canSleep, int32_t category, int32_t mask, bool draggable, std::string button, double force_, double frequency, double damping_);

    public: void configureActivation(std::string anyType, std::string behavior);

    public: void anchor(std::string anyType, std::string point, double x, double y);

    public: bool hasAnchor(GDGameLayer* layer, std::string name);

    public: double anchorValue(GDGameLayer* layer, std::string name, bool horizontal);

    private: Vec2* point(double x, double y);

    private: Vec2* center(GDObject* anyType);

    private: Entry* attach(GDGameLayer* layer, std::string name);

    private: /*final*/JavaFin<IdentityHashMap<Joint*, Drive*>*> drives = {};

                //@Throws(Exception.constructor)
            
    public: int32_t connect(std::string type, GDGameLayer* first, GDGameLayer* second, GDInstruction* data);

                //@Throws(Exception.constructor)
            
    public: int32_t gear(GDInstruction* data);

    private: float inverseStep = {};

    public: bool sleeping(GDGameLayer* layer);

    public: bool firstJointBody(GDGameLayer* layer, int32_t id);

                //@Throws(Exception.constructor)
            
    public: void changeGravityY(GDInstruction* data);

    public: double jointValue(std::string property, int32_t id);

                //@Throws(Exception.constructor)
            
    public: void adjustJoint(std::string type, GDInstruction* data);

    private: int32_t add(Joint* joint);

    public: int32_t mouse(GDGameLayer* layer, double x, double y, double force_, double frequency, double damping_);

    public: void target(int32_t id, double x, double y);

    public: void remove(int32_t id);

    public: int32_t pivot(GDGameLayer* layer, double x, double y, bool limit, double reference, double lower, double upper, bool motor, double speed, double torque_);

    public: double reactionForce(int32_t id);

    private: Body* body(GDGameLayer* layer);

    public: bool stationary(GDGameLayer* layer);

    public: void stationaryMode(GDGameLayer* layer);

    public: void fixedRotation(GDGameLayer* layer, bool fixed);

    public: void resizeCircle(GDGameLayer* layer, int32_t diameter);

    public: double velocity(GDGameLayer* layer, bool velocityX);

    public: void velocity(GDGameLayer* layer, double x, double y);

    public: double damping(GDGameLayer* layer);

    public: void damping(GDGameLayer* layer, double value);

    public: void torque(GDGameLayer* layer, double value);

    public: bool dragging(GDGameLayer* layer);

    public: void release(GDGameLayer* layer);

    public: void dragButton(GDGameLayer* layer, std::string name);

    public: void dragSetting(GDGameLayer* layer, std::string property, double value);

    public: double mass(GDGameLayer* layer);

    public: double massCenter(GDGameLayer* layer, bool horizontal);

    public: void impulseToward(GDGameLayer* layer, double magnitude, double x, double y, double px, double py);

    public: void impulseAt(GDGameLayer* layer, double x, double y, double px, double py);

    public: void forceAt(GDGameLayer* layer, double x, double y, double px, double py);

    public: void dynamic(GDGameLayer* layer);

    public: void force(GDGameLayer* layer, double strength, double x, double y, double px, double py);

    public: bool touching(GDGameLayer* layer, ArrayList<GDGameLayer*>* others, bool started);

    public: bool touching(GDGameLayer* layer, GDGameLayer* other, bool started);

                //@Throws(Exception.constructor)
            
    public: void step(GDInstructionState* state, int64_t elapsed);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<java/util/IdentityHashMap.h>)
#include <java/util/IdentityHashMap.h>
#endif
#if __has_include(<java/util/Iterator.h>)
#include <java/util/Iterator.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDUtil.h>)
#include <org/allbinary/game/layout/GDUtil.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/jbox2d/collision/shapes/CircleShape.h>)
#include <org/jbox2d/collision/shapes/CircleShape.h>
#endif
#if __has_include(<org/jbox2d/collision/shapes/PolygonShape.h>)
#include <org/jbox2d/collision/shapes/PolygonShape.h>
#endif
#if __has_include(<org/jbox2d/common/Vec2.h>)
#include <org/jbox2d/common/Vec2.h>
#endif
#if __has_include(<org/jbox2d/dynamics/Body.h>)
#include <org/jbox2d/dynamics/Body.h>
#endif
#if __has_include(<org/jbox2d/dynamics/BodyDef.h>)
#include <org/jbox2d/dynamics/BodyDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/BodyType.h>)
#include <org/jbox2d/dynamics/BodyType.h>
#endif
#if __has_include(<org/jbox2d/dynamics/FixtureDef.h>)
#include <org/jbox2d/dynamics/FixtureDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/World.h>)
#include <org/jbox2d/dynamics/World.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/FrictionJointDef.h>)
#include <org/jbox2d/dynamics/joints/FrictionJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/GearJointDef.h>)
#include <org/jbox2d/dynamics/joints/GearJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/Joint.h>)
#include <org/jbox2d/dynamics/joints/Joint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/PrismaticJoint.h>)
#include <org/jbox2d/dynamics/joints/PrismaticJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/RevoluteJoint.h>)
#include <org/jbox2d/dynamics/joints/RevoluteJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/WheelJoint.h>)
#include <org/jbox2d/dynamics/joints/WheelJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/MouseJoint.h>)
#include <org/jbox2d/dynamics/joints/MouseJoint.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/MouseJointDef.h>)
#include <org/jbox2d/dynamics/joints/MouseJointDef.h>
#endif
#if __has_include(<org/jbox2d/dynamics/joints/RevoluteJointDef.h>)
#include <org/jbox2d/dynamics/joints/RevoluteJointDef.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsPool.h")
#include "org/allbinary/game/canvas/GDPhysicsPool.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsContacts.h")
#include "org/allbinary/game/canvas/GDPhysicsContacts.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsJoints.h")
#include "org/allbinary/game/canvas/GDPhysicsJoints.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsJointSettings.h")
#include "org/allbinary/game/canvas/GDPhysicsJointSettings.h"
#endif

        #endif
    
