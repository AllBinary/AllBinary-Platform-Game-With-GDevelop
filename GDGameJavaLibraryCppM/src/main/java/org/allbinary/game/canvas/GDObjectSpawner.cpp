
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDObjectSpawner.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <java/util/ArrayList.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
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
// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 

GDObjectSpawner::GDObjectSpawner() : GDObjectSpawner(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDObjectSpawner::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDObjectSpawner::GDObjectSpawner(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDObjectSpawner::configure(double period_, int32_t capacity_, int32_t maximum, int32_t offsetX, int32_t offsetY, bool unlimited) -> void{
this->period_= period_;
    
this->capacity_= capacity_;
    
this->maximum= maximum;
    
this->offsetX= offsetX;
    
this->offsetY= offsetY;
    
this->unlimited= unlimited;
    
}


    auto GDObjectSpawner::capacity() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->capacity_;
}


    auto GDObjectSpawner::period() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->period_;
}


    auto GDObjectSpawner::active() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->children)->size());;
}


                //@Throws(Exception.constructor)
            
    auto GDObjectSpawner::spawn(GDInstructionState* state, GDGameLayer* owner, GDExtensionObjectList* target) -> void{
this->spawned= false;
    

    int64_t now = (JavaTemps(), javaHere(state)->sceneTime());;
    



        
                        for (
    int32_t i = (JavaTemps(), javaHere(this->children)->size() -1);i >= 0; i--)
        {

    JavaFin<GDGameLayer*> child = (JavaTemps(), javaFresh(javaHere(this->children)->get(i)));;
    

                        if((JavaTemps(), child->isDestroyed() || !javaHere(JavaTemps().keep(javaHere(target)->instances))->contains(javaRaw(child))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->children)->remove(i));
    

                                    }
                                
}


                        if((JavaTemps(), this->maximum > 0 && javaHere(this->children)->size() >= this->maximum))
                        
                                    {
                                    this->full= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->full || now < this->last)
                        
                                    {
                                    this->last= now;
    
this->full= false;
    

                                    }
                                

                        if((!this->unlimited && this->capacity_ <= 0) || now -this->last <= 1000 *this->period_)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<GDGameLayer*> child = (JavaTemps(), javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(owner)->gdObject))->BoundingBoxCenterX())); return javaOrdered1_1 +this->offsetX; }())); auto&& javaOrdered2 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(owner)->gdObject))->BoundingBoxCenterY())); return javaOrdered1_1 +this->offsetY; }())); return javaHere(target)->create(state, std::move(javaOrdered1), std::move(javaOrdered2), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(owner)->gdObject))->gdLayerName)); }()));;
    
(JavaTemps(), javaHere(JavaTemps().keep(child->linkedGDGameLayerList))->add(owner));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(owner)->linkedGDGameLayerList))->add(javaRaw(child)));
    
(JavaTemps(), javaHere(this->children)->add(javaRaw(child)));
    

                        if(!this->unlimited)
                        
                                    {
                                    this->capacity_--;
    

                                    }
                                
this->last= now;
    
this->spawned= true;
    
}


    auto GDObjectSpawner::javaFields() -> void{
(JavaTemps(), this->children= javaFresh(JavaNew<ArrayList<GDGameLayer*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_CPP
