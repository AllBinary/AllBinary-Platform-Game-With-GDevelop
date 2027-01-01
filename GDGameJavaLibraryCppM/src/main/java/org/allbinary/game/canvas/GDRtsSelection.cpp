
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDRtsSelection.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/HashSet.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
// Tracks the drag preview independently of the committed selection. 

GDRtsSelection::GDRtsSelection() : GDRtsSelection(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRtsSelection::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDRtsSelection::GDRtsSelection(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDRtsSelection::reset() -> void{
(JavaTemps(), javaHere(this->selected)->clear());
    
(JavaTemps(), javaHere(this->preview)->clear());
    
this->dragging= false;
    
}


    auto GDRtsSelection::contains(GDGameLayer* unit, bool pending) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::contains(JavaTemps().keep((pending
                        ?
                                javaRaw(this->preview)
                                :

                            javaRaw(this->selected))), javaRaw(unit)));;
}


                //@Throws(Exception.constructor)
            
    auto GDRtsSelection::update(GDInstructionState* state, ArrayList<GDGameLayer*>* units, GDGameLayer* painter, int32_t x, int32_t y, std::string button, std::string add, std::string subtract, int32_t color) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(painter)->control()))->beginFrame());
    

    bool pressed = (JavaTemps(), javaHere(state)->pointerDown(button));;
    

                        if(pressed && !this->dragging)
                        
                                    {
                                    this->dragging= true;
    
this->startX= x;
    
this->startY= y;
    
(JavaTemps(), this->additive= javaFresh(javaHere(state)->held(add)));
    
(JavaTemps(), this->subtractive= javaFresh(javaHere(state)->held(subtract)));
    

                        if(!this->additive && !this->subtractive)
                        
                                    {
                                    (JavaTemps(), javaHere(this->selected)->clear());
    

                                    }
                                

                                    }
                                

                        if(!this->dragging)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t left = (JavaTemps(), Math::min(javaRaw(this->startX), x));;
    

    int32_t right = (JavaTemps(), Math::max(javaRaw(this->startX), x));;
    

    int32_t top = (JavaTemps(), Math::min(javaRaw(this->startY), y));;
    

    int32_t bottom = (JavaTemps(), Math::max(javaRaw(this->startY), y));;
    

    bool box = left != right && top != bottom;;
    

                        if(pressed && box)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(painter)->control()))->rectangle(left, top, right, bottom, color));
    

                                    }
                                
(JavaTemps(), javaHere(this->preview)->clear());
    

                        for (JavaFin<GDGameLayer*> unit : javaRange([&] { return javaIterable(units); }))
                            {

                        if((JavaTemps(), javaHere(unit)->isDestroyed()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->selected)->remove(javaRaw(unit)));
    


                        continue;
                    

                                    }
                                

    JavaFin<GDObject*> anyType = (JavaTemps(), javaFresh(javaHere(unit)->gdObject));;
    

    int32_t centerX = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(anyType->CenterX())); return javaOrdered1 -javaHere(unit)->spriteOriginX(); }());;
    

    int32_t centerY = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(anyType->CenterY())); return javaOrdered1 -javaHere(unit)->spriteOriginY(); }());;
    

    bool contains = (JavaTemps(), box
                        ?
                                centerX >= left && centerX <= right && centerY >= top && centerY <= bottom
                                :

                            javaHere(unit)->pathContains(x, y));;
    

                        if(contains)
                        
                                    {
                                    (JavaTemps(), javaHere(this->preview)->add(javaRaw(unit)));
    

                                    }
                                
}


                        if(!pressed)
                        
                                    {
                                    
                        if(this->subtractive)
                        
                                    {
                                    (JavaTemps(), javaHere(this->selected)->removeAll(javaRaw(this->preview)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->selected)->addAll(javaRaw(this->preview)));
    

                        }
                            
(JavaTemps(), javaHere(this->preview)->clear());
    
this->dragging= false;
    

                                    }
                                
}


    auto GDRtsSelection::javaFields() -> void{
(JavaTemps(), this->selected= javaFresh(JavaNew<HashSet<GDGameLayer*>>().get()));
    
(JavaTemps(), this->preview= javaFresh(JavaNew<HashSet<GDGameLayer*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDRTSSELECTION_CPP
