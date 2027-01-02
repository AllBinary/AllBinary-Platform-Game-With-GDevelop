
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPlatformMotion.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/IdentityHashMap.h>

      
#include <java/util/WeakHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDMutableGrid.h>

      
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>

      
#include <org/allbinary/game/layer/GDMarchingField.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Body.h"
#if __has_include("org/allbinary/game/canvas/GDPlatformerTrajectory.h")
#include "org/allbinary/game/canvas/GDPlatformerTrajectory.h"
#elif __has_include("GDPlatformerTrajectory.h")
#include "GDPlatformerTrajectory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 

GDPlatformMotion::GDPlatformMotion() : GDPlatformMotion(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPlatformMotion::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDPlatformMotion::GDPlatformMotion(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPlatformMotion::Body::Body() : Body(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPlatformMotion::Body::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDPlatformMotion::Body::Body(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDPlatformMotion::Body::javaFields() -> void{
(JavaTemps(), this->controls= javaFresh(JavaArray<std::string>(0)));
    
this->graceMillis=  -1;
    
this->initialStep= true;
    
this->canJump_= true;
    
this->gravity_= 1000;
    
this->maxFall_= 700;
    
this->dashReady= true;
    
this->facing= 1;
    
this->speedLimit=  -1;
    
}

decltype(GDPlatformMotion::WHOLE_OBJECT) GDPlatformMotion::WHOLE_OBJECT __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<int32_t>(0));

    auto GDPlatformMotion::body(GDGameLayer* layer) -> Body*{

                        if((JavaTemps(), !javaHere(this->bodies)->containsKey(javaRaw(layer))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->bodies)->put(javaRaw(layer), JavaTemps().keep(JavaNew<Body>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->bodies)->get(javaRaw(layer)));;
}


    auto GDPlatformMotion::reset() -> void{
(JavaTemps(), javaHere(this->surfaces)->clear());
    
(JavaTemps(), javaHere(this->ladders)->clear());
    
(JavaTemps(), javaHere(this->bodies)->clear());
    
(JavaTemps(), javaHere(this->bounds)->clear());
    
}


    auto GDPlatformMotion::beginFrame() -> void{
(JavaTemps(), javaHere(this->surfaces)->clear());
    
(JavaTemps(), javaHere(this->ladders)->clear());
    
}


    auto GDPlatformMotion::addLadders(BasicArrayList* platforms) -> void{
(JavaTemps(), javaHere(this->ladders)->add(javaRaw(platforms)));
    
}


    auto GDPlatformMotion::addLadders(BasicArrayList* platforms, JavaArray<int32_t> rectangles) -> void{
(JavaTemps(), this->addLadders(javaRaw(platforms)));
    
(JavaTemps(), javaHere(this->bounds)->put(javaRaw(platforms), rectangles));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPlatformMotion::addJumpThroughTiles(BasicArrayList* platforms, JavaArray<int32_t> rectangles) -> void{
(JavaTemps(), this->addSurfaces(javaRaw(platforms), rectangles));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(platforms)->size()); i++)
        {
(JavaTemps(), this->jumpThrough(JavaTemps().keep(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(platforms)->get(i)))), true));
    
}

}


    auto GDPlatformMotion::onLadder(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->climbing);
}


                //@Throws(Exception.constructor)
            
    auto GDPlatformMotion::nearLadder(GDGameLayer* layer) -> bool{

    int32_t mid = (JavaTemps(), javaHere(layer)->getXP() +javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width /2);;
    

                        for (JavaFin<BasicArrayList*> list : javaRange([&] { return javaIterable(javaRaw(this->ladders)); }))
                            {



        
                        for (
    int32_t i = 0;(JavaTemps(), i < list->size()); i++)
        {

    JavaFin<GDGameLayer*> ladder = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(list->get(i)))));;
    

                        if((JavaTemps(), javaHere(ladder)->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), javaHere(this->bounds)->containsKey(javaRaw(list))))
                        
                                    {
                                    
    JavaArray<int32_t> rectangles = (JavaTemps(), javaHere(this->bounds)->get(javaRaw(list)));;
    



        
                        for (
    int32_t r = 0;(JavaTemps(), r < rectangles.javaLength()); r += 4)
        {

    int32_t left = (JavaTemps(), javaHere(ladder)->getXP() +rectangles[r]);;
    

    int32_t top = (JavaTemps(), javaHere(ladder)->getYP() +rectangles[r +1]);;
    

                        if((JavaTemps(), mid >= left && mid < left +rectangles[r +2] && javaHere(layer)->getY2() > top && javaHere(layer)->getYP() < top +rectangles[r +3]))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}



                        continue;
                    

                                    }
                                

                        if((JavaTemps(), mid >= javaHere(ladder)->getXP() && mid < javaHere(ladder)->getX2() && javaHere(layer)->getY2() > javaHere(ladder)->getYP() && javaHere(layer)->getYP() < javaHere(ladder)->getY2()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDPlatformMotion::addSurfaces(BasicArrayList* platforms) -> void{
(JavaTemps(), javaHere(this->surfaces)->add(javaRaw(platforms)));
    
}


    auto GDPlatformMotion::contains(GDGameLayer* target, int32_t x, int32_t y) -> bool{

                        for (JavaFin<BasicArrayList*> list : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->bounds)->keySet())); }))
                            {

                        if((JavaTemps(), !list->contains(target)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaArray<int32_t> rectangles = (JavaTemps(), javaHere(this->bounds)->get(javaRaw(list)));;
    



        
                        for (
    int32_t r = 0;(JavaTemps(), r < rectangles.javaLength()); r += 4)
        {

    int32_t left = (JavaTemps(), javaHere(target)->getXP() +rectangles[r]);;
    

    int32_t top = (JavaTemps(), javaHere(target)->getYP() +rectangles[r +1]);;
    

                        if((JavaTemps(), x >= left && x < left +rectangles[r +2] && y >= top && y < top +rectangles[r +3]))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(x >= javaHere(target)->getXP() && x < javaHere(target)->getX2() && y >= javaHere(target)->getYP() && y < javaHere(target)->getY2());
}


    auto GDPlatformMotion::addSurfaces(BasicArrayList* platforms, JavaArray<int32_t> rectangles) -> void{
(JavaTemps(), this->addSurfaces(javaRaw(platforms)));
    
(JavaTemps(), javaHere(this->bounds)->put(javaRaw(platforms), rectangles));
    
}


    auto GDPlatformMotion::falling(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->vy > 0);
}


    auto GDPlatformMotion::grounded(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->grounded_);
}


    auto GDPlatformMotion::markFootOrigin(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->footOrigin= true);
    
}


    auto GDPlatformMotion::canJump(GDGameLayer* layer) -> bool{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!body->paused && (body->canJump_ || body->remainingMillis > 0));
}


    auto GDPlatformMotion::allowJump(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->canJump_= true);
    
}


    auto GDPlatformMotion::jumpSpeed(GDGameLayer* layer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->jumpSpeed_);
}


                //@Throws(Exception.constructor)
            
    auto GDPlatformMotion::configureEvaluator(BasicArrayList* characters, double gravity_, double maxFall_, double maxSpeed, double sustain, double height) -> void{



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(characters)->size()); index++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(characters)->get(index)))));;
    

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), body->evaluator))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), body->evaluator= true);
    
(JavaTemps(), body->gravity_= gravity_);
    
(JavaTemps(), body->maxFall_= maxFall_);
    
(JavaTemps(), body->maxSpeed= maxSpeed);
    
(JavaTemps(), this->setJumpSustain(javaRaw(layer), sustain));
    
(JavaTemps(), this->jumpHeight(javaRaw(layer), height));
    
}

}


    auto GDPlatformMotion::gravity(GDGameLayer* layer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->gravity_);
}


    auto GDPlatformMotion::maxFall(GDGameLayer* layer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->maxFall_);
}


    auto GDPlatformMotion::sustain(GDGameLayer* layer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->sustainDuration);
}


    auto GDPlatformMotion::gravity(GDGameLayer* layer, double value) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    
(JavaTemps(), body->gravity_= javaFresh(Math::max(int32_t(0), value)));
    
(JavaTemps(), body->customGravity= true);
    
}


    auto GDPlatformMotion::maxFall(GDGameLayer* layer, double value) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    
(JavaTemps(), body->maxFall_= javaFresh(Math::max(int32_t(0), value)));
    
(JavaTemps(), body->customMaxFall= true);
    
}


    auto GDPlatformMotion::sustain(GDGameLayer* layer, double value) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    
(JavaTemps(), body->sustainDuration= javaFresh(Math::max(int32_t(0), value)));
    
(JavaTemps(), body->customSustain= true);
    
}


    auto GDPlatformMotion::jumpHeight(GDGameLayer* layer, double height) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    
(JavaTemps(), this->jumpSpeed(javaRaw(layer), JavaTemps().keep(GDPlatformerTrajectory::speedForHeight(height, JavaTemps().keep(body->sustainDuration), JavaTemps().keep(body->gravity_), JavaTemps().keep(body->maxFall_)))));
    
}


    auto GDPlatformMotion::drawJump(GDGameLayer* layer, GDPrimitiveDrawing* painter) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

    int32_t frequency = 30;;
    

    int32_t samples = 3 *frequency;;
    

    JavaArray<int32_t> x = (JavaTemps(), JavaArray<int32_t>(samples));;
    

    JavaArray<int32_t> held = (JavaTemps(), JavaArray<int32_t>(samples));;
    

    JavaArray<int32_t> released = (JavaTemps(), JavaArray<int32_t>(samples));;
    

    double speed = (JavaTemps(), this->maximumSpeed(javaRaw(layer)));;
    



        
                        for (
    int32_t index = 0;index < samples; index++)
        {

    double time = (JavaTemps(), static_cast<double>(index) /javaDivisor(frequency));;
    
(JavaTemps(), x[index]= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(speed *time)))));
    
(JavaTemps(), held[index]= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(GDPlatformerTrajectory::jumpY(time, JavaTemps().keep(body->sustainDuration), JavaTemps().keep(body->jumpSpeed_), JavaTemps().keep(body->gravity_), JavaTemps().keep(body->maxFall_))))))));
    
(JavaTemps(), released[index]= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(GDPlatformerTrajectory::jumpY(time, int32_t(0), JavaTemps().keep(body->jumpSpeed_), JavaTemps().keep(body->gravity_), JavaTemps().keep(body->maxFall_))))))));
    
}

(JavaTemps(), javaHere(painter)->drawBand(x, held, released));
    
}


    auto GDPlatformMotion::evaluateJump(GDGameLayer* layer, std::string property, double value, double sustain) -> double{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

    double speed = (JavaTemps(), body->jumpSpeed_);;
    

                        if((JavaTemps(), JavaObjects::equals(property, "JumpY")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDPlatformerTrajectory::jumpY(value, sustain, speed, JavaTemps().keep(body->gravity_), JavaTemps().keep(body->maxFall_)));;

                                    }
                                

                        if((JavaTemps(), JavaObjects::equals(property, "JumpPeakTime") || JavaObjects::equals(property, "JumpPeakY")))
                        
                                    {
                                    
    double peak = (JavaTemps(), GDPlatformerTrajectory::peakTime(sustain, speed, JavaTemps().keep(body->gravity_), JavaTemps().keep(body->maxFall_)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals(property, "JumpPeakTime")
                        ?
                                peak
                                :

                            GDPlatformerTrajectory::jumpY(peak, sustain, speed, JavaTemps().keep(body->gravity_), JavaTemps().keep(body->maxFall_)));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDPlatformerTrajectory::crossingTime(value, JavaTemps().keep(JavaObjects::equals(property, "JumpDownTime")), sustain, speed, JavaTemps().keep(body->gravity_), JavaTemps().keep(body->maxFall_)));;
}


    auto GDPlatformMotion::jumpSpeed(GDGameLayer* layer, double value) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    
(JavaTemps(), body->jumpSpeed_= javaFresh(Math::max(int32_t(0), value)));
    
(JavaTemps(), body->customJumpSpeed= true);
    
}


    auto GDPlatformMotion::coyoteTime(GDGameLayer* layer, double seconds) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), body->initialStep))
                        
                                    {
                                    (JavaTemps(), body->canJump_= false);
    

                                    }
                                
(JavaTemps(), body->graceMillis= javaFresh(Math::max(javaNumberCast<int64_t>(0), JavaTemps().keep(Math::round(seconds *1000)))));
    
}


    auto GDPlatformMotion::canCoyoteJump(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->remainingMillis > 0);
}


    auto GDPlatformMotion::jumping(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!this->onLadder(javaRaw(layer)) && javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->vy < 0);
}


    auto GDPlatformMotion::hasBodies() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->bodies)));;
}


    auto GDPlatformMotion::usesLayerBounds(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->bodies)->containsKey(javaRaw(layer)) && javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->maxSpeed > 0);
}


    auto GDPlatformMotion::horizontalSpeed(GDGameLayer* layer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->vx);
}


    auto GDPlatformMotion::moving(GDGameLayer* layer) -> bool{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(body->vx != 0 || body->vy != 0 || body->move != 0);
}


    auto GDPlatformMotion::movingEvenALittle(GDGameLayer* layer) -> bool{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(body->vx != 0 || body->vy != 0);
}


    auto GDPlatformMotion::setMaximumSpeed(GDGameLayer* layer, double value) -> void{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->body(javaRaw(layer)))); return javaHere(javaOrdered1)->speedLimit= Math::max(int32_t(0), value); }());
    
}


    auto GDPlatformMotion::maximumSpeed(GDGameLayer* layer) -> double{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(body->speedLimit >= 0
                        ?
                                javaRaw(body->speedLimit)
                                :

                            javaRaw(body->maxSpeed));;
}


    auto GDPlatformMotion::ignoreControls(GDGameLayer* layer, bool ignore) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->ignoreControls_= ignore);
    
}


    auto GDPlatformMotion::jumpThrough(GDGameLayer* layer, bool jumpThrough_) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->jumpThrough_= jumpThrough_);
    
}


    auto GDPlatformMotion::active(GDGameLayer* layer, bool active) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->paused= !active);
    
}


    auto GDPlatformMotion::configureDive(GDGameLayer* layer, double speed, double gravity_, double limit) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    
(JavaTemps(), body->diveSpeed= speed);
    
(JavaTemps(), body->diveGravity= gravity_);
    
(JavaTemps(), body->diveLimit= limit);
    
}


    auto GDPlatformMotion::configureDash(GDGameLayer* layer, double initial, double acceleration, double maximum, double gravity_, double minimumTime, double maximumTime) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    
(JavaTemps(), body->dashInitial= initial);
    
(JavaTemps(), body->dashAcceleration= acceleration);
    
(JavaTemps(), body->dashMax= maximum);
    
(JavaTemps(), body->dashGravity= gravity_);
    
(JavaTemps(), body->minDuration= minimumTime);
    
(JavaTemps(), body->maxDuration= maximumTime);
    
}


    auto GDPlatformMotion::dash(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->dashHeld= true);
    
}


    auto GDPlatformMotion::dive(GDGameLayer* layer) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), !body->paused && !body->grounded_ && !body->diving && body->vy != 0))
                        
                                    {
                                    (JavaTemps(), body->requestDive= true);
    

                                    }
                                
}


    auto GDPlatformMotion::setJumpSustain(GDGameLayer* layer, double seconds) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), !body->customSustain))
                        
                                    {
                                    (JavaTemps(), body->sustainDuration= javaFresh(Math::max(int32_t(0), seconds)));
    

                                    }
                                
}


    auto GDPlatformMotion::mapControls(GDGameLayer* layer, std::string up, std::string left, std::string down, std::string right, std::string jump) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->body(javaRaw(layer))))->controls= 
                                                {
                                                    up,left,down,right,jump
                                                });
    
}


    auto GDPlatformMotion::remappedControls(GDGameLayer* layer, GDInstructionState* state, bool defaults) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), body->controls.javaLength() == 0))
                        
                                    {
                                    
                        if(defaults)
                        
                                    {
                                    (JavaTemps(), this->defaultControls(javaRaw(layer), state));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), body->ignoreControls_ || body->paused))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(state)->held(JavaTemps().keep(body->controls[0]))))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Up"));
    

                                    }
                                

                        if((JavaTemps(), javaHere(state)->held(JavaTemps().keep(body->controls[1]))))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Left"));
    

                                    }
                                

                        if((JavaTemps(), javaHere(state)->held(JavaTemps().keep(body->controls[2]))))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Down"));
    

                                    }
                                

                        if((JavaTemps(), javaHere(state)->held(JavaTemps().keep(body->controls[3]))))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Right"));
    

                                    }
                                
(JavaTemps(), body->jumpHeld= javaFresh(javaHere(state)->held(JavaTemps().keep(body->controls[4]))));
    

                        if((JavaTemps(), javaHere(state)->justPressed(JavaTemps().keep(body->controls[4]))))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Jump"));
    

                                    }
                                
}


    auto GDPlatformMotion::defaultControls(GDGameLayer* layer, GDInstructionState* state) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), body->ignoreControls_ || body->paused))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->ladders))))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(state)->held("Up")))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Up"));
    

                                    }
                                

                        if((JavaTemps(), javaHere(state)->held("Down")))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Down"));
    

                                    }
                                

                                    }
                                

                        if((JavaTemps(), javaHere(state)->held("Left")))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Left"));
    

                                    }
                                

                        if((JavaTemps(), javaHere(state)->held("Right")))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Right"));
    

                                    }
                                
(JavaTemps(), body->jumpHeld= javaFresh(javaHere(state)->held("Space") || javaHere(state)->held("Up") || javaHere(state)->held("LShift")));
    

                        if((JavaTemps(), javaHere(state)->justPressed("Space") || javaHere(state)->justPressed("Up") || javaHere(state)->justPressed("LShift")))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Jump"));
    

                                    }
                                
}


    auto GDPlatformMotion::touchControls(GDGameLayer* layer, GDInstructionState* state, std::string mapper, BasicArrayList* sticks, BasicArrayList* buttons) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), body->paused || !javaHere(state)->enabled(javaRaw(layer), mapper)))
                        
                                    {
                                    (JavaTemps(), body->touchJumpHeld= false);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(sticks)->size()); i++)
        {

    JavaFin<GDGameLayer*> stick = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(sticks)->get(i)))));;
    

                        if((JavaTemps(), javaHere(state)->joystick(javaRaw(stick), false) <= 0.2))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double direction = (JavaTemps(), javaHere(state)->joystick(javaRaw(stick), true));;
    

    double angle = (JavaTemps(), Math::abs(direction));;
    

                        if(angle < 67.5)
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Right"));
    

                                    }
                                

                        if(angle > 112.5)
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Left"));
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->ladders)) && angle > 22.5 && angle < 157.5))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), direction < 0
                        ?
                                "Up"
                                :

                            "Down"));
    

                                    }
                                
break;

                    
}


    bool pressed = (JavaTemps(), javaHere(state)->pressingAny(buttons));;
    

                        if((JavaTemps(), pressed && !body->touchJumpHeld))
                        
                                    {
                                    (JavaTemps(), this->control(javaRaw(layer), "Jump"));
    

                                    }
                                
(JavaTemps(), body->touchJumpHeld= pressed);
    
(JavaTemps(), body->jumpHeld |= pressed);
    
}


    auto GDPlatformMotion::control(GDGameLayer* layer, std::string command) -> void{

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Jump", command)))
                        
                                    {
                                    (JavaTemps(), body->jump= true);
    
(JavaTemps(), body->jumpHeld= true);
    

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Ladder", command)))
                        
                                    {
                                    (JavaTemps(), body->grabLadder= true);
    

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Up", command)))
                        
                                    {
                                    (JavaTemps(), body->climb=  -1);
    

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Down", command)))
                        
                                    {
                                    (JavaTemps(), body->climb= 1);
    

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Right", command)))
                        
                                    {
                                    (JavaTemps(), body->move++);
    

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Left", command)))
                        
                                    {
                                    (JavaTemps(), body->move--);
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDPlatformMotion::step(GDGameLayer* layer, int64_t elapsed, double gravity_, double maxFall_, double jump, double maxSpeed, double acceleration, double deceleration) -> void{

                        if((JavaTemps(), elapsed <= 0 || javaHere(layer)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Body*> body = (JavaTemps(), javaFresh(this->body(javaRaw(layer))));;
    

                        if((JavaTemps(), !body->customJumpSpeed))
                        
                                    {
                                    (JavaTemps(), body->jumpSpeed_= jump);
    

                                    }
                                

                        if((JavaTemps(), !body->customGravity))
                        
                                    {
                                    (JavaTemps(), body->gravity_= gravity_);
    

                                    }
                                

                        if((JavaTemps(), !body->customMaxFall))
                        
                                    {
                                    (JavaTemps(), body->maxFall_= maxFall_);
    

                                    }
                                

                        if((JavaTemps(), body->paused))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), body->maxSpeed= maxSpeed);
    

    double limit = (JavaTemps(), this->maximumSpeed(javaRaw(layer)));;
    

    double seconds = (JavaTemps(), Math::min(elapsed, javaNumberCast<int64_t>(100)) /1000.0);;
    

                        if((JavaTemps(), body->remainingMillis > 0))
                        
                                    {
                                    (JavaTemps(), body->remainingMillis= javaFresh(Math::max(javaNumberCast<int64_t>(0), JavaTemps().keep(body->remainingMillis -elapsed))));
    

                                    }
                                

    bool ladder = (JavaTemps(), (!JavaString::isEmpty(javaRaw(this->ladders)) && (body->climbing || body->grabLadder || body->climb != 0)) && this->nearLadder(javaRaw(layer)));;
    
(JavaTemps(), body->climbing= javaFresh(ladder && (!body->jump || body->climb != 0)));
    
(JavaTemps(), body->grabLadder= false);
    

                        if((JavaTemps(), body->climbing))
                        
                                    {
                                    (JavaTemps(), body->jump= false);
    
(JavaTemps(), body->canJump_= true);
    
(JavaTemps(), body->sustainLeft= 0);
    

                                    }
                                

    bool takingOff = (JavaTemps(), (body->canJump_ || body->remainingMillis > 0) && body->jump);;
    

                        if(takingOff)
                        
                                    {
                                    (JavaTemps(), body->remainingMillis= 0);
    
(JavaTemps(), body->vy= javaFresh(-body->jumpSpeed_));
    

                        if((JavaTemps(), body->evaluator))
                        
                                    {
                                    (JavaTemps(), body->flightTime= 0);
    
(JavaTemps(), body->flightSpeed= javaFresh(body->jumpSpeed_));
    
(JavaTemps(), body->flightSustain= javaFresh(body->sustainDuration));
    

                                    }
                                
(JavaTemps(), body->sustainLeft= javaFresh(body->sustainDuration));
    
(JavaTemps(), body->canJump_= false);
    

                                    }
                                
(JavaTemps(), body->jump= false);
    

                        if((JavaTemps(), !body->dashing && body->move != 0))
                        
                                    {
                                    (JavaTemps(), body->facing= javaFresh(body->move < 0
                        ?
                                 -1
                                :

                            1));
    

                                    }
                                

                        if((JavaTemps(), body->dashHeld && body->dashReady && body->maxDuration > 0))
                        
                                    {
                                    (JavaTemps(), body->dashReady= false);
    
(JavaTemps(), body->dashing= true);
    
(JavaTemps(), body->dashTime= 0);
    
(JavaTemps(), body->vx= javaFresh(body->facing *body->dashInitial));
    
(JavaTemps(), body->vy= 0);
    
(JavaTemps(), body->remainderY= 0);
    

                                    }
                                

                        if((JavaTemps(), body->dashing && (body->requestDive || body->dashTime >= body->maxDuration || (!body->dashHeld && body->dashTime >= body->minDuration))))
                        
                                    {
                                    (JavaTemps(), body->dashing= false);
    

                                    }
                                

                        if((JavaTemps(), !body->dashHeld && body->grounded_ && !body->dashing))
                        
                                    {
                                    (JavaTemps(), body->dashReady= true);
    

                                    }
                                
(JavaTemps(), body->dashHeld= false);
    

                        if((JavaTemps(), body->dashing))
                        
                                    {
                                    (JavaTemps(), body->dashTime += javaAdded(seconds));
    
(JavaTemps(), body->vx= javaFresh(body->facing *Math::min(JavaTemps().keep(body->dashMax), JavaTemps().keep(Math::abs(JavaTemps().keep(body->vx)) +body->dashAcceleration *seconds))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), body->move != 0))
                        
                                    {
                                    (JavaTemps(), body->vx= javaFresh(Math::max( -limit, JavaTemps().keep(Math::min(limit, JavaTemps().keep(body->vx +Math::signum(JavaTemps().keep(body->move)) *acceleration *seconds))))));
    

                                    }
                                
                        else {
                            (JavaTemps(), body->vx= javaFresh(Math::signum(JavaTemps().keep(body->vx)) *Math::max(int32_t(0), JavaTemps().keep(Math::abs(JavaTemps().keep(body->vx)) -deceleration *seconds))));
    

                        }
                            
(JavaTemps(), body->move= 0);
    

                        if((JavaTemps(), body->requestDive && body->diveLimit > 0))
                        
                                    {
                                    (JavaTemps(), body->diving= true);
    
(JavaTemps(), body->remainingMillis= 0);
    
(JavaTemps(), body->canJump_= false);
    
(JavaTemps(), body->vy= javaFresh(body->diveSpeed));
    
(JavaTemps(), body->remainderY= 0);
    

                                    }
                                
(JavaTemps(), body->requestDive= false);
    

                        if((JavaTemps(), !body->jumpHeld && body->evaluator))
                        
                                    {
                                    (JavaTemps(), body->flightSustain= javaFresh(Math::min(JavaTemps().keep(body->flightTime), JavaTemps().keep(body->flightSustain))));
    

                                    }
                                

                        if((JavaTemps(), !body->jumpHeld || body->vy >= 0 || body->dashing || body->diving))
                        
                                    {
                                    (JavaTemps(), body->sustainLeft= 0);
    

                                    }
                                
(JavaTemps(), body->jumpHeld= false);
    

    double sustained = (JavaTemps(), Math::min(seconds, JavaTemps().keep(body->sustainLeft)));;
    
(JavaTemps(), body->sustainLeft -= sustained);
    
(JavaTemps(), body->remainderX += javaAdded(JavaTemps().keep(body->vx *seconds)));
    

                        if((JavaTemps(), body->evaluator && body->flightSpeed > 0 && !body->diving && !body->dashing && !body->climbing))
                        
                                    {
                                    
    double before = (JavaTemps(), GDPlatformerTrajectory::jumpY(JavaTemps().keep(body->flightTime), JavaTemps().keep(body->flightSustain), JavaTemps().keep(body->flightSpeed), JavaTemps().keep(body->gravity_), JavaTemps().keep(body->maxFall_)));;
    
(JavaTemps(), body->flightTime += javaAdded(seconds));
    

    double after = (JavaTemps(), GDPlatformerTrajectory::jumpY(JavaTemps().keep(body->flightTime), JavaTemps().keep(body->flightSustain), JavaTemps().keep(body->flightSpeed), JavaTemps().keep(body->gravity_), JavaTemps().keep(body->maxFall_)));;
    
(JavaTemps(), body->vy= javaFresh((after -before) /javaDivisor(seconds)));
    
(JavaTemps(), body->remainderY += javaAdded(after -before));
    

                                    }
                                
                        else {
                            (JavaTemps(), body->flightSpeed= 0);
    
(JavaTemps(), body->vy= javaFresh(body->diving
                        ?
                                Math::min(JavaTemps().keep(body->diveLimit), JavaTemps().keep(body->vy +body->diveGravity *seconds))
                                :

                            Math::min(JavaTemps().keep(body->maxFall_), JavaTemps().keep(body->vy +(body->dashing
                        ?
                                javaRaw(body->dashGravity)
                                :

                            javaRaw(body->gravity_)) *(seconds -sustained)))));
    

                        if((JavaTemps(), body->climbing))
                        
                                    {
                                    (JavaTemps(), body->vy= javaFresh(body->climb *limit));
    

                                    }
                                
(JavaTemps(), body->remainderY += javaAdded(JavaTemps().keep(body->vy *seconds)));
    

                        }
                            
(JavaTemps(), body->climb= 0);
    

    int32_t dx = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(body->remainderX)));;
    

    int32_t dy = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(body->remainderY)));;
    
(JavaTemps(), body->remainderX -= dx);
    
(JavaTemps(), body->remainderY -= dy);
    

    int32_t x = (JavaTemps(), javaHere(layer)->getXP() +dx);;
    

    int32_t y = (JavaTemps(), javaHere(layer)->getYP() +dy);;
    

    int32_t height = (JavaTemps(), javaHere(layer)->getY2() -javaHere(layer)->getYP());;
    

    bool wasGrounded = (JavaTemps(), body->grounded_);;
    
(JavaTemps(), body->grounded_= false);
    

                        for (JavaFin<BasicArrayList*> platforms : javaRange([&] { return javaIterable(javaRaw(this->surfaces)); }))
                            {

    JavaArray<int32_t> fixed = (JavaTemps(), javaHere(this->bounds)->getOrDefault(javaRaw(platforms), javaRaw(GDPlatformMotion::WHOLE_OBJECT)));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(platforms)->size()); i++)
        {

    JavaFin<GDGameLayer*> platform = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(platforms)->get(i)))));;
    

                        if((JavaTemps(), platform == layer || platform->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    bool field = (JavaTemps(), platform->field != GDMarchingField::EMPTY);;
    

    bool grid = (JavaTemps(), platform->grid != GDMutableGrid::EMPTY);;
    

    JavaArray<int32_t> rectangles = (JavaTemps(), field
                        ?
                                javaHere(JavaTemps().keep(platform->field))->hitboxes()
                                :

                            (grid
                        ?
                                javaRaw(javaHere(JavaTemps().keep(platform->grid))->bounds)
                                :

                            fixed));;
    

    bool whole = (JavaTemps(), rectangles.javaLength() == 0);;
    

                        if((field || grid) && whole)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                



        
                        for (
    int32_t r = 0;(JavaTemps(), r < Math::max(4, JavaTemps().keep(rectangles.javaLength()))); r += 4)
        {

    int32_t left = (JavaTemps(), (field
                        ?
                                0
                                :

                            platform->getXP()) +(whole
                        ?
                                0
                                :

                            javaRaw(rectangles[r])));;
    

    int32_t right = (JavaTemps(), whole
                        ?
                                platform->getX2()
                                :

                            left +rectangles[r +2]);;
    

                        if((JavaTemps(), x >= right || javaHere(layer)->getX2() +dx <= left))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t top = (JavaTemps(), (field
                        ?
                                0
                                :

                            platform->getYP()) +(whole
                        ?
                                0
                                :

                            javaRaw(rectangles[r +1])));;
    

    int32_t bottom = (JavaTemps(), whole
                        ?
                                platform->getY2()
                                :

                            top +rectangles[r +3]);;
    

    bool footAtTop = (JavaTemps(), body->initialStep && body->footOrigin && javaHere(layer)->getYP() == top);;
    

    bool startsOnFloor = (JavaTemps(), (body->initialStep || grid) && !javaHere(JavaTemps().keep(this->body(javaRaw(platform))))->jumpThrough_ && (footAtTop || javaHere(layer)->getYP() +height /2 <= top) && javaHere(layer)->getY2() > top);;
    

                        if((JavaTemps(), body->vy >= 0 && (javaHere(layer)->getY2() <= top || startsOnFloor) && y +height >= top))
                        
                                    {
                                    y= top -height;
    
(JavaTemps(), body->flightSpeed= 0);
    
(JavaTemps(), body->grounded_= true);
    
(JavaTemps(), body->diving= false);
    
(JavaTemps(), body->canJump_= true);
    
(JavaTemps(), body->vy= 0);
    
(JavaTemps(), body->remainderY= 0);
    

                                    }
                                
                             else 
                        if((JavaTemps(), !javaHere(JavaTemps().keep(this->body(javaRaw(platform))))->jumpThrough_ && body->vy < 0 && javaHere(layer)->getYP() >= bottom && y <= bottom))
                        
                                    {
                                    y= bottom;
    
(JavaTemps(), body->flightSpeed= 0);
    
(JavaTemps(), body->vy= 0);
    
(JavaTemps(), body->remainderY= 0);
    

                                    }
                                
}

}

}


                        if((JavaTemps(), body->grounded_))
                        
                                    {
                                    (JavaTemps(), body->remainingMillis= 0);
    

                                    }
                                
                             else 
                        if((JavaTemps(), wasGrounded && !takingOff && body->graceMillis >= 0))
                        
                                    {
                                    (JavaTemps(), body->canJump_= false);
    
(JavaTemps(), body->remainingMillis= javaFresh(body->graceMillis));
    

                                    }
                                
(JavaTemps(), body->initialStep= false);
    
(JavaTemps(), javaHere(layer)->setPosition(x, y, JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(elapsed));
    
}


    auto GDPlatformMotion::javaFields() -> void{
(JavaTemps(), this->bodies= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, Body*>>().get()));
    
(JavaTemps(), this->bounds= javaFresh(JavaNew<IdentityHashMap<BasicArrayList*, JavaArray<int32_t>>>().get()));
    
(JavaTemps(), this->surfaces= javaFresh(JavaNew<ArrayList<BasicArrayList*>>().get()));
    
(JavaTemps(), this->ladders= javaFresh(JavaNew<ArrayList<BasicArrayList*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_CPP
