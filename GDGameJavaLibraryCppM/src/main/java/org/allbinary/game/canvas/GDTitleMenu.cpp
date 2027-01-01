
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDTitleMenu.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
// Selection and hit areas for a sprite-backed GDevelop title menu. 

GDTitleMenu::GDTitleMenu(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDTitleMenu::EMPTY_owner() -> JavaVar<GDTitleMenu*>& { static JavaOnce<JavaVar<GDTitleMenu*>> value; return value.get([](JavaVar<GDTitleMenu*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDTitleMenu>(javaOrdered(false),javaOrdered( false), JavaTemps().keep((JavaArray<std::string>(0))), JavaTemps().keep((JavaArray<int32_t>(0)))).get())); }); }
/*final*/JavaFin<GDTitleMenu*> GDTitleMenu::EMPTY = std::move(GDTitleMenu::EMPTY_owner());

GDTitleMenu::GDTitleMenu(bool horizontal, bool keyboard, JavaArray<std::string> names, JavaArray<int32_t> bounds) : GDTitleMenu(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(horizontal, keyboard, names, bounds));
        }
        
auto GDTitleMenu::javaConstruct(bool horizontal, bool keyboard, JavaArray<std::string> names, JavaArray<int32_t> bounds) -> void
            {
        (JavaTemps(), this->javaFields());
this->horizontal= horizontal;
    
this->keyboard= keyboard;
    
this->names= names;
    
(JavaTemps(), this->disabled= javaFresh(JavaArray<bool>(JavaTemps().keep(names.javaLength()))));
    
this->bounds= bounds;
    
}


    auto GDTitleMenu::clicked() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->clicked_;
}


    auto GDTitleMenu::move(int32_t step) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->names.javaLength()); i++)
        {
(JavaTemps(), this->selected= javaFresh(javaRemainder(JavaTemps().keep((this->selected +step +this->names.javaLength())), JavaTemps().keep(this->names.javaLength()))));
    

                        if((JavaTemps(), !this->disabled[this->selected]))
                        
                                    {
                                    break;

                    

                                    }
                                
}

}


    auto GDTitleMenu::enable(std::string name, bool enabled) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->names.javaLength()); i++)
        {

                        if((JavaTemps(), JavaObjects::equals(JavaTemps().keep(this->names[i]), name)))
                        
                                    {
                                    (JavaTemps(), this->disabled[i]= !enabled);
    

                        if(!enabled && this->selected == i)
                        
                                    {
                                    (JavaTemps(), this->move(1));
    

                                    }
                                

                                    }
                                
}

}


    auto GDTitleMenu::show(GDGameLayer* layer, bool visible) -> void{

                        if(!this->initialized)
                        
                                    {
                                    this->initialVisibility= visible;
    
this->initialized= true;
    

                                    }
                                
(JavaTemps(), javaHere(layer)->setVisible(visible));
    
this->clicked_= "";
    
this->focused= false;
    
this->selected= 0;
    

                        if((JavaTemps(), this->disabled.javaLength() > 0 && this->disabled[0]))
                        
                                    {
                                    (JavaTemps(), this->move(1));
    

                                    }
                                
}


    auto GDTitleMenu::reset(GDGameLayer* layer) -> void{
this->lastFrame=  -1;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->disabled.javaLength()); i++)
        {
(JavaTemps(), this->disabled[i]= false);
    
}

(JavaTemps(), this->show(layer, javaRaw(this->initialVisibility)));
    
}


    auto GDTitleMenu::input(GDInstructionState* state, GDGameLayer* layer) -> bool{

                        if((JavaTemps(), !javaHere(layer)->isVisible() || this->names.javaLength() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->lastFrame)); return javaOrdered1 == javaHere(state)->frameIndex(); }()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->clicked_)));;

                                    }
                                
(JavaTemps(), this->lastFrame= javaFresh(javaHere(state)->frameIndex()));
    
this->clicked_= "";
    

    int32_t hit = (JavaTemps(), javaHere(state)->titleHit(layer, javaRaw(this->bounds)));;
    

                        if((JavaTemps(), hit >= 0 && !this->disabled[hit]))
                        
                                    {
                                    this->selected= hit;
    
this->focused= true;
    
(JavaTemps(), this->clicked_= javaFresh(this->names[hit]));
    

                                    }
                                
                             else 
                        if(this->keyboard)
                        
                                    {
                                    
    bool next = (JavaTemps(), javaHere(state)->justPressed(this->horizontal
                        ?
                                "Right"
                                :

                            "Down") || javaHere(state)->justPressed(this->horizontal
                        ?
                                "d"
                                :

                            "s"));;
    

    bool previous = (JavaTemps(), javaHere(state)->justPressed(this->horizontal
                        ?
                                "Left"
                                :

                            "Up") || javaHere(state)->justPressed(this->horizontal
                        ?
                                "a"
                                :

                            "w"));;
    

                        if(next || previous)
                        
                                    {
                                    (JavaTemps(), this->move(next
                        ?
                                1
                                :

                             -1));
    
this->focused= true;
    

                                    }
                                

                        if((JavaTemps(), !this->disabled[this->selected] && (javaHere(state)->justPressed("Return") || javaHere(state)->justPressed("Space"))))
                        
                                    {
                                    (JavaTemps(), this->clicked_= javaFresh(this->names[this->selected]));
    

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(javaRaw(this->clicked_)));;
}


    auto GDTitleMenu::paint(Graphics* graphics, int32_t x, int32_t y) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->names.javaLength()); i++)
        {

    int32_t index = 2 +4 *i;;
    

    int32_t left = (JavaTemps(), x +this->bounds[index]);;
    

    int32_t top = (JavaTemps(), y +this->bounds[index +1]);;
    

    int32_t width = (JavaTemps(), this->bounds[index +2]);;
    

    int32_t height = (JavaTemps(), this->bounds[index +3]);;
    

                        if((JavaTemps(), this->disabled[i]))
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->setColor(0x393939));
    



        
                        for (
    int32_t row = 0;row < height; row += 3)
        {
(JavaTemps(), javaHere(graphics)->fillRect(left, top +row, width, 1));
    
}


                                    }
                                
                             else 
                        if(this->focused && i == this->selected)
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->setColor(0xffffff));
    
(JavaTemps(), javaHere(graphics)->drawRect(left -2, top -2, width +3, height +3));
    

                                    }
                                
}

}


    auto GDTitleMenu::javaFields() -> void{
this->clicked_= "";
    
this->lastFrame=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDTITLEMENU_CPP
