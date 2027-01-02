
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGamepadTester.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>

      
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDWorldImage.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#elif __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#endif
//#include "org/allbinary/game/canvas/Control.h"
// Passive GamepadTester row. Only the local input adapter updates controller state. 

GDGamepadTester::GDGamepadTester(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        decltype(GDGamepadTester::NONE) GDGamepadTester::NONE __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<GDGamepadTester*>(0));

GDGamepadTester::Control::Control(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDGamepadTester::Control::Control(GDInstructionState* state, JavaArray<std::string> spec) : Control(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(state, spec));
        }
        
auto GDGamepadTester::Control::javaConstruct(GDInstructionState* state, JavaArray<std::string> spec) -> void
            {
(JavaTemps(), this->name= javaFresh(spec[0]));
    
(JavaTemps(), this->frame= javaFresh(spec[1]));
    
(JavaTemps(), this->image= javaFresh(javaHere(state)->worldImage(JavaTemps().keep(spec[2]))[0]));
    
(JavaTemps(), this->x= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Double.parseDouble(JavaTemps().keep(spec[3]))))));
    
(JavaTemps(), this->y= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Double.parseDouble(JavaTemps().keep(spec[4]))))));
    

                        if((JavaTemps(), JavaString::endsWith(javaRaw(this->name), "_Button")))
                        
                                    {
                                    (JavaTemps(), this->button= javaFresh(JavaString::substring(javaRaw(this->name), int32_t(0), JavaTemps().keep(JavaString::length(javaRaw(this->name)) -7))));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("LeftTrigger", javaRaw(this->name))))
                        
                                    {
                                    this->button= "LT";
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("RightTrigger", javaRaw(this->name))))
                        
                                    {
                                    this->button= "RT";
    

                                    }
                                
                        else {
                            this->button= this->name;
    

                        }
                            
}


GDGamepadTester::GDGamepadTester(GDInstructionState* state, int32_t player, JavaArray<JavaArray<std::string>> specs, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight) : GDGamepadTester(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(state, player, specs, width, height, sceneWidth, sceneHeight));
        }
        
auto GDGamepadTester::javaConstruct(GDInstructionState* state, int32_t player, JavaArray<JavaArray<std::string>> specs, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight) -> void
            {
        (JavaTemps(), this->javaFields());
this->state= state;
    
this->player= player;
    
this->width= width;
    
this->height= height;
    
this->sceneWidth= sceneWidth;
    
this->sceneHeight= sceneHeight;
    

                        for (JavaArray<std::string> spec : javaRange([&] { return javaIterable(specs); }))
                            {

                        if((JavaTemps(), spec.javaLength() == 5 && !JavaString::isEmpty(JavaTemps().keep(spec[2]))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->controls)->add(JavaTemps().keep(JavaNew<Control>(state, spec).get())));
    

                                    }
                                
}

}


    auto GDGamepadTester::connected() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!JavaString::isEmpty(JavaTemps().keep(javaHere(this->state)->gamepadType(javaRaw(this->player)))));;
}


    auto GDGamepadTester::direction() -> std::string{

                        if((JavaTemps(), javaHere(this->state)->buttonHeld(javaRaw(this->player), "Right")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Right";

                                    }
                                

                        if((JavaTemps(), javaHere(this->state)->buttonHeld(javaRaw(this->player), "Left")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Left";

                                    }
                                

                        if((JavaTemps(), javaHere(this->state)->buttonHeld(javaRaw(this->player), "Down")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Down";

                                    }
                                

                        if((JavaTemps(), javaHere(this->state)->buttonHeld(javaRaw(this->player), "Up")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Up";

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return "Default";
}


    auto GDGamepadTester::offset(bool right, bool vertical) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::round(JavaTemps().keep(GDGamepadTester::TRAVEL *javaHere(this->state)->axisValue(javaRaw(this->player), right
                        ?
                                "Right"
                                :

                            "Left", vertical
                        ?
                                "Vertical"
                                :

                            "Horizontal"))));;
}


    auto GDGamepadTester::draw(Graphics* graphics, Control* control, int32_t left, int32_t top, double scale, int32_t alpha, std::string direction) -> void{

                        if((JavaTemps(), JavaObjects::equals("Dpad", JavaTemps().keep(javaHere(control)->name)) && !JavaObjects::equals(direction, JavaTemps().keep(javaHere(control)->frame))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    bool down = (JavaTemps(), javaHere(this->state)->buttonHeld(javaRaw(this->player), JavaTemps().keep(javaHere(control)->button)));;
    

    int32_t x = (JavaTemps(), javaHere(control)->x);;
    

    int32_t y = (JavaTemps(), javaHere(control)->y);;
    

    int32_t w = GDGamepadTester::CELL;;
    

    int32_t h = GDGamepadTester::CELL;;
    

                        if((JavaTemps(), JavaObjects::equals("Cursor", JavaTemps().keep(javaHere(control)->frame))))
                        
                                    {
                                    
    bool right = (JavaTemps(), JavaObjects::equals("RightStick", JavaTemps().keep(javaHere(control)->name)));;
    
w= GDGamepadTester::MARKER;
    
h= GDGamepadTester::MARKER;
    
(JavaTemps(), x += (GDGamepadTester::CELL -w) /2 +this->offset(right, false));
    
(JavaTemps(), y += (GDGamepadTester::CELL -h) /2 +this->offset(right, true));
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaObjects::equals("Bar", JavaTemps().keep(javaHere(control)->frame))))
                        
                                    {
                                    
                        if(!down)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
x += 14;
    
y += 90;
    
w= 72;
    
h= 6;
    

                                    }
                                

    int32_t screenX = (JavaTemps(), left +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(x *scale))));;
    

    int32_t screenY = (JavaTemps(), top +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(y *scale))));;
    

    int32_t screenW = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(w *scale))));;
    

    int32_t screenH = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(h *scale))));;
    

                        if((JavaTemps(), down && !JavaObjects::equals("Bar", JavaTemps().keep(javaHere(control)->frame))))
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->setColor((-541357 /*0xfff7bd53*/)));
    
(JavaTemps(), javaHere(graphics)->fillRect(screenX, screenY, screenW, screenH));
    

                                    }
                                

                        if((JavaTemps(), alpha == 255 && screenW == javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(control)->image))->getSource()))->getWidth() && screenH == javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(control)->image))->getSource()))->getHeight()))
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->drawImage(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(control)->image))->getSource()), screenX, screenY, Graphics::LEFT | Graphics::TOP));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(control)->image))->draw(graphics, screenX, screenY, int32_t(0), screenW, screenH, alpha<<24 | GDGamepadTester::WHITE));
    

                        }
                            
}


    auto GDGamepadTester::paint(Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y) -> void{

    int32_t alpha = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->opacity)));;
    

                        if(alpha <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t availableWidth = (JavaTemps(), javaHere(graphics)->getClipWidth());;
    

    int32_t availableHeight = (JavaTemps(), javaHere(graphics)->getClipHeight());;
    

    double scale = (JavaTemps(), this->sceneWidth > 0 && this->sceneHeight > 0 && availableWidth > 0 && availableHeight > 0
                        ?
                                Math::min(1.0, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(static_cast<double>(availableWidth) /javaDivisor(javaRaw(this->sceneWidth)))); return Math::min(std::move(javaOrdered1), JavaTemps().keep(static_cast<double>(availableHeight) /javaDivisor(javaRaw(this->sceneHeight)))); }()))
                                :

                            1);;
    

    int32_t left = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(x *scale))));;
    

    int32_t top = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(y *scale))));;
    

    int32_t oldColor = (JavaTemps(), javaHere(graphics)->getColor());;
    

    JavaFin<Font*> oldFont = (JavaTemps(), javaFresh(javaHere(graphics)->getFont()));;
    

        {
        
        auto finallyFunction_N70553 = [&]() {
            (JavaTemps(), javaHere(graphics)->setFont(javaRaw(oldFont)));
    
(JavaTemps(), javaHere(graphics)->setColor(oldColor));
    

        };
        
        struct FinallyGuard_N70553 { decltype(finallyFunction_N70553)& function; bool active; ~FinallyGuard_N70553() noexcept(false) { if (active) function(); } } finallyGuard_N70553{finallyFunction_N70553, true};
        try {
        
        {
            
    bool online = (JavaTemps(), this->connected());;
    
(JavaTemps(), javaHere(graphics)->setColor(online
                        ?
                                (-12566464 /*0xff404040*/)
                                :

                            (-14079703 /*0xff292929*/)));
    
(JavaTemps(), javaHere(graphics)->fillRect(left, top, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->width *scale)))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->height *scale))))));
    

    std::string direction = (JavaTemps(), this->direction());;
    

                        for (JavaFin<Control*> control : javaRange([&] { return javaIterable(javaRaw(this->controls)); }))
                            {
(JavaTemps(), this->draw(graphics, javaRaw(control), left, top, scale, alpha, direction));
    
}


    int32_t center = (JavaTemps(), left +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(65 *scale))));;
    
(JavaTemps(), javaHere(graphics)->setColor(online
                        ?
                                (-1776412 /*0xffe4e4e4*/)
                                :

                            (-6776680 /*0xff989898*/)));
    
(JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_BOLD), JavaTemps().keep(Math::max(12, javaNumberCast<int32_t>((46 *scale))))))));
    
(JavaTemps(), javaHere(graphics)->drawString(JavaTemps().keep(JavaString::valueOf("P") +JavaString::valueOf(javaRaw(this->player))), center, top +javaNumberCast<int32_t>((53 *scale)), Graphics::HCENTER | Graphics::TOP));
    
(JavaTemps(), javaHere(graphics)->setFont(JavaTemps().keep(Font::getFont(javaRaw(Font::FACE_SYSTEM), javaRaw(Font::STYLE_PLAIN), JavaTemps().keep(Math::max(9, javaNumberCast<int32_t>((16 *scale))))))));
    
(JavaTemps(), javaHere(graphics)->drawString(online
                        ?
                                "Connected"
                                :

                            "Disconnected", center, top +javaNumberCast<int32_t>((123 *scale)), Graphics::HCENTER | Graphics::TOP));
    

        }

        } catch (...) {
            finallyGuard_N70553.active = false;
            (JavaTemps(), finallyFunction_N70553());
            throw;
        }
        }

}


    auto GDGamepadTester::javaFields() -> void{
(JavaTemps(), this->controls= javaFresh(JavaNew<ArrayList<Control*>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEPADTESTER_CPP
