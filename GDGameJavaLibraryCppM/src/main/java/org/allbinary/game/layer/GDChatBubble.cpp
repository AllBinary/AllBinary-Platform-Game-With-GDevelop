
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDChatBubble.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Math.h"
        
#include <javax/microedition/lcdui/Font.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#elif __has_include("GDRichText.h")
#include "GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
// Screen-space speech bubble with a multiline label and optional name tag. 

GDChatBubble::GDChatBubble(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDChatBubble::NONE_owner() -> JavaVar<GDChatBubble*>& { static JavaOnce<JavaVar<GDChatBubble*>> value; return value.get([](JavaVar<GDChatBubble*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDChatBubble>("255;255;255", "").get())); }); }
/*final*/JavaFin<GDChatBubble*> GDChatBubble::NONE = std::move(GDChatBubble::NONE_owner());

GDChatBubble::GDChatBubble(std::string background, std::string tag) : GDChatBubble(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(background, tag));
        }
        
auto GDChatBubble::javaConstruct(std::string background, std::string tag) -> void
            {
        (JavaTemps(), this->javaFields());
(JavaTemps(), this->background= javaFresh(GDRichText::rgb(background)));
    
(JavaTemps(), this->tag= javaFresh(JavaString::isEmpty(tag)
                        ?
                                javaRaw(this->background)
                                :

                            GDRichText::rgb(tag)));
    
}


    auto GDChatBubble::update(int32_t x, int32_t y, std::string message, std::string title) -> void{
this->x= x;
    
this->y= y;
    
this->title= title;
    

                        if((JavaTemps(), !JavaObjects::equals(javaRaw(this->message), message)))
                        
                                    {
                                    this->message= message;
    
(JavaTemps(), this->lines= javaFresh(JavaString::split(message, "\n",  -1)));
    

                                    }
                                
}


    auto GDChatBubble::nameLayer(GDGameLayer* layer) -> void{

                        if((JavaTemps(), this->nameLayers.javaLength() == 0 || this->nameLayers[0] != layer))
                        
                                    {
                                    this->nameLayers= 
                                                {
                                                    layer
                                                };
    

                                    }
                                
}


    auto GDChatBubble::paint(Graphics* graphics, GDGameLayer* layer) -> void{
(JavaTemps(), javaHere(this->style)->size= javaFresh(this->lines.javaLength() > 4
                        ?
                                16
                                :

                            20));
    
(JavaTemps(), javaHere(this->style)->color= 0);
    

    int32_t w = (JavaTemps(), Math::max(100, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->width +48)));;
    

    int32_t h = (JavaTemps(), Math::max(60, JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(layer)->gdObject))->height +36)));;
    

    int32_t px = this->x -32;;
    

    int32_t py = this->y -24 -h;;
    

                        if(w != this->width || h != this->height)
                        
                                    {
                                    this->width= w;
    
this->height= h;
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(w *(h +24))));
    



        
                        for (
    int32_t row = 0;row < h +24; row++)
        {

    int32_t radius = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(10 -Math::min(row, h -1 -row))));;
    

    int32_t inset = (JavaTemps(), row < h
                        ?
                                10 -javaNumberCast<int32_t>(JavaTemps().keep(Math::sqrt(100 -radius *radius)))
                                :

                            0);;
    

    int32_t start = row < h
                        ?
                                inset
                                :

                            32;;
    

    int32_t end = row < h
                        ?
                                w -inset
                                :

                            32 +h +24 -row;;
    



        
                        for (
    int32_t col = start;col < end; col++)
        {
(JavaTemps(), this->pixels[row *w +col]= (-16777216 /*0xff000000*/) | this->background);
    
}

}


                                    }
                                
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), w, px, py, w, h +24, true));
    

                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->title))))
                        
                                    {
                                    
    int32_t labelWidth = (JavaTemps(), 15 +JavaString::length(javaRaw(this->title)) *10);;
    

                        if((JavaTemps(), this->heading.javaLength() != labelWidth *24))
                        
                                    {
                                    (JavaTemps(), this->heading= javaFresh(JavaArray<int32_t>(labelWidth *24)));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->heading.javaLength()); i++)
        {
(JavaTemps(), this->heading[i]= (-16777216 /*0xff000000*/) | this->tag);
    
}


                                    }
                                
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->heading), int32_t(0), labelWidth, px -3, py -15, labelWidth, 24, true));
    

                        if((JavaTemps(), this->nameLayers.javaLength() != 0))
                        
                                    {
                                    (JavaTemps(), javaHere(this->nameStyle)->size= 15);
    
(JavaTemps(), javaHere(this->nameStyle)->color= 0xffffff);
    
(JavaTemps(), javaHere(this->nameStyle)->paint(graphics, JavaTemps().keep(this->nameLayers[0]), px +4, py -12));
    

                                    }
                                

                                    }
                                

                        if((JavaTemps(), !javaHere(this->style)->paint(graphics, layer, px +24, py +18)))
                        
                                    {
                                    (JavaTemps(), this->fallback(graphics));
    

                                    }
                                
}


    auto GDChatBubble::fallback(Graphics* graphics) -> void{

    JavaFin<Font*> font = (JavaTemps(), javaFresh(javaHere(graphics)->getFont()));;
    

    int32_t row = (JavaTemps(), font->getHeight());;
    

    int32_t longest = (JavaTemps(), font->stringWidth(javaRaw(this->title)));;
    

                        for (std::string line : javaRange([&] { return javaIterable(javaRaw(this->lines)); }))
                            {
(JavaTemps(), longest= Math::max(longest, JavaTemps().keep(font->stringWidth(line))));
    
}


    int32_t left = this->x -32;;
    

    int32_t top = this->y -24 -this->height;;
    

    int32_t previous = (JavaTemps(), javaHere(graphics)->getColor());;
    
(JavaTemps(), javaHere(graphics)->setColor(javaRaw(this->background)));
    
(JavaTemps(), javaHere(graphics)->fillRoundRect(left, top, longest +48, JavaTemps().keep(row *this->lines.javaLength() +36), 20, 20));
    



        
                        for (
    int32_t index = 0;index < 25; index++)
        {
(JavaTemps(), javaHere(graphics)->drawLine(javaRaw(this->x), this->y -index, this->x +index, this->y -index));
    
}

(JavaTemps(), javaHere(graphics)->setColor(int32_t(0)));
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < this->lines.javaLength()); index++)
        {
(JavaTemps(), javaHere(graphics)->drawString(JavaTemps().keep(this->lines[index]), left +24, top +18 +index *row, Graphics::LEFT | Graphics::TOP));
    
}


                        if((JavaTemps(), !JavaString::isEmpty(javaRaw(this->title))))
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->setColor(javaRaw(this->tag)));
    
(JavaTemps(), javaHere(graphics)->fillRoundRect(left -3, top -row /2, JavaTemps().keep(font->stringWidth(javaRaw(this->title)) +16), row +6, 10, 10));
    
(JavaTemps(), javaHere(graphics)->setColor(0xffffff));
    
(JavaTemps(), javaHere(graphics)->drawString(javaRaw(this->title), left +4, top -row /2 +3, Graphics::LEFT | Graphics::TOP));
    

                                    }
                                
(JavaTemps(), javaHere(graphics)->setColor(previous));
    
}


    auto GDChatBubble::javaFields() -> void{
this->message= "";
    
this->title= "";
    
(JavaTemps(), this->lines= javaFresh(JavaArray<std::string>(0)));
    
(JavaTemps(), this->style= javaFresh(JavaNew<GDRichText>().get()));
    
(JavaTemps(), this->nameStyle= javaFresh(JavaNew<GDRichText>().get()));
    
(JavaTemps(), this->nameLayers= javaFresh(JavaArray<GDGameLayer*>(0)));
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->heading= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_CPP
