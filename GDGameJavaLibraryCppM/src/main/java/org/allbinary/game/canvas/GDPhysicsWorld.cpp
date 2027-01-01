
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPhysicsWorld.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/HashMap.h>

      
#include <java/util/IdentityHashMap.h>

      
#include <java/util/Iterator.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/game/layout/GDUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/jbox2d/collision/shapes/CircleShape.h>

      
#include <org/jbox2d/collision/shapes/PolygonShape.h>

      
#include <org/jbox2d/common/Vec2.h>

      
#include <org/jbox2d/dynamics/Body.h>

      
#include <org/jbox2d/dynamics/BodyDef.h>

      
#include <org/jbox2d/dynamics/BodyType.h>

      
#include <org/jbox2d/dynamics/FixtureDef.h>

      
#include <org/jbox2d/dynamics/World.h>

      
#include <org/jbox2d/dynamics/joints/FrictionJointDef.h>

      
#include <org/jbox2d/dynamics/joints/GearJointDef.h>

      
#include <org/jbox2d/dynamics/joints/Joint.h>

      
#include <org/jbox2d/dynamics/joints/PrismaticJoint.h>

      
#include <org/jbox2d/dynamics/joints/RevoluteJoint.h>

      
#include <org/jbox2d/dynamics/joints/WheelJoint.h>

      
#include <org/jbox2d/dynamics/joints/MouseJoint.h>

      
#include <org/jbox2d/dynamics/joints/MouseJointDef.h>

      
#include <org/jbox2d/dynamics/joints/RevoluteJointDef.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDPhysicsPool.h")
#include "org/allbinary/game/canvas/GDPhysicsPool.h"
#elif __has_include("GDPhysicsPool.h")
#include "GDPhysicsPool.h"
#endif
//#include "org/allbinary/game/canvas/Entry.h"
//#include "org/allbinary/game/canvas/Config.h"
#if __has_include("org/allbinary/game/canvas/GDPhysicsContacts.h")
#include "org/allbinary/game/canvas/GDPhysicsContacts.h"
#elif __has_include("GDPhysicsContacts.h")
#include "GDPhysicsContacts.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
//#include "org/allbinary/game/canvas/Drive.h"
#if __has_include("org/allbinary/game/canvas/GDPhysicsJoints.h")
#include "org/allbinary/game/canvas/GDPhysicsJoints.h"
#elif __has_include("GDPhysicsJoints.h")
#include "GDPhysicsJoints.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsJointSettings.h")
#include "org/allbinary/game/canvas/GDPhysicsJointSettings.h"
#elif __has_include("GDPhysicsJointSettings.h")
#include "GDPhysicsJointSettings.h"
#endif
// One Box2D world per active scene. Only layouts with Physics2 request this class. 

GDPhysicsWorld::GDPhysicsWorld() : GDPhysicsWorld(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPhysicsWorld::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDPhysicsWorld::GDPhysicsWorld(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDPhysicsWorld::followCamera(std::string name, GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(this->cameraTargets)->put(name, javaRaw(layer)));
    
}


    auto GDPhysicsWorld::timeScale() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->rate;
}


    auto GDPhysicsWorld::timeScale(double rate) -> void{

                        if(rate >= 0)
                        
                                    {
                                    this->rate= rate;
    

                                    }
                                
}


    auto GDPhysicsWorld::gravity(double x, double y) -> void{
(JavaTemps(), javaHere(this->world)->setGravity(JavaTemps().keep(Vec2::of(static_cast<float>(x), static_cast<float>(y)))));
    

                        for (JavaFin<Entry*> entry : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->bodies)->values())); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->setAwake(true));
    
}

}


GDPhysicsWorld::Config::Config() : Config(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPhysicsWorld::Config::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDPhysicsWorld::Config::Config(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDPhysicsWorld::Config::javaFields() -> void{
this->activationName= "";
    
(JavaTemps(), this->body_= javaFresh(JavaNew<BodyDef>().get()));
    
(JavaTemps(), this->fixture= javaFresh(JavaNew<FixtureDef>().get()));
    
(JavaTemps(), this->anchors= javaFresh(JavaNew<HashMap<std::string, Vec2*>>().get()));
    
this->button= "Left";
    
}


GDPhysicsWorld::Entry::Entry(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPhysicsWorld::Entry::Entry(Body* body_, Config* config, GDObject* anyType) : Entry(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(body_), javaRaw(config), javaRaw(anyType)));
        }
        
auto GDPhysicsWorld::Entry::javaConstruct(Body* body_, Config* config, GDObject* anyType) -> void
            {
        (JavaTemps(), this->javaFields());
this->body_= body_;
    
this->config= config;
    
(JavaTemps(), this->x= javaFresh(javaHere(anyType)->X()));
    
(JavaTemps(), this->y= javaFresh(javaHere(anyType)->Y()));
    
(JavaTemps(), this->angle= javaFresh(javaHere(anyType)->Angle()));
    
}


    auto GDPhysicsWorld::Entry::javaFields() -> void{
this->dragPointer= GDInstructionState::NO_PHYSICS_POINTER;
    
(JavaTemps(), this->contacts= javaFresh(JavaNew<GDPhysicsContacts>().get()));
    
}


    auto GDPhysicsWorld::ready() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->frame > 0;
}


    auto GDPhysicsWorld::restorePlacement(GDGameLayer* layer) -> void{

                        if((JavaTemps(), !javaHere(this->bodies)->containsKey(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Entry*> entry = (JavaTemps(), javaFresh(javaHere(this->bodies)->get(javaRaw(layer))));;
    

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    
(JavaTemps(), entry->x= javaFresh(javaHere(anyType)->X()));
    
(JavaTemps(), entry->y= javaFresh(javaHere(anyType)->Y()));
    
(JavaTemps(), entry->angle= javaFresh(javaHere(anyType)->Angle()));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->center(javaRaw(anyType)))); return javaHere(JavaTemps().keep(entry->body_))->setTransform(std::move(javaOrdered1), JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::toRadians(JavaTemps().keep(entry->angle)))))); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->setLinearVelocity(JavaTemps().keep(JavaNew<Vec2>().get())));
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->setAngularVelocity(int32_t(0)));
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->setAwake(true));
    
}


    auto GDPhysicsWorld::begin(double scale, double gravityX, double gravityY) -> void{
(JavaTemps(), javaHere(this->cameraTargets)->clear());
    

                        if(this->frame == 0)
                        
                                    {
                                    this->scale= scale > 0
                        ?
                                static_cast<float>(scale)
                                :

                            100;
    
(JavaTemps(), javaHere(this->world)->setGravity(JavaTemps().keep(Vec2::of(static_cast<float>(gravityX), static_cast<float>(gravityY)))));
    
(JavaTemps(), javaHere(this->world)->setAutoClearForces(false));
    

                                    }
                                
this->frame++;
    
}


                //@Throws(Exception.constructor)
            
    auto GDPhysicsWorld::bind(BasicArrayList* layers, std::string name, std::string bodyType, std::string shape, double width, double height, double offsetX, double offsetY, double density, double friction, double restitution, double gravityScale, double linearDamping, double angularDamping, bool fixedRotation, bool bullet, bool canSleep, int32_t category, int32_t mask, bool draggable, std::string button, double force_, double frequency, double damping_) -> void{

                        if((JavaTemps(), !javaHere(this->templates)->containsKey(name)))
                        
                                    {
                                    
    JavaFin<Config*> config = (JavaTemps(), javaFresh(JavaNew<Config>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->body_))->type= javaFresh(JavaObjects::equals("Static", bodyType)
                        ?
                                javaRaw(BodyType::STATIC)
                                :

                            (JavaObjects::equals("Kinematic", bodyType)
                        ?
                                javaRaw(BodyType::KINEMATIC)
                                :

                            javaRaw(BodyType::DYNAMIC))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->body_))->bullet= bullet);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->body_))->fixedRotation= fixedRotation);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->body_))->allowSleep= canSleep);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->body_))->gravityScale= static_cast<float>(gravityScale));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->body_))->linearDamping= static_cast<float>(linearDamping));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->body_))->angularDamping= static_cast<float>(angularDamping));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(config)->fixture))->filter))->categoryBits= category);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(config)->fixture))->filter))->maskBits= mask);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->fixture))->density= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), density)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->fixture))->friction= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), friction)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->fixture))->restitution= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), restitution)))));
    
(JavaTemps(), javaHere(config)->circle= javaFresh(JavaObjects::equals("Circle", shape)));
    
(JavaTemps(), javaHere(config)->width= width);
    
(JavaTemps(), javaHere(config)->height= height);
    
(JavaTemps(), javaHere(config)->offsetX= offsetX);
    
(JavaTemps(), javaHere(config)->offsetY= offsetY);
    
(JavaTemps(), javaHere(config)->draggable= draggable);
    
(JavaTemps(), javaHere(config)->button= button);
    
(JavaTemps(), javaHere(config)->force_= force_);
    
(JavaTemps(), javaHere(config)->frequency= frequency);
    
(JavaTemps(), javaHere(config)->damping_= damping_);
    
(JavaTemps(), javaHere(this->templates)->put(name, javaRaw(config)));
    

                                    }
                                



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), javaHere(layer)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<Entry*> entry = (JavaTemps(), javaFresh(this->attach(javaRaw(layer), name)));;
    

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    
(JavaTemps(), entry->seen= this->frame);
    

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(entry->x)); return javaOrdered1 != javaHere(anyType)->X(); }() || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(entry->y)); return javaOrdered1 != javaHere(anyType)->Y(); }() || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(entry->angle)); return javaOrdered1 != javaHere(anyType)->Angle(); }()))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->center(javaRaw(anyType)))); return javaHere(JavaTemps().keep(entry->body_))->setTransform(std::move(javaOrdered1), JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::toRadians(JavaTemps().keep(javaHere(anyType)->Angle())))))); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->setAwake(true));
    

                                    }
                                
}

}


    auto GDPhysicsWorld::configureActivation(std::string anyType, std::string behavior) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->templates)->get(javaRaw(anyType))))->activationName= behavior);
    
}


    auto GDPhysicsWorld::anchor(std::string anyType, std::string point, double x, double y) -> void{

                        if(this->frame == 1)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->templates)->get(javaRaw(anyType))))->anchors))->put(javaRaw(point), JavaTemps().keep(Vec2::of(static_cast<float>(x), static_cast<float>(y)))));
    

                                    }
                                
}


    auto GDPhysicsWorld::hasAnchor(GDGameLayer* layer, std::string name) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->bodies)->containsKey(javaRaw(layer)) && (javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->bodies)->get(javaRaw(layer))))->config))->anchors))->containsKey(name) || JavaString::equalsIgnoreCase("Centre", name) || JavaString::equalsIgnoreCase("Center", name)));
}


    auto GDPhysicsWorld::anchorValue(GDGameLayer* layer, std::string name, bool horizontal) -> double{

    JavaFin<Entry*> entry = (JavaTemps(), javaFresh(javaHere(this->bodies)->get(javaRaw(layer))));;
    

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(entry->config))->anchors))->containsKey(name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(horizontal
                        ?
                                javaHere(anyType)->CenterX()
                                :

                            javaHere(anyType)->CenterY());;

                                    }
                                

    JavaFin<Vec2*> point = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(entry->config))->anchors))->get(name)));;
    

    JavaFin<Vec2*> local = (JavaTemps(), javaFresh(this->point(JavaTemps().keep(javaHere(point)->x *Math::abs(JavaTemps().keep(javaHere(anyType)->scaleX)) -javaHere(anyType)->width *0.5), JavaTemps().keep(javaHere(point)->y *Math::abs(JavaTemps().keep(javaHere(anyType)->scaleY)) -javaHere(anyType)->height *0.5))));;
    

    JavaFin<Vec2*> worldPoint = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(entry->body_))->getWorldPoint(javaRaw(local))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->scale *(horizontal
                        ?
                                javaRaw(worldPoint->x)
                                :

                            javaRaw(worldPoint->y)));
}


    auto GDPhysicsWorld::point(double x, double y) -> Vec2*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(static_cast<float>(JavaTemps().keep((x /javaDivisor(javaRaw(this->scale))))))); return Vec2::of(std::move(javaOrdered1), JavaTemps().keep(static_cast<float>(JavaTemps().keep((y /javaDivisor(javaRaw(this->scale))))))); }());;
}


    auto GDPhysicsWorld::center(GDObject* anyType) -> Vec2*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->X())); return javaOrdered1_1 +javaHere(anyType)->width *0.5; }())); return this->point(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(anyType)->Y())); return javaOrdered1_1 +javaHere(anyType)->height *0.5; }())); }());;
}


    auto GDPhysicsWorld::attach(GDGameLayer* layer, std::string name) -> Entry*{

                        if((JavaTemps(), javaHere(this->bodies)->containsKey(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->bodies)->get(javaRaw(layer)));;

                                    }
                                

    JavaFin<Config*> config = (JavaTemps(), javaFresh(javaHere(this->templates)->get(name)));;
    

                        if(config == 
                                    nullptr
                                )
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException(JavaTemps().keep(JavaString::valueOf("Missing Physics2 definition ") +JavaString::valueOf(name))));

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(config)->body_))->position))->set(JavaTemps().keep(this->center(javaRaw(anyType)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->body_))->angle= javaFresh(static_cast<float>(JavaTemps().keep(Math::toRadians(JavaTemps().keep(javaHere(anyType)->Angle()))))));
    

    JavaFin<Body*> body_ = (JavaTemps(), javaFresh(javaHere(this->world)->createBody(JavaTemps().keep(javaHere(config)->body_))));;
    

                        if((JavaTemps(), javaHere(config)->circle))
                        
                                    {
                                    
    JavaFin<CircleShape*> circle = (JavaTemps(), javaFresh(JavaNew<CircleShape>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(circle->m_p))->set(JavaTemps().keep(this->point(JavaTemps().keep(javaHere(config)->offsetX), JavaTemps().keep(javaHere(config)->offsetY)))));
    

    double radius = (JavaTemps(), javaHere(config)->width > 0
                        ?
                                javaRaw(javaHere(config)->width)
                                :

                            (javaHere(anyType)->width +javaHere(anyType)->height) *0.25);;
    
(JavaTemps(), circle->m_radius= javaFresh(static_cast<float>(JavaTemps().keep((Math::max(0.1, radius) /javaDivisor(javaRaw(this->scale)))))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->fixture))->shape= circle);
    

                                    }
                                
                        else {
                            
    JavaFin<PolygonShape*> rectangle = (JavaTemps(), javaFresh(JavaNew<PolygonShape>().get()));;
    

    double w = (JavaTemps(), javaHere(config)->width > 0
                        ?
                                javaRaw(javaHere(config)->width)
                                :

                            javaRaw(javaHere(anyType)->width));;
    

    double h = (JavaTemps(), javaHere(config)->height > 0
                        ?
                                javaRaw(javaHere(config)->height)
                                :

                            javaRaw(javaHere(anyType)->height));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(static_cast<float>(JavaTemps().keep((Math::max(0.1, w) *0.5 /javaDivisor(javaRaw(this->scale))))))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(static_cast<float>(JavaTemps().keep((Math::max(0.1, h) *0.5 /javaDivisor(javaRaw(this->scale))))))); return rectangle->setAsOrientedBox(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(this->point(JavaTemps().keep(javaHere(config)->offsetX), JavaTemps().keep(javaHere(config)->offsetY))), int32_t(0)); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(config)->fixture))->shape= rectangle);
    

                        }
                            
(JavaTemps(), javaHere(body_)->createFixture(JavaTemps().keep(javaHere(config)->fixture)));
    

    JavaFin<Entry*> entry = (JavaTemps(), javaFresh(JavaNew<Entry>(javaRaw(body_), javaRaw(config), javaRaw(anyType)).get()));;
    
(JavaTemps(), entry->seen= this->frame);
    
(JavaTemps(), javaHere(this->bodies)->put(javaRaw(layer), javaRaw(entry)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(entry);
}


GDPhysicsWorld::Drive::Drive(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPhysicsWorld::Drive::Drive(GDInstruction* data, float scale) : Drive(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(data, scale));
        }
        
auto GDPhysicsWorld::Drive::javaConstruct(GDInstruction* data, float scale) -> void
            {
(JavaTemps(), this->offset= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(static_cast<float>(JavaTemps().keep(javaHere(data)->n(3))) /javaDivisor(scale))); return Vec2::of(std::move(javaOrdered1), JavaTemps().keep(static_cast<float>(JavaTemps().keep(javaHere(data)->n(4))) /javaDivisor(scale))); }()));
    
(JavaTemps(), this->angle= javaFresh(static_cast<float>(JavaTemps().keep(Math::toRadians(JavaTemps().keep(javaHere(data)->n(5)))))));
    
(JavaTemps(), this->force_= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(6)))))));
    
(JavaTemps(), this->torque_= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(javaHere(data)->n(7)))))));
    
(JavaTemps(), this->correction= javaFresh(JavaString::length(JavaTemps().keep(javaHere(data)->p(8))) == 0
                        ?
                                0.3f
                                :

                            static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(Math::min(1, JavaTemps().keep(javaHere(data)->n(8)))))))));
    
}


    auto GDPhysicsWorld::Drive::step(Joint* joint, float dt) -> void{

    JavaFin<Body*> a = (JavaTemps(), javaFresh(javaHere(joint)->getBodyA()));;
    

    JavaFin<Body*> b = (JavaTemps(), javaFresh(javaHere(joint)->getBodyB()));;
    

    JavaFin<Vec2*> target = (JavaTemps(), javaFresh(a->getWorldPoint(javaRaw(this->offset))));;
    

    JavaFin<Vec2*> error = (JavaTemps(), javaFresh(target->sub(JavaTemps().keep(b->getPosition()))));;
    

    JavaFin<Vec2*> desired = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(error->mulLocal(JavaTemps().keep(this->correction /javaDivisor(dt)))))->addLocal(JavaTemps().keep(a->getLinearVelocityFromWorldPoint(javaRaw(target))))))->subLocal(JavaTemps().keep(b->getLinearVelocity()))));;
    

    float speed = (JavaTemps(), desired->normalize());;
    

    float arm = (JavaTemps(), Vec2::cross(JavaTemps().keep(target->sub(JavaTemps().keep(a->getWorldCenter()))), javaRaw(desired)));;
    

    float inverse = (JavaTemps(), a->m_invMass +b->m_invMass +arm *arm *a->m_invI);;
    

                        if(inverse > 0 && speed > 0)
                        
                                    {
                                    
    JavaVar<Vec2*> impulse = (JavaTemps(), javaFresh(desired->mulLocal(JavaTemps().keep(Math::min(this->force_ *dt, JavaTemps().keep(speed /javaDivisor(inverse)))))));;
    
(JavaTemps(), b->applyLinearImpulse(javaRaw(impulse), JavaTemps().keep(b->getWorldCenter())));
    
(JavaTemps(), a->applyLinearImpulse(JavaTemps().keep(javaHere(impulse)->negate()), javaRaw(target)));
    

                                    }
                                

    float angularInverse = (JavaTemps(), a->m_invI +b->m_invI);;
    

                        if(angularInverse > 0)
                        
                                    {
                                    
    float delta = (JavaTemps(), a->getAngle() +this->angle -b->getAngle());;
    

    float required = (JavaTemps(), (delta *this->correction /javaDivisor(dt) +a->getAngularVelocity() -b->getAngularVelocity()) /javaDivisor(angularInverse));;
    

    float impulse = (JavaTemps(), Math::max( -this->torque_ *dt, JavaTemps().keep(Math::min(this->torque_ *dt, required))));;
    
(JavaTemps(), b->applyAngularImpulse(javaRaw(impulse)));
    
(JavaTemps(), a->applyAngularImpulse( -impulse));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDPhysicsWorld::connect(std::string type, GDGameLayer* first, GDGameLayer* second, GDInstruction* data) -> int32_t{

                        if(first == second)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Body*> a = (JavaTemps(), javaFresh(this->body(javaRaw(first))));;
    

    JavaFin<Body*> b = (JavaTemps(), javaFresh(this->body(javaRaw(second))));;
    

                        if((JavaTemps(), JavaObjects::equals(type, "Physics2::AddMotorJoint")))
                        
                                    {
                                    
    JavaFin<FrictionJointDef*> link = (JavaTemps(), javaFresh(JavaNew<FrictionJointDef>().get()));;
    
(JavaTemps(), link->bodyA= a);
    
(JavaTemps(), link->bodyB= b);
    
(JavaTemps(), link->collideConnected= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(9)))));
    

    JavaFin<Drive*> drive = (JavaTemps(), javaFresh(JavaNew<Drive>(data, javaRaw(this->scale)).get()));;
    

    JavaFin<Joint*> handle = (JavaTemps(), javaFresh(javaHere(this->world)->createJoint(javaRaw(link))));;
    
(JavaTemps(), javaHere(this->drives)->put(javaRaw(handle), javaRaw(drive)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->add(javaRaw(handle)));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->add(JavaTemps().keep(javaHere(this->world)->createJoint(JavaTemps().keep(GDPhysicsJoints::create(type, javaRaw(a), javaRaw(b), data, javaRaw(this->scale)))))));;
}


                //@Throws(Exception.constructor)
            
    auto GDPhysicsWorld::gear(GDInstruction* data) -> int32_t{

    JavaFin<Joint*> first = (JavaTemps(), javaFresh(javaHere(this->joints)->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(2)))))));;
    

    JavaFin<Joint*> second = (JavaTemps(), javaFresh(javaHere(this->joints)->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(3)))))));;
    

                        if((JavaTemps(), first == second || !(
                                    (dynamic_cast<const RevoluteJoint*>(javaRaw(first)) != nullptr)
                                 || 
                                    (dynamic_cast<const PrismaticJoint*>(javaRaw(first)) != nullptr)
                                ) || !(
                                    (dynamic_cast<const RevoluteJoint*>(javaRaw(second)) != nullptr)
                                 || 
                                    (dynamic_cast<const PrismaticJoint*>(javaRaw(second)) != nullptr)
                                )))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<GearJointDef*> gear = (JavaTemps(), javaFresh(JavaNew<GearJointDef>().get()));;
    
(JavaTemps(), gear->joint1= first);
    
(JavaTemps(), gear->joint2= second);
    
(JavaTemps(), gear->bodyA= javaFresh(javaHere(first)->getBodyB()));
    
(JavaTemps(), gear->bodyB= javaFresh(javaHere(second)->getBodyB()));
    
(JavaTemps(), gear->ratio= javaFresh(JavaString::length(JavaTemps().keep(javaHere(data)->p(4))) == 0
                        ?
                                1
                                :

                            static_cast<float>(JavaTemps().keep(javaHere(data)->n(4)))));
    
(JavaTemps(), gear->collideConnected= javaFresh(GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(5)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->add(JavaTemps().keep(javaHere(this->world)->createJoint(javaRaw(gear)))));;
}


    auto GDPhysicsWorld::sleeping(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->bodies)->containsKey(javaRaw(layer)) && !javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->isAwake());
}


    auto GDPhysicsWorld::firstJointBody(GDGameLayer* layer, int32_t id) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->joints)->containsKey(id) && javaHere(this->bodies)->containsKey(javaRaw(layer)) && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->joints)->get(id)))->getBodyA())); return javaOrdered1 == this->body(javaRaw(layer)); }());
}


                //@Throws(Exception.constructor)
            
    auto GDPhysicsWorld::changeGravityY(GDInstruction* data) -> void{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->world)->getGravity()))->x)); return this->gravity(std::move(javaOrdered1), JavaTemps().keep(javaHere(data)->speedValue(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->world)->getGravity()))->y), 2))); }());
    
}


    auto GDPhysicsWorld::jointValue(std::string property, int32_t id) -> double{

    JavaFin<Joint*> joint = (JavaTemps(), javaFresh(javaHere(this->joints)->get(id)));;
    

                        if((JavaTemps(), javaHere(this->drives)->containsKey(javaRaw(joint))))
                        
                                    {
                                    
    JavaFin<Drive*> drive = (JavaTemps(), javaFresh(javaHere(this->drives)->get(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals("MotorJointOffsetX", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(drive->offset))->x *this->scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MotorJointOffsetY", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(drive->offset))->y *this->scale);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MotorJointAngularOffset", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::toDegrees(JavaTemps().keep(drive->angle)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MotorJointMaxForce", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(drive->force_);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MotorJointMaxTorque", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(drive->torque_);

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("MotorJointCorrectionFactor", property)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(drive->correction);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDPhysicsJointSettings::read(javaRaw(this->joints), javaRaw(joint), property, javaRaw(this->scale), javaRaw(this->inverseStep)));;
}


                //@Throws(Exception.constructor)
            
    auto GDPhysicsWorld::adjustJoint(std::string type, GDInstruction* data) -> void{

    int32_t id = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(2))));;
    

                        if((JavaTemps(), !javaHere(this->joints)->containsKey(id)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Joint*> joint = (JavaTemps(), javaFresh(javaHere(this->joints)->get(id)));;
    

    std::string property = (JavaTemps(), JavaString::substring(type, javaTemps([&] { return std::string("Physics2::").length(); })));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(joint)->getBodyA()))->setAwake(true));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(joint)->getBodyB()))->setAwake(true));
    

                        if((JavaTemps(), JavaString::startsWith(property, "Enable")))
                        
                                    {
                                    
    bool enabled = (JavaTemps(), GDPhysicsJoints::enabled(JavaTemps().keep(javaHere(data)->p(3))));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const RevoluteJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
                        if((JavaTemps(), JavaObjects::equals(property, "EnableRevoluteJointLimits")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<RevoluteJoint*>(javaRaw(joint)))))->enableLimit(enabled));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "EnableRevoluteJointMotor")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<RevoluteJoint*>(javaRaw(joint)))))->enableMotor(enabled));
    

                                    }
                                

                                    }
                                
                             else 
                        if(
                                        (JavaTemps(), (dynamic_cast<const PrismaticJoint*>(javaRaw(joint)) != nullptr))
                                    )
                        
                                    {
                                    
                        if((JavaTemps(), JavaObjects::equals(property, "EnablePrismaticJointLimits")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<PrismaticJoint*>(javaRaw(joint)))))->enableLimit(enabled));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "EnablePrismaticJointMotor")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<PrismaticJoint*>(javaRaw(joint)))))->enableMotor(enabled));
    

                                    }
                                

                                    }
                                
                             else 
                        if(
                                    (JavaTemps(), (dynamic_cast<const WheelJoint*>(javaRaw(joint)) != nullptr)
                                 && JavaObjects::equals(property, "EnableWheelJointMotor")))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<WheelJoint*>(javaRaw(joint)))))->enableMotor(enabled));
    

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "RevoluteJointLimits") && 
                                    (dynamic_cast<const RevoluteJoint*>(javaRaw(joint)) != nullptr))
                                )
                        
                                    {
                                    
    float lower = (JavaTemps(), static_cast<float>(JavaTemps().keep(Math::toRadians(JavaTemps().keep(javaHere(data)->n(3))))));;
    

    float upper = (JavaTemps(), static_cast<float>(JavaTemps().keep(Math::toRadians(JavaTemps().keep(javaHere(data)->n(4))))));;
    

                        if(lower <= upper)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<RevoluteJoint*>(javaRaw(joint)))))->setLimits(lower, upper));
    

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "PrismaticJointLimits") && 
                                    (dynamic_cast<const PrismaticJoint*>(javaRaw(joint)) != nullptr))
                                )
                        
                                    {
                                    
    float lower = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(static_cast<float>(JavaTemps().keep(javaHere(data)->n(3))))); return javaOrdered1 /javaDivisor(javaRaw(this->scale)); }());;
    

    float upper = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(static_cast<float>(JavaTemps().keep(javaHere(data)->n(4))))); return javaOrdered1 /javaDivisor(javaRaw(this->scale)); }());;
    

                        if(lower <= upper)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<PrismaticJoint*>(javaRaw(joint)))))->setLimits(lower, upper));
    

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->drives)->containsKey(javaRaw(joint))))
                        
                                    {
                                    
    JavaFin<Drive*> drive = (JavaTemps(), javaFresh(javaHere(this->drives)->get(javaRaw(joint))));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "MotorJointOffset")))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(static_cast<float>(JavaTemps().keep(javaHere(data)->n(3))))); return javaOrdered1_1 /javaDivisor(javaRaw(this->scale)); }())); return javaHere(JavaTemps().keep(drive->offset))->setXY(std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(static_cast<float>(JavaTemps().keep(javaHere(data)->n(4))))); return javaOrdered1_1 /javaDivisor(javaRaw(this->scale)); }())); }());
    

                                    }
                                
                        else {
                            
    float value = (JavaTemps(), static_cast<float>(JavaTemps().keep(javaHere(data)->speedValue(JavaTemps().keep(this->jointValue(property, id)), 3))));;
    

                        if((JavaTemps(), JavaObjects::equals(property, "MotorJointMaxForce") && value >= 0))
                        
                                    {
                                    (JavaTemps(), drive->force_= value);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "MotorJointMaxTorque") && value >= 0))
                        
                                    {
                                    (JavaTemps(), drive->torque_= value);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "MotorJointCorrectionFactor") && value >= 0 && value <= 1))
                        
                                    {
                                    (JavaTemps(), drive->correction= value);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals(property, "MotorJointAngularOffset")))
                        
                                    {
                                    (JavaTemps(), drive->angle= javaFresh(static_cast<float>(JavaTemps().keep(Math::toRadians(value)))));
    

                                    }
                                

                        }
                            

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->speedValue(JavaTemps().keep(this->jointValue(property, id)), 3))); return GDPhysicsJointSettings::update(javaRaw(joint), property, std::move(javaOrdered1), javaRaw(this->scale)); }());
    

                        }
                            
}


    auto GDPhysicsWorld::add(Joint* joint) -> int32_t{

    int32_t id = ++this->sequence;;
    
(JavaTemps(), javaHere(this->joints)->put(id, javaRaw(joint)));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(joint)->getBodyB()))->setAwake(true));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return id;
}


    auto GDPhysicsWorld::mouse(GDGameLayer* layer, double x, double y, double force_, double frequency, double damping_) -> int32_t{

    JavaFin<MouseJointDef*> joint = (JavaTemps(), javaFresh(JavaNew<MouseJointDef>().get()));;
    
(JavaTemps(), javaHere(joint)->bodyA= this->fixed);
    
(JavaTemps(), javaHere(joint)->bodyB= javaFresh(javaHere(JavaTemps().keep(this->attach(javaRaw(layer), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name))))->body_));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(joint)->target))->set(JavaTemps().keep(this->point(x, y))));
    
(JavaTemps(), javaHere(joint)->maxForce= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), javaRaw(force_))))));
    
(JavaTemps(), javaHere(joint)->frequencyHz= frequency > 0
                        ?
                                static_cast<float>(frequency)
                                :

                            1);
    
(JavaTemps(), javaHere(joint)->dampingRatio= javaFresh(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), damping_)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->add(JavaTemps().keep(javaHere(this->world)->createJoint(javaRaw(joint)))));;
}


    auto GDPhysicsWorld::target(int32_t id, double x, double y) -> void{

                        if(
                                        (JavaTemps(), (dynamic_cast<const MouseJoint*>(JavaTemps().keep(javaHere(this->joints)->get(id))) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<MouseJoint*>(JavaTemps().keep(javaHere(this->joints)->get(id))))))->setTarget(JavaTemps().keep(this->point(x, y))));
    

                                    }
                                
}


    auto GDPhysicsWorld::remove(int32_t id) -> void{

                        if((JavaTemps(), javaHere(this->joints)->containsKey(id)))
                        
                                    {
                                    
    JavaFin<Joint*> joint = (JavaTemps(), javaFresh(javaHere(this->joints)->remove(id)));;
    
(JavaTemps(), javaHere(this->drives)->remove(javaRaw(joint)));
    
(JavaTemps(), javaHere(this->world)->destroyJoint(javaRaw(joint)));
    

                                    }
                                
}


    auto GDPhysicsWorld::pivot(GDGameLayer* layer, double x, double y, bool limit, double reference, double lower, double upper, bool motor, double speed, double torque_) -> int32_t{

    JavaFin<RevoluteJointDef*> joint = (JavaTemps(), javaFresh(JavaNew<RevoluteJointDef>().get()));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(this->attach(javaRaw(layer), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name))))->body_)); return javaHere(joint)->initialize(javaRaw(this->fixed), std::move(javaOrdered1), JavaTemps().keep(this->point(x, y))); }());
    
(JavaTemps(), javaHere(joint)->referenceAngle= javaFresh(static_cast<float>(JavaTemps().keep(Math::toRadians(reference)))));
    
(JavaTemps(), javaHere(joint)->enableLimit= limit);
    
(JavaTemps(), javaHere(joint)->lowerAngle= javaFresh(static_cast<float>(JavaTemps().keep(Math::toRadians(lower)))));
    
(JavaTemps(), javaHere(joint)->upperAngle= javaFresh(static_cast<float>(JavaTemps().keep(Math::toRadians(upper)))));
    
(JavaTemps(), javaHere(joint)->enableMotor= motor);
    
(JavaTemps(), javaHere(joint)->motorSpeed= javaFresh(static_cast<float>(JavaTemps().keep(Math::toRadians(speed)))));
    
(JavaTemps(), javaHere(joint)->maxMotorTorque= static_cast<float>(torque_));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->add(JavaTemps().keep(javaHere(this->world)->createJoint(javaRaw(joint)))));;
}


    auto GDPhysicsWorld::reactionForce(int32_t id) -> double{

                        if((JavaTemps(), !javaHere(this->joints)->containsKey(id)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Vec2*> force_ = (JavaTemps(), javaFresh(JavaNew<Vec2>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->joints)->get(id)))->getReactionForce(60, javaRaw(force_)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(force_)->length());;
}


    auto GDPhysicsWorld::body(GDGameLayer* layer) -> Body*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->attach(javaRaw(layer), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name))))->body_);
}


    auto GDPhysicsWorld::stationary(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->getType() == BodyType::STATIC);
}


    auto GDPhysicsWorld::stationaryMode(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->setType(javaRaw(BodyType::STATIC)));
    
}


    auto GDPhysicsWorld::fixedRotation(GDGameLayer* layer, bool fixed) -> void{

    JavaFin<Body*> body_ = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), javaHere(body_)->isFixedRotation() != fixed))
                        
                                    {
                                    
                        if(fixed)
                        
                                    {
                                    (JavaTemps(), javaHere(body_)->setAngularVelocity(int32_t(0)));
    

                                    }
                                
(JavaTemps(), javaHere(body_)->setFixedRotation(fixed));
    
(JavaTemps(), javaHere(body_)->setAwake(true));
    

                                    }
                                
}


    auto GDPhysicsWorld::resizeCircle(GDGameLayer* layer, int32_t diameter) -> void{

    JavaFin<Entry*> entry = (JavaTemps(), javaFresh(javaHere(this->bodies)->get(javaRaw(layer))));;
    

                        if((JavaTemps(), entry == 
                                    nullptr
                                 || !javaHere(JavaTemps().keep(entry->config))->circle))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<CircleShape*> circle = (JavaTemps(), javaFresh(JavaNew<CircleShape>().get()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(circle->m_p))->set(JavaTemps().keep(this->point(JavaTemps().keep(javaHere(JavaTemps().keep(entry->config))->offsetX), JavaTemps().keep(javaHere(JavaTemps().keep(entry->config))->offsetY)))));
    
(JavaTemps(), circle->m_radius= javaFresh(static_cast<float>(JavaTemps().keep((Math::max(0.1, diameter *0.5) /javaDivisor(javaRaw(this->scale)))))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(entry->config))->fixture))->shape= circle);
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->destroyFixture(JavaTemps().keep(javaHere(JavaTemps().keep(entry->body_))->getFixtureList())));
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->createFixture(JavaTemps().keep(javaHere(JavaTemps().keep(entry->config))->fixture)));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->center(JavaTemps().keep(javaHere(layer)->gdObject)))); return javaHere(JavaTemps().keep(entry->body_))->setTransform(std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(entry->body_))->getAngle())); }());
    
}


    auto GDPhysicsWorld::velocity(GDGameLayer* layer, bool velocityX) -> double{

    JavaFin<Vec2*> v = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->getLinearVelocity()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((velocityX
                        ?
                                javaRaw(v->x)
                                :

                            javaRaw(v->y)) *this->scale);
}


    auto GDPhysicsWorld::velocity(GDGameLayer* layer, double x, double y) -> void{

    JavaFin<Body*> body_ = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    
(JavaTemps(), javaHere(body_)->setLinearVelocity(JavaTemps().keep(this->point(x, y))));
    
(JavaTemps(), javaHere(body_)->setAwake(true));
    
}


    auto GDPhysicsWorld::damping(GDGameLayer* layer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->getLinearDamping());;
}


    auto GDPhysicsWorld::damping(GDGameLayer* layer, double value) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->setLinearDamping(JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::max(int32_t(0), value))))));
    
}


    auto GDPhysicsWorld::torque(GDGameLayer* layer, double value) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->applyTorque(static_cast<float>(value)));
    
}


    auto GDPhysicsWorld::dragging(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->bodies)->containsKey(javaRaw(layer)) && javaHere(JavaTemps().keep(javaHere(this->bodies)->get(javaRaw(layer))))->dragId > 0);
}


    auto GDPhysicsWorld::release(GDGameLayer* layer) -> void{

                        if((JavaTemps(), this->dragging(javaRaw(layer))))
                        
                                    {
                                    
    JavaFin<Entry*> entry = (JavaTemps(), javaFresh(javaHere(this->bodies)->get(javaRaw(layer))));;
    
(JavaTemps(), this->remove(JavaTemps().keep(entry->dragId)));
    
(JavaTemps(), entry->dragId= 0);
    

                                    }
                                
}


    auto GDPhysicsWorld::dragButton(GDGameLayer* layer, std::string name) -> void{

                        if((JavaTemps(), javaHere(this->bodies)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->bodies)->get(javaRaw(layer))))->config))->button= name);
    

                                    }
                                
}


    auto GDPhysicsWorld::dragSetting(GDGameLayer* layer, std::string property, double value) -> void{

                        if((JavaTemps(), !javaHere(this->bodies)->containsKey(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Config*> config = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->bodies)->get(javaRaw(layer))))->config));;
    

                        if((JavaTemps(), JavaObjects::equals("SetMaxForce", property)))
                        
                                    {
                                    (JavaTemps(), javaHere(config)->force_= value);
    

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SetFrequency", property)))
                        
                                    {
                                    (JavaTemps(), javaHere(config)->frequency= value);
    

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals("SetDamping", property)))
                        
                                    {
                                    (JavaTemps(), javaHere(config)->damping_= value);
    

                                    }
                                
}


    auto GDPhysicsWorld::mass(GDGameLayer* layer) -> double{

                        if((JavaTemps(), !javaHere(this->bodies)->containsKey(javaRaw(layer)) && !javaHere(this->templates)->containsKey(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    JavaFin<Body*> body_ = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    
(JavaTemps(), javaHere(body_)->setAwake(true));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(body_)->getMass());;
}


    auto GDPhysicsWorld::massCenter(GDGameLayer* layer, bool horizontal) -> double{

                        if((JavaTemps(), !javaHere(this->bodies)->containsKey(javaRaw(layer)) && !javaHere(this->templates)->containsKey(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(horizontal
                        ?
                                javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX()
                                :

                            javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY());;

                                    }
                                

    JavaFin<Vec2*> center = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->getWorldCenter()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((horizontal
                        ?
                                javaRaw(center->x)
                                :

                            javaRaw(center->y)) *this->scale);
}


    auto GDPhysicsWorld::impulseToward(GDGameLayer* layer, double magnitude, double x, double y, double px, double py) -> void{

    JavaFin<Vec2*> position = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->getPosition()));;
    

    double angle = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(y /javaDivisor(javaRaw(this->scale)) -position->y)); return Math::atan2(std::move(javaOrdered1), JavaTemps().keep(x /javaDivisor(javaRaw(this->scale)) -position->x)); }());;
    
(JavaTemps(), this->impulseAt(javaRaw(layer), JavaTemps().keep(magnitude *Math::cos(angle)), JavaTemps().keep(magnitude *Math::sin(angle)), px, py));
    
}


    auto GDPhysicsWorld::impulseAt(GDGameLayer* layer, double x, double y, double px, double py) -> void{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->body(javaRaw(layer)))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(Vec2::of(static_cast<float>(x), static_cast<float>(y)))); return javaHere(javaOrdered1)->applyLinearImpulse(std::move(javaOrdered2), JavaTemps().keep(this->point(px, py))); }());
    
}


    auto GDPhysicsWorld::forceAt(GDGameLayer* layer, double x, double y, double px, double py) -> void{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->body(javaRaw(layer)))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(Vec2::of(static_cast<float>(x), static_cast<float>(y)))); return javaHere(javaOrdered1)->applyForce(std::move(javaOrdered2), JavaTemps().keep(this->point(px, py))); }());
    
}


    auto GDPhysicsWorld::dynamic(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(this->attach(javaRaw(layer), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name))))->body_))->setType(javaRaw(BodyType::DYNAMIC)));
    
}


    auto GDPhysicsWorld::force(GDGameLayer* layer, double strength, double x, double y, double px, double py) -> void{

    JavaFin<Body*> body_ = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->attach(javaRaw(layer), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name))))->body_));;
    

    JavaFin<Vec2*> direction = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(this->point(x, y)))->sub(JavaTemps().keep(javaHere(body_)->getPosition()))));;
    

                        if((JavaTemps(), direction->normalize() > 0))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(direction->mulLocal(static_cast<float>(strength)))); return javaHere(body_)->applyForce(std::move(javaOrdered1), JavaTemps().keep(this->point(px, py))); }());
    

                                    }
                                
}


    auto GDPhysicsWorld::touching(GDGameLayer* layer, ArrayList<GDGameLayer*>* others, bool started) -> bool{

                        for (JavaFin<GDGameLayer*> other : javaRange([&] { return javaIterable(others); }))
                            {

                        if((JavaTemps(), this->touching(javaRaw(layer), javaRaw(other), started)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDPhysicsWorld::touching(GDGameLayer* layer, GDGameLayer* other, bool started) -> bool{

                        if((JavaTemps(), !javaHere(this->bodies)->containsKey(javaRaw(layer))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<Entry*> entry = (JavaTemps(), javaFresh(javaHere(this->bodies)->get(javaRaw(layer))));;
    

                        if((JavaTemps(), !entry->trackingContacts))
                        
                                    {
                                    (JavaTemps(), entry->trackingContacts= true);
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->contacts))->sample(JavaTemps().keep(entry->body_)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->bodies)->containsKey(javaRaw(other)) && javaHere(JavaTemps().keep(entry->contacts))->touching(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->bodies)->get(javaRaw(other))))->body_), started));
}


                //@Throws(Exception.constructor)
            
    auto GDPhysicsWorld::step(GDInstructionState* state, int64_t elapsed) -> void{
(JavaTemps(), javaHere(this->contactQueries)->clear());
    

    JavaFin<Iterator<GDGameLayer*>*> it = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->bodies)->keySet()))->iterator()));;
    

        while((JavaTemps(), it->hasNext()))
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(it->next()));;
    

    JavaFin<Entry*> entry = (JavaTemps(), javaFresh(javaHere(this->bodies)->get(javaRaw(layer))));;
    

                        if((JavaTemps(), entry->seen == this->frame && !javaHere(layer)->isDestroyed()))
                        
                                    {
                                    
    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    

    bool moved = (JavaTemps(), ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(entry->x)); return javaOrdered1 != javaHere(anyType)->X(); }() || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(entry->y)); return javaOrdered1 != javaHere(anyType)->Y(); }()) && javaHere(JavaTemps().keep(javaHere(state)->eventForces))->speed(javaRaw(layer)) > 0);;
    

                        if((JavaTemps(), moved || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(entry->angle)); return javaOrdered1 != javaHere(anyType)->Angle(); }()))
                        
                                    {
                                    
    JavaFin<Vec2*> position = (JavaTemps(), javaFresh(moved
                        ?
                                this->center(javaRaw(anyType))
                                :

                            javaHere(JavaTemps().keep(entry->body_))->getPosition()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->setTransform(javaRaw(position), JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::toRadians(JavaTemps().keep(javaHere(anyType)->Angle())))))));
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->setAwake(true));
    

                                    }
                                

                                    }
                                

                        if((JavaTemps(), entry->seen != this->frame || javaHere(layer)->isDestroyed()))
                        
                                    {
                                    
    JavaFin<Iterator<Joint*>*> joints = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(this->joints)->values()))->iterator()));;
    

        while((JavaTemps(), joints->hasNext()))
        {

    JavaFin<Joint*> joint = (JavaTemps(), javaFresh(joints->next()));;
    

                        if((JavaTemps(), javaHere(joint)->getBodyB() == entry->body_ || javaHere(joint)->getBodyA() == entry->body_))
                        
                                    {
                                    (JavaTemps(), javaHere(this->drives)->remove(javaRaw(joint)));
    
(JavaTemps(), joints->remove());
    

                                    }
                                
}

(JavaTemps(), javaHere(this->world)->destroyBody(JavaTemps().keep(entry->body_)));
    
(JavaTemps(), it->remove());
    


                        continue;
                    

                                    }
                                

    JavaFin<Config*> config = (JavaTemps(), javaFresh(entry->config));;
    

                        if((JavaTemps(), JavaString::length(JavaTemps().keep(javaHere(config)->activationName)) > 0))
                        
                                    {
                                    
    bool active = (JavaTemps(), javaHere(state)->enabled(javaRaw(layer), JavaTemps().keep(javaHere(config)->activationName)));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->isActive() != active))
                        
                                    {
                                    
                        if(active)
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->center(JavaTemps().keep(javaHere(layer)->gdObject)))); return javaHere(JavaTemps().keep(entry->body_))->setTransform(std::move(javaOrdered1), JavaTemps().keep(static_cast<float>(JavaTemps().keep(Math::toRadians(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle())))))); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->setAwake(true));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(entry->body_))->setActive(active));
    

                                    }
                                

                        if(!active)
                        
                                    {
                                    
                        if((JavaTemps(), entry->dragId > 0))
                        
                                    {
                                    (JavaTemps(), this->remove(JavaTemps().keep(entry->dragId)));
    
(JavaTemps(), entry->dragId= 0);
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(entry->contacts))->begin(JavaTemps().keep(entry->body_)));
    


                        continue;
                    

                                    }
                                

                                    }
                                

                        if((JavaTemps(), entry->trackingContacts))
                        
                                    {
                                    (JavaTemps(), javaHere(this->contactQueries)->add(javaRaw(entry)));
    

                                    }
                                

                        if((JavaTemps(), !javaHere(config)->draggable))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), entry->dragId == 0 && javaHere(state)->touchStarted && javaHere(state)->pointerDown(JavaTemps().keep(javaHere(config)->button))))
                        
                                    {
                                    (JavaTemps(), entry->dragPointer= javaFresh(javaHere(state)->physicsPress(javaRaw(layer))));
    

                        if((JavaTemps(), entry->dragPointer != GDInstructionState::NO_PHYSICS_POINTER))
                        
                                    {
                                    (JavaTemps(), entry->dragId= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(state)->physicsPointer(javaRaw(layer), JavaTemps().keep(entry->dragPointer), true, true))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(state)->physicsPointer(javaRaw(layer), JavaTemps().keep(entry->dragPointer), true, false))); return this->mouse(javaRaw(layer), std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(config)->force_), JavaTemps().keep(javaHere(config)->frequency), JavaTemps().keep(javaHere(config)->damping_)); }()));
    

                                    }
                                

                                    }
                                

                        if((JavaTemps(), entry->dragId > 0))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(state)->pointerDown(JavaTemps().keep(javaHere(config)->button)) && javaHere(state)->physicsHeld(JavaTemps().keep(entry->dragPointer))))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(entry->dragId)); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(javaHere(state)->physicsPointer(javaRaw(layer), JavaTemps().keep(entry->dragPointer), false, true))); return this->target(std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(state)->physicsPointer(javaRaw(layer), JavaTemps().keep(entry->dragPointer), false, false))); }());
    

                                    }
                                
                        else {
                            (JavaTemps(), this->remove(JavaTemps().keep(entry->dragId)));
    
(JavaTemps(), entry->dragId= 0);
    

                        }
                            

                                    }
                                
}


                        if(elapsed <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->rate == 0)
                        
                                    {
                                    (JavaTemps(), javaHere(this->world)->clearForces());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    float seconds = (JavaTemps(), static_cast<float>(JavaTemps().keep((Math::min(100, elapsed) *this->rate /1000))));;
    

                        for (JavaVar<Entry*> entry : javaRange([&] { return javaIterable(javaRaw(this->contactQueries)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(entry->contacts))->begin(JavaTemps().keep(entry->body_)));
    
}


    int32_t steps = (JavaTemps(), Math::min(60, JavaTemps().keep(Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(seconds *60))))))));;
    



        
                        for (
    int32_t frameIndex = 0;frameIndex < steps; frameIndex++)
        {

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->drives))))
                        
                                    {
                                    
                        for (JavaVar<Joint*> joint : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->drives)->keySet())); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->drives)->get(javaRaw(joint))))->step(javaRaw(joint), JavaTemps().keep(seconds /javaDivisor(steps))));
    
}


                                    }
                                

                        if(seconds > 0)
                        
                                    {
                                    (JavaTemps(), this->inverseStep= javaFresh(steps /javaDivisor(seconds)));
    

                                    }
                                
(JavaTemps(), javaHere(this->pool)->step(javaRaw(this->world), JavaTemps().keep(seconds /javaDivisor(steps)), 8, 4));
    

                        for (JavaVar<Entry*> entry : javaRange([&] { return javaIterable(javaRaw(this->contactQueries)); }))
                            {
(JavaTemps(), javaHere(JavaTemps().keep(entry->contacts))->sample(JavaTemps().keep(entry->body_)));
    
}

}

(JavaTemps(), javaHere(this->world)->clearForces());
    

                        for (JavaVar<GDGameLayer*> layer : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->bodies)->keySet())); }))
                            {

    JavaFin<Entry*> entry = (JavaTemps(), javaFresh(javaHere(this->bodies)->get(javaRaw(layer))));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(entry->body_))->isActive() || javaHere(JavaTemps().keep(entry->body_))->getType() == BodyType::STATIC))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    

    JavaFin<Vec2*> position = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(entry->body_))->getPosition()));;
    
(JavaTemps(), entry->x= javaFresh(Math::round(JavaTemps().keep(position->x *this->scale -javaHere(anyType)->width *0.5f))));
    
(JavaTemps(), entry->y= javaFresh(Math::round(JavaTemps().keep(position->y *this->scale -javaHere(anyType)->height *0.5f))));
    
(JavaTemps(), entry->angle= javaFresh(javaNumberCast<int16_t>(JavaTemps().keep(Math::round(JavaTemps().keep(javaRemainder(JavaTemps().keep(Math::toDegrees(JavaTemps().keep(javaHere(JavaTemps().keep(entry->body_))->getAngle()))), 360)))))));
    
(JavaTemps(), javaHere(layer)->setPosition(JavaTemps().keep(entry->x), JavaTemps().keep(entry->y), JavaTemps().keep(javaHere(layer)->getZP())));
    

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(entry->angle)); return javaOrdered1 != javaHere(anyType)->Angle(); }()))
                        
                                    {
                                    (JavaTemps(), javaHere(anyType)->setAngle(JavaTemps().keep(entry->angle), javaRaw(layer)));
    

                                    }
                                
(JavaTemps(), javaHere(layer)->updateGDObject(elapsed));
    
(JavaTemps(), entry->angle= javaFresh(javaHere(anyType)->Angle()));
    
}


                        for (std::string camera : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->cameraTargets)->keySet())); }))
                            {

    JavaFin<GDGameLayer*> target = (JavaTemps(), javaFresh(javaHere(this->cameraTargets)->get(camera)));;
    

                        if((JavaTemps(), javaHere(this->bodies)->containsKey(javaRaw(target)) && !target->isDestroyed()))
                        
                                    {
                                    
    JavaFin<GDObject*> focus = (JavaTemps(), javaFresh(target->gdObject));;
    

    JavaFin<GDUtil*> util = (JavaTemps(), javaFresh(GDUtil::getInstance()));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(focus->X())); return javaOrdered2_1 +focus->width /2; }())); return javaOrdered1_1 -util->SceneWindowWidth() /2; }())); return javaHere(state)->centerWorldView(camera, std::move(javaOrdered1), JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(focus->Y())); return javaOrdered2_1 +focus->height /2; }())); return javaOrdered1_1 -util->SceneWindowHeight() /2; }())); }());
    

                                    }
                                
}

(JavaTemps(), javaHere(this->cameraTargets)->clear());
    
}


    auto GDPhysicsWorld::javaFields() -> void{
(JavaTemps(), this->pool= javaFresh(JavaNew<GDPhysicsPool>().get()));
    
(JavaTemps(), this->world= javaFresh(World::withPool(JavaTemps().keep(Vec2::of(int32_t(0), 9.8f)), javaRaw(this->pool))));
    
(JavaTemps(), this->fixed= javaFresh(javaHere(this->world)->createBody(JavaTemps().keep(JavaNew<BodyDef>().get()))));
    
(JavaTemps(), this->bodies= javaFresh(JavaNew<IdentityHashMap<GDGameLayer*, Entry*>>().get()));
    
(JavaTemps(), this->contactQueries= javaFresh(JavaNew<ArrayList<Entry*>>().get()));
    
(JavaTemps(), this->joints= javaFresh(JavaNew<HashMap<int32_t, Joint*>>().get()));
    
(JavaTemps(), this->cameraTargets= javaFresh(JavaNew<HashMap<std::string, GDGameLayer*>>().get()));
    
(JavaTemps(), this->templates= javaFresh(JavaNew<HashMap<std::string, Config*>>().get()));
    
this->scale= 100;
    
this->rate= 1;
    
(JavaTemps(), this->drives= javaFresh(JavaNew<IdentityHashMap<Joint*, Drive*>>().get()));
    
this->inverseStep= 60;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_CPP
