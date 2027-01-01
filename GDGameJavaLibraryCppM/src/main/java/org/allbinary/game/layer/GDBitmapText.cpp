
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDBitmapText.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/HashMap.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#elif __has_include("GDRichText.h")
#include "GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/StringBuilder.h")
#include "org/allbinary/game/layer/StringBuilder.h"
#elif __has_include("StringBuilder.h")
#include "StringBuilder.h"
#endif
// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 

GDBitmapText::GDBitmapText(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDBitmapText::EMPTY_owner() -> JavaVar<GDBitmapText*>& { static JavaOnce<JavaVar<GDBitmapText*>> value; return value.get([](JavaVar<GDBitmapText*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDBitmapText>().get())); }); }
/*final*/JavaFin<GDBitmapText*> GDBitmapText::EMPTY = std::move(GDBitmapText::EMPTY_owner());

    auto GDBitmapText::buttonOutline(int32_t thickness, std::string color) -> void{

                        if(this == GDBitmapText::EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t edge = (JavaTemps(), thickness > 0 && !JavaString::isEmpty(color)
                        ?
                                GDRichText::rgb(color)
                                :

                            0);;
    

                        if(this->buttonThickness == thickness && this->buttonColor == edge)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->buttonThickness= thickness;
    
this->buttonColor= edge;
    
this->recolor= true;
    
}


GDBitmapText::GDBitmapText() : GDBitmapText(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDBitmapText::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


GDBitmapText::GDBitmapText(std::string asset, std::string metrics, double scale, int32_t wrap, int32_t tint_, std::string initial) : GDBitmapText(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(asset, metrics, scale, wrap, tint_, initial));
        }
        
auto GDBitmapText::javaConstruct(std::string asset, std::string metrics, double scale, int32_t wrap, int32_t tint_, std::string initial) -> void
            {
        (JavaTemps(), this->javaFields());

    JavaFin<Image*> image = (JavaTemps(), javaFresh(GDWorldImage::load(asset)));;
    
(JavaTemps(), this->atlasWidth= javaFresh(image->getWidth()));
    
(JavaTemps(), this->atlas= javaFresh(JavaArray<int32_t>(JavaTemps().keep(this->atlasWidth *image->getHeight()))));
    
(JavaTemps(), image->getRGB(javaRaw(this->atlas), int32_t(0), javaRaw(this->atlasWidth), int32_t(0), int32_t(0), javaRaw(this->atlasWidth), JavaTemps().keep(image->getHeight())));
    
this->scale= scale;
    
this->wrap= wrap;
    
this->tint_= tint_;
    

    JavaArray<std::string> fields = (JavaTemps(), JavaString::split(metrics, ","));;
    
(JavaTemps(), this->lineHeight= javaFresh(Integer.parseInt(JavaTemps().keep(fields[0]))));
    



        
                        for (
    int32_t i = 1;(JavaTemps(), i +7 < fields.javaLength()); i += 8)
        {

    JavaArray<int32_t> glyph = (JavaTemps(), JavaArray<int32_t>(7));;
    



        
                        for (
    int32_t k = 0;k < 7; k++)
        {
(JavaTemps(), glyph[k]= javaFresh(Integer.parseInt(JavaTemps().keep(fields[i +k +1]))));
    
}

(JavaTemps(), javaHere(this->glyphs)->put(JavaTemps().keep(Integer.parseInt(JavaTemps().keep(fields[i]))), glyph));
    
}


    JavaFin<StringBuilder*> value = (JavaTemps(), javaFresh(JavaNew<StringBuilder>().get()));;
    

                        if((JavaTemps(), !JavaString::isEmpty(initial)))
                        
                                    {
                                    
                        for (std::string code : javaRange([&] { return javaIterable(JavaTemps().keep(JavaString::split(initial, ","))); }))
                            {
(JavaTemps(), javaHere(value)->append(JavaTemps().keep(static_cast<char>(JavaTemps().keep(Integer.parseInt(code))))));
    
}


                                    }
                                
(JavaTemps(), this->setText(JavaTemps().keep(JavaString::valueOf(javaRaw(value)))));
    
}


    auto GDBitmapText::text() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->text_;
}


    auto GDBitmapText::tint() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->tint_;
}


    auto GDBitmapText::width() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->width_;
}


    auto GDBitmapText::height() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->height_;
}


    auto GDBitmapText::setTint(int32_t color) -> void{

                        if(this != GDBitmapText::EMPTY && this->tint_ != color)
                        
                                    {
                                    this->tint_= color;
    
this->recolor= true;
    

                                    }
                                
}


    auto GDBitmapText::wordWidth(int32_t start) -> int32_t{

    int32_t length = 0;;
    



        
                        for (
    int32_t i = start;(JavaTemps(), i < JavaString::length(javaRaw(this->text_)) && !Character::isWhitespace(JavaTemps().keep(JavaString::charAt(javaRaw(this->text_), i)))); i++)
        {

    JavaArray<int32_t> glyph = (JavaTemps(), javaHere(this->glyphs)->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(JavaString::charAt(javaRaw(this->text_), i))))));;
    

                        if((JavaTemps(), !cppDesktopNull(glyph)))
                        
                                    {
                                    (JavaTemps(), length += glyph[6]);
    

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return length;
}


    auto GDBitmapText::colorGlyphs(std::string symbols, int32_t rgb) -> void{
this->outlined= (rgb&0xffffff) == 0xffffff
                        ?
                                symbols
                                :

                            "";
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < JavaString::length(symbols)); i++)
        {

    JavaArray<int32_t> glyph = (JavaTemps(), javaHere(this->glyphs)->get(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(JavaString::charAt(symbols, i))))));;
    

                        if((JavaTemps(), cppDesktopNull(glyph)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                



        
                        for (
    int32_t y = 0;(JavaTemps(), y < glyph[3]); y++)
        {

    int32_t start = (JavaTemps(), (glyph[1] +y) *this->atlasWidth +glyph[0]);;
    



        
                        for (
    int32_t x = 0;(JavaTemps(), x < glyph[2]); x++)
        {
(JavaTemps(), this->atlas[start +x]= javaFresh((this->atlas[start +x]&(-16777216 /*0xff000000*/)) | (rgb&0xffffff)));
    
}

}

}

}


    auto GDBitmapText::setText(std::string value) -> void{

                        if((JavaTemps(), this == GDBitmapText::EMPTY || JavaObjects::equals(javaRaw(this->text_), javaRaw(value))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->text_= value;
    

    int32_t maxWidth = 0;;
    



        
                        for (
    int32_t pass = 0;pass < 2; pass++)
        {

    int32_t x = 0;;
    

    int32_t y = 0;;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < JavaString::length(javaRaw(value))); i++)
        {

    char letter = (JavaTemps(), JavaString::charAt(javaRaw(value), i));;
    

                        if(letter == '\n')
                        
                                    {
                                    x= 0;
    
y += this->lineHeight;
    


                        continue;
                    

                                    }
                                

    JavaArray<int32_t> glyph = (JavaTemps(), javaHere(this->glyphs)->get(javaNumberCast<int32_t>(letter)));;
    

                        if((JavaTemps(), cppDesktopNull(glyph)))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

                        if((JavaTemps(), this->wrap > 0 && x > 0 && i > 0 && Character::isWhitespace(JavaTemps().keep(JavaString::charAt(javaRaw(value), i -1))) && [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep((x +this->wordWidth(i)))); return javaOrdered1_1 *this->scale; }())); return javaOrdered1 > this->wrap; }()))
                        
                                    {
                                    x= 0;
    
y += this->lineHeight;
    

                                    }
                                

                        if(pass == 1)
                        
                                    {
                                    
                        if((JavaTemps(), JavaString::indexOf(javaRaw(this->outlined), letter) >= 0))
                        
                                    {
                                    (JavaTemps(), this->outline(glyph, JavaTemps().keep(x +glyph[4]), JavaTemps().keep(y +glyph[5])));
    

                                    }
                                
(JavaTemps(), this->drawGlyph(glyph, JavaTemps().keep(x +glyph[4]), JavaTemps().keep(y +glyph[5])));
    

                                    }
                                
(JavaTemps(), maxWidth= Math::max(maxWidth, JavaTemps().keep(x +glyph[4] +glyph[2])));
    
(JavaTemps(), x += glyph[6]);
    
}


                        if(pass == 0)
                        
                                    {
                                    (JavaTemps(), this->width_= javaFresh(Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(maxWidth *this->scale)))))));
    
(JavaTemps(), this->height_= javaFresh(Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil((y +this->lineHeight) *this->scale)))))));
    
(JavaTemps(), this->mask= javaFresh(JavaArray<int32_t>(this->width_ *this->height_)));
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(JavaTemps().keep(this->mask.javaLength()))));
    

                                    }
                                
}

this->recolor= true;
    
}


    auto GDBitmapText::drawGlyph(JavaArray<int32_t> glyph, int32_t dx, int32_t dy) -> void{

    int32_t left = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(dx *this->scale))));;
    

    int32_t top = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(dy *this->scale))));;
    



        
                        for (
    int32_t y = 0;(JavaTemps(), y < glyph[3] *this->scale && top +y < this->height_); y++)
        {

                        if(top +y < 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                



        
                        for (
    int32_t x = 0;(JavaTemps(), x < glyph[2] *this->scale && left +x < this->width_); x++)
        {

                        if(left +x < 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t pixel = (JavaTemps(), this->atlas[+[&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((glyph[1] +javaNumberCast<int32_t>(JavaTemps().keep((y /javaDivisor(javaRaw(this->scale)))))) *this->atlasWidth +glyph[0])); return javaOrdered1 +javaNumberCast<int32_t>(JavaTemps().keep((x /javaDivisor(javaRaw(this->scale))))); }()]);;
    

                        if((JavaTemps(), (pixel>> JavaUnsignedShift() >>24) != 0))
                        
                                    {
                                    (JavaTemps(), this->mask[(top +y) *this->width_ +left +x]= pixel);
    

                                    }
                                
}

}

}


    auto GDBitmapText::outline(JavaArray<int32_t> glyph, int32_t dx, int32_t dy) -> void{

    int32_t left = javaNumberCast<int32_t>((dx *this->scale));;
    

    int32_t top = javaNumberCast<int32_t>((dy *this->scale));;
    



        
                        for (
    int32_t y = 0;(JavaTemps(), y < glyph[3] *this->scale); y++)
        {



        
                        for (
    int32_t x = 0;(JavaTemps(), x < glyph[2] *this->scale); x++)
        {

    int32_t pixel = (JavaTemps(), this->atlas[+[&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((glyph[1] +javaNumberCast<int32_t>(JavaTemps().keep((y /javaDivisor(javaRaw(this->scale)))))) *this->atlasWidth +glyph[0])); return javaOrdered1 +javaNumberCast<int32_t>(JavaTemps().keep((x /javaDivisor(javaRaw(this->scale))))); }()]);;
    

                        if((JavaTemps(), (pixel>> JavaUnsignedShift() >>24) < 128))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                



        
                        for (
    int32_t row = (JavaTemps(), Math::max(int32_t(0), top +y -1));(JavaTemps(), row <= Math::min(this->height_ -1, top +y +1)); row++)
        {



        
                        for (
    int32_t col = (JavaTemps(), Math::max(int32_t(0), left +x -1));(JavaTemps(), col <= Math::min(this->width_ -1, left +x +1)); col++)
        {

    int32_t index = row *this->width_ +col;;
    

                        if((JavaTemps(), this->mask[index] == 0))
                        
                                    {
                                    (JavaTemps(), this->mask[index]= (-14671840 /*0xff202020*/));
    

                                    }
                                
}

}

}

}

}


    auto GDBitmapText::paint(Graphics* graphics, int32_t x, int32_t y) -> void{

                        if((JavaTemps(), this->pixels.javaLength() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->recolor)
                        
                                    {
                                    
                        if((JavaTemps(), this->buttonThickness > 0 && this->buttonPixels.javaLength() != this->mask.javaLength()))
                        
                                    {
                                    (JavaTemps(), this->buttonPixels= javaFresh(JavaArray<int32_t>(JavaTemps().keep(this->mask.javaLength()))));
    

                                    }
                                



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->mask.javaLength()); i++)
        {

    int32_t pixel = (JavaTemps(), this->mask[i]);;
    

                        if(this->buttonThickness > 0)
                        
                                    {
                                    (JavaTemps(), this->buttonPixels[i]= (pixel&(-16777216 /*0xff000000*/)) | (this->buttonColor&0xffffff));
    

                                    }
                                

    int32_t red = (JavaTemps(), ((pixel>> JavaUnsignedShift() >>16)&255) *((this->tint_>> JavaUnsignedShift() >>16)&255) /255);;
    

    int32_t green = (JavaTemps(), ((pixel>> JavaUnsignedShift() >>8)&255) *((this->tint_>> JavaUnsignedShift() >>8)&255) /255);;
    

    int32_t blue = (pixel&255) *(this->tint_&255) /255;;
    
(JavaTemps(), this->pixels[i]= (pixel&(-16777216 /*0xff000000*/)) | (red<<16) | (green<<8) | blue);
    
}

this->recolor= false;
    

                                    }
                                

                        if(this->buttonThickness > 0)
                        
                                    {
                                    


        
                        for (
    int32_t step = 0;step < 16; step++)
        {

    int32_t dx = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->buttonThickness *Math::cos(step *Math::PI /8))))));;
    

    int32_t dy = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->buttonThickness *Math::sin(step *Math::PI /8))))));;
    
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->buttonPixels), int32_t(0), javaRaw(this->width_), x +dx, y +dy, javaRaw(this->width_), javaRaw(this->height_), true));
    
}


                                    }
                                
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), javaRaw(this->width_), x, y, javaRaw(this->width_), javaRaw(this->height_), true));
    
}


    auto GDBitmapText::javaFields() -> void{
(JavaTemps(), this->glyphs= javaFresh(JavaNew<HashMap<int32_t, JavaArray<int32_t>>>().get()));
    
(JavaTemps(), this->atlas= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->mask= javaFresh(JavaArray<int32_t>(0)));
    
this->text_= "";
    
this->recolor= true;
    
this->outlined= "";
    
(JavaTemps(), this->buttonPixels= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_CPP
