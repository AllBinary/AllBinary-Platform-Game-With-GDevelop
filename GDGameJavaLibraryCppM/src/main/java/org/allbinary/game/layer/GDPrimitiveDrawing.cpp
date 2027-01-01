
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/Arrays.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/vector/ARectangleFilledAnimation.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <org/allbinary/util/CircularIndexUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/layer/Stroke.h"
//#include "org/allbinary/game/layer/Band.h"


GDPrimitiveDrawing::GDPrimitiveDrawing() : GDPrimitiveDrawing(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPrimitiveDrawing::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<Animation>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDPrimitiveDrawing::GDPrimitiveDrawing(JavaBlank javaBlank) : Animation(javaBlank) {
            (void) javaBlank;
        }

        
GDPrimitiveDrawing::Stroke::Stroke() : Stroke(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPrimitiveDrawing::Stroke::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<Animation>{this});
        (JavaTemps(), this->javaFields());
        }
        
GDPrimitiveDrawing::Stroke::Stroke(JavaBlank javaBlank) : Animation(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDPrimitiveDrawing::Stroke::paintWithOutline(Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by) -> void{

    double sizeRadius = (JavaTemps(), this->rectangle_
                        ?
                                0
                                :

                            (this->circle
                        ?
                                javaRaw(this->size)
                                :

                            this->size *0.5));;
    

    int32_t extent = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(sizeRadius))) +this->thickness);;
    

    int32_t minX = (JavaTemps(), Math::min(ax, bx));;
    

    int32_t minY = (JavaTemps(), Math::min(ay, by));;
    

    int32_t maxX = (JavaTemps(), Math::max(ax, bx));;
    

    int32_t maxY = (JavaTemps(), Math::max(ay, by));;
    

    int32_t left = (JavaTemps(), Math::max(JavaTemps().keep(javaHere(graphics)->getClipX()), minX -extent));;
    

    int32_t top = (JavaTemps(), Math::max(JavaTemps().keep(javaHere(graphics)->getClipY()), minY -extent));;
    

    int32_t right = (JavaTemps(), Math::min(JavaTemps().keep(javaHere(graphics)->getClipX() +javaHere(graphics)->getClipWidth()), maxX +extent +1));;
    

    int32_t bottom = (JavaTemps(), Math::min(JavaTemps().keep(javaHere(graphics)->getClipY() +javaHere(graphics)->getClipHeight()), maxY +extent +1));;
    

    int32_t width = right -left;;
    

    int32_t height = bottom -top;;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->pixels.javaLength() < width *height))
                        
                                    {
                                    (JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(width *height)));
    

                                    }
                                

    int32_t inside = this->fill < 0
                        ?
                                0
                                :

                            (this->opacity<<24) | (this->fill&0xffffff);;
    

    int32_t outside = this->outline < 0
                        ?
                                0
                                :

                            (this->outlineAlpha<<24) | (this->outline&0xffffff);;
    

    double dx = bx -ax;;
    

    double dy = by -ay;;
    

    double length = dx *dx +dy *dy;;
    

    double edge = sizeRadius +this->thickness;;
    

    int32_t index = 0;;
    



        
                        for (
    int32_t row = top;row < bottom; row++)
        {



        
                        for (
    int32_t col = left;col < right; col++)
        {

                        if(this->rectangle_)
                        
                                    {
                                    
    int32_t distance = (JavaTemps(), Math::max(JavaTemps().keep(Math::max(minX -col, col -maxX +1)), JavaTemps().keep(Math::max(minY -row, row -maxY +1))));;
    
(JavaTemps(), this->pixels[index++]= distance <= 0
                        ?
                                inside
                                :

                            (distance <= this->thickness
                        ?
                                outside
                                :

                            0));
    

                                    }
                                
                        else {
                            
    double s = (JavaTemps(), length == 0
                        ?
                                0
                                :

                            Math::min(1, JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(((col -ax) *dx +(row -ay) *dy) /javaDivisor(length))))));;
    

    double x = col -ax -s *dx;;
    

    double y = row -ay -s *dy;;
    

    double square = x *x +y *y;;
    
(JavaTemps(), this->pixels[index++]= square <= sizeRadius *sizeRadius
                        ?
                                inside
                                :

                            (square <= edge *edge
                        ?
                                outside
                                :

                            0));
    

                        }
                            
}

}

(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), width, left, top, width, height, true));
    
}


    auto GDPrimitiveDrawing::Stroke::paintFill(Graphics* graphics, int32_t ax, int32_t ay, int32_t bx, int32_t by) -> void{

                        if(this->opacity == 0 || this->fill < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t radius = (JavaTemps(), this->circle
                        ?
                                javaRaw(this->size)
                                :

                            (this->size +1) /2);;
    

    int32_t left = (JavaTemps(), Math::max(JavaTemps().keep(javaHere(graphics)->getClipX()), JavaTemps().keep(Math::min(ax, bx) -radius)));;
    

    int32_t top = (JavaTemps(), Math::max(JavaTemps().keep(javaHere(graphics)->getClipY()), JavaTemps().keep(Math::min(ay, by) -radius)));;
    

    int32_t right = (JavaTemps(), Math::min(JavaTemps().keep(javaHere(graphics)->getClipX() +javaHere(graphics)->getClipWidth()), JavaTemps().keep(Math::max(ax, bx) +radius +1)));;
    

    int32_t bottom = (JavaTemps(), Math::min(JavaTemps().keep(javaHere(graphics)->getClipY() +javaHere(graphics)->getClipHeight()), JavaTemps().keep(Math::max(ay, by) +radius +1)));;
    

    int32_t width = right -left;;
    

    int32_t height = bottom -top;;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->pixels.javaLength() < width *height))
                        
                                    {
                                    (JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(width *height)));
    

                                    }
                                
(JavaTemps(), Arrays::fill(javaRaw(this->pixels), int32_t(0), width *height, int32_t(0)));
    
(JavaTemps(), this->raster(javaRaw(this->pixels), left, top, width, height, ax -this->x1, ay -this->y1));
    
(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), width, left, top, width, height, true));
    
}


    auto GDPrimitiveDrawing::Stroke::raster(JavaArray<int32_t> buffer, int32_t minX, int32_t minY, int32_t width, int32_t height, int32_t originX, int32_t originY) -> void{

                        if(this->opacity == 0 || this->fill < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t ax = originX +this->x1;;
    

    int32_t ay = originY +this->y1;;
    

    int32_t bx = this->circle
                        ?
                                ax
                                :

                            originX +this->x2;;
    

    int32_t by = this->circle
                        ?
                                ay
                                :

                            originY +this->y2;;
    

    int32_t radius = (JavaTemps(), this->circle
                        ?
                                javaRaw(this->size)
                                :

                            (this->size +1) /2);;
    

    int32_t left = (JavaTemps(), Math::max(minX, JavaTemps().keep(Math::min(ax, bx) -radius)));;
    

    int32_t top = (JavaTemps(), Math::max(minY, JavaTemps().keep(Math::min(ay, by) -radius)));;
    

    int32_t right = (JavaTemps(), Math::min(minX +width, JavaTemps().keep(Math::max(ax, bx) +radius +1)));;
    

    int32_t bottom = (JavaTemps(), Math::min(minY +height, JavaTemps().keep(Math::max(ay, by) +radius +1)));;
    

    int32_t color = (this->opacity<<24) | (this->fill&0xffffff);;
    

    double dx = bx -ax;;
    

    double dy = by -ay;;
    

    double length = dx *dx +dy *dy;;
    

    double extent = (JavaTemps(), this->circle
                        ?
                                javaRaw(this->size)
                                :

                            this->size *0.5);;
    



        
                        for (
    int32_t row = top;row < bottom; row++)
        {

    int32_t index = (row -minY) *width +left -minX;;
    



        
                        for (
    int32_t col = left;col < right; col++)
        {

    double t = (JavaTemps(), length == 0
                        ?
                                0
                                :

                            Math::max(int32_t(0), JavaTemps().keep(Math::min(1, JavaTemps().keep(((col -ax) *dx +(row -ay) *dy) /javaDivisor(length))))));;
    

    double x = col -ax -t *dx;;
    

    double y = row -ay -t *dy;;
    

                        if(x *x +y *y <= extent *extent)
                        
                                    {
                                    (JavaTemps(), buffer[index]= javaFresh(GDPrimitiveDrawing::over(color, JavaTemps().keep(buffer[index]))));
    

                                    }
                                
index++;
    
}

}

}


    auto GDPrimitiveDrawing::Stroke::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{

    int32_t ax = x +this->x1;;
    

    int32_t ay = y +this->y1;;
    

                        if(this->rectangle_ || this->outlineAlpha < 255)
                        
                                    {
                                    (JavaTemps(), this->paintWithOutline(graphics, ax, ay, this->circle
                        ?
                                ax
                                :

                            x +this->x2, this->circle
                        ?
                                ay
                                :

                            y +this->y2));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->opacity < 255)
                        
                                    {
                                    (JavaTemps(), this->paintFill(graphics, ax, ay, this->circle
                        ?
                                ax
                                :

                            x +this->x2, this->circle
                        ?
                                ay
                                :

                            y +this->y2));
    

                                    }
                                

                        if(this->circle)
                        
                                    {
                                    
                        if(this->fill >= 0 && this->opacity == 255)
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->setColor((-16777216 /*0xff000000*/) | this->fill));
    
(JavaTemps(), javaHere(graphics)->fillArc(ax -this->size, ay -this->size, 2 *this->size, 2 *this->size, int32_t(0), 360));
    

                                    }
                                

                        if(this->outline >= 0)
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->setColor((-16777216 /*0xff000000*/) | this->outline));
    



        
                        for (
    int32_t i = 0;i < this->thickness; i++)
        {

    int32_t radius = this->size +i;;
    
(JavaTemps(), javaHere(graphics)->drawArc(ax -radius, ay -radius, 2 *radius, 2 *radius, int32_t(0), 360));
    
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t bx = x +this->x2;;
    

    int32_t by = y +this->y2;;
    

    bool horizontal = (JavaTemps(), Math::abs(bx -ax) >= Math::abs(by -ay));;
    

    int32_t first =  -(this->size /2);;
    



        
                        for (
    int32_t index =  -this->thickness;index < this->size +this->thickness; index++)
        {

                        if(index >= 0 && index < this->size && this->opacity < 255)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t color = (JavaTemps(), index < 0 || index >= this->size
                        ?
                                javaRaw(this->outline)
                                :

                            javaRaw(this->fill));;
    

                        if(color < 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), javaHere(graphics)->setColor((-16777216 /*0xff000000*/) | color));
    

    int32_t dx = horizontal
                        ?
                                0
                                :

                            first +index;;
    

    int32_t dy = horizontal
                        ?
                                first +index
                                :

                            0;;
    
(JavaTemps(), javaHere(graphics)->drawLine(ax +dx, ay +dy, bx +dx, by +dy));
    
}

}


    auto GDPrimitiveDrawing::Stroke::javaFields() -> void{
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
}


    auto GDPrimitiveDrawing::over(int32_t foreground, int32_t background) -> int32_t{

    int32_t front = (JavaTemps(), foreground>> JavaUnsignedShift() >>24);;
    

    int32_t back = (JavaTemps(), (background>> JavaUnsignedShift() >>24) *(255 -front) /255);;
    

                        if(back == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return foreground;

                                    }
                                

    int32_t alpha = front +back;;
    

    int32_t result = alpha<<24;;
    



        
                        for (
    int32_t shift = 0;shift <= 16; shift += 8)
        {

    int32_t channel = (JavaTemps(), ((foreground>>javaDistance(shift)&255) *front +(background>>javaDistance(shift)&255) *back) /javaDivisor(alpha));;
    
(JavaTemps(), result |= channel<<javaDistance(shift));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}


    auto GDPrimitiveDrawing::paintStrokes(Graphics* graphics, BasicArrayList* list, int32_t start, int32_t x, int32_t y) -> int32_t{

    int32_t end = start;;
    

    int32_t left = Integer.MAX_VALUE;;
    

    int32_t top = Integer.MAX_VALUE;;
    

    int32_t right = Integer.MIN_VALUE;;
    

    int32_t bottom = Integer.MIN_VALUE;;
    

        while((JavaTemps(), end < javaHere(list)->size() && 
                                    (dynamic_cast<const Stroke*>(JavaTemps().keep(javaHere(list)->get(end))) != nullptr))
                                )
        {

    JavaFin<Stroke*> stroke = (JavaTemps(), javaFresh(javaCast<Stroke*>(JavaTemps().keep(javaHere(list)->get(end)))));;
    

                        if((JavaTemps(), stroke->rectangle_ || stroke->outlineAlpha < 255 || (stroke->opacity == 255 && this->clearBetweenFrames) || stroke->thickness > 0 || stroke->fill < 0))
                        
                                    {
                                    break;

                    

                                    }
                                

    int32_t radius = (JavaTemps(), stroke->circle
                        ?
                                javaRaw(stroke->size)
                                :

                            (stroke->size +1) /2);;
    

    int32_t bx = (JavaTemps(), stroke->circle
                        ?
                                javaRaw(stroke->x1)
                                :

                            javaRaw(stroke->x2));;
    

    int32_t by = (JavaTemps(), stroke->circle
                        ?
                                javaRaw(stroke->y1)
                                :

                            javaRaw(stroke->y2));;
    
(JavaTemps(), left= Math::min(left, JavaTemps().keep(x +Math::min(JavaTemps().keep(stroke->x1), bx) -radius)));
    
(JavaTemps(), right= Math::max(right, JavaTemps().keep(x +Math::max(JavaTemps().keep(stroke->x1), bx) +radius +1)));
    
(JavaTemps(), top= Math::min(top, JavaTemps().keep(y +Math::min(JavaTemps().keep(stroke->y1), by) -radius)));
    
(JavaTemps(), bottom= Math::max(bottom, JavaTemps().keep(y +Math::max(JavaTemps().keep(stroke->y1), by) +radius +1)));
    
end++;
    
}


                        if(end <= start +1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return start;

                                    }
                                
(JavaTemps(), left= Math::max(left, JavaTemps().keep(javaHere(graphics)->getClipX())));
    
(JavaTemps(), top= Math::max(top, JavaTemps().keep(javaHere(graphics)->getClipY())));
    
(JavaTemps(), right= Math::min(right, JavaTemps().keep(javaHere(graphics)->getClipX() +javaHere(graphics)->getClipWidth())));
    
(JavaTemps(), bottom= Math::min(bottom, JavaTemps().keep(javaHere(graphics)->getClipY() +javaHere(graphics)->getClipHeight())));
    

    int32_t width = right -left;;
    

    int32_t height = bottom -top;;
    

                        if(width <= 0 || height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return end;

                                    }
                                

                        if((JavaTemps(), this->composite.javaLength() < width *height))
                        
                                    {
                                    (JavaTemps(), this->composite= javaFresh(JavaArray<int32_t>(width *height)));
    

                                    }
                                
(JavaTemps(), Arrays::fill(javaRaw(this->composite), int32_t(0), width *height, int32_t(0)));
    



        
                        for (
    int32_t i = start;i < end; i++)
        {

    JavaFin<Stroke*> stroke = (JavaTemps(), javaFresh(javaCast<Stroke*>(JavaTemps().keep(javaHere(list)->get(i)))));;
    
(JavaTemps(), stroke->raster(javaRaw(this->composite), left, top, width, height, x, y));
    
}

(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->composite), int32_t(0), width, left, top, width, height, true));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return end;
}


GDPrimitiveDrawing::Band::Band(JavaBlank javaBlank) : Animation(javaBlank) {
            (void) javaBlank;
        }

        
GDPrimitiveDrawing::Band::Band(JavaArray<int32_t> x, JavaArray<int32_t> upper, JavaArray<int32_t> lower, GDPrimitiveDrawing* painter) : Band(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(x, upper, lower, painter));
        }
        
auto GDPrimitiveDrawing::Band::javaConstruct(JavaArray<int32_t> x, JavaArray<int32_t> upper, JavaArray<int32_t> lower, GDPrimitiveDrawing* painter) -> void
            {
        (JavaTemps(), JavaSuper<Animation>{this});
this->x= x;
    
this->upper= upper;
    
this->lower= lower;
    
(JavaTemps(), this->fill= javaFresh(javaHere(painter)->filled && javaHere(painter)->fillOpacity > 0
                        ?
                                javaRaw(javaHere(painter)->fill)
                                :

                             -1));
    
(JavaTemps(), this->outline= javaFresh(javaHere(painter)->outlineOpacity > 0
                        ?
                                javaRaw(javaHere(painter)->outline)
                                :

                             -1));
    
(JavaTemps(), this->thickness= javaFresh(javaHere(painter)->outlineSize));
    
}


    auto GDPrimitiveDrawing::Band::paintXY(Graphics* graphics, int32_t left, int32_t top) -> void{

                        if(this->fill >= 0)
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->setColor((-16777216 /*0xff000000*/) | this->fill));
    

    int32_t min = (JavaTemps(), javaHere(graphics)->getClipX() -left);;
    

    int32_t max = (JavaTemps(), min +javaHere(graphics)->getClipWidth());;
    



        
                        for (
    int32_t i = 1;(JavaTemps(), i < this->x.javaLength()); i++)
        {

    int32_t start = (JavaTemps(), this->x[i -1]);;
    

    int32_t width = (JavaTemps(), this->x[i] -start);;
    

    int32_t end = (JavaTemps(), Math::min(max, JavaTemps().keep(this->x[i])));;
    



        
                        for (
    int32_t column = (JavaTemps(), Math::max(min, start));column < end; column++)
        {

    double fraction = (JavaTemps(), (column -start) /javaDivisor(static_cast<double>(width)));;
    

    int32_t a = (JavaTemps(), this->upper[i -1] +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(fraction *(this->upper[i] -this->upper[i -1]))))));;
    

    int32_t b = (JavaTemps(), this->lower[i -1] +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(fraction *(this->lower[i] -this->lower[i -1]))))));;
    
(JavaTemps(), javaHere(graphics)->drawLine(left +column, top +a, left +column, top +b));
    
}

}


                                    }
                                

                        if(this->outline < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(graphics)->setColor((-16777216 /*0xff000000*/) | this->outline));
    



        
                        for (
    int32_t offset = 0;offset < this->thickness; offset++)
        {



        
                        for (
    int32_t i = 1;(JavaTemps(), i < this->x.javaLength()); i++)
        {
(JavaTemps(), javaHere(graphics)->drawLine(JavaTemps().keep(left +this->x[i -1]), JavaTemps().keep(top +this->upper[i -1] -offset), JavaTemps().keep(left +this->x[i]), JavaTemps().keep(top +this->upper[i] -offset)));
    
(JavaTemps(), javaHere(graphics)->drawLine(JavaTemps().keep(left +this->x[i -1]), JavaTemps().keep(top +this->lower[i -1] +offset), JavaTemps().keep(left +this->x[i]), JavaTemps().keep(top +this->lower[i] +offset)));
    
}


    int32_t last = (JavaTemps(), this->x.javaLength() -1);;
    
(JavaTemps(), javaHere(graphics)->drawLine(JavaTemps().keep(left +this->x[last] +offset), JavaTemps().keep(top +this->upper[last]), JavaTemps().keep(left +this->x[last] +offset), JavaTemps().keep(top +this->lower[last])));
    
}

}


    auto GDPrimitiveDrawing::drawBand(JavaArray<int32_t> x, JavaArray<int32_t> upper, JavaArray<int32_t> lower) -> void{

                        if((JavaTemps(), x.javaLength() < 2 || x.javaLength() != upper.javaLength() || x.javaLength() != lower.javaLength()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]))->add(JavaTemps().keep(JavaNew<Band>(x, upper, lower, this).get())));
    
}


    auto GDPrimitiveDrawing::clearShapes() -> void{
(JavaTemps(), javaHere(JavaTemps().keep(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]))->clear());
    
this->strokeIndex= this->nextStroke;
    
}


    auto GDPrimitiveDrawing::rectangle(int32_t x, int32_t y, int32_t x2, int32_t y2) -> void{
(JavaTemps(), this->draw(false, x, y, x2, y2, 1));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->strokes)->get(this->strokeIndex -2)))->rectangle_= true);
    
}


    auto GDPrimitiveDrawing::color(bool changeFill, int32_t value) -> void{

                        if(changeFill)
                        
                                    {
                                    this->fill= value;
    

                                    }
                                
                        else {
                            this->outline= value;
    

                        }
                            
}


    auto GDPrimitiveDrawing::draw(bool circle, int32_t x, int32_t y, int32_t endX, int32_t endY, int32_t size) -> void{

        while((JavaTemps(), javaHere(this->strokes)->size() <= this->strokeIndex))
        {
(JavaTemps(), javaHere(this->strokes)->add(JavaTemps().keep(JavaNew<Stroke>().get())));
    
}


    JavaFin<Stroke*> stroke = (JavaTemps(), javaFresh(javaHere(this->strokes)->get(javaRaw(this->strokeIndex))));;
    
this->strokeIndex += 2;
    
(JavaTemps(), stroke->circle= circle);
    
(JavaTemps(), stroke->rectangle_= false);
    
(JavaTemps(), stroke->outlineAlpha= this->outlineOpacity);
    
(JavaTemps(), stroke->x1= x);
    
(JavaTemps(), stroke->y1= y);
    
(JavaTemps(), stroke->x2= endX);
    
(JavaTemps(), stroke->y2= endY);
    
(JavaTemps(), stroke->size= javaFresh(Math::max(1, size)));
    
(JavaTemps(), stroke->fill= javaFresh(this->filled
                        ?
                                javaRaw(this->fill)
                                :

                             -1));
    
(JavaTemps(), stroke->opacity= this->fillOpacity);
    
(JavaTemps(), stroke->outline= this->outline);
    
(JavaTemps(), stroke->thickness= this->outlineSize);
    
(JavaTemps(), javaHere(JavaTemps().keep(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]))->add(javaRaw(stroke)));
    
}


    auto GDPrimitiveDrawing::nextFrame() -> void{

                        if(!this->clearBetweenFrames)
                        
                                    {
                                    (JavaTemps(), this->animationList= javaFresh(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->nextStroke ^= 1;
    
this->strokeIndex= this->nextStroke;
    
(JavaTemps(), this->animationList= javaFresh(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]));
    
(JavaTemps(), javaHere(this->circularIndexUtil)->next());
    
(JavaTemps(), javaHere(JavaTemps().keep(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]))->clear());
    
(JavaTemps(), javaHere(this->colorAnimationCacheList)->addAllList(javaRaw(this->colorAnimationInUseList)));
    
(JavaTemps(), javaHere(this->colorAnimationInUseList)->clear());
    
(JavaTemps(), javaHere(this->aRetangleFilledAnimationCacheList)->addAllList(javaRaw(this->aRetangleFilledAnimationInUseList)));
    
(JavaTemps(), javaHere(this->aRetangleFilledAnimationInUseList)->clear());
    
}


    auto GDPrimitiveDrawing::addFillColor(BasicColor* basicColor) -> void{

                        if((JavaTemps(), javaHere(this->colorAnimationCacheList)->size() == 0))
                        
                                    {
                                    
    JavaFin<Animation*> colorAnimation = (JavaTemps(), javaFresh(JavaNew<Animation>().get()));;
    
(JavaTemps(), colorAnimation->setBasicColorP(basicColor));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]))->add(javaRaw(colorAnimation)));
    
(JavaTemps(), javaHere(this->colorAnimationInUseList)->add(javaRaw(colorAnimation)));
    

                                    }
                                
                        else {
                            
    JavaFin<Animation*> colorAnimation = (JavaTemps(), javaFresh(javaCast<Animation*>(JavaTemps().keep(javaHere(this->colorAnimationCacheList)->removeAt(JavaTemps().keep(javaHere(this->colorAnimationCacheList)->size() -1))))));;
    
(JavaTemps(), colorAnimation->setBasicColorP(basicColor));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]))->add(javaRaw(colorAnimation)));
    
(JavaTemps(), javaHere(this->colorAnimationInUseList)->add(javaRaw(colorAnimation)));
    

                        }
                            
}


    auto GDPrimitiveDrawing::addFillRectangle(int32_t x, int32_t y, int32_t x2, int32_t y2) -> void{

                        if((JavaTemps(), javaHere(this->aRetangleFilledAnimationCacheList)->size() == 0))
                        
                                    {
                                    
    JavaFin<ARectangleFilledAnimation*> rectangleFilledAnimation = (JavaTemps(), javaFresh(JavaNew<ARectangleFilledAnimation>().get()));;
    
(JavaTemps(), rectangleFilledAnimation->x= x);
    
(JavaTemps(), rectangleFilledAnimation->y= y);
    
(JavaTemps(), rectangleFilledAnimation->setWidth(x2 -x));
    
(JavaTemps(), rectangleFilledAnimation->setHeight(y2 -y));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]))->add(javaRaw(rectangleFilledAnimation)));
    
(JavaTemps(), javaHere(this->aRetangleFilledAnimationInUseList)->add(javaRaw(rectangleFilledAnimation)));
    

                                    }
                                
                        else {
                            
    JavaFin<ARectangleFilledAnimation*> rectangleFilledAnimation = (JavaTemps(), javaFresh(javaCast<ARectangleFilledAnimation*>(JavaTemps().keep(javaHere(this->aRetangleFilledAnimationCacheList)->removeAt(JavaTemps().keep(javaHere(this->aRetangleFilledAnimationCacheList)->size() -1))))));;
    
(JavaTemps(), rectangleFilledAnimation->x= x);
    
(JavaTemps(), rectangleFilledAnimation->y= y);
    
(JavaTemps(), rectangleFilledAnimation->setWidth(x2 -x));
    
(JavaTemps(), rectangleFilledAnimation->setHeight(y2 -y));
    
(JavaTemps(), javaHere(JavaTemps().keep(this->animationListArray[javaHere(this->circularIndexUtil)->getIndex()]))->add(javaRaw(rectangleFilledAnimation)));
    
(JavaTemps(), javaHere(this->aRetangleFilledAnimationInUseList)->add(javaRaw(rectangleFilledAnimation)));
    

                        }
                            
}


    auto GDPrimitiveDrawing::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{

    JavaFin<BasicArrayList*> animationList = this->animationList;;
    

    int32_t size = (JavaTemps(), animationList->size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

                        if(
                                        (JavaTemps(), (dynamic_cast<const Stroke*>(JavaTemps().keep(animationList->get(index))) != nullptr))
                                    )
                        
                                    {
                                    
    int32_t end = (JavaTemps(), this->paintStrokes(graphics, javaRaw(animationList), index, x, y));;
    

                        if(end > index)
                        
                                    {
                                    index= end -1;
    


                        continue;
                    

                                    }
                                

                                    }
                                
(JavaTemps(), javaHere(JavaTemps().keep((javaCast<Animation*>(JavaTemps().keep(animationList->get(index))))))->paintXY(graphics, x, y));
    
}

}


    auto GDPrimitiveDrawing::paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z) -> void{

    JavaFin<BasicArrayList*> animationList = this->animationList;;
    

    int32_t size = (JavaTemps(), animationList->size());;
    

    JavaVar<Animation*> animation;;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), animation= javaFresh(javaCast<Animation*>(JavaTemps().keep(animationList->get(index)))));
    
(JavaTemps(), animation->paintThreedXYZ(graphics, x, y, z));
    
}

}


    auto GDPrimitiveDrawing::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->animationListArray= 
                                                {
                                                    JavaTemps().keep(JavaNew<BasicArrayListD>().get()),JavaTemps().keep(JavaNew<BasicArrayListD>().get()),JavaTemps().keep(JavaNew<BasicArrayListD>().get()),JavaTemps().keep(JavaNew<BasicArrayListD>().get()),JavaTemps().keep(JavaNew<BasicArrayListD>().get()),JavaTemps().keep(JavaNew<BasicArrayListD>().get()),JavaTemps().keep(JavaNew<BasicArrayListD>().get()),JavaTemps().keep(JavaNew<BasicArrayListD>().get()),JavaTemps().keep(JavaNew<BasicArrayListD>().get())
                                                });
    
(JavaTemps(), this->circularIndexUtil= javaFresh(CircularIndexUtil::createInstance(JavaTemps().keep(this->animationListArray.javaLength()))));
    
(JavaTemps(), this->colorAnimationInUseList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->colorAnimationCacheList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->aRetangleFilledAnimationInUseList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->aRetangleFilledAnimationCacheList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->animationList= javaFresh(this->animationListArray[this->animationListArray.javaLength() -1]));
    
(JavaTemps(), this->composite= javaFresh(JavaArray<int32_t>(0)));
    
this->fill= 0xffffff;
    
this->clearBetweenFrames= true;
    
(JavaTemps(), this->strokes= javaFresh(JavaNew<ArrayList<Stroke*>>().get()));
    
this->filled= true;
    
this->fillOpacity= 255;
    
this->outlineSize= 1;
    
this->outlineOpacity= 255;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_CPP
