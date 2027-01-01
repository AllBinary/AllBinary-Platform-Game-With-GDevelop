
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPanelControls.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/WeakHashMap.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Range.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
// Translate panel slider limits and steps to the native 0..100 thumb position. 

GDPanelControls::GDPanelControls() : GDPanelControls(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPanelControls::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDPanelControls::GDPanelControls(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPanelControls::Range::Range(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDPanelControls::Range::Range(double min, double max, double step) : Range(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(min, max, step));
        }
        
auto GDPanelControls::Range::javaConstruct(double min, double max, double step) -> void
            {
this->min= min;
    
this->max= max;
    
this->step= step;
    
}


    auto GDPanelControls::Range::assign(GDGameLayer* layer, double input) -> void{

    double normalized = (JavaTemps(), this->step > 0
                        ?
                                this->min +Math::round(JavaTemps().keep((input -this->min) /javaDivisor(javaRaw(this->step)))) *this->step
                                :

                            input);;
    
(JavaTemps(), this->value= javaFresh(Math::max(javaRaw(this->min), JavaTemps().keep(Math::min(javaRaw(this->max), normalized)))));
    
(JavaTemps(), this->percent= javaFresh(this->max > this->min
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep((this->value -this->min) *100 /javaDivisor((this->max -this->min))))))
                                :

                            0));
    
(JavaTemps(), javaHere(layer)->setValue(javaRaw(this->percent)));
    
}


    auto GDPanelControls::update(GDInstructionState* state, BasicArrayList* sliders, double min, double max, double step, double initial) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(sliders)->size()); i++)
        {

    JavaFin<GDGameLayer*> slider = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(sliders)->get(i)))));;
    

                        if((JavaTemps(), !javaHere(this->values)->containsKey(javaRaw(slider))))
                        
                                    {
                                    
    JavaFin<Range*> range = (JavaTemps(), javaFresh(JavaNew<Range>(min, max, step).get()));;
    
(JavaTemps(), javaHere(this->values)->put(javaRaw(slider), javaRaw(range)));
    
(JavaTemps(), range->assign(javaRaw(slider), JavaTemps().keep(javaHere(this->pending)->containsKey(javaRaw(slider))
                        ?
                                javaHere(this->pending)->remove(javaRaw(slider))
                                :

                            initial)));
    

                                    }
                                

    JavaFin<Range*> range = (JavaTemps(), javaFresh(javaHere(this->values)->get(javaRaw(slider))));;
    

                        if((JavaTemps(), !javaHere(state)->enabled(javaRaw(slider), "PanelSpriteSlider")))
                        
                                    {
                                    
                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(slider->Value())); return javaOrdered1 != range->percent; }()))
                        
                                    {
                                    (JavaTemps(), slider->setValue(JavaTemps().keep(range->percent)));
    

                                    }
                                


                        continue;
                    

                                    }
                                

                        if((JavaTemps(), javaHere(state)->pressing(javaRaw(slider))))
                        
                                    {
                                    
    int32_t x = (JavaTemps(), javaHere(state)->pressingX(javaRaw(slider)));;
    

    int32_t width = (JavaTemps(), Math::max(1, JavaTemps().keep(slider->getX2() -slider->getXP())));;
    
(JavaTemps(), range->assign(javaRaw(slider), JavaTemps().keep(min +(max -min) *(x -slider->getXP()) /javaDivisor(width))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(slider->Value())); return javaOrdered1 != range->percent; }()))
                        
                                    {
                                    (JavaTemps(), range->assign(javaRaw(slider), JavaTemps().keep(min +(max -min) *slider->Value() /100.0)));
    

                                    }
                                
}

}


    auto GDPanelControls::set(GDGameLayer* layer, double value) -> void{

                        if((JavaTemps(), javaHere(this->values)->containsKey(layer)))
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->values)->get(layer)))->assign(layer, value));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->pending)->put(layer, value));
    

                        }
                            
}


    auto GDPanelControls::get(GDGameLayer* layer) -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->values)->containsKey(layer)
                        ?
                                javaRaw(javaHere(JavaTemps().keep(javaHere(this->values)->get(layer)))->value)
                                :

                            javaHere(layer)->Value());;
}


    auto GDPanelControls::reset() -> void{
(JavaTemps(), javaHere(this->values)->clear());
    
(JavaTemps(), javaHere(this->pending)->clear());
    
}


    auto GDPanelControls::javaFields() -> void{
(JavaTemps(), this->values= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, Range*>>().get()));
    
(JavaTemps(), this->pending= javaFresh(JavaNew<WeakHashMap<GDGameLayer*, double>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPANELCONTROLS_CPP
