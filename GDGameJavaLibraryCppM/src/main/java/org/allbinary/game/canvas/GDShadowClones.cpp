
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDShadowClones.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Pose.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#elif __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#endif
// Per-emitter history in update frames, independent of render frequency. 

GDShadowClones::GDShadowClones(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDShadowClones::Pose::Pose() : Pose(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDShadowClones::Pose::javaConstruct() -> void {
        }
        
GDShadowClones::Pose::Pose(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDShadowClones::Pose::read(GDGameLayer* owner) -> void{

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(owner)->gdObject));;
    
(JavaTemps(), this->x= javaFresh(anyType->X()));
    
(JavaTemps(), this->y= javaFresh(anyType->Y()));
    
(JavaTemps(), this->angle= javaFresh(javaNumberCast<int16_t>(JavaTemps().keep(anyType->Angle()))));
    
(JavaTemps(), this->scaleX= javaFresh(anyType->scaleX));
    
(JavaTemps(), this->scaleY= javaFresh(anyType->scaleY));
    
(JavaTemps(), this->animation= javaFresh(anyType->animation));
    
(JavaTemps(), this->frame= javaFresh(javaHere(JavaTemps().keep(javaHere(owner)->getIndexedAnimationInterface()))->getFrame()));
    
}


GDShadowClones::GDShadowClones(GDGameLayer* owner) : GDShadowClones(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(owner));
        }
        
auto GDShadowClones::javaConstruct(GDGameLayer* owner) -> void
            {
        (JavaTemps(), this->javaFields());
this->owner= owner;
    
}


                //@Throws(Exception.constructor)
            
    auto GDShadowClones::trim(int32_t count) -> void{

        while((JavaTemps(), javaHere(this->clones)->size() > count))
        {

    JavaFin<GDGameLayer*> clone = (JavaTemps(), javaFresh(javaHere(this->clones)->remove(JavaTemps().keep(javaHere(this->clones)->size() -1))));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->owner)->linkedGDGameLayerList))->remove(javaRaw(clone)));
    
(JavaTemps(), javaHere(JavaTemps().keep(clone->linkedGDGameLayerList))->remove(javaRaw(this->owner)));
    

                        if((JavaTemps(), !clone->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), clone->setDestroyed(true));
    

                                    }
                                
}

}


                //@Throws(Exception.constructor)
            
    auto GDShadowClones::expired() -> bool{

                        if((JavaTemps(), !javaHere(this->owner)->isDestroyed()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), this->trim(int32_t(0)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDShadowClones::scale(float value, double end, double ratio, bool copyScale, bool copyFlip) -> float{

    double magnitude = (JavaTemps(), end != 1
                        ?
                                Math::abs(value) *(1 -ratio) +end *ratio
                                :

                            (copyScale
                        ?
                                Math::abs(value)
                                :

                            1));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return static_cast<float>((copyFlip && value < 0
                        ?
                                 -magnitude
                                :

                            magnitude));
}


                //@Throws(Exception.constructor)
            
    auto GDShadowClones::animate(GDInstructionState* state, GDExtensionObjectList* factory, int32_t count, int32_t gap, double start, double end, double targetScale, bool scaleX, bool scaleY, bool angle, bool animation, bool frame, bool horizontal, bool vertical) -> void{

                        if((JavaTemps(), count < 0 || gap < 0 || javaNumberCast<int64_t>(count) *Math::max(gap, 1) >= Integer.MAX_VALUE))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Invalid shadow history size"));

                                    }
                                

    JavaFin<GDObject*> source = (JavaTemps(), javaFresh(javaHere(this->owner)->gdObject));;
    

    int32_t size = count *gap +1;;
    

                        if((JavaTemps(), javaHere(this->history)->size() != size))
                        
                                    {
                                    (JavaTemps(), javaHere(this->history)->clear());
    
this->head= 0;
    



        
                        for (
    int32_t i = 0;i < size; i++)
        {

    JavaFin<Pose*> initial = (JavaTemps(), javaFresh(JavaNew<Pose>().get()));;
    
(JavaTemps(), initial->read(javaRaw(this->owner)));
    
(JavaTemps(), javaHere(this->history)->add(javaRaw(initial)));
    
}


                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->history)->get(javaRaw(this->head))))->read(javaRaw(this->owner)));
    
(JavaTemps(), this->trim(count));
    

    double lastOpacity = (JavaTemps(), Math::max(end, JavaTemps().keep((start -end) /javaDivisor((count +1)))));;
    

    double lastScale = (JavaTemps(), Math::max(targetScale, JavaTemps().keep(1.0 /javaDivisor((count +1)))));;
    



        
                        for (
    int32_t i = 0;i < count; i++)
        {

    JavaFin<Pose*> pose = (JavaTemps(), javaFresh(javaHere(this->history)->get(JavaTemps().keep(javaRemainder((this->head +size -(i +1) *gap), size)))));;
    

                        if((JavaTemps(), javaHere(this->clones)->size() == i || javaHere(JavaTemps().keep(javaHere(this->clones)->get(i)))->isDestroyed()))
                        
                                    {
                                    
    JavaFin<GDGameLayer*> next = (JavaTemps(), javaFresh(javaHere(factory)->create(state, JavaTemps().keep(pose->x), JavaTemps().keep(pose->y), JavaTemps().keep(source->gdLayerName))));;
    

                        if((JavaTemps(), javaHere(this->clones)->size() == i))
                        
                                    {
                                    (JavaTemps(), javaHere(this->clones)->add(javaRaw(next)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->owner)->linkedGDGameLayerList))->remove(JavaTemps().keep(javaHere(this->clones)->set(i, javaRaw(next)))));
    

                        }
                            
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->owner)->linkedGDGameLayerList))->add(javaRaw(next)));
    
(JavaTemps(), javaHere(JavaTemps().keep(next->linkedGDGameLayerList))->add(javaRaw(this->owner)));
    
(JavaTemps(), javaHere(JavaTemps().keep(next->gdObject))->zOrder= javaFresh(source->zOrder -1));
    
(JavaTemps(), next->moveDXYZ(int32_t(0), int32_t(0), JavaTemps().keep(javaHere(JavaTemps().keep(next->gdObject))->zOrder -next->getZP())));
    
(JavaTemps(), javaHere(state)->updateDepth(javaRaw(next)));
    

                                    }
                                

    JavaFin<GDGameLayer*> clone = (JavaTemps(), javaFresh(javaHere(this->clones)->get(i)));;
    

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(clone->gdObject));;
    

    double ratio = (JavaTemps(), (i +1.0) /javaDivisor(count));;
    
(JavaTemps(), clone->setPosition(JavaTemps().keep(pose->x), JavaTemps().keep(pose->y), JavaTemps().keep(anyType->zOrder)));
    
(JavaTemps(), anyType->opacity= javaFresh(static_cast<float>(JavaTemps().keep((source->opacity *(start *(1 -ratio) +lastOpacity *ratio))))));
    
(JavaTemps(), anyType->scaleX= javaFresh(GDShadowClones::scale(JavaTemps().keep(pose->scaleX), lastScale, ratio, scaleX, horizontal)));
    
(JavaTemps(), anyType->scaleY= javaFresh(GDShadowClones::scale(JavaTemps().keep(pose->scaleY), lastScale, ratio, scaleY, vertical)));
    

                        if(angle)
                        
                                    {
                                    (JavaTemps(), anyType->setAngle(JavaTemps().keep(pose->angle), javaRaw(clone)));
    

                                    }
                                

                        if((JavaTemps(), animation && anyType->setAnimationByIndex(JavaTemps().keep(pose->animation))))
                        
                                    {
                                    (JavaTemps(), clone->resetAnimation());
    

                                    }
                                

                        if(frame)
                        
                                    {
                                    (JavaTemps(), clone->pauseAnimation());
    
(JavaTemps(), clone->changeFrame(JavaTemps().keep(pose->frame)));
    

                                    }
                                
(JavaTemps(), clone->updateGDObject(int32_t(0)));
    
}

(JavaTemps(), this->head= javaFresh(javaRemainder((this->head +1), size)));
    
}


    auto GDShadowClones::javaFields() -> void{
(JavaTemps(), this->clones= javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));
    
(JavaTemps(), this->history= javaFresh(JavaNew<ArrayList<Pose*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSHADOWCLONES_CPP
