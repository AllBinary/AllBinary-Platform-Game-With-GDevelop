
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPositionTweens.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/HashSet.h>

      
#include <java/util/WeakHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Transition.h"
//#include "org/allbinary/game/canvas/SceneTransition.h"
//#include "org/allbinary/game/canvas/CameraTransition.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#elif __has_include("GDInstructionVariables.h")
#include "GDInstructionVariables.h"
#endif
//#include "org/allbinary/game/canvas/VariableTransition.h"
// Updates position relative to the layer's current position, including camera scrolling. 

GDPositionTweens::GDPositionTweens() : GDPositionTweens(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPositionTweens::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDPositionTweens::GDPositionTweens(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDPositionTweens::eased(double t, std::string easing) -> double{

    double progress= 0.0;;
    

                        if((JavaTemps(), JavaObjects::equals("swingFrom", easing) || JavaObjects::equals("easeInBack", easing)))
                        
                                    {
                                    progress= t *t *(2.70158 *t -1.70158);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("swingTo", easing) || JavaObjects::equals("easeOutBack", easing)))
                        
                                    {
                                    
    double u = t -1;;
    
progress= u *u *(2.70158 *u +1.70158) +1;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("bouncePast", easing)))
                        
                                    {
                                    
    double center = t < 1 /2.75
                        ?
                                0
                                :

                            (t < 2 /2.75
                        ?
                                1.5
                                :

                            (t < 2.5 /2.75
                        ?
                                2.25
                                :

                            2.625));;
    

    double distance = 2.75 *t -center;;
    
progress= center == 0
                        ?
                                distance *distance
                                :

                            (center == 1.5
                        ?
                                1.25
                                :

                            (center == 2.25
                        ?
                                1.0625
                                :

                            1.015625)) -distance *distance;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("easeOutQuad", easing)))
                        
                                    {
                                    progress= t *(2 -t);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("easeInOutQuad", easing)))
                        
                                    {
                                    progress= t < 0.5
                        ?
                                2 *t *t
                                :

                            1 -2 *(1 -t) *(1 -t);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("easeInOutCubic", easing)))
                        
                                    {
                                    progress= t < 0.5
                        ?
                                4 *t *t *t
                                :

                            1 -4 *(1 -t) *(1 -t) *(1 -t);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("easeInOutSine", easing)))
                        
                                    {
                                    (JavaTemps(), progress= (1 -Math::cos(t *Math::PI)) /2);
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("easeOutSine", easing)))
                        
                                    {
                                    (JavaTemps(), progress= Math::sin(t *Math::PI /2));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("easeOutExpo", easing)))
                        
                                    {
                                    (JavaTemps(), progress= t >= 1
                        ?
                                1
                                :

                            1 -Math::pow(2,  -10 *t));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("easeOutCubic", easing)))
                        
                                    {
                                    
    double inverse = 1 -t;;
    
progress= 1 -inverse *inverse *inverse;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("easeInCirc", easing)))
                        
                                    {
                                    (JavaTemps(), progress= 1 -Math::sqrt(JavaTemps().keep(Math::max(int32_t(0), 1 -t *t))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("easeInCubic", easing)))
                        
                                    {
                                    progress= t *t *t;
    

                                    }
                                
                        else {
                            progress= t;
    

                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return progress;
}


GDPositionTweens::CameraTransition::CameraTransition(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPositionTweens::CameraTransition::CameraTransition(GDInstructionState* state, std::string name, std::string layer, double x, double y, std::string easing, int64_t duration) : CameraTransition(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(state, name, layer, x, y, easing, duration));
        }
        
auto GDPositionTweens::CameraTransition::javaConstruct(GDInstructionState* state, std::string name, std::string layer, double x, double y, std::string easing, int64_t duration) -> void
            {
this->state= state;
    
this->name= name;
    
this->layer= layer;
    
this->easing= easing;
    
(JavaTemps(), this->fromX= javaFresh(javaHere(state)->cameraLeft(layer)));
    
(JavaTemps(), this->fromY= javaFresh(javaHere(state)->cameraTop(layer)));
    
this->toX= x;
    
this->toY= y;
    
(JavaTemps(), this->start_= javaFresh(javaHere(state)->sceneTime()));
    
this->duration= duration;
    
}


    auto GDPositionTweens::CameraTransition::update(int64_t now) -> bool{

    double t = (JavaTemps(), this->duration <= 0
                        ?
                                1
                                :

                            Math::max(int32_t(0), JavaTemps().keep(Math::min(1, JavaTemps().keep((now -this->start_) /javaDivisor(static_cast<double>(javaRaw(this->duration))))))));;
    

    double progress = (JavaTemps(), t >= 1
                        ?
                                1
                                :

                            GDPositionTweens::eased(t, javaRaw(this->easing)));;
    
(JavaTemps(), javaHere(this->state)->centerWorldView(javaRaw(this->layer), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->fromX +(this->toX -this->fromX) *progress)))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->fromY +(this->toY -this->fromY) *progress))))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return t >= 1;
}


    auto GDPositionTweens::startCamera(GDInstructionState* state, std::string name, std::string layer, double x, double y, std::string easing, int64_t duration) -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));




        
                        for (
    int32_t i = (JavaTemps(), javaHere(this->cameraTransitions)->size() -1);i >= 0; i--)
        {

    JavaFin<CameraTransition*> prior = (JavaTemps(), javaFresh(javaHere(this->cameraTransitions)->get(i)));;
    

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(prior->name), name) || JavaObjects::equals(JavaTemps().keep(prior->layer), layer)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->cameraTransitions)->remove(i));
    

                                    }
                                
}


    JavaFin<CameraTransition*> camera = (JavaTemps(), javaFresh(JavaNew<CameraTransition>(state, name, layer, x, y, easing, duration).get()));;
    

                        if((JavaTemps(), !camera->update(JavaTemps().keep(camera->start_))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->cameraTransitions)->add(javaRaw(camera)));
    

                                    }
                                


}

}


GDPositionTweens::SceneTransition::SceneTransition(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPositionTweens::SceneTransition::SceneTransition(GDSceneGlobals* scene, GDInstructionVariables* variables, std::string name, std::string path, double target, std::string easing, int64_t start_, int64_t duration) : SceneTransition(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(scene, variables, name, path, target, easing, start_, duration));
        }
        
auto GDPositionTweens::SceneTransition::javaConstruct(GDSceneGlobals* scene, GDInstructionVariables* variables, std::string name, std::string path, double target, std::string easing, int64_t start_, int64_t duration) -> void
            {
this->scene= scene;
    
this->variables= variables;
    
this->name= name;
    
this->path= path;
    
this->target= target;
    
this->easing= easing;
    
this->start_= start_;
    
this->duration= duration;
    

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(variables)->get(scene, path)))));;
    
(JavaTemps(), this->initial= javaFresh((dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<double>(javaRaw((value)))
                                :

                            0));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::SceneTransition::update(int64_t now) -> bool{

    double t = (JavaTemps(), this->duration <= 0
                        ?
                                1
                                :

                            Math::min(1, JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep((now -this->start_) /javaDivisor(static_cast<double>(javaRaw(this->duration))))))));;
    

    double value = (JavaTemps(), t >= 1
                        ?
                                javaRaw(this->target)
                                :

                            this->initial +(this->target -this->initial) *GDPositionTweens::eased(t, javaRaw(this->easing)));;
    
(JavaTemps(), javaHere(this->variables)->set(javaRaw(this->scene), javaRaw(this->path), javaRaw(value)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return t >= 1;
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::startSceneVariable(GDSceneGlobals* scene, GDInstructionVariables* variables, std::string name, std::string path, double target, std::string easing, int64_t start_, int64_t duration) -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));




        
                        for (
    int32_t index = (JavaTemps(), javaHere(this->sceneTransitions)->size() -1);index >= 0; index--)
        {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->sceneTransitions)->get(index)))->name), name)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->sceneTransitions)->remove(index));
    

                                    }
                                
}


    JavaFin<SceneTransition*> transition = (JavaTemps(), javaFresh(JavaNew<SceneTransition>(scene, variables, name, path, target, easing, start_, duration).get()));;
    

                        if((JavaTemps(), !javaHere(transition)->update(start_)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->sceneTransitions)->add(javaRaw(transition)));
    

                                    }
                                


}

}


GDPositionTweens::Transition::Transition(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPositionTweens::Transition::Transition(GDGameLayer* layer, std::string name, bool horizontal, double target, std::string easing, int64_t start_, int64_t duration, bool destroy) : Transition(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(layer, name, horizontal, target, easing, start_, duration, destroy));
        }
        
auto GDPositionTweens::Transition::javaConstruct(GDGameLayer* layer, std::string name, bool horizontal, double target, std::string easing, int64_t start_, int64_t duration, bool destroy) -> void
            {
this->layer= layer;
    
(JavaTemps(), this->owner= javaFresh(javaHere(layer)->gdObject));
    
this->name= name;
    
this->horizontal= horizontal;
    
(JavaTemps(), this->distance= javaFresh(target -(horizontal
                        ?
                                javaHere(layer)->getXP()
                                :

                            javaHere(layer)->getYP())));
    
this->easing= easing;
    
this->start_= start_;
    
this->duration= duration;
    
this->destroy= destroy;
    
}


    auto GDPositionTweens::Transition::progress(int64_t now) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->duration <= 0
                        ?
                                1.0
                                :

                            Math::max(int32_t(0), JavaTemps().keep(Math::min(1, JavaTemps().keep((now -this->start_) /javaDivisor(static_cast<double>(javaRaw(this->duration))))))));;
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::Transition::update(int64_t now) -> bool{

                        if((JavaTemps(), javaHere(this->layer)->gdObject != this->owner || javaHere(this->layer)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    double t = (JavaTemps(), this->progress(now));;
    
(JavaTemps(), this->apply(JavaTemps().keep(GDPositionTweens::eased(t, javaRaw(this->easing)))));
    

                        if(t >= 1 && this->destroy)
                        
                                    {
                                    (JavaTemps(), javaHere(this->layer)->setDestroyed(true));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return t >= 1;
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::Transition::apply(double progress) -> void{

    int32_t amount = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->distance *progress))));;
    

    int32_t delta = amount -this->advanced;;
    
this->advanced= amount;
    

    int32_t otherAmount = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->otherDistance *progress))));;
    

    int32_t otherDelta = otherAmount -this->otherAdvanced;;
    
this->otherAdvanced= otherAmount;
    

                        if(this->scaling)
                        
                                    {
                                    (JavaTemps(), javaHere(this->owner)->scaleX= static_cast<float>((this->initialScaleX +this->distance *progress)));
    
(JavaTemps(), javaHere(this->owner)->scaleY= static_cast<float>((this->initialScaleY +this->otherDistance *progress)));
    
(JavaTemps(), javaHere(this->layer)->updateGDObject(int32_t(0)));
    

                                    }
                                
                             else 
                        if(this->resizing)
                        
                                    {
                                    
    int32_t dimension = (JavaTemps(), Math::max(int32_t(0), this->initialSize +amount));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->layer)->gdObject))->updateSize(JavaTemps().keep(this->horizontal
                        ?
                                dimension
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(this->layer)->gdObject))->width)), JavaTemps().keep(this->horizontal
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->layer)->gdObject))->height)
                                :

                            dimension)));
    
(JavaTemps(), javaHere(this->layer)->updateSize());
    

                                    }
                                
                             else 
                        if(this->alpha)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->layer)->gdObject))->opacity= static_cast<float>((this->initialOpacity +this->distance *progress)));
    
(JavaTemps(), javaHere(this->layer)->updateGDObject(int32_t(0)));
    

                                    }
                                
                             else 
                        if(this->angular)
                        
                                    {
                                    
                        if(delta != 0)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->layer)->gdObject))->setAngle(javaNumberCast<int16_t>((this->initialAngle +amount)), javaRaw(this->layer)));
    

                                    }
                                

                                    }
                                
                             else 
                        if(delta != 0 || otherDelta != 0)
                        
                                    {
                                    (JavaTemps(), javaHere(this->layer)->setPosition(JavaTemps().keep(javaHere(this->layer)->getXP() +(this->horizontal
                        ?
                                delta
                                :

                            otherDelta)), JavaTemps().keep(javaHere(this->layer)->getYP() +(this->horizontal
                        ?
                                otherDelta
                                :

                            delta)), JavaTemps().keep(javaHere(this->layer)->getZP())));
    
(JavaTemps(), javaHere(this->layer)->updateGDObject(int32_t(0)));
    

                                    }
                                
}


GDPositionTweens::VariableTransition::VariableTransition(JavaBlank javaBlank) : Transition(javaBlank) {
            (void) javaBlank;
        }

        
GDPositionTweens::VariableTransition::VariableTransition(GDGameLayer* layer, std::string name, std::string path, GDInstructionVariables* variables, double target, std::string easing, int64_t start_, int64_t duration, bool destroy) : VariableTransition(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(layer, name, path, variables, target, easing, start_, duration, destroy));
        }
        
auto GDPositionTweens::VariableTransition::javaConstruct(GDGameLayer* layer, std::string name, std::string path, GDInstructionVariables* variables, double target, std::string easing, int64_t start_, int64_t duration, bool destroy) -> void
            {
        (JavaTemps(), JavaSuper<Transition>{this,javaOrdered( layer),javaOrdered( name),javaOrdered( true), JavaTemps().keep(javaHere(layer)->getXP()), easing, start_, duration, destroy});


                            //For kotlin this is before the body of the constructor.
                    
this->variables= variables;
    
this->path= path;
    
this->target= target;
    

    JavaFin<Object*> value = (JavaTemps(), javaFresh(JavaBoxes::toObject(JavaTemps().keep(javaHere(variables)->get(javaRaw(this->owner), path)))));;
    
(JavaTemps(), this->initial= javaFresh((dynamic_cast<const JavaNumber*>(javaRaw(value)) != nullptr)
                                    
                        ?
                                JavaBoxes::value<double>(javaRaw((value)))
                                :

                            0.0));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::VariableTransition::apply(double progress) -> void{
(JavaTemps(), javaHere(this->variables)->set(javaRaw(this->owner), javaRaw(this->path), JavaTemps().keep(progress == 1.0
                        ?
                                javaRaw(this->target)
                                :

                            this->initial +(this->target -this->initial) *progress)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::startVariable(GDGameLayer* layer, std::string name, std::string path, GDInstructionVariables* variables, double target, std::string easing, int64_t start_, int64_t duration, bool destroy) -> void{
(JavaTemps(), this->schedule(JavaTemps().keep(JavaNew<VariableTransition>(layer, name, path, variables, target, easing, start_, duration, destroy).get())));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::stop(GDGameLayer* layer, std::string name, bool finish) -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));




        
                        for (
    int32_t index = (JavaTemps(), javaHere(this->active)->size() -1);index >= 0; index--)
        {

    JavaFin<Transition*> item = (JavaTemps(), javaFresh(javaHere(this->active)->get(index)));;
    

                        if((JavaTemps(), item->layer == layer && JavaObjects::equals(JavaTemps().keep(item->name), name)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->active)->remove(index));
    

                        if((JavaTemps(), finish && item->update(JavaTemps().keep(item->start_ +item->duration))))
                        
                                    {
                                    (JavaTemps(), this->complete(javaRaw(item)));
    

                                    }
                                

                                    }
                                
}



}

}


    auto GDPositionTweens::clear() -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));

(JavaTemps(), javaHere(this->active)->clear());
    
(JavaTemps(), javaHere(this->sceneTransitions)->clear());
    
(JavaTemps(), javaHere(this->cameraTransitions)->clear());
    
(JavaTemps(), javaHere(this->completed)->clear());
    


}

}


    auto GDPositionTweens::finished(GDGameLayer* layer, std::string name) -> bool{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->completed)->containsKey(JavaTemps().keep(javaHere(layer)->gdObject)) && JavaString::contains(JavaTemps().keep(javaHere(this->completed)->get(JavaTemps().keep(javaHere(layer)->gdObject))), name));


}

}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::complete(Transition* transition) -> void{

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(transition)->layer))->gdObject != javaHere(transition)->owner || javaHere(JavaTemps().keep(javaHere(transition)->layer))->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->completed)->remove(JavaTemps().keep(javaHere(transition)->owner)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), !javaHere(this->completed)->containsKey(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(transition)->layer))->gdObject))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->completed)->put(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(transition)->layer))->gdObject), JavaTemps().keep(JavaNew<HashSet<std::string>>().get())));
    

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->completed)->get(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(transition)->layer))->gdObject))))->add(JavaTemps().keep(javaHere(transition)->name)));
    
}


    auto GDPositionTweens::progress(GDGameLayer* layer, std::string name, int64_t now) -> double{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));


                        for (JavaFin<Transition*> item : javaRange([&] { return javaIterable(javaRaw(this->active)); }))
                            {

                        if((JavaTemps(), item->layer == layer && item->owner == javaHere(layer)->gdObject && JavaObjects::equals(JavaTemps().keep(item->name), name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(item->progress(now));;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->finished(layer, name)
                        ?
                                1.0
                                :

                            0.0);;


}

}


    auto GDPositionTweens::playing(GDGameLayer* layer, std::string name) -> bool{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));


                        for (JavaFin<Transition*> item : javaRange([&] { return javaIterable(javaRaw(this->active)); }))
                            {

                        if((JavaTemps(), item->layer == layer && item->owner == javaHere(layer)->gdObject && JavaObjects::equals(JavaTemps().keep(item->name), name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;


}

}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::start(GDGameLayer* layer, std::string name, bool horizontal, double target, std::string easing, int64_t now, int64_t duration, bool destroy) -> void{
(JavaTemps(), this->schedule(JavaTemps().keep(JavaNew<Transition>(layer, name, horizontal, target, easing, now, duration, destroy).get())));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::startSize(GDGameLayer* layer, std::string name, bool width, double target, std::string easing, int64_t now, int64_t duration, bool destroy) -> void{

    JavaFin<Transition*> item = (JavaTemps(), javaFresh(JavaNew<Transition>(layer, name, width, target, easing, now, duration, destroy).get()));;
    
(JavaTemps(), item->resizing= true);
    
(JavaTemps(), item->initialSize= javaFresh(width
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width)
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height)));
    
(JavaTemps(), item->distance= javaFresh(target -item->initialSize));
    
(JavaTemps(), this->schedule(javaRaw(item)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::startOpacity(GDGameLayer* layer, std::string name, double target, std::string easing, int64_t now, int64_t duration, bool destroy) -> void{

    JavaFin<Transition*> transition = (JavaTemps(), javaFresh(JavaNew<Transition>(javaOrdered(layer),javaOrdered( name),javaOrdered( true), JavaTemps().keep(javaHere(layer)->getXP()), easing, now, duration, destroy).get()));;
    
(JavaTemps(), javaHere(transition)->alpha= true);
    
(JavaTemps(), javaHere(transition)->initialOpacity= javaFresh(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity));
    
(JavaTemps(), javaHere(transition)->distance= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(255, target))) -javaHere(transition)->initialOpacity));
    
(JavaTemps(), this->schedule(javaRaw(transition)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::startScale(GDGameLayer* layer, std::string name, double x, double y, std::string easing, int64_t now, int64_t duration, bool destroy) -> void{

    JavaFin<Transition*> transition = (JavaTemps(), javaFresh(JavaNew<Transition>(javaOrdered(layer),javaOrdered( name),javaOrdered( true), JavaTemps().keep(javaHere(layer)->getXP()), easing, now, duration, destroy).get()));;
    
(JavaTemps(), javaHere(transition)->scaling= true);
    
(JavaTemps(), javaHere(transition)->initialScaleX= javaFresh(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleX));
    
(JavaTemps(), javaHere(transition)->initialScaleY= javaFresh(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->scaleY));
    
(JavaTemps(), javaHere(transition)->distance= javaFresh(x -javaHere(transition)->initialScaleX));
    
(JavaTemps(), javaHere(transition)->otherDistance= javaFresh(y -javaHere(transition)->initialScaleY));
    
(JavaTemps(), javaHere(layer)->setScalable());
    
(JavaTemps(), this->schedule(javaRaw(transition)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::startAngle(GDGameLayer* layer, std::string name, double target, std::string easing, int64_t now, int64_t duration, bool destroy) -> void{

    JavaFin<Transition*> transition = (JavaTemps(), javaFresh(JavaNew<Transition>(javaOrdered(layer),javaOrdered( name),javaOrdered( true), JavaTemps().keep(javaHere(layer)->getXP()), easing, now, duration, destroy).get()));;
    
(JavaTemps(), javaHere(transition)->angular= true);
    
(JavaTemps(), javaHere(transition)->initialAngle= javaFresh(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->Angle()));
    
(JavaTemps(), javaHere(transition)->distance= javaFresh(target -javaHere(transition)->initialAngle));
    
(JavaTemps(), this->schedule(javaRaw(transition)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::startPosition(GDGameLayer* layer, std::string name, double x, double y, std::string easing, int64_t now, int64_t duration, bool destroy) -> void{

    JavaFin<Transition*> transition = (JavaTemps(), javaFresh(JavaNew<Transition>(layer, name, true, x, easing, now, duration, destroy).get()));;
    
(JavaTemps(), javaHere(transition)->otherDistance= javaFresh(y -javaHere(layer)->getYP()));
    
(JavaTemps(), this->schedule(javaRaw(transition)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::schedule(Transition* next) -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));




        
                        for (
    int32_t index = (JavaTemps(), javaHere(this->active)->size() -1);index >= 0; index--)
        {

    JavaFin<Transition*> item = (JavaTemps(), javaFresh(javaHere(this->active)->get(index)));;
    

                        if((JavaTemps(), item->layer == javaHere(next)->layer && JavaObjects::equals(JavaTemps().keep(item->name), JavaTemps().keep(javaHere(next)->name))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->active)->remove(index));
    

                                    }
                                
}


                        if((JavaTemps(), javaHere(this->completed)->containsKey(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(next)->layer))->gdObject))))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->completed)->get(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(next)->layer))->gdObject))))->remove(JavaTemps().keep(javaHere(next)->name)));
    

                                    }
                                

                        if((JavaTemps(), javaHere(next)->update(JavaTemps().keep(javaHere(next)->start_))))
                        
                                    {
                                    (JavaTemps(), this->complete(next));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->active)->add(next));
    

                        }
                            


}

}


                //@Throws(Exception.constructor)
            
    auto GDPositionTweens::update(int64_t now) -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));




        
                        for (
    int32_t index = (JavaTemps(), javaHere(this->cameraTransitions)->size() -1);index >= 0; index--)
        {

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->cameraTransitions)->get(index)))->update(now)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->cameraTransitions)->remove(index));
    

                                    }
                                
}




        
                        for (
    int32_t index = (JavaTemps(), javaHere(this->sceneTransitions)->size() -1);index >= 0; index--)
        {

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->sceneTransitions)->get(index)))->update(now)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->sceneTransitions)->remove(index));
    

                                    }
                                
}




        
                        for (
    int32_t index = (JavaTemps(), javaHere(this->active)->size() -1);index >= 0; index--)
        {

    JavaFin<Transition*> transition = (JavaTemps(), javaFresh(javaHere(this->active)->get(index)));;
    

                        if((JavaTemps(), javaHere(transition)->update(now)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->active)->remove(index));
    
(JavaTemps(), this->complete(javaRaw(transition)));
    

                                    }
                                
}



}

}


    auto GDPositionTweens::javaFields() -> void{
(JavaTemps(), this->lockObject= javaFresh(new Object()));
    
(JavaTemps(), this->active= javaFresh(JavaNew<ArrayList<Transition*>>().get()));
    
(JavaTemps(), this->sceneTransitions= javaFresh(JavaNew<ArrayList<SceneTransition*>>().get()));
    
(JavaTemps(), this->cameraTransitions= javaFresh(JavaNew<ArrayList<CameraTransition*>>().get()));
    
(JavaTemps(), this->completed= javaFresh(JavaNew<WeakHashMap<GDObject*, HashSet<std::string>*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_CPP
