
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDRichText.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
//#include "org/allbinary/game/layer/Renderer.h"
// Text properties used by BBText and label-effect events. 

GDRichText::GDRichText() : GDRichText(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRichText::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDRichText::GDRichText(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDRichText::Renderer::Renderer() : Renderer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRichText::Renderer::javaConstruct() -> void {
        }
        
GDRichText::Renderer::Renderer(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDRichText::Renderer::paint(GDRichText* style, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

auto GDRichText::NONE_owner() -> JavaVar<GDRichText*>& { static JavaOnce<JavaVar<GDRichText*>> value; return value.get([](JavaVar<GDRichText*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDRichText>().get())); }); }
/*final*/JavaFin<GDRichText*> GDRichText::NONE = std::move(GDRichText::NONE_owner());
auto GDRichText::renderer_owner() -> JavaVar<Renderer*>& { static JavaOnce<JavaVar<Renderer*>> value; return value.get([](JavaVar<Renderer*>& made) { made = (JavaTemps(), javaFresh(JavaNew<Renderer>().get())); }); }
decltype(GDRichText::renderer) GDRichText::renderer = std::move(GDRichText::renderer_owner());

    auto GDRichText::install(Renderer* renderer) -> void{
GDRichText::renderer= renderer;
    
}


    auto GDRichText::refreshDimensions() -> void{
(JavaTemps(), this->size= javaFresh(Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->fontPixels *this->fontScale)))))));
    
(JavaTemps(), this->wrap= javaFresh(Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(this->naturalWrap *this->fontScale)))))));
    
}


    auto GDRichText::configure(std::string font, std::string alignment, int32_t fontSize, int32_t color, int32_t width) -> void{
this->markup= true;
    
this->family= font;
    
this->align= alignment;
    
this->size= fontSize;
    
this->fontPixels= fontSize;
    
this->naturalWrap= width;
    
this->color= color;
    
this->wrap= width;
    
}


    auto GDRichText::configureOutlined(std::string alignment, int32_t fontSize, int32_t color, int32_t width, std::string strokeColor, int32_t strokeWidth) -> void{
(JavaTemps(), this->configure(javaRaw(this->family), alignment, fontSize, color, width));
    
this->markup= false;
    
(JavaTemps(), this->outline= javaFresh(GDRichText::rgb(strokeColor)));
    
this->outlineWidth= strokeWidth;
    
}


    auto GDRichText::rgb(std::string value) -> int32_t{

                        if((JavaTemps(), JavaString::startsWith(javaRaw(value), "#")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Integer.parseInt(JavaTemps().keep(JavaString::substring(javaRaw(value), 1)), 16));;

                                    }
                                

    int32_t first = (JavaTemps(), JavaString::indexOf(javaRaw(value), ';'));;
    

    int32_t last = (JavaTemps(), JavaString::lastIndexOf(javaRaw(value), ';'));;
    

                        if(first <= 0 || first == last)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(javaRaw(value)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((Integer.parseInt(JavaTemps().keep(JavaString::substring(javaRaw(value), int32_t(0), first)))<<16) | (Integer.parseInt(JavaTemps().keep(JavaString::substring(javaRaw(value), first +1, last)))<<8) | Integer.parseInt(JavaTemps().keep(JavaString::substring(javaRaw(value), last +1))));
}


    auto GDRichText::paint(Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(GDRichText::renderer)->paint(this, graphics, layer, x, y));;
}


    auto GDRichText::javaFields() -> void{
this->family= "Arial";
    
this->align= "left";
    
this->size= 24;
    
this->fontScale= 1;
    
this->fontPixels= 24;
    
this->color= 0xffffff;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_CPP
