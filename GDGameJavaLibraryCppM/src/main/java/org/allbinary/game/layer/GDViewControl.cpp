
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDViewControl.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Arrays.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#elif __has_include("GDRichText.h")
#include "GDRichText.h"
#endif
// Screen controls and outline for a primitive drawing object. 

GDViewControl::GDViewControl() : GDViewControl(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDViewControl::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDViewControl::GDViewControl(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDViewControl::EMPTY_owner() -> JavaVar<GDViewControl*>& { static JavaOnce<JavaVar<GDViewControl*>> value; return value.get([](JavaVar<GDViewControl*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDViewControl>().get())); }); }
/*final*/JavaFin<GDViewControl*> GDViewControl::EMPTY = std::move(GDViewControl::EMPTY_owner());

    auto GDViewControl::meter(int32_t width, int32_t height, double maximum, double value_) -> void{

                        if(width < 1 || height < 1 || width > 4096 || height > 4096 || width *height > 4194304)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Invalid continuous bar dimensions"));

                                    }
                                
(JavaTemps(), this->slider(width, height, 1, 0x1877d3, int32_t(0), maximum, int32_t(0), value_));
    
this->readOnly= true;
    
this->topAligned= true;
    
}


    auto GDViewControl::maximum() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->high;
}


    auto GDViewControl::isMeter() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->topAligned;
}


    auto GDViewControl::parseColor(std::string tint) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDRichText::rgb(JavaTemps().keep(JavaString::replace(tint, " ", ""))));;
}


    auto GDViewControl::slider(int32_t length, int32_t height, int32_t thumb, int32_t tint, double minimum, double maximum, double interval, double initial) -> void{
(JavaTemps(), this->width= javaFresh(Math::max(1, length)));
    
(JavaTemps(), this->trackHeight= javaFresh(Math::max(1, height)));
    
(JavaTemps(), this->size= javaFresh(Math::max(1, thumb)));
    
this->color= tint;
    
this->low= minimum;
    
this->high= maximum;
    
this->spacing= interval;
    
(JavaTemps(), this->setValue(initial));
    
}


    auto GDViewControl::checkbox(int32_t side, int32_t tint, bool initial) -> void{
this->checkbox_= true;
    
this->color= tint;
    
this->size= side;
    
this->checked_= initial;
    
}


    auto GDViewControl::setChecked(bool value_) -> void{
this->checked_= value_;
    
}


    auto GDViewControl::setReadOnly(bool readOnly) -> void{
this->readOnly= readOnly;
    
}


    auto GDViewControl::checked() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->checked_;
}


    auto GDViewControl::setValue(double next) -> void{
(JavaTemps(), this->value_= javaFresh(Math::min(javaRaw(this->high), JavaTemps().keep(Math::max(javaRaw(this->low), next)))));
    
}


    auto GDViewControl::setMaximum(double maximum) -> void{
(JavaTemps(), this->high= javaFresh(Math::max(javaRaw(this->low), maximum)));
    
(JavaTemps(), this->setValue(javaRaw(this->value_)));
    
}


    auto GDViewControl::value() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->value_;
}


    auto GDViewControl::contains(int32_t x, int32_t y) -> bool{

                        if(this->readOnly)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if(this->checkbox_)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return x >= 0 && y >= 0 && x < this->size && y < this->size;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(!this->border && x >=  -this->size /2 && x <= this->width +this->size /2 && Math::abs(y) <= this->size);
}


    auto GDViewControl::input(int32_t x, bool press) -> void{

                        if(this->readOnly)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->checkbox_)
                        
                                    {
                                    
                        if(press)
                        
                                    {
                                    this->checked_= !this->checked_;
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double offset = (JavaTemps(), x *(this->high -this->low) /javaDivisor(javaRaw(this->width)));;
    

                        if(this->spacing > 0)
                        
                                    {
                                    
    int64_t ticks = (JavaTemps(), Math::round(JavaTemps().keep(offset /javaDivisor(javaRaw(this->spacing)))));;
    

    double inverse = (JavaTemps(), 1.0 /javaDivisor(javaRaw(this->spacing)));;
    
(JavaTemps(), this->setValue(JavaTemps().keep(this->low +(inverse == Math::rint(inverse)
                        ?
                                ticks /javaDivisor(inverse)
                                :

                            ticks *this->spacing))));
    

                                    }
                                
                        else {
                            (JavaTemps(), this->setValue(this->low +offset));
    

                        }
                            
}


    auto GDViewControl::rectangle(int32_t x1, int32_t y1, int32_t x2, int32_t y2, int32_t tint) -> void{
this->border= true;
    
this->drawBorder= true;
    
this->left= x1;
    
this->top= y1;
    
this->right= x2;
    
this->bottom= y2;
    
this->color= tint;
    
}


    auto GDViewControl::beginFrame() -> void{
this->drawBorder= false;
    
}


    auto GDViewControl::paintMeter(Graphics* graphics, int32_t x, int32_t y) -> void{

    int32_t filled = (JavaTemps(), this->high > this->low
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->width *(this->value_ -this->low) /javaDivisor((this->high -this->low))))))
                                :

                            0);;
    

    int32_t length = this->width *this->trackHeight;;
    

                        if((JavaTemps(), length != this->pixels.javaLength() || filled != this->filledWidth || this->lineColor != this->color))
                        
                                    {
                                    
                        if((JavaTemps(), this->pixels.javaLength() != length))
                        
                                    {
                                    (JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(length)));
    

                                    }
                                
this->lineColor= this->color;
    
this->filledWidth= filled;
    

    int32_t paint = (-16777216 /*0xff000000*/) | this->color;;
    



        
                        for (
    int32_t column = 0;column < this->width; column++)
        {
(JavaTemps(), this->pixels[column]= column < filled
                        ?
                                paint
                                :

                            0x609ba9b8);
    
}




        
                        for (
    int32_t offset = this->width;offset < length; offset += this->width)
        {
(JavaTemps(), System.arraycopy(javaRaw(this->pixels), int32_t(0), javaRaw(this->pixels), offset, javaRaw(this->width)));
    
}


                                    }
                                
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), javaRaw(this->width), x, this->topAligned
                        ?
                                y
                                :

                            y -this->trackHeight /2, javaRaw(this->width), javaRaw(this->trackHeight), true));
    
}


    auto GDViewControl::edge(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) -> void{

    int32_t left = (JavaTemps(), Math::max(x, JavaTemps().keep(javaHere(graphics)->getClipX())));;
    

    int32_t top = (JavaTemps(), Math::max(y, JavaTemps().keep(javaHere(graphics)->getClipY())));;
    

    int32_t right = (JavaTemps(), Math::min(x +width, JavaTemps().keep(javaHere(graphics)->getClipX() +javaHere(graphics)->getClipWidth())));;
    

    int32_t bottom = (JavaTemps(), Math::min(y +height, JavaTemps().keep(javaHere(graphics)->getClipY() +javaHere(graphics)->getClipHeight())));;
    

                        if(left >= right || top >= bottom)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t length = (right -left) *(bottom -top);;
    

                        if((JavaTemps(), length > this->pixels.javaLength() || this->lineColor != this->color))
                        
                                    {
                                    (JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(length)));
    
this->lineColor= this->color;
    
(JavaTemps(), Arrays::fill(javaRaw(this->pixels), (-16777216 /*0xff000000*/) | this->color));
    

                                    }
                                
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), right -left, left, top, right -left, bottom -top, true));
    
}


    auto GDViewControl::paint(Graphics* graphics, int32_t x, int32_t y) -> void{

                        if(this->border)
                        
                                    {
                                    
                        if(this->drawBorder)
                        
                                    {
                                    
    int32_t width = this->right -this->left;;
    

    int32_t height = this->bottom -this->top;;
    
(JavaTemps(), this->edge(graphics, x +this->left, y +this->top, width, javaRaw(this->thickness)));
    
(JavaTemps(), this->edge(graphics, x +this->left, y +this->bottom -this->thickness, width, javaRaw(this->thickness)));
    
(JavaTemps(), this->edge(graphics, x +this->left, y +this->top, javaRaw(this->thickness), height));
    
(JavaTemps(), this->edge(graphics, x +this->right -this->thickness, y +this->top, javaRaw(this->thickness), height));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->readOnly && !this->checkbox_ && (this->topAligned || this->trackHeight >= this->size))
                        
                                    {
                                    (JavaTemps(), this->paintMeter(graphics, x, y));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t radius = this->size /2;;
    

    int32_t width = (JavaTemps(), this->checkbox_
                        ?
                                javaRaw(this->size)
                                :

                            this->width +this->size);;
    

                        if(width <= 0 || this->size <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->pixels.javaLength() != width *this->size))
                        
                                    {
                                    (JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(width *this->size)));
    

                                    }
                                

    int32_t thumb = (JavaTemps(), radius +(this->high > this->low
                        ?
                                javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(this->width *(this->value_ -this->low) /javaDivisor((this->high -this->low))))))
                                :

                            0));;
    

    int32_t ink = (-16777216 /*0xff000000*/) | this->color;;
    



        
                        for (
    int32_t row = 0;row < this->size; row++)
        {



        
                        for (
    int32_t column = 0;column < width; column++)
        {

    int32_t pixel = 0;;
    

                        if(this->checkbox_)
                        
                                    {
                                    
    bool edge = row < 2 || column < 2 || row >= this->size -2 || column >= this->size -2;;
    

    bool tick = (JavaTemps(), Math::abs(JavaTemps().keep(row +Math::abs(column -this->size /3) -this->size *2 /3)) <= 1 && column >= this->size /6 && column < this->size *5 /6);;
    
pixel= edge || (this->checked_ && !tick)
                        ?
                                ink
                                :

                            (-1 /*0xffffffff*/);
    

                                    }
                                
                        else {
                            
    int32_t dx = column -thumb;;
    

    int32_t dy = row -radius;;
    

                        if(dx *dx +dy *dy <= radius *radius)
                        
                                    {
                                    pixel= ink;
    

                                    }
                                
                             else 
                        if(column >= radius && column < width -radius && row >= radius -this->trackHeight /2 && row < radius -this->trackHeight /2 +this->trackHeight)
                        
                                    {
                                    pixel= column < thumb
                        ?
                                ink
                                :

                            (-6575688 /*0xff9ba9b8*/);
    

                                    }
                                

                        }
                            
(JavaTemps(), this->pixels[row *width +column]= pixel);
    
}

}

(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), width, this->checkbox_
                        ?
                                x
                                :

                            x -radius, this->checkbox_
                        ?
                                y
                                :

                            y -radius, width, javaRaw(this->size), true));
    
}


    auto GDViewControl::javaFields() -> void{
this->thickness= 1;
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
this->filledWidth=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_CPP
