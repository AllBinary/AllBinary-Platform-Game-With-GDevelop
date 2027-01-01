
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDTOPDOWNMOTION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDTOPDOWNMOTION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDTopDownMotion.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/HashMap.h>

      
#include <java/util/WeakHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Motion.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
// Top-down controls integrated in seconds, retaining subpixel motion between frames. 

GDTopDownMotion::GDTopDownMotion() : GDTopDownMotion(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDTopDownMotion::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDTopDownMotion::GDTopDownMotion(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDTopDownMotion::Motion::Motion() : Motion(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDTopDownMotion::Motion::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDTopDownMotion::Motion::Motion(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDTopDownMotion::Motion::javaFields() -> void{
this->speedSetting=  -1;
    
this->decelerationSetting=  -1;
    
this->defaultControls=  -1;
    
(JavaTemps(), this->barriers= javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));
    
}


    auto GDTopDownMotion::reset() -> void{
(JavaTemps(), javaHere(this->motions)->clear());
    
(JavaTemps(), javaHere(this->bounds)->clear());
    
}


    auto GDTopDownMotion::grid(GDGameLayer* layer, int32_t cellSize, int32_t offsetX, int32_t offsetY) -> void{

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(this->motion(layer)));;
    
(JavaTemps(), motion->cellSize= cellSize);
    
(JavaTemps(), motion->offsetX= offsetX);
    
(JavaTemps(), motion->offsetY= offsetY);
    
}


    auto GDTopDownMotion::usesGrid(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->motions)->containsKey(layer) && javaHere(JavaTemps().keep(javaHere(this->motions)->get(layer)))->cellSize > 0);
}


    auto GDTopDownMotion::velocity(GDGameLayer* layer, bool horizontal) -> double{

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(this->motion(layer)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(horizontal
                        ?
                                javaRaw(motion->vx)
                                :

                            javaRaw(motion->vy));;
}


    auto GDTopDownMotion::angle(GDGameLayer* layer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(this->motion(layer)))->movementAngle);
}


    auto GDTopDownMotion::stoppingCell(int32_t position, double speed, double deceleration, int32_t cellSize, int32_t offset) -> int32_t{

    double distance = (JavaTemps(), deceleration > 0
                        ?
                                speed *Math::abs(speed) /javaDivisor((2 *deceleration))
                                :

                            0);;
    

    double index = (JavaTemps(), (position -offset +distance) /javaDivisor(cellSize));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(offset +cellSize *javaNumberCast<int32_t>(JavaTemps().keep((speed < 0
                        ?
                                Math::floor(index)
                                :

                            Math::ceil(index)))));
}


    auto GDTopDownMotion::arrivalVelocity(int32_t distance, double limit, double deceleration, double dt) -> double{

                        if(dt <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    double speed = (JavaTemps(), deceleration > 0
                        ?
                                Math::min(limit, JavaTemps().keep(Math::sqrt(JavaTemps().keep(2 *deceleration *Math::abs(distance)))))
                                :

                            limit);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::copySign(JavaTemps().keep(Math::min(speed, JavaTemps().keep(Math::abs(distance) /javaDivisor(dt)))), distance));;
}


                //@Throws(Exception.constructor)
            
    auto GDTopDownMotion::animateDirection(GDGameLayer* layer, std::string prefix, int32_t directions, double offset) -> void{

    JavaFin<Motion*> body = (JavaTemps(), javaFresh(this->motion(layer)));;
    

                        if((JavaTemps(), directions < 1 || !this->moving(layer)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double degrees = (JavaTemps(), Math::toDegrees(JavaTemps().keep(Math::atan2(JavaTemps().keep(javaHere(body)->vy), JavaTemps().keep(javaHere(body)->vx)))) -offset);;
    

    int32_t heading = (JavaTemps(), Math::floorMod(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(degrees *directions /360.0)))), directions));;
    

    std::string animation = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->getAnimation(JavaTemps().keep(JavaString::valueOf(prefix) +JavaString::valueOf(heading))));;
    

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAnimation(animation)))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->resetAnimation());
    

                                    }
                                
}


    auto GDTopDownMotion::active(GDGameLayer* layer, GDInstructionState* state, std::string behavior) -> bool{

                        if((JavaTemps(), javaHere(state)->enabled(layer, behavior)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    JavaFin<Motion*> body = (JavaTemps(), javaFresh(this->motion(layer)));;
    
(JavaTemps(), javaHere(body)->controls= 0);
    
(JavaTemps(), javaHere(body)->vx= 0);
    
(JavaTemps(), javaHere(body)->vy= 0);
    
(JavaTemps(), javaHere(body)->remainderX= 0);
    
(JavaTemps(), javaHere(body)->remainderY= 0);
    
(JavaTemps(), javaHere(body)->brakingX= false);
    
(JavaTemps(), javaHere(body)->brakingY= false);
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(body)->barriers))->clear());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDTopDownMotion::usePixelIsometry(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->motion(layer)))->pixelIsometric= true);
    
}


    auto GDTopDownMotion::needsBounds() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->bounds)));;
}


    auto GDTopDownMotion::registerBounds(std::string name, int32_t animation, double originX, double originY, JavaArray<JavaArray<double>> polygons) -> void{

    JavaFin<ArrayList<JavaArray<int32_t>>*> rectangles = (JavaTemps(), javaFresh(JavaNew<ArrayList<JavaArray<int32_t>>>().get()));;
    

                        for (JavaArray<double> points : javaRange([&] { return javaIterable(polygons); }))
                            {

                        if((JavaTemps(), points.javaLength() < 6))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double left = (JavaTemps(), points[0]);;
    

    double right = left;;
    

    double top = (JavaTemps(), points[1]);;
    

    double bottom = top;;
    



        
                        for (
    int32_t i = 2;(JavaTemps(), i < points.javaLength()); i += 2)
        {
(JavaTemps(), left= Math::min(left, JavaTemps().keep(points[i])));
    
(JavaTemps(), right= Math::max(right, JavaTemps().keep(points[i])));
    
(JavaTemps(), top= Math::min(top, JavaTemps().keep(points[i +1])));
    
(JavaTemps(), bottom= Math::max(bottom, JavaTemps().keep(points[i +1])));
    
}


                        if(right > left && bottom > top)
                        
                                    {
                                    (JavaTemps(), rectangles->add(JavaTemps().keep((JavaArray<int32_t>{JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(left -originX)))),JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(top -originY)))),JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(right -originX)))),JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(bottom -originY))))}))));
    

                                    }
                                
}

(JavaTemps(), javaHere(this->bounds)->put(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(name) +JavaString::valueOf("/"))) +JavaString::valueOf(animation)), JavaTemps().keep(rectangles->toArray(JavaTemps().keep((JavaArray<JavaArray<int32_t>>(0)))))));
    
}


    auto GDTopDownMotion::motion(GDGameLayer* layer) -> Motion*{

                        if((JavaTemps(), !javaHere(this->motions)->containsKey(layer)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->motions)->put(layer, JavaTemps().keep(JavaNew<Motion>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->motions)->get(layer));;
}


    auto GDTopDownMotion::movingAround(GDGameLayer* layer, double center, double tolerance) -> bool{

                        if((JavaTemps(), !this->moving(layer)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<Motion*> body = (JavaTemps(), javaFresh(this->motion(layer)));;
    

    double delta = (JavaTemps(), Math::toDegrees(JavaTemps().keep(Math::atan2(JavaTemps().keep(javaHere(body)->vy), JavaTemps().keep(javaHere(body)->vx)))) -center);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::abs(JavaTemps().keep(Math::IEEEremainder(delta, 360.0))) <= tolerance);
}


    auto GDTopDownMotion::moving(GDGameLayer* layer) -> bool{

    JavaFin<Motion*> body = (JavaTemps(), javaFresh(javaHere(this->motions)->get(layer)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(body != 
                                    nullptr
                                 && (javaHere(body)->vx != 0 || javaHere(body)->vy != 0));
}


    auto GDTopDownMotion::remappedControls(GDGameLayer* layer, GDInstructionState* state, std::string behavior, std::string up, std::string left, std::string down, std::string right) -> void{

                        if((JavaTemps(), !javaHere(state)->enabled(layer, behavior)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(up) && javaHere(state)->held(up)))
                        
                                    {
                                    (JavaTemps(), this->control(layer, "Up"));
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(left) && javaHere(state)->held(left)))
                        
                                    {
                                    (JavaTemps(), this->control(layer, "Left"));
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(down) && javaHere(state)->held(down)))
                        
                                    {
                                    (JavaTemps(), this->control(layer, "Down"));
    

                                    }
                                

                        if((JavaTemps(), !JavaString::isEmpty(right) && javaHere(state)->held(right)))
                        
                                    {
                                    (JavaTemps(), this->control(layer, "Right"));
    

                                    }
                                
}


    auto GDTopDownMotion::control(GDGameLayer* layer, std::string name) -> void{

    JavaFin<Motion*> body = (JavaTemps(), javaFresh(this->motion(layer)));;
    

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Left", name)))
                        
                                    {
                                    (JavaTemps(), javaHere(body)->controls |= 1);
    

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Right", name)))
                        
                                    {
                                    (JavaTemps(), javaHere(body)->controls |= 2);
    

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Up", name)))
                        
                                    {
                                    (JavaTemps(), javaHere(body)->controls |= 4);
    

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Down", name)))
                        
                                    {
                                    (JavaTemps(), javaHere(body)->controls |= 8);
    

                                    }
                                
}


    auto GDTopDownMotion::useNavigationCollision(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->motion(layer)))->navigationCollision= true);
    
}


    auto GDTopDownMotion::separate(GDGameLayer* layer, GDGameLayer* obstacle) -> void{

    JavaFin<Motion*> body = (JavaTemps(), javaFresh(this->motion(layer)));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(javaHere(body)->barriers))->contains(obstacle)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(body)->barriers))->add(obstacle));
    

                                    }
                                
(JavaTemps(), this->pushOut(layer, obstacle, javaRaw(body)));
    
}


    auto GDTopDownMotion::pushOut(GDGameLayer* layer, GDGameLayer* obstacle, Motion* body) -> void{

    JavaArray<int32_t> surfaces = (JavaTemps(), javaHere(obstacle)->tileSurfaces);;
    

                        if(surfaces != GDGameLayer::NO_TILE_SURFACES)
                        
                                    {
                                    


        
                        for (
    int32_t i = 0;(JavaTemps(), i < surfaces.javaLength()); i += 4)
        {
(JavaTemps(), this->separateRectangle(layer, javaRaw(body), JavaTemps().keep(javaHere(obstacle)->getXP() +surfaces[i]), JavaTemps().keep(javaHere(obstacle)->getYP() +surfaces[i +1]), JavaTemps().keep(javaHere(obstacle)->getXP() +surfaces[i +2]), JavaTemps().keep(javaHere(obstacle)->getYP() +surfaces[i +3])));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    std::string key = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(obstacle)->gdObject))->name)) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(obstacle)->gdObject))->animation)));;
    

                        if((JavaTemps(), javaHere(this->bounds)->containsKey(key)))
                        
                                    {
                                    
                        for (JavaArray<int32_t> rectangle : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->bounds)->get(key))); }))
                            {
(JavaTemps(), this->separateRectangle(layer, javaRaw(body), JavaTemps().keep(javaHere(obstacle)->getXP() +rectangle[0]), JavaTemps().keep(javaHere(obstacle)->getYP() +rectangle[1]), JavaTemps().keep(javaHere(obstacle)->getXP() +rectangle[2]), JavaTemps().keep(javaHere(obstacle)->getYP() +rectangle[3])));
    
}


                                    }
                                
                        else {
                            (JavaTemps(), this->separateRectangle(layer, javaRaw(body), JavaTemps().keep(javaHere(obstacle)->getXP()), JavaTemps().keep(javaHere(obstacle)->getYP()), JavaTemps().keep(javaHere(obstacle)->getXP() +javaHere(JavaTemps().keep(javaHere(obstacle)->gdObject))->width), JavaTemps().keep(javaHere(obstacle)->getYP() +javaHere(JavaTemps().keep(javaHere(obstacle)->gdObject))->height)));
    

                        }
                            
}


    auto GDTopDownMotion::separateRectangle(GDGameLayer* layer, Motion* body, int32_t minX, int32_t minY, int32_t maxX, int32_t maxY) -> void{

    int32_t x = (JavaTemps(), javaHere(layer)->getXP());;
    

    int32_t y = (JavaTemps(), javaHere(layer)->getYP());;
    

    std::string key = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->name)) +JavaString::valueOf("/"))) +JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->animation)));;
    

    JavaArray<JavaArray<int32_t>> shapes = (JavaTemps(), javaHere(this->bounds)->get(key));;
    

                        if((JavaTemps(), !cppDesktopNull(shapes)))
                        
                                    {
                                    
                        for (JavaArray<int32_t> shape : javaRange([&] { return javaIterable(shapes); }))
                            {
(JavaTemps(), this->resolveOverlap(layer, javaRaw(body), JavaTemps().keep(javaHere(layer)->getXP() +shape[2] -minX), JavaTemps().keep(maxX -javaHere(layer)->getXP() -shape[0]), JavaTemps().keep(javaHere(layer)->getYP() +shape[3] -minY), JavaTemps().keep(maxY -javaHere(layer)->getYP() -shape[1])));
    
}


                                    }
                                
                        else {
                            (JavaTemps(), this->resolveOverlap(layer, javaRaw(body), JavaTemps().keep(x +javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width -minX), maxX -x, JavaTemps().keep(y +javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height -minY), maxY -y));
    

                        }
                            
}


    auto GDTopDownMotion::resolveOverlap(GDGameLayer* layer, Motion* body, int32_t left, int32_t right, int32_t top, int32_t bottom) -> void{

    int32_t x = (JavaTemps(), javaHere(layer)->getXP());;
    

    int32_t y = (JavaTemps(), javaHere(layer)->getYP());;
    

                        if(left <= 0 || right <= 0 || top <= 0 || bottom <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), Math::min(left, right) < Math::min(top, bottom)))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->setPosition(x +(left < right
                        ?
                                 -left
                                :

                            right), y, JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(body)->vx= 0);
    
(JavaTemps(), javaHere(body)->remainderX= 0);
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(layer)->setPosition(x, y +(top < bottom
                        ?
                                 -top
                                :

                            bottom), JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(body)->vy= 0);
    
(JavaTemps(), javaHere(body)->remainderY= 0);
    

                        }
                            
(JavaTemps(), javaHere(layer)->updateGDObject(int32_t(0)));
    
}


    auto GDTopDownMotion::ignoreDefaultControls(GDGameLayer* layer, bool ignore) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->motion(layer)))->defaultControls= ignore
                        ?
                                0
                                :

                            1);
    
}


    auto GDTopDownMotion::setting(GDGameLayer* layer, bool speed, double initial) -> double{

    JavaFin<Motion*> motion = (JavaTemps(), javaFresh(this->motion(layer)));;
    

    double setting = (JavaTemps(), speed
                        ?
                                javaRaw(motion->speedSetting)
                                :

                            javaRaw(motion->decelerationSetting));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return setting < 0
                        ?
                                initial
                                :

                            setting;;
}


    auto GDTopDownMotion::configure(GDGameLayer* layer, bool speed, double value) -> void{

                        if(speed)
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->motion(layer))); return javaHere(javaOrdered1)->speedSetting= Math::max(int32_t(0), value); }());
    

                                    }
                                
                        else {
                            (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->motion(layer))); return javaHere(javaOrdered1)->decelerationSetting= Math::max(int32_t(0), value); }());
    

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDTopDownMotion::step(GDGameLayer* layer, GDInstructionState* state, int64_t elapsed, bool initialControls, bool diagonals, double defaultSpeed, double acceleration, double defaultDeceleration, bool rotate, double turnRate, double offset, double movementOffset) -> void{

    JavaFin<Motion*> body = (JavaTemps(), javaFresh(this->motion(layer)));;
    

    double speed = (JavaTemps(), javaHere(body)->speedSetting < 0
                        ?
                                defaultSpeed
                                :

                            javaRaw(javaHere(body)->speedSetting));;
    

    bool defaults = (JavaTemps(), javaHere(body)->defaultControls < 0
                        ?
                                initialControls
                                :

                            javaHere(body)->defaultControls == 1);;
    

    double deceleration = (JavaTemps(), javaHere(body)->decelerationSetting < 0
                        ?
                                defaultDeceleration
                                :

                            javaRaw(javaHere(body)->decelerationSetting));;
    

    double dt = (JavaTemps(), Math::max(int32_t(0), elapsed) *0.001);;
    

    int32_t keys = (JavaTemps(), javaHere(body)->controls);;
    
(JavaTemps(), javaHere(body)->controls= 0);
    

    int32_t x = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(((keys&2) != 0 || defaults && javaHere(state)->held("Right")
                        ?
                                1
                                :

                            0))); return javaOrdered1 -((keys&1) != 0 || defaults && javaHere(state)->held("Left")
                        ?
                                1
                                :

                            0); }());;
    

    int32_t y = (JavaTemps(), !diagonals && x != 0
                        ?
                                0
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(((keys&8) != 0 || defaults && javaHere(state)->held("Down")
                        ?
                                1
                                :

                            0))); return javaOrdered1 -((keys&4) != 0 || defaults && javaHere(state)->held("Up")
                        ?
                                1
                                :

                            0); }());;
    

    bool grid = (JavaTemps(), javaHere(body)->cellSize > 0 && movementOffset == 0);;
    

    bool brakeX = (JavaTemps(), grid && x == 0 && Math::abs(JavaTemps().keep(javaHere(body)->vx)) > 0.00001);;
    

    bool brakeY = (JavaTemps(), grid && y == 0 && Math::abs(JavaTemps().keep(javaHere(body)->vy)) > 0.00001);;
    

                        if((JavaTemps(), brakeX && !javaHere(body)->brakingX))
                        
                                    {
                                    (JavaTemps(), javaHere(body)->targetX= javaFresh(GDTopDownMotion::stoppingCell(JavaTemps().keep(javaHere(layer)->getXP()), JavaTemps().keep(javaHere(body)->vx), deceleration, JavaTemps().keep(javaHere(body)->cellSize), JavaTemps().keep(javaHere(body)->offsetX))));
    

                                    }
                                

                        if((JavaTemps(), brakeY && !javaHere(body)->brakingY))
                        
                                    {
                                    (JavaTemps(), javaHere(body)->targetY= javaFresh(GDTopDownMotion::stoppingCell(JavaTemps().keep(javaHere(layer)->getYP()), JavaTemps().keep(javaHere(body)->vy), deceleration, JavaTemps().keep(javaHere(body)->cellSize), JavaTemps().keep(javaHere(body)->offsetY))));
    

                                    }
                                
(JavaTemps(), javaHere(body)->brakingX= brakeX);
    
(JavaTemps(), javaHere(body)->brakingY= brakeY);
    

    bool active = x != 0 || y != 0;;
    

    double heading = (JavaTemps(), Math::atan2(y, x) +Math::toRadians(movementOffset));;
    

    double goalX = (JavaTemps(), active
                        ?
                                speed *Math::cos(heading)
                                :

                            0);;
    

    double goalY = (JavaTemps(), active
                        ?
                                speed *Math::sin(heading)
                                :

                            0);;
    

    double difference = (JavaTemps(), Math::hypot(JavaTemps().keep(goalX -javaHere(body)->vx), JavaTemps().keep(goalY -javaHere(body)->vy)));;
    

    double limit = dt *(active
                        ?
                                acceleration
                                :

                            deceleration);;
    

                        if(difference <= limit)
                        
                                    {
                                    (JavaTemps(), javaHere(body)->vx= goalX);
    
(JavaTemps(), javaHere(body)->vy= goalY);
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(body)->vx += javaAdded(JavaTemps().keep((goalX -javaHere(body)->vx) *limit /javaDivisor(difference))));
    
(JavaTemps(), javaHere(body)->vy += javaAdded(JavaTemps().keep((goalY -javaHere(body)->vy) *limit /javaDivisor(difference))));
    

                        }
                            

                        if(brakeX)
                        
                                    {
                                    (JavaTemps(), javaHere(body)->vx= javaFresh(GDTopDownMotion::arrivalVelocity(JavaTemps().keep(javaHere(body)->targetX -javaHere(layer)->getXP()), speed, deceleration, dt)));
    

                        if(!diagonals)
                        
                                    {
                                    (JavaTemps(), javaHere(body)->vy= 0);
    

                                    }
                                

                                    }
                                

                        if(brakeY)
                        
                                    {
                                    (JavaTemps(), javaHere(body)->vy= javaFresh(GDTopDownMotion::arrivalVelocity(JavaTemps().keep(javaHere(body)->targetY -javaHere(layer)->getYP()), speed, deceleration, dt)));
    

                        if(!diagonals)
                        
                                    {
                                    (JavaTemps(), javaHere(body)->vx= 0);
    

                                    }
                                

                                    }
                                

                        if((JavaTemps(), !this->moving(layer)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(body)->barriers))->clear());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(body)->movementAngle= javaFresh(Math::toDegrees(JavaTemps().keep(Math::atan2(JavaTemps().keep(javaHere(body)->vy), JavaTemps().keep(javaHere(body)->vx))))));
    

                        if((JavaTemps(), javaHere(body)->pixelIsometric))
                        
                                    {
                                    
    double projected = (JavaTemps(), Math::sqrt(0.5) *dt);;
    
(JavaTemps(), javaHere(body)->remainderX += javaAdded(JavaTemps().keep((javaHere(body)->vx -javaHere(body)->vy) *projected)));
    
(JavaTemps(), javaHere(body)->remainderY += javaAdded(JavaTemps().keep((javaHere(body)->vx +javaHere(body)->vy) *projected *0.5)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(body)->remainderX += javaAdded(JavaTemps().keep(javaHere(body)->vx *dt)));
    
(JavaTemps(), javaHere(body)->remainderY += javaAdded(JavaTemps().keep(javaHere(body)->vy *dt)));
    

                        }
                            

    int32_t dx = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(javaHere(body)->remainderX)));;
    

    int32_t dy = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(javaHere(body)->remainderY)));;
    
(JavaTemps(), javaHere(body)->remainderX -= dx);
    
(JavaTemps(), javaHere(body)->remainderY -= dy);
    

                        if(rotate)
                        
                                    {
                                    
    double diff = (JavaTemps(), Math::IEEEremainder(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(JavaTemps().keep(javaHere(body)->vy), JavaTemps().keep(javaHere(body)->vx)))) +offset)); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle(); }()), 360));;
    
(JavaTemps(), javaHere(body)->remainderAngle += javaAdded(JavaTemps().keep(Math::max( -turnRate *dt, JavaTemps().keep(Math::min(diff, turnRate *dt))))));
    

    int32_t change = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(javaHere(body)->remainderAngle)));;
    
(JavaTemps(), javaHere(body)->remainderAngle -= change);
    

                        if(change != 0)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->setAngle(JavaTemps().keep(javaNumberCast<int16_t>(JavaTemps().keep((javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle() +change)))), layer));
    

                                    }
                                

                                    }
                                

                        if((JavaTemps(), brakeX && javaHere(layer)->getXP() +dx == javaHere(body)->targetX))
                        
                                    {
                                    (JavaTemps(), javaHere(body)->vx= 0);
    
(JavaTemps(), javaHere(body)->remainderX= 0);
    

                                    }
                                

                        if((JavaTemps(), brakeY && javaHere(layer)->getYP() +dy == javaHere(body)->targetY))
                        
                                    {
                                    (JavaTemps(), javaHere(body)->vy= 0);
    
(JavaTemps(), javaHere(body)->remainderY= 0);
    

                                    }
                                

    int32_t nextX = (JavaTemps(), javaHere(layer)->getXP() +dx);;
    

    int32_t nextY = (JavaTemps(), javaHere(layer)->getYP() +dy);;
    

                        if((JavaTemps(), javaHere(body)->navigationCollision && !javaHere(JavaTemps().keep(javaHere(state)->navigation))->traversable(nextX, nextY)))
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->navigation))->traversable(nextX, JavaTemps().keep(javaHere(layer)->getYP()))))
                        
                                    {
                                    (JavaTemps(), nextY= javaHere(layer)->getYP());
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(state)->navigation))->traversable(JavaTemps().keep(javaHere(layer)->getXP()), nextY)))
                        
                                    {
                                    (JavaTemps(), nextX= javaHere(layer)->getXP());
    

                                    }
                                
                        else {
                            (JavaTemps(), nextX= javaHere(layer)->getXP());
    
(JavaTemps(), nextY= javaHere(layer)->getYP());
    

                        }
                            

                                    }
                                
(JavaTemps(), javaHere(body)->navigationCollision= false);
    
(JavaTemps(), javaHere(layer)->setPosition(nextX, nextY, JavaTemps().keep(javaHere(layer)->getZP())));
    
(JavaTemps(), javaHere(layer)->updateGDObject(elapsed));
    

                        for (JavaFin<GDGameLayer*> barrier : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(body)->barriers)); }))
                            {

                        if((JavaTemps(), !barrier->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), this->pushOut(layer, javaRaw(barrier), javaRaw(body)));
    

                                    }
                                
}

(JavaTemps(), javaHere(JavaTemps().keep(javaHere(body)->barriers))->clear());
    
}


    auto GDTopDownMotion::javaFields() -> void{
(JavaTemps(), this->motions= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, Motion*>>().get()));
    
(JavaTemps(), this->bounds= javaFresh(JavaNew<HashMap<std::string, JavaArray<JavaArray<int32_t>>>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDTOPDOWNMOTION_CPP
