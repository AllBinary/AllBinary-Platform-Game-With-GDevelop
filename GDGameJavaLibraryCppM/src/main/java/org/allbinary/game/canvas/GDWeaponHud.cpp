
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDWeaponHud.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Slot.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#elif __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#endif
// Local weapon HUD. The firing behavior remains the source of ammunition counts. 

GDWeaponHud::GDWeaponHud(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDWeaponHud::EMPTY_owner() -> JavaVar<GDWeaponHud*>& { static JavaOnce<JavaVar<GDWeaponHud*>> value; return value.get([](JavaVar<GDWeaponHud*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDWeaponHud>(javaOrdered(int32_t(0)), int32_t(0), false).get())); }); }
/*final*/JavaFin<GDWeaponHud*> GDWeaponHud::EMPTY = std::move(GDWeaponHud::EMPTY_owner());

GDWeaponHud::Slot::Slot() : Slot(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDWeaponHud::Slot::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDWeaponHud::Slot::Slot(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDWeaponHud::Slot::javaFields() -> void{
this->name= "";
    
}


GDWeaponHud::GDWeaponHud(int32_t width, int32_t height, bool hotkeys) : GDWeaponHud(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(width, height, hotkeys));
        }
        
auto GDWeaponHud::javaConstruct(int32_t width, int32_t height, bool hotkeys) -> void
            {
        (JavaTemps(), this->javaFields());
this->width= width;
    
this->height= height;
    
this->hotkeys= hotkeys;
    
}


    auto GDWeaponHud::setSlot(int32_t index, std::string name, int32_t magazine, int32_t capacity, int32_t reserve, bool locked) -> void{

                        if(index < 1 || index > 64)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

        while((JavaTemps(), javaHere(this->slots)->size() < index))
        {
(JavaTemps(), javaHere(this->slots)->add(JavaTemps().keep(JavaNew<Slot>().get())));
    
}


    JavaFin<Slot*> slot = (JavaTemps(), javaFresh(javaHere(this->slots)->get(index -1)));;
    
(JavaTemps(), javaHere(slot)->name= name);
    
(JavaTemps(), javaHere(slot)->locked= locked);
    
(JavaTemps(), GDWeaponHud::ammo(javaRaw(slot), magazine, capacity, reserve));
    

                        if(this->selected_ == 0 && !locked)
                        
                                    {
                                    this->selected_= index;
    

                                    }
                                
(JavaTemps(), this->bounds= javaFresh(JavaArray<int32_t>(JavaTemps().keep(2 +javaHere(this->slots)->size() *4))));
    

    int32_t step = (JavaTemps(), this->width /javaDivisor(JavaTemps().keep(javaHere(this->slots)->size())));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->slots)->size()); i++)
        {

    int32_t at = 2 +4 *i;;
    
(JavaTemps(), this->bounds[at]= step *i);
    
(JavaTemps(), this->bounds[at +1]= this->height *2 /3);
    
(JavaTemps(), this->bounds[at +2]= step -2);
    
(JavaTemps(), this->bounds[at +3]= this->height /3);
    
}

}


    auto GDWeaponHud::ammo(Slot* slot, int32_t magazine, int32_t capacity, int32_t reserve) -> void{
(JavaTemps(), javaHere(slot)->capacity= javaFresh(Math::max(1, capacity)));
    
(JavaTemps(), javaHere(slot)->magazine= javaFresh(Math::min(JavaTemps().keep(javaHere(slot)->capacity), magazine)));
    
(JavaTemps(), javaHere(slot)->reserve= reserve);
    
}


    auto GDWeaponHud::select(int32_t index, int64_t frame) -> void{

                        if((JavaTemps(), index < 1 || index > javaHere(this->slots)->size() || this->selected_ == index || javaHere(JavaTemps().keep(javaHere(this->slots)->get(index -1)))->locked))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->selected_= index;
    
this->changedFrame= frame;
    
}


    auto GDWeaponHud::selected() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->selected_;
}


    auto GDWeaponHud::changed(GDInstructionState* state, GDGameLayer* layer) -> bool{

    int64_t frame = (JavaTemps(), javaHere(state)->frameIndex());;
    

                        if((JavaTemps(), this->lastInput != frame && javaHere(state)->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName))))
                        
                                    {
                                    this->lastInput= frame;
    

    int32_t hit = (JavaTemps(), javaHere(state)->titleHit(layer, javaRaw(this->bounds)));;
    

                        if(hit >= 0)
                        
                                    {
                                    (JavaTemps(), this->select(hit +1, frame));
    

                                    }
                                
                             else 
                        if(this->hotkeys)
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(state)->justPressed("q") && !JavaString::isEmpty(javaRaw(this->slots))))
                        
                                    {
                                    (JavaTemps(), this->select(JavaTemps().keep(javaRemainder(javaRaw(this->selected_), JavaTemps().keep(javaHere(this->slots)->size())) +1), frame));
    

                                    }
                                



        
                        for (
    int32_t i = 1;(JavaTemps(), i <= javaHere(this->slots)->size()); i++)
        {

                        if((JavaTemps(), javaHere(state)->justPressed(JavaTemps().keep(JavaString::valueOf("Num") +JavaString::valueOf(i)))))
                        
                                    {
                                    (JavaTemps(), this->select(i, frame));
    

                                    }
                                
}


                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->changedFrame == frame;
}


    auto GDWeaponHud::ammo(int32_t magazine, int32_t capacity, int32_t reserve) -> void{

                        if(this->selected_ > 0)
                        
                                    {
                                    (JavaTemps(), GDWeaponHud::ammo(JavaTemps().keep(javaHere(this->slots)->get(this->selected_ -1)), magazine, capacity, reserve));
    

                                    }
                                
}


    auto GDWeaponHud::reload(double remaining, double duration) -> void{
(JavaTemps(), this->remaining= javaFresh(Math::max(int32_t(0), remaining)));
    
(JavaTemps(), this->duration= javaFresh(Math::max(int32_t(0), duration)));
    
}


    auto GDWeaponHud::flash(int64_t now, bool empty) -> void{
this->flashUntil= now +GDWeaponHud::FLASH_MILLIS;
    
(JavaTemps(), this->flashColor= javaFresh(empty
                        ?
                                javaRaw(GDWeaponHud::LOW)
                                :

                            javaRaw(GDWeaponHud::TEXT)));
    
}


    auto GDWeaponHud::paint(Graphics* graphics, int32_t x, int32_t y, int64_t now) -> void{

                        if(this->selected_ == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Slot*> slot = (JavaTemps(), javaFresh(javaHere(this->slots)->get(this->selected_ -1)));;
    

    int32_t color = (JavaTemps(), javaHere(graphics)->getColor());;
    

    int32_t accent = (JavaTemps(), now < this->flashUntil
                        ?
                                javaRaw(this->flashColor)
                                :

                            (javaHere(slot)->magazine >= 0 && javaHere(slot)->magazine *4 <= javaHere(slot)->capacity
                        ?
                                javaRaw(GDWeaponHud::LOW)
                                :

                            javaRaw(GDWeaponHud::ACTIVE)));;
    
(JavaTemps(), GDSettingsDialog::box(graphics, x, y, javaRaw(this->width), javaRaw(this->height), javaRaw(GDWeaponHud::PANEL)));
    

    std::string label = (JavaTemps(), javaHere(slot)->magazine < 0
                        ?
                                "Unlimited"
                                :

                            JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(slot)->magazine)) +JavaString::valueOf(" / "))) +JavaString::valueOf(JavaTemps().keep((javaHere(slot)->reserve < 0
                        ?
                                "Unlimited"
                                :

                            JavaString::valueOf(JavaTemps().keep(javaHere(slot)->reserve))))));;
    
(JavaTemps(), GDSettingsDialog::text(graphics, JavaTemps().keep(javaHere(slot)->name), x +8, y +this->height /6, javaRaw(GDWeaponHud::TEXT)));
    
(JavaTemps(), GDSettingsDialog::text(graphics, label, x +8, y +this->height *2 /5, accent));
    

    double fill = (JavaTemps(), this->remaining > 0 && this->duration > 0
                        ?
                                Math::max(int32_t(0), JavaTemps().keep(1 -this->remaining /javaDivisor(javaRaw(this->duration))))
                                :

                            (javaHere(slot)->magazine < 0
                        ?
                                1
                                :

                            static_cast<double>(JavaTemps().keep(javaHere(slot)->magazine)) /javaDivisor(JavaTemps().keep(javaHere(slot)->capacity))));;
    
(JavaTemps(), javaHere(graphics)->setColor((-16777216 /*0xff000000*/) | accent));
    
(JavaTemps(), javaHere(graphics)->fillRect(x +8, y +this->height *11 /20, javaNumberCast<int32_t>(((this->width -16) *fill)), 4));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->slots)->size()); i++)
        {

    int32_t at = 2 +4 *i;;
    

    int32_t left = (JavaTemps(), x +this->bounds[at]);;
    

    int32_t top = (JavaTemps(), y +this->bounds[at +1]);;
    

    int32_t w = (JavaTemps(), this->bounds[at +2]);;
    

    int32_t h = (JavaTemps(), this->bounds[at +3]);;
    
(JavaTemps(), GDSettingsDialog::box(graphics, left, top, w, h, JavaTemps().keep(this->selected_ == i +1
                        ?
                                accent
                                :

                            javaRaw(GDWeaponHud::DISABLED))));
    
(JavaTemps(), GDSettingsDialog::text(graphics, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->slots)->get(i)))->locked
                        ?
                                "-"
                                :

                            JavaString::numberText(i +1)), left +w /2 -4, top +h /2, JavaTemps().keep(this->selected_ == i +1
                        ?
                                javaRaw(GDWeaponHud::PANEL)
                                :

                            javaRaw(GDWeaponHud::TEXT))));
    
}

(JavaTemps(), javaHere(graphics)->setColor(color));
    
}


    auto GDWeaponHud::javaFields() -> void{
(JavaTemps(), this->slots= javaFresh(JavaNew<ArrayList<Slot*>>().get()));
    
(JavaTemps(), this->bounds= javaFresh(JavaArray<int32_t>(2)));
    
this->changedFrame=  -1;
    
this->lastInput=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_CPP
