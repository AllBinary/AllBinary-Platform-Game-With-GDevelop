
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDCharacterSelector.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>

      
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDWorldImage.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Card.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#elif __has_include("GDInstruction.h")
#include "GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#elif __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#endif
// CharacterSelector carousel. The selected item is distinct from the currently focused card. 

GDCharacterSelector::GDCharacterSelector(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDCharacterSelector::EMPTY_owner() -> JavaVar<GDCharacterSelector*>& { static JavaOnce<JavaVar<GDCharacterSelector*>> value; return value.get([](JavaVar<GDCharacterSelector*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDCharacterSelector>(JavaTemps().keep((JavaArray<std::string>(0))), JavaTemps().keep((JavaArray<int32_t>(0))), JavaTemps().keep((JavaArray<JavaArray<std::string>>(0)))).get())); }); }
/*final*/JavaFin<GDCharacterSelector*> GDCharacterSelector::EMPTY = std::move(GDCharacterSelector::EMPTY_owner());

GDCharacterSelector::Card::Card(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDCharacterSelector::Card::Card(std::string id, std::string name, std::string description, std::string animation) : Card(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(id, name, description, animation));
        }
        
auto GDCharacterSelector::Card::javaConstruct(std::string id, std::string name, std::string description, std::string animation) -> void
            {
        (JavaTemps(), this->javaFields());
this->id= id;
    
this->name= name;
    
this->description= description;
    
this->animation= animation;
    
}


    auto GDCharacterSelector::Card::javaFields() -> void{
(JavaTemps(), this->stats= javaFresh(JavaArray<int32_t>(3)));
    
(JavaTemps(), this->images= javaFresh(JavaArray<GDWorldImage*>(0)));
    
}


GDCharacterSelector::GDCharacterSelector(JavaArray<std::string> labels, JavaArray<int32_t> bounds, JavaArray<JavaArray<std::string>> animations) : GDCharacterSelector(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(labels, bounds, animations));
        }
        
auto GDCharacterSelector::javaConstruct(JavaArray<std::string> labels, JavaArray<int32_t> bounds, JavaArray<JavaArray<std::string>> animations) -> void
            {
        (JavaTemps(), this->javaFields());
this->labels= labels;
    
this->bounds= bounds;
    
this->animations= animations;
    
}


    auto GDCharacterSelector::reset() -> void{
(JavaTemps(), javaHere(this->cards)->clear());
    
this->focused_= 0;
    
this->selected_= "";
    
this->lockedChoice_= "";
    
this->selectedFrame=  -1;
    
this->lockedFrame=  -1;
    
this->inputFrame=  -1;
    
}


    auto GDCharacterSelector::find(std::string id) -> int32_t{



        
                        for (
    int32_t index = 0;(JavaTemps(), index < javaHere(this->cards)->size()); index++)
        {

                        if((JavaTemps(), JavaObjects::equals(id, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->cards)->get(index)))->id))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return index;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;
}


                //@Throws(Exception.constructor)
            
    auto GDCharacterSelector::add(GDInstructionState* state, Card* card) -> void{

                        for (JavaArray<std::string> frames : javaRange([&] { return javaIterable(javaRaw(this->animations)); }))
                            {

                        if((JavaTemps(), frames.javaLength() > 1 && JavaObjects::equals(JavaTemps().keep(frames[0]), JavaTemps().keep(javaHere(card)->animation))))
                        
                                    {
                                    (JavaTemps(), javaHere(card)->images= javaFresh(JavaArray<GDWorldImage*>(JavaTemps().keep(frames.javaLength() -1))));
    



        
                        for (
    int32_t i = 1;(JavaTemps(), i < frames.javaLength()); i++)
        {
(JavaTemps(), javaHere(card)->images[i -1]= javaFresh(javaHere(state)->worldImage(JavaTemps().keep(frames[i]))[0]));
    
}

break;

                    

                                    }
                                
}


    int32_t index = (JavaTemps(), this->find(JavaTemps().keep(javaHere(card)->id)));;
    

                        if(index < 0)
                        
                                    {
                                    (JavaTemps(), javaHere(this->cards)->add(javaRaw(card)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->cards)->set(index, javaRaw(card)));
    

                        }
                            
}


    auto GDCharacterSelector::confirm(Card* card, int64_t frame) -> void{

                        if((JavaTemps(), javaHere(card)->locked))
                        
                                    {
                                    (JavaTemps(), this->lockedChoice_= javaFresh(javaHere(card)->id));
    
this->lockedFrame= frame;
    

                                    }
                                
                        else {
                            (JavaTemps(), this->selected_= javaFresh(javaHere(card)->id));
    
this->selectedFrame= frame;
    

                        }
                            
}


    auto GDCharacterSelector::input(GDInstructionState* state, GDGameLayer* layer) -> void{

    int64_t frame = (JavaTemps(), javaHere(state)->frameIndex());;
    

                        if((JavaTemps(), this->inputFrame == frame || JavaString::isEmpty(javaRaw(this->cards)) || !javaHere(layer)->isVisible()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->inputFrame= frame;
    

    int32_t hit = (JavaTemps(), javaHere(state)->titleHit(layer, javaRaw(this->bounds)));;
    

                        if((JavaTemps(), hit == 0 || javaHere(state)->justPressed("Left") || javaHere(state)->justPressed("a")))
                        
                                    {
                                    (JavaTemps(), this->focused_= javaFresh(javaRemainder(JavaTemps().keep((this->focused_ +javaHere(this->cards)->size() -1)), JavaTemps().keep(javaHere(this->cards)->size()))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), hit == 1 || javaHere(state)->justPressed("Right") || javaHere(state)->justPressed("d")))
                        
                                    {
                                    (JavaTemps(), this->focused_= javaFresh(javaRemainder((this->focused_ +1), JavaTemps().keep(javaHere(this->cards)->size()))));
    

                                    }
                                

                        if((JavaTemps(), hit == 2 || javaHere(state)->justPressed("Return") || javaHere(state)->justPressed("Space") || javaHere(state)->justPressed("NumpadReturn")))
                        
                                    {
                                    (JavaTemps(), this->confirm(JavaTemps().keep(javaHere(this->cards)->get(javaRaw(this->focused_))), frame));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDCharacterSelector::process(GDInstruction* data, GDGameLayer* layer, std::string operation) -> bool{

    int64_t frame = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(data)->state))->frameIndex());;
    

                        if((JavaTemps(), JavaObjects::equals("WasItemSelected", operation) || JavaObjects::equals("WasLockedItemChosen", operation)))
                        
                                    {
                                    (JavaTemps(), this->input(JavaTemps().keep(javaHere(data)->state), layer));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaObjects::equals("WasItemSelected", operation)
                        ?
                                this->selectedFrame == frame
                                :

                            this->lockedFrame == frame);;

                                    }
                                

    std::string id = (JavaTemps(), javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(1))));;
    

                        if((JavaTemps(), JavaObjects::equals("AddItem", operation)))
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(data)->state)); return this->add(std::move(javaOrdered1), JavaTemps().keep(JavaNew<Card>{javaOrdered(id), JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(2)))), JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(3)))), JavaTemps().keep(javaHere(data)->text(JavaTemps().keep(javaHere(data)->p(4))))}.get())); }());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

    int32_t index = (JavaTemps(), this->find(id));;
    

                        if(index < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<Card*> card = (JavaTemps(), javaFresh(javaHere(this->cards)->get(index)));;
    



        switch ((JavaTemps(), JavaString::switchIndex(operation, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"SetItemStats", "LockItem", "SelectItem", "FocusItem", "ChooseItem", "IsItemLocked"}; return labels; }))) {
            case 0 /* SetItemStats */: {


        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(card)->stats.javaLength()); i++)
        {
(JavaTemps(), javaHere(card)->stats[i]= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(100, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(javaHere(data)->n(i +2)))))))))));
    
}

break;

                    
}
case 1 /* LockItem */: {(JavaTemps(), javaHere(card)->locked= javaFresh(JavaString::equalsIgnoreCase("yes", JavaTemps().keep(javaHere(data)->p(2))) || JavaString::equalsIgnoreCase("true", JavaTemps().keep(javaHere(data)->p(2)))));
    
(JavaTemps(), javaHere(card)->price= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(javaHere(data)->n(3)))));
    
break;

                    
}
case 2 /* SelectItem */: {this->selected_= id;
    
this->focused_= index;
    
break;

                    
}
case 3 /* FocusItem */: {this->focused_= index;
    
break;

                    
}
case 4 /* ChooseItem */: {(JavaTemps(), this->confirm(javaRaw(card), frame));
    
break;

                    
}
case 5 /* IsItemLocked */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(card)->locked);
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

        }       
        
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDCharacterSelector::selected() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->selected_;
}


    auto GDCharacterSelector::lockedChoice() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->lockedChoice_;
}


    auto GDCharacterSelector::focused() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::isEmpty(javaRaw(this->cards))
                        ?
                                ""
                                :

                            javaRaw(javaHere(JavaTemps().keep(javaHere(this->cards)->get(javaRaw(this->focused_))))->id));;
}


    auto GDCharacterSelector::button(Graphics* g, JavaArray<int32_t> bounds, int32_t index, int32_t x, int32_t y, std::string label) -> void{

    int32_t start = 2 +index *4;;
    

    int32_t left = (JavaTemps(), x +bounds[start]);;
    

    int32_t top = (JavaTemps(), y +bounds[start +1]);;
    

    int32_t width = (JavaTemps(), bounds[start +2]);;
    

    int32_t height = (JavaTemps(), bounds[start +3]);;
    
(JavaTemps(), GDSettingsDialog::box(g, left, top, width, height, 0x3967a0));
    
(JavaTemps(), GDSettingsDialog::center(g, label, left +width /2, top +height /2));
    
}


    auto GDCharacterSelector::paint(Graphics* g, int32_t x, int32_t y) -> void{

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->cards))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Font*> original = (JavaTemps(), javaFresh(javaHere(g)->getFont()));;
    

    int32_t color = (JavaTemps(), javaHere(g)->getColor());;
    

        {
        
        auto finallyFunction_N71498 = [&]() {
            (JavaTemps(), javaHere(g)->setFont(javaRaw(original)));
    
(JavaTemps(), javaHere(g)->setColor(color));
    

        };
        
        struct FinallyGuard_N71498 { decltype(finallyFunction_N71498)& function; bool active; ~FinallyGuard_N71498() noexcept(false) { if (active) function(); } } finallyGuard_N71498{finallyFunction_N71498, true};
        try {
        
        {
            
    int32_t center = (JavaTemps(), x +this->bounds[0] /2);;
    
(JavaTemps(), GDSettingsDialog::box(g, x, y, JavaTemps().keep(this->bounds[0]), JavaTemps().keep(this->bounds[1]), 0x14263e));
    
(JavaTemps(), javaHere(g)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 32))));
    
(JavaTemps(), GDSettingsDialog::center(g, JavaTemps().keep(this->labels[0]), center, y +66));
    



        
                        for (
    int32_t delta =  -1;delta <= 1; delta++)
        {

                        if((JavaTemps(), Math::abs(delta) >= javaHere(this->cards)->size()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaFin<Card*> card = (JavaTemps(), javaFresh(javaHere(this->cards)->get(JavaTemps().keep(Math::floorMod(this->focused_ +delta, JavaTemps().keep(javaHere(this->cards)->size()))))));;
    

    int32_t mid = center +delta *258;;
    

    int32_t top = (JavaTemps(), y +128 +28 *Math::abs(delta));;
    

    int32_t width = delta == 0
                        ?
                                268
                                :

                            190;;
    

    int32_t height = delta == 0
                        ?
                                362
                                :

                            304;;
    
(JavaTemps(), GDSettingsDialog::box(g, mid -width /2 -3, top -3, width +6, height +6, delta == 0
                        ?
                                0xe9c064
                                :

                            0x344869));
    
(JavaTemps(), GDSettingsDialog::box(g, mid -width /2, top, width, height, 0x223957));
    

                        if((JavaTemps(), javaHere(card)->images.javaLength() > 0))
                        
                                    {
                                    
    JavaFin<GDWorldImage*> image = (JavaTemps(), javaFresh(javaHere(card)->images[javaNumberCast<int32_t>(JavaTemps().keep((javaRemainder(JavaTemps().keep((System.currentTimeMillis() /120)), JavaTemps().keep(javaHere(card)->images.javaLength())))))]));;
    

    int32_t size = delta == 0
                        ?
                                128
                                :

                            92;;
    

    int32_t imageWidth = (JavaTemps(), javaHere(JavaTemps().keep(image->getSource()))->getWidth());;
    

    int32_t imageHeight = (JavaTemps(), javaHere(JavaTemps().keep(image->getSource()))->getHeight());;
    

    int32_t largest = (JavaTemps(), Math::max(1, JavaTemps().keep(Math::max(imageWidth, imageHeight))));;
    

    int32_t w = (JavaTemps(), imageWidth *size /javaDivisor(largest));;
    

    int32_t h = (JavaTemps(), imageHeight *size /javaDivisor(largest));;
    
(JavaTemps(), image->draw(g, mid -w /2, top +20 +(size -h) /2, int32_t(0), w, h));
    

                                    }
                                
(JavaTemps(), javaHere(g)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 21))));
    
(JavaTemps(), GDSettingsDialog::center(g, JavaTemps().keep(javaHere(card)->name), mid, top +height -176));
    
(JavaTemps(), javaHere(g)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_PLAIN), 15))));
    
(JavaTemps(), GDSettingsDialog::center(g, JavaTemps().keep(javaHere(card)->description), mid, top +height -148));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(card)->stats.javaLength()); i++)
        {

    int32_t row = top +height -112 +27 *i;;
    

    int32_t start = mid -width /2 +82;;
    
(JavaTemps(), GDSettingsDialog::center(g, JavaTemps().keep(this->labels[i +1]), mid -width /2 +44, row));
    
(JavaTemps(), GDSettingsDialog::box(g, start, row -5, width -100, 10, 0x14263e));
    
(JavaTemps(), GDSettingsDialog::box(g, start, row -5, JavaTemps().keep((width -100) *javaHere(card)->stats[i] /100), 10, 0x50d6bc));
    
}


                        if((JavaTemps(), javaHere(card)->locked || JavaObjects::equals(javaRaw(this->selected_), JavaTemps().keep(javaHere(card)->id))))
                        
                                    {
                                    (JavaTemps(), GDSettingsDialog::center(g, JavaTemps().keep(javaHere(card)->locked
                        ?
                                JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(this->labels[6])) +JavaString::valueOf(" "))) +JavaString::valueOf(JavaTemps().keep(javaHere(card)->price))
                                :

                            javaRaw(this->labels[5])), mid, top +height -24));
    

                                    }
                                
}

(JavaTemps(), javaHere(g)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), 23))));
    
(JavaTemps(), GDCharacterSelector::button(g, javaRaw(this->bounds), int32_t(0), x, y, "<"));
    
(JavaTemps(), GDCharacterSelector::button(g, javaRaw(this->bounds), 1, x, y, ">"));
    
(JavaTemps(), GDCharacterSelector::button(g, javaRaw(this->bounds), 2, x, y, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->cards)->get(javaRaw(this->focused_))))->locked
                        ?
                                javaRaw(this->labels[6])
                                :

                            javaRaw(this->labels[4]))));
    

        }

        } catch (...) {
            finallyGuard_N71498.active = false;
            (JavaTemps(), finallyFunction_N71498());
            throw;
        }
        }

}


    auto GDCharacterSelector::javaFields() -> void{
(JavaTemps(), this->cards= javaFresh(JavaNew<ArrayList<Card*>>().get()));
    
this->selected_= "";
    
this->lockedChoice_= "";
    
this->selectedFrame=  -1;
    
this->lockedFrame=  -1;
    
this->inputFrame=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_CPP
