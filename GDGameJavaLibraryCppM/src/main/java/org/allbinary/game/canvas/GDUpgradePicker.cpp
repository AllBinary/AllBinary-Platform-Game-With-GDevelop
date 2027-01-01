
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDUpgradePicker.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>

      
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Card.h"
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
// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 

GDUpgradePicker::GDUpgradePicker(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDUpgradePicker::EMPTY_owner() -> JavaVar<GDUpgradePicker*>& { static JavaOnce<JavaVar<GDUpgradePicker*>> value; return value.get([](JavaVar<GDUpgradePicker*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDUpgradePicker>(javaOrdered(""),javaOrdered( ""),javaOrdered( ""),javaOrdered( int32_t(0)), int32_t(0), false, false, false).get())); }); }
/*final*/JavaFin<GDUpgradePicker*> GDUpgradePicker::EMPTY = std::move(GDUpgradePicker::EMPTY_owner());

GDUpgradePicker::Card::Card(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDUpgradePicker::Card::Card(std::string id, std::string title, std::string description_, std::string icon, std::string rarity, std::string badge, std::string stat) : Card(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(id, title, description_, icon, rarity, badge, stat));
        }
        
auto GDUpgradePicker::Card::javaConstruct(std::string id, std::string title, std::string description_, std::string icon, std::string rarity, std::string badge, std::string stat) -> void
            {
this->id= id;
    
this->title= title;
    
this->description_= description_;
    
this->icon= icon;
    
this->rarity= rarity;
    
this->badge= badge;
    
this->stat= stat;
    
}


    auto GDUpgradePicker::Card::color() -> int32_t{

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Legendary", javaRaw(this->rarity))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0xffbd42;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Epic", javaRaw(this->rarity))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0xc48aff;

                                    }
                                

                        if((JavaTemps(), JavaString::equalsIgnoreCase("Rare", javaRaw(this->rarity))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0x61c9ff;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0x7be3b2;
}


GDUpgradePicker::GDUpgradePicker(std::string title, std::string subtitle, std::string rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape) : GDUpgradePicker(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape));
        }
        
auto GDUpgradePicker::javaConstruct(std::string title, std::string subtitle, std::string rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape) -> void
            {
        (JavaTemps(), this->javaFields());
this->originalTitle= title;
    
this->originalSubtitle= subtitle;
    
this->originalRerollText= rerollText;
    
(JavaTemps(), this->originalCount= javaFresh(Math::max(int32_t(0), rerolls)));
    
(JavaTemps(), this->spacing= javaFresh(Math::max(int32_t(0), spacing)));
    
this->pause= pause;
    
this->darken= darken;
    
this->escape= escape;
    
(JavaTemps(), this->reset());
    
}


    auto GDUpgradePicker::reset() -> void{
(JavaTemps(), this->clear());
    
this->title= this->originalTitle;
    
this->subtitle= this->originalSubtitle;
    
this->rerollText= this->originalRerollText;
    
this->rerolls= this->originalCount;
    
this->opened= false;
    
this->lastFrame=  -1;
    
this->pickedFrame=  -1;
    
this->rerollFrame=  -1;
    
this->picked_= "";
    
}


    auto GDUpgradePicker::clear() -> void{
(JavaTemps(), javaHere(this->cards)->clear());
    
this->focused= 0;
    
(JavaTemps(), this->bounds= javaFresh(JavaArray<int32_t>(0)));
    
}


    auto GDUpgradePicker::add(std::string id, std::string title, std::string description_, std::string icon, std::string rarity, std::string badge, std::string stat) -> void{
(JavaTemps(), javaHere(this->cards)->add(JavaTemps().keep(JavaNew<Card>(id, title, description_, icon, rarity, badge, stat).get())));
    
}


    auto GDUpgradePicker::count() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->cards)->size());;
}


    auto GDUpgradePicker::isOpen() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->opened;
}


    auto GDUpgradePicker::rerolled(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->rerollFrame == frame;
}


    auto GDUpgradePicker::wasPicked(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->pickedFrame == frame;
}


    auto GDUpgradePicker::picked(int64_t frame, std::string id) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->wasPicked(frame) && JavaObjects::equals(javaRaw(this->picked_), id));
}


    auto GDUpgradePicker::open(GDInstructionState* state) -> void{

                        if(!this->opened && this->pause)
                        
                                    {
                                    (JavaTemps(), this->previousScale= javaFresh(javaHere(state)->timeScale));
    
(JavaTemps(), javaHere(state)->timeScale= 0);
    

                                    }
                                
this->opened= true;
    
(JavaTemps(), this->lastFrame= javaFresh(javaHere(state)->frameIndex()));
    
this->focused= 0;
    
}


    auto GDUpgradePicker::close(GDInstructionState* state) -> void{

                        if(this->opened && this->pause)
                        
                                    {
                                    (JavaTemps(), javaHere(state)->timeScale= this->previousScale);
    

                                    }
                                
this->opened= false;
    
}


    auto GDUpgradePicker::layout(int32_t width, int32_t height) -> void{

    int32_t count = (JavaTemps(), javaHere(this->cards)->size());;
    

    int32_t length = 2 +4 *(count +1);;
    

                        if((JavaTemps(), this->bounds.javaLength() == length && this->bounds[0] == width && this->bounds[1] == height))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), this->bounds= javaFresh(JavaArray<int32_t>(length)));
    
(JavaTemps(), this->bounds[0]= width);
    
(JavaTemps(), this->bounds[1]= height);
    

    int32_t gap = (JavaTemps(), Math::min(javaRaw(this->spacing), JavaTemps().keep(width /javaDivisor((3 *(count +1))))));;
    

    int32_t cardWidth = (JavaTemps(), (width -(count +1) *gap) /javaDivisor(JavaTemps().keep(Math::max(1, count))));;
    



        
                        for (
    int32_t i = 0;i < count; i++)
        {

    int32_t start = 2 +4 *i;;
    
(JavaTemps(), this->bounds[start]= gap +i *(cardWidth +gap));
    
(JavaTemps(), this->bounds[start +1]= height /5);
    
(JavaTemps(), this->bounds[start +2]= cardWidth);
    
(JavaTemps(), this->bounds[start +3]= height *3 /5);
    
}

(JavaTemps(), this->bounds[length -4]= width /3);
    
(JavaTemps(), this->bounds[length -3]= height *5 /6);
    
(JavaTemps(), this->bounds[length -2]= width /3);
    
(JavaTemps(), this->bounds[length -1]= height /8);
    
}


    auto GDUpgradePicker::input(GDInstructionState* state, GDGameLayer* layer) -> void{

    int64_t frame = (JavaTemps(), javaHere(state)->frameIndex());;
    

                        if((JavaTemps(), !this->opened || this->lastFrame == frame || JavaString::isEmpty(javaRaw(this->cards)) || !javaHere(layer)->isVisible()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->lastFrame= frame;
    
(JavaTemps(), this->layout(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width), JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height)));
    

    int32_t hit = (JavaTemps(), javaHere(state)->titleHit(layer, javaRaw(this->bounds)));;
    

    int32_t count = (JavaTemps(), javaHere(this->cards)->size());;
    

                        if((JavaTemps(), this->escape && javaHere(state)->justPressed("Escape")))
                        
                                    {
                                    (JavaTemps(), this->close(state));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t selection = hit;;
    

                        if(selection < 0)
                        
                                    {
                                    


        
                        for (
    int32_t i = 0;(JavaTemps(), i < Math::min(4, count)); i++)
        {

                        if((JavaTemps(), javaHere(state)->justPressed(JavaTemps().keep(JavaString::valueOf("Num") +JavaString::valueOf((i +1))))))
                        
                                    {
                                    selection= i;
    
break;

                    

                                    }
                                
}


                                    }
                                

                        if((JavaTemps(), this->rerolls > 0 && (hit == count || (selection < 0 && javaHere(state)->justPressed("r")))))
                        
                                    {
                                    this->rerolls--;
    
this->rerollFrame= frame;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(selection < 0)
                        
                                    {
                                    
                        if((JavaTemps(), javaHere(state)->justPressed("Right") || javaHere(state)->justPressed("d")))
                        
                                    {
                                    (JavaTemps(), this->focused= javaFresh(javaRemainder((this->focused +1), count)));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(state)->justPressed("Left") || javaHere(state)->justPressed("a")))
                        
                                    {
                                    (JavaTemps(), this->focused= javaFresh(javaRemainder((this->focused +count -1), count)));
    

                                    }
                                

                        if((JavaTemps(), javaHere(state)->justPressed("Space") || javaHere(state)->justPressed("Return")))
                        
                                    {
                                    selection= this->focused;
    

                                    }
                                

                                    }
                                

                        if(selection >= 0 && selection < count)
                        
                                    {
                                    (JavaTemps(), this->picked_= javaFresh(javaHere(JavaTemps().keep(javaHere(this->cards)->get(selection)))->id));
    
this->pickedFrame= frame;
    
(JavaTemps(), this->close(state));
    

                                    }
                                
}


    auto GDUpgradePicker::description(Graphics* graphics, std::string text, int32_t center, int32_t y, int32_t width) -> void{

    JavaFin<Font*> font = (JavaTemps(), javaFresh(javaHere(graphics)->getFont()));;
    

    int32_t start = 0;;
    



        
                        for (
    int32_t row = 0;(JavaTemps(), row < 3 && start < JavaString::length(text)); row++)
        {

    int32_t end = (JavaTemps(), JavaString::length(text));;
    

        while((JavaTemps(), end > start +1 && font->stringWidth(JavaTemps().keep(JavaString::substring(text, start, end))) > width))
        {
end--;
    
}


                        if((JavaTemps(), end < JavaString::length(text)))
                        
                                    {
                                    
    int32_t space = (JavaTemps(), JavaString::lastIndexOf(text, ' ', end));;
    

                        if(space > start)
                        
                                    {
                                    end= space;
    

                                    }
                                

                                    }
                                
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(JavaString::substring(text, start, end)), center, JavaTemps().keep(y +row *font->getHeight())));
    
start= end;
    

        while((JavaTemps(), start < JavaString::length(text) && JavaString::charAt(text, start) == ' '))
        {
start++;
    
}

}

}


    auto GDUpgradePicker::paint(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) -> void{

                        if(!this->opened || width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), this->layout(width, height));
    

    JavaFin<Font*> font = (JavaTemps(), javaFresh(javaHere(graphics)->getFont()));;
    

    int32_t color = (JavaTemps(), javaHere(graphics)->getColor());;
    

        {
        
        auto finallyFunction_N72924 = [&]() {
            (JavaTemps(), javaHere(graphics)->setFont(javaRaw(font)));
    
(JavaTemps(), javaHere(graphics)->setColor(color));
    

        };
        
        struct FinallyGuard_N72924 { decltype(finallyFunction_N72924)& function; bool active; ~FinallyGuard_N72924() noexcept(false) { if (active) function(); } } finallyGuard_N72924{finallyFunction_N72924, true};
        try {
        
        {
            
                        if(this->darken)
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::box(graphics, x, y, width, height, 0x141a30));
    

                                    }
                                
(JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), JavaTemps().keep(Math::max(12, height /16))))));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->title), x +width /2, y +height /15));
    

    JavaFin<Font*> regular = (JavaTemps(), javaFresh(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_PLAIN), JavaTemps().keep(Math::max(10, height /30)))));;
    
(JavaTemps(), javaHere(graphics)->setFont(javaRaw(regular)));
    
(JavaTemps(), GDSettingsDialog::center(graphics, javaRaw(this->subtitle), x +width /2, y +height /7));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->cards)->size()); i++)
        {

    JavaFin<Card*> card = (JavaTemps(), javaFresh(javaHere(this->cards)->get(i)));;
    

    int32_t offset = 2 +4 *i;;
    

    int32_t left = (JavaTemps(), x +this->bounds[offset]);;
    

    int32_t top = (JavaTemps(), y +this->bounds[offset +1]);;
    

    int32_t w = (JavaTemps(), this->bounds[offset +2]);;
    

    int32_t h = (JavaTemps(), this->bounds[offset +3]);;
    

    int32_t center = left +w /2;;
    
(JavaTemps(), GDSettingsDialog::box(graphics, left, top, w, h, JavaTemps().keep(i == this->focused
                        ?
                                0xffffff
                                :

                            card->color())));
    
(JavaTemps(), GDSettingsDialog::box(graphics, left +4, top +4, w -8, h -8, i == this->focused
                        ?
                                0x394575
                                :

                            0x283253));
    
(JavaTemps(), GDSettingsDialog::text(graphics, JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf((i +1)) +JavaString::valueOf("  "))) +JavaString::valueOf(JavaTemps().keep(card->rarity))), left +14, top +h /10, JavaTemps().keep(card->color())));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(card->badge), center, top +h /4));
    
(JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), JavaTemps().keep(Math::max(11, JavaTemps().keep(Math::min(w /10, h /13))))))));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(card->title), center, top +h *2 /5));
    
(JavaTemps(), javaHere(graphics)->setFont(javaRaw(regular)));
    
(JavaTemps(), GDUpgradePicker::description(graphics, JavaTemps().keep(card->description_), center, top +h *11 /20, w -26));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(card->stat), center, top +h *7 /8));
    
}


    int32_t button = (JavaTemps(), this->bounds.javaLength() -4);;
    
(JavaTemps(), GDSettingsDialog::box(graphics, JavaTemps().keep(x +this->bounds[button]), JavaTemps().keep(y +this->bounds[button +1]), JavaTemps().keep(this->bounds[button +2]), JavaTemps().keep(this->bounds[button +3]), this->rerolls > 0
                        ?
                                0x395d90
                                :

                            0x3e4353));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(javaRaw(this->rerollText)) +JavaString::valueOf(" ("))) +JavaString::valueOf(javaRaw(this->rerolls)))) +JavaString::valueOf(")")), x +width /2, JavaTemps().keep(y +this->bounds[button +1] +this->bounds[button +3] /2)));
    

        }

        } catch (...) {
            finallyGuard_N72924.active = false;
            (JavaTemps(), finallyFunction_N72924());
            throw;
        }
        }

}


    auto GDUpgradePicker::javaFields() -> void{
(JavaTemps(), this->cards= javaFresh(JavaNew<ArrayList<Card*>>().get()));
    
this->lastFrame=  -1;
    
this->pickedFrame=  -1;
    
this->rerollFrame=  -1;
    
this->picked_= "";
    
(JavaTemps(), this->bounds= javaFresh(JavaArray<int32_t>(0)));
    
this->previousScale= 1;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDUPGRADEPICKER_CPP
