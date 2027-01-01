
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDDialogueBox.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>

      
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Line.h"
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
// Local queued dialogue and choices. The event sheet owns the results of each choice. 

GDDialogueBox::GDDialogueBox(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDDialogueBox::EMPTY_owner() -> JavaVar<GDDialogueBox*>& { static JavaOnce<JavaVar<GDDialogueBox*>> value; return value.get([](JavaVar<GDDialogueBox*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDDialogueBox>(javaOrdered(int32_t(0)),javaOrdered( false),javaOrdered( false),javaOrdered( false),javaOrdered( false),javaOrdered( false),javaOrdered( false),javaOrdered( false),javaOrdered( ""),javaOrdered( int32_t(0)), JavaTemps().keep((JavaArray<int32_t>(0)))).get())); }); }
/*final*/JavaFin<GDDialogueBox*> GDDialogueBox::EMPTY = std::move(GDDialogueBox::EMPTY_owner());

GDDialogueBox::Line::Line(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDDialogueBox::Line::Line(std::string speaker_, std::string body, std::string portrait_) : Line(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(speaker_, body, portrait_));
        }
        
auto GDDialogueBox::Line::javaConstruct(std::string speaker_, std::string body, std::string portrait_) -> void
            {
this->speaker_= speaker_;
    
this->body= body;
    
this->portrait_= portrait_;
    
}


GDDialogueBox::GDDialogueBox(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait_, bool closeAtEnd, bool controls, std::string widthMode, int32_t spacing, JavaArray<int32_t> style) : GDDialogueBox(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(speed, openOnAdd, anywhere, pause, escape, portrait_, closeAtEnd, controls, widthMode, spacing, style));
        }
        
auto GDDialogueBox::javaConstruct(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait_, bool closeAtEnd, bool controls, std::string widthMode, int32_t spacing, JavaArray<int32_t> style) -> void
            {
        (JavaTemps(), this->javaFields());
this->initialSpeed= speed;
    
this->openOnAdd= openOnAdd;
    
this->anywhere= anywhere;
    
this->initialPause= pause;
    
this->escape= escape;
    
this->initialPortrait= portrait_;
    
this->closeAtEnd= closeAtEnd;
    
this->controls= controls;
    
this->widthMode= widthMode;
    
this->spacing= spacing;
    
this->style= style;
    
(JavaTemps(), this->reset());
    
}


    auto GDDialogueBox::reset() -> void{
(JavaTemps(), this->clear());
    
this->open_= false;
    
this->pause= this->initialPause;
    
this->portrait_= this->initialPortrait;
    
this->speed= this->initialSpeed;
    
this->inputFrame=  -1;
    
this->openedFrame=  -1;
    
this->pickedFrame=  -1;
    
this->finishedFrame=  -1;
    
this->advancedFrame=  -1;
    
this->typedFrame=  -1;
    
this->picked_= "";
    
}


    auto GDDialogueBox::clear() -> void{
(JavaTemps(), javaHere(this->lines)->clear());
    
(JavaTemps(), javaHere(this->ids)->clear());
    
(JavaTemps(), javaHere(this->labels)->clear());
    
this->current= 0;
    
this->focused= 0;
    
this->revealed= 0;
    
this->layoutDirty= true;
    
(JavaTemps(), this->bounds= javaFresh(JavaArray<int32_t>(0)));
    
}


    auto GDDialogueBox::setPause(GDInstructionState* state, bool pause) -> void{

                        if(this->open_ && this->pause != pause)
                        
                                    {
                                    
                        if(pause)
                        
                                    {
                                    (JavaTemps(), this->priorScale= javaFresh(javaHere(state)->timeScale));
    
(JavaTemps(), javaHere(state)->timeScale= 0);
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(state)->timeScale= this->priorScale);
    

                        }
                            

                                    }
                                
this->pause= pause;
    
}


    auto GDDialogueBox::setPortrait(bool portrait_) -> void{
this->portrait_= portrait_;
    
this->layoutDirty= true;
    
}


    auto GDDialogueBox::setSpeed(double speed) -> void{
this->speed= speed;
    

                        if(speed <= 0)
                        
                                    {
                                    (JavaTemps(), this->skip());
    

                                    }
                                
}


    auto GDDialogueBox::open(GDInstructionState* state) -> void{

                        if(!this->open_ && this->pause)
                        
                                    {
                                    (JavaTemps(), this->priorScale= javaFresh(javaHere(state)->timeScale));
    
(JavaTemps(), javaHere(state)->timeScale= 0);
    

                                    }
                                
this->open_= true;
    
(JavaTemps(), this->openedFrame= javaFresh(javaHere(state)->frameIndex()));
    
this->inputFrame= this->openedFrame;
    
this->pendingClose= false;
    
this->current= 0;
    
(JavaTemps(), this->loadLine());
    
}


    auto GDDialogueBox::close(GDInstructionState* state) -> void{

                        if(this->open_ && this->pause)
                        
                                    {
                                    (JavaTemps(), javaHere(state)->timeScale= this->priorScale);
    

                                    }
                                
this->open_= false;
    
this->pendingClose= false;
    
}


    auto GDDialogueBox::addLine(GDInstructionState* state, std::string speaker_, std::string body, std::string portrait_, bool replace) -> void{

                        if(replace)
                        
                                    {
                                    (JavaTemps(), this->clear());
    

                                    }
                                
(JavaTemps(), javaHere(this->lines)->add(JavaTemps().keep(JavaNew<Line>(speaker_, body, portrait_).get())));
    
this->pendingClose= false;
    

                        if(!this->open_ && (this->openOnAdd || replace))
                        
                                    {
                                    (JavaTemps(), this->open(state));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(this->lines)->size() == 1))
                        
                                    {
                                    (JavaTemps(), this->loadLine());
    

                                    }
                                
}


    auto GDDialogueBox::addChoice(std::string id, std::string label) -> void{
(JavaTemps(), javaHere(this->ids)->add(id));
    
(JavaTemps(), javaHere(this->labels)->add(label));
    
this->layoutDirty= true;
    
}


    auto GDDialogueBox::loadLine() -> void{
this->focused= 0;
    
this->revealed= 0;
    
this->layoutDirty= true;
    

                        if(this->speed <= 0)
                        
                                    {
                                    (JavaTemps(), this->skip());
    

                                    }
                                
}


    auto GDDialogueBox::skip() -> void{

                        if((JavaTemps(), this->current < javaHere(this->lines)->size()))
                        
                                    {
                                    (JavaTemps(), this->revealed= javaFresh(JavaString::length(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->lines)->get(javaRaw(this->current))))->body))));
    

                                    }
                                
}


    auto GDDialogueBox::typing() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->open_ && this->current < javaHere(this->lines)->size() && this->revealed < JavaString::length(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->lines)->get(javaRaw(this->current))))->body)));
}


    auto GDDialogueBox::waiting() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->open_ && !this->typing() && this->current +1 == javaHere(this->lines)->size() && !JavaString::isEmpty(javaRaw(this->ids)));
}


    auto GDDialogueBox::isOpen() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->open_;
}


    auto GDDialogueBox::finished(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->finishedFrame == frame;
}


    auto GDDialogueBox::advanced(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->advancedFrame == frame;
}


    auto GDDialogueBox::typed(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->typedFrame == frame;
}


    auto GDDialogueBox::chose(int64_t frame) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->pickedFrame == frame;
}


    auto GDDialogueBox::picked(int64_t frame) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->chose(frame)
                        ?
                                javaRaw(this->picked_)
                                :

                            "");;
}


    auto GDDialogueBox::focusedChoice() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->waiting()
                        ?
                                javaHere(this->ids)->get(javaRaw(this->focused))
                                :

                            "");;
}


    auto GDDialogueBox::speaker() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->lines))
                        ?
                                ""
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(this->lines)->get(javaRaw(this->current))))->speaker_));;
}


    auto GDDialogueBox::portrait() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->lines))
                        ?
                                ""
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(this->lines)->get(javaRaw(this->current))))->portrait_));;
}


    auto GDDialogueBox::lineIndex() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->current;
}


    auto GDDialogueBox::lineCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->lines)->size());;
}


    auto GDDialogueBox::advance(GDInstructionState* state) -> void{

                        if((JavaTemps(), !this->open_ || JavaString::isEmpty(javaRaw(this->lines))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->typing()))
                        
                                    {
                                    (JavaTemps(), this->skip());
    

                                    }
                                
                             else 
                        if((JavaTemps(), this->waiting()))
                        
                                    {
                                    (JavaTemps(), this->picked_= javaFresh(javaHere(this->ids)->get(javaRaw(this->focused))));
    
(JavaTemps(), this->pickedFrame= javaFresh(javaHere(state)->frameIndex()));
    
(JavaTemps(), this->clear());
    
this->pendingClose= this->closeAtEnd;
    

                                    }
                                
                             else 
                        if((JavaTemps(), this->current +1 < javaHere(this->lines)->size()))
                        
                                    {
                                    this->current++;
    
(JavaTemps(), this->advancedFrame= javaFresh(javaHere(state)->frameIndex()));
    
(JavaTemps(), this->loadLine());
    

                                    }
                                
                        else {
                            (JavaTemps(), this->finishedFrame= javaFresh(javaHere(state)->frameIndex()));
    
(JavaTemps(), this->clear());
    

                        if(this->closeAtEnd)
                        
                                    {
                                    (JavaTemps(), this->close(state));
    

                                    }
                                

                        }
                            
}


    auto GDDialogueBox::input(GDInstructionState* state, GDGameLayer* layer) -> void{

    int64_t frame = (JavaTemps(), javaHere(state)->frameIndex());;
    

                        if(!this->open_ || this->inputFrame == frame)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->inputFrame= frame;
    

                        if(this->pendingClose)
                        
                                    {
                                    (JavaTemps(), this->close(state));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->typing()))
                        
                                    {
                                    
    int32_t before = javaNumberCast<int32_t>(javaRaw(this->revealed));;
    
(JavaTemps(), this->revealed= javaFresh(Math::min(JavaTemps().keep(JavaString::length(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->lines)->get(javaRaw(this->current))))->body))), JavaTemps().keep(this->revealed +this->speed *javaHere(state)->dialogueDelta))));
    

                        if(javaNumberCast<int32_t>(javaRaw(this->revealed)) > before)
                        
                                    {
                                    this->typedFrame= frame;
    

                                    }
                                

                                    }
                                

                        if((JavaTemps(), !this->controls || !javaHere(layer)->isVisible() || !javaHere(state)->layerVisible(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->gdLayerName)) || frame -this->openedFrame < 2))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->escape && javaHere(state)->justPressed("Escape")))
                        
                                    {
                                    (JavaTemps(), this->close(state));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->waiting()))
                        
                                    {
                                    
                        if((JavaTemps(), this->bounds.javaLength() != 2 +4 *javaHere(this->ids)->size()))
                        
                                    {
                                    (JavaTemps(), this->choiceBounds(JavaTemps().keep(javaHere(layer)->getYP()), JavaTemps().keep((JavaArray<int32_t>(0)))));
    

                                    }
                                

    int32_t hit = (JavaTemps(), javaHere(state)->titleHit(layer, javaRaw(this->bounds)));;
    

                        if(hit >= 0)
                        
                                    {
                                    this->focused= hit;
    
(JavaTemps(), this->advance(state));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(state)->justPressed("Up") || javaHere(state)->justPressed("w")))
                        
                                    {
                                    (JavaTemps(), this->focused= javaFresh(javaRemainder(JavaTemps().keep((this->focused +javaHere(this->ids)->size() -1)), JavaTemps().keep(javaHere(this->ids)->size()))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), javaHere(state)->justPressed("Down") || javaHere(state)->justPressed("s")))
                        
                                    {
                                    (JavaTemps(), this->focused= javaFresh(javaRemainder((this->focused +1), JavaTemps().keep(javaHere(this->ids)->size()))));
    

                                    }
                                

                                    }
                                
                             else 
                        if((JavaTemps(), this->anywhere
                        ?
                                javaHere(state)->hasDialogueClick()
                                :

                            javaHere(state)->clicked(layer)))
                        
                                    {
                                    (JavaTemps(), this->advance(state));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), javaHere(state)->justPressed("Space") || javaHere(state)->justPressed("Return")))
                        
                                    {
                                    (JavaTemps(), this->advance(state));
    

                                    }
                                
}


    auto GDDialogueBox::choiceBounds(int32_t originY, JavaArray<int32_t> measured) -> void{

    int32_t width = (JavaTemps(), this->style[GDDialogueBox::WIDTH]);;
    

    int32_t height = (JavaTemps(), this->style[GDDialogueBox::HEIGHT]);;
    

    int32_t margin = (JavaTemps(), this->style[GDDialogueBox::SIDE_MARGIN]);;
    

    int32_t h = (JavaTemps(), this->style[GDDialogueBox::BUTTON_HEIGHT]);;
    

    int32_t stack = (JavaTemps(), javaHere(this->ids)->size() *(h +this->spacing) -this->spacing);;
    

    int32_t gap = (JavaTemps(), this->style[GDDialogueBox::GAP]);;
    

    int32_t top = originY >= stack +gap +8
                        ?
                                 -stack -gap
                                :

                            height +gap;;
    

    JavaArray<int32_t> shape = (JavaTemps(), JavaArray<int32_t>(JavaTemps().keep(2 +4 *javaHere(this->ids)->size())));;
    
(JavaTemps(), shape[0]= width);
    
(JavaTemps(), shape[1]= height);
    

    int32_t widest = 0;;
    

                        for (int32_t label : javaRange([&] { return javaIterable(measured); }))
                            {
(JavaTemps(), widest= Math::max(widest, label));
    
}




        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->ids)->size()); i++)
        {

    int32_t w = (JavaTemps(), this->style[GDDialogueBox::BUTTON_WIDTH]);;
    

                        if((JavaTemps(), i < measured.javaLength() && JavaString::startsWith(javaRaw(this->widthMode), "Fit to")))
                        
                                    {
                                    
    int32_t text = (JavaTemps(), JavaObjects::equals(javaRaw(this->widthMode), "Fit to each label")
                        ?
                                javaRaw(measured[i])
                                :

                            widest);;
    
(JavaTemps(), w= Math::min(width -2 *margin, JavaTemps().keep(Math::max(JavaTemps().keep(this->style[GDDialogueBox::MINIMUM_WIDTH]), text +h))));
    

                                    }
                                

    int32_t start = 2 +i *4;;
    
(JavaTemps(), shape[start]= width -margin -w);
    
(JavaTemps(), shape[start +1]= top +i *(h +this->spacing));
    
(JavaTemps(), shape[start +2]= w);
    
(JavaTemps(), shape[start +3]= h);
    
}

this->bounds= shape;
    
}


    auto GDDialogueBox::layoutBodyText(std::string text, Font* font, int32_t width) -> void{
(JavaTemps(), javaHere(this->starts)->clear());
    
(JavaTemps(), javaHere(this->ends)->clear());
    

    int32_t first = 0;;
    

        while((JavaTemps(), first < JavaString::length(text)))
        {

    int32_t end = first;;
    

    int32_t space =  -1;;
    

        while((JavaTemps(), end < JavaString::length(text) && JavaString::charAt(text, end) != '\n'))
        {

                        if((JavaTemps(), end > first && javaHere(font)->stringWidth(JavaTemps().keep(JavaString::substring(text, first, end +1))) > width))
                        
                                    {
                                    break;

                    

                                    }
                                

                        if((JavaTemps(), JavaString::charAt(text, end) == ' '))
                        
                                    {
                                    space= end;
    

                                    }
                                
end++;
    
}


                        if((JavaTemps(), end < JavaString::length(text) && JavaString::charAt(text, end) != '\n' && space > first))
                        
                                    {
                                    end= space;
    

                                    }
                                
(JavaTemps(), javaHere(this->starts)->add(first));
    
(JavaTemps(), javaHere(this->ends)->add(end));
    
first= end;
    

        while((JavaTemps(), first < JavaString::length(text) && JavaString::charAt(text, first) == ' '))
        {
first++;
    
}


                        if((JavaTemps(), first < JavaString::length(text) && JavaString::charAt(text, first) == '\n'))
                        
                                    {
                                    first++;
    

                                    }
                                
}

}


    auto GDDialogueBox::paint(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) -> void{

                        if((JavaTemps(), !this->open_ || JavaString::isEmpty(javaRaw(this->lines)) || width <= 0 || height <= 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Line*> line = (JavaTemps(), javaFresh(javaHere(this->lines)->get(javaRaw(this->current))));;
    

    JavaFin<Font*> previous = (JavaTemps(), javaFresh(javaHere(graphics)->getFont()));;
    

    int32_t color = (JavaTemps(), javaHere(graphics)->getColor());;
    

    double sx = (JavaTemps(), static_cast<double>(width) /javaDivisor(JavaTemps().keep(this->style[GDDialogueBox::WIDTH])));;
    

    double sy = (JavaTemps(), static_cast<double>(height) /javaDivisor(JavaTemps().keep(this->style[GDDialogueBox::HEIGHT])));;
    

    bool hasPortrait = (JavaTemps(), this->portrait_ && !JavaString::isEmpty(JavaTemps().keep(line->portrait_)) && this->style[GDDialogueBox::FULL_LEFT] < this->style[GDDialogueBox::BODY_LEFT]);;
    

    int32_t left = (JavaTemps(), hasPortrait
                        ?
                                javaRaw(this->style[GDDialogueBox::BODY_LEFT])
                                :

                            javaRaw(this->style[GDDialogueBox::FULL_LEFT]));;
    

    int32_t textWidth = (JavaTemps(), Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(((this->style[GDDialogueBox::BODY_WIDTH] +this->style[GDDialogueBox::BODY_LEFT] -left) *sx))))));;
    

    int32_t top = (JavaTemps(), y +javaNumberCast<int32_t>(JavaTemps().keep((this->style[GDDialogueBox::BODY_TOP] *sy))));;
    

    int32_t accent = (JavaTemps(), this->style[GDDialogueBox::WIDTH] > 800
                        ?
                                0x296451
                                :

                            0x246181);;
    

        {
        
        auto finallyFunction_N77306 = [&]() {
            (JavaTemps(), javaHere(graphics)->setFont(javaRaw(previous)));
    
(JavaTemps(), javaHere(graphics)->setColor(color));
    

        };
        
        struct FinallyGuard_N77306 { decltype(finallyFunction_N77306)& function; bool active; ~FinallyGuard_N77306() noexcept(false) { if (active) function(); } } finallyGuard_N77306{finallyFunction_N77306, true};
        try {
        
        {
            
    JavaFin<Font*> normal = (JavaTemps(), javaFresh(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_PLAIN), JavaTemps().keep(Math::max(10, height /11)))));;
    

    JavaFin<Font*> bold = (JavaTemps(), javaFresh(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), JavaTemps().keep(Math::max(10, height /11)))));;
    

                        if(this->layoutDirty)
                        
                                    {
                                    (JavaTemps(), this->layoutBodyText(JavaTemps().keep(line->body), javaRaw(normal), textWidth));
    

    JavaArray<int32_t> widths = (JavaTemps(), JavaArray<int32_t>(JavaTemps().keep(javaHere(this->labels)->size())));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < widths.javaLength()); i++)
        {
(JavaTemps(), widths[i]= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(bold->stringWidth(JavaTemps().keep(javaHere(this->labels)->get(i))) /javaDivisor(sx)))))));
    
}

(JavaTemps(), this->choiceBounds(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((y /javaDivisor(sy))))), widths));
    
this->layoutDirty= false;
    

                                    }
                                
(JavaTemps(), GDSettingsDialog::box(graphics, x, y +height /8, width, height *7 /8, accent));
    
(JavaTemps(), GDSettingsDialog::box(graphics, x +4, y +height /8 +4, width -8, height *7 /8 -8, 0x162338));
    
(JavaTemps(), javaHere(graphics)->setFont(javaRaw(bold)));
    

                        if((JavaTemps(), !JavaString::isEmpty(JavaTemps().keep(line->speaker_))))
                        
                                    {
                                    
    int32_t plate = (JavaTemps(), Math::min(width *4 /5, JavaTemps().keep(Math::max(width /4, JavaTemps().keep(bold->stringWidth(JavaTemps().keep(line->speaker_)) +40)))));;
    
(JavaTemps(), GDSettingsDialog::box(graphics, x +width /16, y, plate, height /4, accent));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(line->speaker_), x +width /16 +plate /2, y +height /8));
    

                                    }
                                

                        if(hasPortrait)
                        
                                    {
                                    
    int32_t inset = (JavaTemps(), x +javaNumberCast<int32_t>(JavaTemps().keep((this->style[GDDialogueBox::FULL_LEFT] *sx))));;
    

    int32_t size = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(((left -this->style[GDDialogueBox::FULL_LEFT]) *sx))) -14);;
    
(JavaTemps(), GDSettingsDialog::box(graphics, inset, top, size, size, accent));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(line->portrait_), inset +size /2, top +size /2));
    

                                    }
                                
(JavaTemps(), javaHere(graphics)->setFont(javaRaw(normal)));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->starts)->size()); i++)
        {

    int32_t start = (JavaTemps(), javaHere(this->starts)->get(i));;
    

    int32_t end = (JavaTemps(), Math::min(JavaTemps().keep(javaHere(this->ends)->get(i)), javaNumberCast<int32_t>(javaRaw(this->revealed))));;
    

                        if(end <= start)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), GDSettingsDialog::text(graphics, JavaTemps().keep(JavaString::substring(JavaTemps().keep(line->body), start, end)), x +javaNumberCast<int32_t>((left *sx)), JavaTemps().keep(top +i *normal->getHeight() +normal->getHeight() /2), 0xffffff));
    
}


                        if((JavaTemps(), this->waiting()))
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->setFont(javaRaw(bold)));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(this->ids)->size()); i++)
        {

    int32_t start = 2 +4 *i;;
    

    int32_t bx = (JavaTemps(), x +javaNumberCast<int32_t>(JavaTemps().keep((this->bounds[start] *sx))));;
    

    int32_t by = (JavaTemps(), y +javaNumberCast<int32_t>(JavaTemps().keep((this->bounds[start +1] *sy))));;
    

    int32_t w = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((this->bounds[start +2] *sx))));;
    

    int32_t h = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((this->bounds[start +3] *sy))));;
    
(JavaTemps(), GDSettingsDialog::box(graphics, bx, by, w, h, i == this->focused
                        ?
                                0x8c5b26
                                :

                            accent));
    
(JavaTemps(), GDSettingsDialog::center(graphics, JavaTemps().keep(javaHere(this->labels)->get(i)), bx +w /2, by +h /2));
    
}


                                    }
                                
                             else 
                        if((JavaTemps(), !this->typing()))
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::text(graphics, ">", x +width -46, y +height -34, 0xffdc84));
    

                                    }
                                

        }

        } catch (...) {
            finallyGuard_N77306.active = false;
            (JavaTemps(), finallyFunction_N77306());
            throw;
        }
        }

}


    auto GDDialogueBox::javaFields() -> void{
(JavaTemps(), this->lines= javaFresh(JavaNew<ArrayList<Line*>>().get()));
    
(JavaTemps(), this->ids= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
(JavaTemps(), this->labels= javaFresh(JavaNew<ArrayList<std::string>>().get()));
    
(JavaTemps(), this->starts= javaFresh(JavaNew<ArrayList<int32_t>>().get()));
    
(JavaTemps(), this->ends= javaFresh(JavaNew<ArrayList<int32_t>>().get()));
    
(JavaTemps(), this->bounds= javaFresh(JavaArray<int32_t>(0)));
    
this->priorScale= 1;
    
this->picked_= "";
    
this->inputFrame=  -1;
    
this->openedFrame=  -1;
    
this->pickedFrame=  -1;
    
this->advancedFrame=  -1;
    
this->typedFrame=  -1;
    
this->finishedFrame=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUEBOX_CPP
