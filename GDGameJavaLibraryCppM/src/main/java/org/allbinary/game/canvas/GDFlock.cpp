
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLOCK_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDFLOCK_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDFlock.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Long.h"
        
#include <java/util/IdentityHashMap.h>

      
#include <java/util/WeakHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Bird.h"
// Integrates one flock per object collection. All steering uses the same pre-step positions. 

GDFlock::GDFlock() : GDFlock(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDFlock::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDFlock::GDFlock(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDFlock::Bird::Bird() : Bird(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDFlock::Bird::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDFlock::Bird::Bird(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDFlock::Bird::point(double dx, double dy, double weight) -> void{

    double length = (JavaTemps(), Math::hypot(dx, dy));;
    

                        if(length > 0)
                        
                                    {
                                    (JavaTemps(), this->requestX += weight *dx /javaDivisor(length));
    
(JavaTemps(), this->requestY += weight *dy /javaDivisor(length));
    

                                    }
                                
}


    auto GDFlock::Bird::steer(JavaArray<Bird*> neighbors, int32_t size) -> void{

    double separateX = 0;;
    

    double separateY = 0;;
    

    double alignX = 0;;
    

    double alignY = 0;;
    

    double gatherX = 0;;
    

    double gatherY = 0;;
    

    double close = this->separationRadius *this->separationRadius;;
    

    double parallel = this->alignmentRadius *this->alignmentRadius;;
    

    double gather = this->cohesionRadius *this->cohesionRadius;;
    



        
                        for (
    int32_t i = 0;i < size; i++)
        {

    JavaFin<Bird*> other = (JavaTemps(), javaFresh(neighbors[i]));;
    

                        if(other == this)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double dx = (JavaTemps(), other->x -this->x);;
    

    double dy = (JavaTemps(), other->y -this->y);;
    

    double distance = dx *dx +dy *dy;;
    

                        if(distance < close && distance > 0)
                        
                                    {
                                    (JavaTemps(), separateX -= dx /javaDivisor(distance));
    
(JavaTemps(), separateY -= dy /javaDivisor(distance));
    

                                    }
                                

                        if(distance < parallel)
                        
                                    {
                                    (JavaTemps(), alignX += other->vx);
    
(JavaTemps(), alignY += other->vy);
    

                                    }
                                

                        if(distance < gather)
                        
                                    {
                                    gatherX += dx;
    
gatherY += dy;
    

                                    }
                                
}

(JavaTemps(), this->point(separateX, separateY, javaRaw(this->separation)));
    
(JavaTemps(), this->point(alignX, alignY, javaRaw(this->alignment)));
    
(JavaTemps(), this->point(gatherX, gatherY, javaRaw(this->cohesion)));
    

    double desired = (JavaTemps(), Math::hypot(javaRaw(this->requestX), javaRaw(this->requestY)));;
    

    double factor = (JavaTemps(), desired > 0
                        ?
                                this->speed /javaDivisor(desired)
                                :

                            0);;
    
this->ax= this->requestX *factor -this->vx;
    
this->ay= this->requestY *factor -this->vy;
    

    double length = (JavaTemps(), Math::hypot(javaRaw(this->ax), javaRaw(this->ay)));;
    

                        if(length > this->acceleration)
                        
                                    {
                                    (JavaTemps(), this->ax *= this->acceleration /javaDivisor(length));
    
(JavaTemps(), this->ay *= this->acceleration /javaDivisor(length));
    

                                    }
                                
this->requestX= 0;
    
this->requestY= 0;
    
}


                //@Throws(Exception.constructor)
            
    auto GDFlock::Bird::move(GDGameLayer* layer, double seconds) -> void{

    double oldX = this->vx;;
    

    double oldY = this->vy;;
    
this->vx += this->ax *seconds;
    
this->vy += this->ay *seconds;
    

    double length = (JavaTemps(), Math::hypot(javaRaw(this->vx), javaRaw(this->vy)));;
    

                        if(length > this->speed)
                        
                                    {
                                    (JavaTemps(), this->vx *= this->speed /javaDivisor(length));
    
(JavaTemps(), this->vy *= this->speed /javaDivisor(length));
    

                                    }
                                
this->x += (oldX +this->vx) *seconds *0.5;
    
this->y += (oldY +this->vy) *seconds *0.5;
    

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(layer)->gdObject));;
    
(JavaTemps(), anyType->setX(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(javaRaw(this->x)))))));
    
(JavaTemps(), anyType->setY(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(javaRaw(this->y)))))));
    

                        if(this->rotate && length > 0)
                        
                                    {
                                    
    int16_t heading = (JavaTemps(), javaNumberCast<int16_t>(JavaTemps().keep(Math::floorMod(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(Math::toDegrees(JavaTemps().keep(Math::atan2(javaRaw(this->vy), javaRaw(this->vx))))))))), 360))));;
    

                        if((JavaTemps(), javaHere(layer)->worldImage.javaLength() > 0))
                        
                                    {
                                    (JavaTemps(), anyType->setAngle(heading));
    

                                    }
                                
                        else {
                            (JavaTemps(), anyType->setAngle(heading, javaRaw(layer)));
    

                        }
                            

                                    }
                                
(JavaTemps(), javaHere(layer)->updatePosition());
    
}


    auto GDFlock::Bird::javaFields() -> void{
this->speed= 360;
    
this->acceleration= 360;
    
this->cohesion= 1;
    
this->separation= 10;
    
this->alignment= 1;
    
this->cohesionRadius= 64;
    
this->separationRadius= 32;
    
this->alignmentRadius= 48;
    
this->rotate= true;
    
}


    auto GDFlock::bird(GDGameLayer* layer) -> Bird*{

                        if((JavaTemps(), !javaHere(this->flock)->containsKey(javaRaw(layer))))
                        
                                    {
                                    
    JavaFin<Bird*> bird = (JavaTemps(), javaFresh(JavaNew<Bird>().get()));;
    
(JavaTemps(), javaHere(bird)->x= javaFresh(javaHere(layer)->getXP()));
    
(JavaTemps(), javaHere(bird)->y= javaFresh(javaHere(layer)->getYP()));
    
(JavaTemps(), javaHere(this->flock)->put(javaRaw(layer), javaRaw(bird)));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->flock)->get(javaRaw(layer)));;
}


    auto GDFlock::set(GDGameLayer* layer, std::string key, double value) -> void{

    JavaFin<Bird*> bird = (JavaTemps(), javaFresh(this->bird(javaRaw(layer))));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto javaBefore = javaHere(bird)->changed; auto&& javaValue = javaOrdered(JavaTemps().keep(GDFlock::settingMask(key))); (JavaTemps(), javaHere(bird)->changed = javaBefore); return javaHere(bird)->changed |= javaValue; }());
    
(JavaTemps(), GDFlock::apply(javaRaw(bird), key, value));
    
}


    auto GDFlock::settingMask(std::string key) -> int32_t{



        switch ((JavaTemps(), JavaString::switchIndex(key, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"MaxSpeed", "MaxAcceleration", "AlignmentWeight", "SeparationWeight", "CohesionWeight", "AlignmentRadius", "SeparationRadius", "CohesionRadius"}; return labels; }))) {
            case 0 /* MaxSpeed */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1;
}
case 1 /* MaxAcceleration */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 2;
}
case 2 /* AlignmentWeight */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 4;
}
case 3 /* SeparationWeight */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 8;
}
case 4 /* CohesionWeight */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 16;
}
case 5 /* AlignmentRadius */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 32;
}
case 6 /* SeparationRadius */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 64;
}
case 7 /* CohesionRadius */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 128;
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}

        }       
        
    
}


    auto GDFlock::needsConfiguration(GDGameLayer* layer) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!javaHere(JavaTemps().keep(this->bird(javaRaw(layer))))->configured);
}


    auto GDFlock::initial(GDGameLayer* layer, std::string key, double value) -> void{

    JavaFin<Bird*> bird = (JavaTemps(), javaFresh(this->bird(javaRaw(layer))));;
    

                        if((JavaTemps(), ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(bird)->changed)); return javaOrdered1&GDFlock::settingMask(key); }()) == 0))
                        
                                    {
                                    (JavaTemps(), GDFlock::apply(javaRaw(bird), key, value));
    

                                    }
                                
}


    auto GDFlock::apply(Bird* bird, std::string key, double value) -> void{



        switch ((JavaTemps(), JavaString::switchIndex(key, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"MaxSpeed", "MaxAcceleration", "AlignmentWeight", "SeparationWeight", "CohesionWeight", "AlignmentRadius", "SeparationRadius", "CohesionRadius"}; return labels; }))) {
            case 0 /* MaxSpeed */: {(JavaTemps(), javaHere(bird)->speed= javaFresh(Math::max(int32_t(0), value)));
    
break;

                    
}
case 1 /* MaxAcceleration */: {(JavaTemps(), javaHere(bird)->acceleration= javaFresh(Math::max(int32_t(0), value)));
    
break;

                    
}
case 2 /* AlignmentWeight */: {(JavaTemps(), javaHere(bird)->alignment= value);
    
break;

                    
}
case 3 /* SeparationWeight */: {(JavaTemps(), javaHere(bird)->separation= value);
    
break;

                    
}
case 4 /* CohesionWeight */: {(JavaTemps(), javaHere(bird)->cohesion= value);
    
break;

                    
}
case 5 /* AlignmentRadius */: {(JavaTemps(), javaHere(bird)->alignmentRadius= javaFresh(Math::max(int32_t(0), value)));
    
break;

                    
}
case 6 /* SeparationRadius */: {(JavaTemps(), javaHere(bird)->separationRadius= javaFresh(Math::max(int32_t(0), value)));
    
break;

                    
}
case 7 /* CohesionRadius */: {(JavaTemps(), javaHere(bird)->cohesionRadius= javaFresh(Math::max(int32_t(0), value)));
    
break;

                    
}

        }       
        
    
}


    auto GDFlock::seek(GDGameLayer* layer, GDGameLayer* target, double weight) -> void{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(target)->gdObject))->CenterX())); return this->seek(javaRaw(layer), std::move(javaOrdered1), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(target)->gdObject))->CenterY()), weight); }());
    
}


    auto GDFlock::seek(GDGameLayer* layer, double x, double y, double weight) -> void{
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->bird(javaRaw(layer)))); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep(x -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX())); return javaHere(javaOrdered1)->point(std::move(javaOrdered2), JavaTemps().keep(y -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY()), weight); }());
    
}


    auto GDFlock::avoid(GDGameLayer* layer, double x, double y, double radius, double weight) -> void{

    JavaFin<Bird*> bird = (JavaTemps(), javaFresh(this->bird(javaRaw(layer))));;
    

    double speed = (JavaTemps(), Math::hypot(JavaTemps().keep(javaHere(bird)->vx), JavaTemps().keep(javaHere(bird)->vy)));;
    

                        if(speed == 0 || radius <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double dx = (JavaTemps(), x -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterX());;
    

    double dy = (JavaTemps(), y -javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->CenterY());;
    

    double distance = (JavaTemps(), (javaHere(bird)->vy *dx -javaHere(bird)->vx *dy) /javaDivisor(speed));;
    

                        if(distance > 0 && distance < radius)
                        
                                    {
                                    (JavaTemps(), javaHere(bird)->point( -dy, dx, weight));
    

                                    }
                                
                             else 
                        if(distance < 0 && distance >  -radius)
                        
                                    {
                                    (JavaTemps(), javaHere(bird)->point(dy,  -dx, weight));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDFlock::step(BasicArrayList* layers, int64_t frame, int64_t elapsed, bool rotate) -> void{

                        if((JavaTemps(), javaHere(this->stepped)->containsKey(layers) && javaHere(this->stepped)->get(layers) == frame))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(this->stepped)->put(layers, frame));
    

    int32_t size = (JavaTemps(), javaHere(layers)->size());;
    

                        if((JavaTemps(), this->birds.javaLength() < size))
                        
                                    {
                                    (JavaTemps(), this->birds= javaFresh(JavaArray<Bird*>(size)));
    

                                    }
                                



        
                        for (
    int32_t i = 0;i < size; i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

    JavaFin<Bird*> bird = (JavaTemps(), javaFresh(this->bird(javaRaw(layer))));;
    

                        if((JavaTemps(), javaHere(layer)->getXP() != Math::round(JavaTemps().keep(javaHere(bird)->x))))
                        
                                    {
                                    (JavaTemps(), javaHere(bird)->x= javaFresh(javaHere(layer)->getXP()));
    

                                    }
                                

                        if((JavaTemps(), javaHere(layer)->getYP() != Math::round(JavaTemps().keep(javaHere(bird)->y))))
                        
                                    {
                                    (JavaTemps(), javaHere(bird)->y= javaFresh(javaHere(layer)->getYP()));
    

                                    }
                                
(JavaTemps(), javaHere(bird)->rotate= rotate);
    
(JavaTemps(), javaHere(bird)->configured= true);
    
(JavaTemps(), this->birds[i]= bird);
    
}




        
                        for (
    int32_t i = 0;i < size; i++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->birds[i]))->steer(javaRaw(this->birds), size));
    
}


    double seconds = (JavaTemps(), Math::max(int32_t(0), elapsed) *0.001);;
    



        
                        for (
    int32_t i = 0;i < size; i++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(this->birds[i]))->move(JavaTemps().keep(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))), seconds));
    
}

}


    auto GDFlock::remove(GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(this->flock)->remove(javaRaw(layer)));
    
}


    auto GDFlock::clear() -> void{
(JavaTemps(), javaHere(this->flock)->clear());
    
(JavaTemps(), javaHere(this->stepped)->clear());
    
(JavaTemps(), this->birds= javaFresh(JavaArray<Bird*>(0)));
    
}


    auto GDFlock::javaFields() -> void{
(JavaTemps(), this->flock= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, Bird*>>().get()));
    
(JavaTemps(), this->stepped= javaFresh(JavaNew<IdentityHashMap<BasicArrayList*, int64_t>>().get()));
    
(JavaTemps(), this->birds= javaFresh(JavaArray<Bird*>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDFLOCK_CPP
