
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDMarchingField.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/Arrays.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
// Inverse-square samples in scene space. Render and collision share the same threshold contour. 

GDMarchingField::GDMarchingField(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDMarchingField::EMPTY_owner() -> JavaVar<GDMarchingField*>& { static JavaOnce<JavaVar<GDMarchingField*>> value; return value.get([](JavaVar<GDMarchingField*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDMarchingField>(javaOrdered(int32_t(0)), int32_t(0), 1, 1).get())); }); }
/*final*/JavaFin<GDMarchingField*> GDMarchingField::EMPTY = std::move(GDMarchingField::EMPTY_owner());

    auto GDMarchingField::setFill(int32_t red, int32_t green, int32_t blue, int32_t alpha) -> void{
this->fill= (alpha<<24) | (red<<16) | (green<<8) | blue;
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(this->width_ *this->height_)));
    
this->dirty= true;
    
}


    auto GDMarchingField::fillOpacity() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->fill>> JavaUnsignedShift() >>24);
}


    auto GDMarchingField::setFillColor(int32_t color) -> void{

    int32_t next = (this->fill&(-16777216 /*0xff000000*/)) | (color&0xffffff);;
    

                        if(this->fill != next && this != GDMarchingField::EMPTY)
                        
                                    {
                                    this->fill= next;
    
this->dirty= true;
    

                                    }
                                
}


    auto GDMarchingField::setFillOpacity(int32_t opacity) -> void{

    int32_t next = (JavaTemps(), (this->fill&0xffffff) | (Math::max(int32_t(0), JavaTemps().keep(Math::min(255, opacity)))<<24));;
    

                        if(this->fill != next && this != GDMarchingField::EMPTY)
                        
                                    {
                                    this->fill= next;
    
this->dirty= true;
    

                                    }
                                
}


    auto GDMarchingField::threshold() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->threshold_;
}


    auto GDMarchingField::cellWidth() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->cellWidth_;
}


    auto GDMarchingField::cellHeight() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->cellHeight_;
}


    auto GDMarchingField::fillOutside() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->outside;
}


    auto GDMarchingField::setInterpolated(bool value) -> void{
this->interpolated= value;
    
}


    auto GDMarchingField::setThreshold(double threshold_) -> void{

                        if(this != GDMarchingField::EMPTY && this->threshold_ != threshold_)
                        
                                    {
                                    this->threshold_= threshold_;
    
this->dirty= true;
    
this->hitboxesDirty= true;
    

                                    }
                                
}


    auto GDMarchingField::setFillOutside(bool value) -> void{

                        if(this != GDMarchingField::EMPTY && this->outside != value)
                        
                                    {
                                    this->outside= value;
    
this->dirty= true;
    

                                    }
                                
}


    auto GDMarchingField::setCellSize(double width_, double height_) -> void{

                        if((JavaTemps(), this == GDMarchingField::EMPTY || width_ < 1 || height_ < 1 || Double.isNaN(width_) || Double.isNaN(height_)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(width_ != this->cellWidth_ || height_ != this->cellHeight_)
                        
                                    {
                                    this->cellWidth_= width_;
    
this->cellHeight_= height_;
    

                        if(this->interpolated)
                        
                                    {
                                    (JavaTemps(), this->clear());
    

                                    }
                                
this->dirty= true;
    
this->hitboxesDirty= true;
    

                                    }
                                
}


    auto GDMarchingField::valueAt(double x, double y) -> double{

    int32_t column = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep(x /javaDivisor(javaRaw(this->cellWidth_)))))));;
    

    int32_t row = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep(y /javaDivisor(javaRaw(this->cellHeight_)))))));;
    

                        if((JavaTemps(), row < 0 || column < 0 || row >= this->values.javaLength() || column >= this->values[0].javaLength()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if(!this->interpolated)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->values[row][column]);

                                    }
                                

                        if((JavaTemps(), row +1 >= this->rows() || column +1 >= this->columns()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

    double gridX = (JavaTemps(), x /javaDivisor(javaRaw(this->cellWidth_)));;
    

    double gridY = (JavaTemps(), y /javaDivisor(javaRaw(this->cellHeight_)));;
    

    double weighted = 0;;
    

    double total = 0;;
    



        
                        for (
    int32_t v = row;v <= row +1; v++)
        {



        
                        for (
    int32_t u = column;u <= column +1; u++)
        {

    double distance = (JavaTemps(), Math::hypot(u -gridX, v -gridY));;
    

                        if(distance == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->values[v][u]);

                                    }
                                
(JavaTemps(), weighted += this->values[v][u] /javaDivisor(distance));
    
(JavaTemps(), total += 1 /javaDivisor(distance));
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(weighted /javaDivisor(total));
}


    auto GDMarchingField::contains(double x, double y) -> bool{

                        if(this->interpolated && this->outside)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->valueAt(x, y))); return javaOrdered1 < this->threshold_; }());

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->valueAt(x, y))); return javaOrdered1 > this->threshold_; }());
}


    auto GDMarchingField::initializeTerritory(double border) -> void{

                        if(this == GDMarchingField::EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->territoryBorder= border;
    
(JavaTemps(), this->clear());
    
(JavaTemps(), this->stroke(int32_t(0), int32_t(0), javaRaw(this->width_), int32_t(0), border, 1.5, false));
    
(JavaTemps(), this->stroke(javaRaw(this->width_), int32_t(0), javaRaw(this->width_), javaRaw(this->height_), border, 1.5, false));
    
(JavaTemps(), this->stroke(javaRaw(this->width_), javaRaw(this->height_), int32_t(0), javaRaw(this->height_), border, 1.5, false));
    
(JavaTemps(), this->stroke(int32_t(0), javaRaw(this->height_), int32_t(0), int32_t(0), border, 1.5, false));
    
(JavaTemps(), this->draw());
    
(JavaTemps(), this->updateHitboxes());
    
}


    auto GDMarchingField::completion() -> int32_t{

    double start = this->territoryBorder *1.5;;
    

    double strideX = (this->width_ -2 *start) /9;;
    

    double strideY = (this->height_ -2 *start) /9;;
    

    int32_t count = 0;;
    



        
                        for (
    int32_t y = 0;y < 10; y++)
        {



        
                        for (
    int32_t x = 0;x < 10; x++)
        {

                        if((JavaTemps(), this->valueAt(start +x *strideX, start +y *strideY) > 1))
                        
                                    {
                                    count++;
    

                                    }
                                
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return count;
}


    auto GDMarchingField::visit(int32_t x, int32_t y, double threshold_, double fillValue, bool erase, int32_t count) -> int32_t{

                        if((JavaTemps(), x < 0 || x >= this->columns() || y < 0 || y >= this->rows()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return count;

                                    }
                                

    double old = (JavaTemps(), this->values[y][x]);;
    

                        if(old == fillValue || (erase
                        ?
                                old <= threshold_
                                :

                            old >= threshold_))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return count;

                                    }
                                
(JavaTemps(), this->values[y][x]= fillValue);
    
(JavaTemps(), this->floodQueue[count]= javaFresh(y *this->columns() +x));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return count +1;
}


    auto GDMarchingField::flood(double originX, double originY, double limit, double thickness, double cappingRatio, bool erase) -> void{

                        if(this == GDMarchingField::EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t columns = (JavaTemps(), this->columns());;
    

    int32_t rows = (JavaTemps(), this->rows());;
    

                        if((JavaTemps(), this->floodQueue.javaLength() < rows *columns))
                        
                                    {
                                    (JavaTemps(), this->floodQueue= javaFresh(JavaArray<int32_t>(rows *columns)));
    

                                    }
                                

    double radius = (JavaTemps(), thickness /javaDivisor(javaRaw(this->cellWidth_)));;
    

    double fillValue = (JavaTemps(), erase
                        ?
                                0
                                :

                            Math::max(limit, radius *radius *1024 *1024));;
    

    int32_t count = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(originX /javaDivisor(javaRaw(this->cellWidth_)))))))); return this->visit(std::move(javaOrdered1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(originY /javaDivisor(javaRaw(this->cellHeight_))))))), limit, fillValue, erase, int32_t(0)); }());;
    

                        if(count == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        
                        for (
    int32_t i = 0;i < count; i++)
        {

    int32_t x = (JavaTemps(), javaRemainder(JavaTemps().keep(this->floodQueue[i]), columns));;
    

    int32_t y = (JavaTemps(), this->floodQueue[i] /javaDivisor(columns));;
    
(JavaTemps(), count= this->visit(x -1, y, limit, fillValue, erase, count));
    
(JavaTemps(), count= this->visit(x +1, y, limit, fillValue, erase, count));
    
(JavaTemps(), count= this->visit(x, y -1, limit, fillValue, erase, count));
    
(JavaTemps(), count= this->visit(x, y +1, limit, fillValue, erase, count));
    
}


                        if(cappingRatio > 0 && thickness > 0)
                        
                                    {
                                    


        
                        for (
    int32_t i = 0;i < count; i++)
        {

    int32_t x = (JavaTemps(), javaRemainder(JavaTemps().keep(this->floodQueue[i]), columns));;
    

    int32_t y = (JavaTemps(), this->floodQueue[i] /javaDivisor(columns));;
    

                        if((JavaTemps(), (x > 0 && this->values[y][x -1] != fillValue) || (x +1 < columns && this->values[y][x +1] != fillValue) || (y > 0 && this->values[y -1][x] != fillValue) || (y +1 < rows && this->values[y +1][x] != fillValue)))
                        
                                    {
                                    (JavaTemps(), this->stroke(x *this->cellWidth_, y *this->cellHeight_, x *this->cellWidth_, y *this->cellHeight_, thickness, cappingRatio, erase));
    
(JavaTemps(), this->values[y][x]= fillValue);
    

                                    }
                                
}


                                    }
                                
this->dirty= true;
    
this->hitboxesDirty= true;
    
}


    auto GDMarchingField::width() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->width_;
}


    auto GDMarchingField::height() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->height_;
}


    auto GDMarchingField::columns() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->values[0].javaLength());
}


    auto GDMarchingField::rows() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->values.javaLength());
}


    auto GDMarchingField::setGridValue(int32_t column, int32_t row, double value) -> void{

                        if((JavaTemps(), this == GDMarchingField::EMPTY || column < 0 || row < 0 || column >= this->columns() || row >= this->rows()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->values[row][column] != value))
                        
                                    {
                                    (JavaTemps(), this->values[row][column]= value);
    
this->dirty= true;
    
this->hitboxesDirty= true;
    

                                    }
                                
}


    auto GDMarchingField::transform(double coefficient, double offset) -> void{

                        if(this == GDMarchingField::EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        for (JavaArray<double> row : javaRange([&] { return javaIterable(javaRaw(this->values)); }))
                            {



        
                        for (
    int32_t x = 0;(JavaTemps(), x < row.javaLength()); x++)
        {
(JavaTemps(), row[x]= javaFresh(coefficient == 0
                        ?
                                offset
                                :

                            coefficient *row[x] +offset));
    
}

}

this->dirty= true;
    
this->hitboxesDirty= true;
    
}


    auto GDMarchingField::clamp(double minimum, double maximum) -> void{

                        if(this == GDMarchingField::EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        for (JavaArray<double> row : javaRange([&] { return javaIterable(javaRaw(this->values)); }))
                            {



        
                        for (
    int32_t x = 0;(JavaTemps(), x < row.javaLength()); x++)
        {
(JavaTemps(), row[x]= javaFresh(Math::max(minimum, JavaTemps().keep(Math::min(maximum, JavaTemps().keep(row[x]))))));
    
}

}

this->dirty= true;
    
this->hitboxesDirty= true;
    
}


    auto GDMarchingField::combine(double old, double value, std::string operation) -> double{



        switch ((JavaTemps(), JavaString::switchIndex(operation, []() -> const JavaSwitchLabels& { static const JavaSwitchLabels labels{"Addition", "Subtraction", "Multiplication", "Minimum"}; return labels; }))) {
            case 0 /* Addition */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return old +value;
}
case 1 /* Subtraction */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return old -value;
}
case 2 /* Multiplication */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return old *value;
}
case 3 /* Minimum */: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::min(old, javaRaw(value)));;
}
default: {


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(old, javaRaw(value)));;
}

        }       
        
    
}


    auto GDMarchingField::hill(double centerX, double centerY, double height_, double radius, double opacity, double cappingRatio, std::string operation) -> void{

                        if(this == GDMarchingField::EMPTY || radius <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double peak = (JavaTemps(), Math::max(1, height_));;
    

    double scale = (JavaTemps(), Math::log(peak) *this->cellWidth_ *this->cellWidth_ /javaDivisor((radius *radius)));;
    

    double reach = radius *cappingRatio;;
    

    int32_t firstX = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep((centerX -reach) /javaDivisor(javaRaw(this->cellWidth_)))))))));;
    

    int32_t lastX = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->columns() -1)); return Math::min(std::move(javaOrdered1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep((centerX +reach) /javaDivisor(javaRaw(this->cellWidth_)))))))); }());;
    

    int32_t firstY = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep((centerY -reach) /javaDivisor(javaRaw(this->cellHeight_)))))))));;
    

    int32_t lastY = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->rows() -1)); return Math::min(std::move(javaOrdered1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep((centerY +reach) /javaDivisor(javaRaw(this->cellHeight_)))))))); }());;
    



        
                        for (
    int32_t y = firstY;y <= lastY; y++)
        {

    double dy = (JavaTemps(), y -centerY /javaDivisor(javaRaw(this->cellHeight_)));;
    



        
                        for (
    int32_t x = firstX;x <= lastX; x++)
        {

    double dx = (JavaTemps(), x -centerX /javaDivisor(javaRaw(this->cellWidth_)));;
    

    double distanceSquared = (JavaTemps(), Math::max(JavaTemps().keep(1.0 /javaDivisor((1024 *1024))), dx *dx +dy *dy));;
    

    double strength = (JavaTemps(), opacity *peak *Math::exp( -distanceSquared *scale));;
    
(JavaTemps(), this->setGridValue(x, y, JavaTemps().keep(GDMarchingField::combine(JavaTemps().keep(this->values[y][x]), strength, operation))));
    
}

}

}


    auto GDMarchingField::normal(double pointX, double pointY, int32_t component) -> double{

                        if(pointX < 0 || pointY < 0 || pointX > this->width_ || pointY > this->height_)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                

                        if((JavaTemps(), this->rows() < 3 || this->columns() < 3))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return component == 2
                        ?
                                1
                                :

                            0;;

                                    }
                                

    double gridX = (JavaTemps(), Math::max(1, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->columns() -2)); return Math::min(std::move(javaOrdered1), JavaTemps().keep(pointX /javaDivisor(javaRaw(this->cellWidth_)))); }())));;
    

    double gridY = (JavaTemps(), Math::max(1, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->rows() -2)); return Math::min(std::move(javaOrdered1), JavaTemps().keep(pointY /javaDivisor(javaRaw(this->cellHeight_)))); }())));;
    

    int32_t column = javaNumberCast<int32_t>(gridX);;
    

    int32_t row = javaNumberCast<int32_t>(gridY);;
    

    double nx = 0;;
    

    double ny = 0;;
    

    double nz = 0;;
    



        
                        for (
    int32_t y = row;(JavaTemps(), y <= Math::ceil(gridY)); y++)
        {



        
                        for (
    int32_t x = column;(JavaTemps(), x <= Math::ceil(gridX)); x++)
        {

    double z = (JavaTemps(), this->values[y][x]);;
    

    double left = (JavaTemps(), this->values[y][x -1] -z);;
    

    double right = (JavaTemps(), this->values[y][x +1] -z);;
    

    double top = (JavaTemps(), this->values[y -1][x] -z);;
    

    double bottom = (JavaTemps(), this->values[y +1][x] -z);;
    

    double l = (JavaTemps(), 1 /javaDivisor(JavaTemps().keep(Math::hypot(1, left))));;
    

    double r = (JavaTemps(), 1 /javaDivisor(JavaTemps().keep(Math::hypot(1, right))));;
    

    double t = (JavaTemps(), 1 /javaDivisor(JavaTemps().keep(Math::hypot(1, top))));;
    

    double b = (JavaTemps(), 1 /javaDivisor(JavaTemps().keep(Math::hypot(1, bottom))));;
    

    double distance = (JavaTemps(), Math::hypot(gridX -x, gridY -y));;
    

    double weight = (JavaTemps(), distance == 0
                        ?
                                1
                                :

                            1 /javaDivisor(distance));;
    
nx += (left *l -right *r) *(t +b) *weight;
    
ny += (top *t -bottom *b) *(l +r) *weight;
    
nz += (l +r) *(t +b) *weight;
    
}

}


    double length = (JavaTemps(), Math::sqrt(nx *nx +ny *ny +nz *nz));;
    

                        if(length == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return component == 2
                        ?
                                1
                                :

                            0;;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep((component == 0
                        ?
                                nx
                                :

                            (component == 1
                        ?
                                ny
                                :

                            nz)) /javaDivisor(length));
}


    auto GDMarchingField::merge(GDMarchingField* source, std::string operation) -> void{

                        if((JavaTemps(), this == GDMarchingField::EMPTY || (dynamic_cast<const void*>(javaRaw(source)) == dynamic_cast<const void*>(javaRaw(GDMarchingField::EMPTY)))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t rows = (JavaTemps(), Math::min(JavaTemps().keep(this->values.javaLength()), JavaTemps().keep(javaHere(source)->values.javaLength())));;
    

    int32_t columns = (JavaTemps(), Math::min(JavaTemps().keep(this->values[0].javaLength()), JavaTemps().keep(javaHere(source)->values[0].javaLength())));;
    



        
                        for (
    int32_t row = 0;row < rows; row++)
        {

    JavaArray<double> output = (JavaTemps(), this->values[row]);;
    

    JavaArray<double> input = (JavaTemps(), javaHere(source)->values[row]);;
    



        
                        for (
    int32_t column = 0;column < columns; column++)
        {

    double old = (JavaTemps(), output[column]);;
    

    double value = (JavaTemps(), input[column]);;
    
(JavaTemps(), output[column]= javaFresh(GDMarchingField::combine(old, javaRaw(value), operation)));
    

                        if((JavaTemps(), output[column] != old))
                        
                                    {
                                    this->dirty= true;
    
this->hitboxesDirty= true;
    

                                    }
                                
}

}

}


    auto GDMarchingField::clear() -> void{

    int32_t columns = (JavaTemps(), 1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(this->width_ /javaDivisor(javaRaw(this->cellWidth_)))))));;
    

    int32_t rows = (JavaTemps(), 1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(this->height_ /javaDivisor(javaRaw(this->cellHeight_)))))));;
    

                        if((JavaTemps(), this->values.javaLength() != rows || this->values[0].javaLength() != columns))
                        
                                    {
                                    (JavaTemps(), this->values= javaFresh(JavaArray<JavaArray<double>>(rows, JavaTemps().keep(JavaArray<double>(columns)))));
    

                                    }
                                
                        else {
                            
                        for (JavaArray<double> row : javaRange([&] { return javaIterable(javaRaw(this->values)); }))
                            {
(JavaTemps(), Arrays::fill(row, 0.0));
    
}


                        }
                            
this->dirty= true;
    
this->hitboxesDirty= true;
    
}


GDMarchingField::GDMarchingField(int32_t width_, int32_t height_, int32_t cellWidth_, int32_t cellHeight_) : GDMarchingField(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(width_, height_, cellWidth_, cellHeight_));
        }
        
auto GDMarchingField::javaConstruct(int32_t width_, int32_t height_, int32_t cellWidth_, int32_t cellHeight_) -> void
            {
        (JavaTemps(), this->javaFields());
this->width_= width_;
    
this->height_= height_;
    
(JavaTemps(), this->cellWidth_= javaFresh(Math::max(1, cellWidth_)));
    
(JavaTemps(), this->cellHeight_= javaFresh(Math::max(1, cellHeight_)));
    
(JavaTemps(), this->values= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(height_ /javaDivisor(javaRaw(this->cellHeight_)))))))); return JavaArray<JavaArray<double>>(std::move(javaOrdered1), JavaTemps().keep(JavaArray<double>(JavaTemps().keep(1 +javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(width_ /javaDivisor(javaRaw(this->cellWidth_)))))))))); }()));
    
}


    auto GDMarchingField::stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase) -> void{
(JavaTemps(), this->stroke(startX, startY, endX, endY, radius, cap, erase, false));
    
}


    auto GDMarchingField::stroke(double startX, double startY, double endX, double endY, double radius, double cap, bool erase, bool additive) -> void{

                        if(radius <= 0 || this == GDMarchingField::EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double dx = endX -startX;;
    

    double dy = endY -startY;;
    

    double length2 = dx *dx +dy *dy;;
    

    double r2 = radius *radius;;
    

    double reach = (JavaTemps(), cap <= 0
                        ?
                                javaRaw(Double.POSITIVE_INFINITY)
                                :

                            cap *radius);;
    

    int32_t firstX = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep((Math::min(startX, endX) -reach) /javaDivisor(javaRaw(this->cellWidth_)))))))));;
    

    int32_t lastX = (JavaTemps(), Math::min(JavaTemps().keep(this->values[0].javaLength() -1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep((Math::max(startX, endX) +reach) /javaDivisor(javaRaw(this->cellWidth_)))))))));;
    

    int32_t firstY = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep((Math::min(startY, endY) -reach) /javaDivisor(javaRaw(this->cellHeight_)))))))));;
    

    int32_t lastY = (JavaTemps(), Math::min(JavaTemps().keep(this->values.javaLength() -1), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep((Math::max(startY, endY) +reach) /javaDivisor(javaRaw(this->cellHeight_)))))))));;
    



        
                        for (
    int32_t row = firstY;row <= lastY; row++)
        {

    double y = row *this->cellHeight_ -startY;;
    



        
                        for (
    int32_t col = firstX;col <= lastX; col++)
        {

    double x = col *this->cellWidth_ -startX;;
    

    double t = (JavaTemps(), length2 == 0
                        ?
                                0
                                :

                            Math::max(int32_t(0), JavaTemps().keep(Math::min(1, JavaTemps().keep((x *dx +y *dy) /javaDivisor(length2))))));;
    

    double a = x -t *dx;;
    

    double b = y -t *dy;;
    

    double d2 = a *a +b *b;;
    

                        if(cap > 0 && d2 > cap *cap *r2)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double old = (JavaTemps(), this->values[row][col]);;
    

    double strength = (JavaTemps(), r2 /javaDivisor(JavaTemps().keep(Math::max(d2, 0.000001))));;
    

    double value = (JavaTemps(), erase
                        ?
                                Math::min(old, JavaTemps().keep(d2 /javaDivisor(r2)))
                                :

                            (additive
                        ?
                                old +strength
                                :

                            Math::max(old, strength)));;
    

                        if(old != value)
                        
                                    {
                                    (JavaTemps(), this->values[row][col]= value);
    
this->dirty= true;
    
this->hitboxesDirty= true;
    

                                    }
                                
}

}

}


    auto GDMarchingField::spans(bool vertical) -> JavaArray<int32_t>{

    int32_t across = (JavaTemps(), vertical
                        ?
                                javaRaw(this->height_)
                                :

                            javaRaw(this->width_));;
    

    int32_t along = (JavaTemps(), vertical
                        ?
                                javaRaw(this->width_)
                                :

                            javaRaw(this->height_));;
    

    double step = (JavaTemps(), vertical
                        ?
                                javaRaw(this->cellHeight_)
                                :

                            javaRaw(this->cellWidth_));;
    

    double stride = (JavaTemps(), vertical
                        ?
                                javaRaw(this->cellWidth_)
                                :

                            javaRaw(this->cellHeight_));;
    

    int32_t axis = vertical
                        ?
                                1
                                :

                            0;;
    

    int32_t cells = (JavaTemps(), (vertical
                        ?
                                this->values.javaLength()
                                :

                            this->values[0].javaLength()) -1);;
    

    int32_t strips = (JavaTemps(), (vertical
                        ?
                                this->values[0].javaLength()
                                :

                            this->values.javaLength()) -1);;
    

    bool inverse = !vertical && this->outside;;
    

    JavaArray<int32_t> result = (JavaTemps(), JavaArray<int32_t>(128));;
    

    int32_t size = 0;;
    



        
                        for (
    int32_t offset = 0;offset < along; offset += 2)
        {

    int32_t index = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep((offset /javaDivisor(stride)))));;
    

                        if(index >= strips)
                        
                                    {
                                    break;

                    

                                    }
                                

    double fraction = (JavaTemps(), Math::min(1, JavaTemps().keep((javaRemainder(offset, stride) +0.5) /javaDivisor(stride))));;
    

    int32_t start =  -1;;
    

    double previous = 0;;
    

    bool wasInside = false;;
    



        
                        for (
    int32_t i = 0;i <= cells; i++)
        {

    double lo = (JavaTemps(), vertical
                        ?
                                javaRaw(this->values[i][index])
                                :

                            javaRaw(this->values[index][i]));;
    

    double hi = (JavaTemps(), vertical
                        ?
                                javaRaw(this->values[i][index +1])
                                :

                            javaRaw(this->values[index +1][i]));;
    

    double value = lo +(hi -lo) *fraction;;
    

    bool inside = inverse != (value >= this->threshold_);;
    

                        if(inside != wasInside || (inside && i == cells))
                        
                                    {
                                    
    int32_t edge= 0;;
    

                        if(inside && wasInside)
                        
                                    {
                                    edge= across;
    

                                    }
                                
                             else 
                        if(i == 0)
                        
                                    {
                                    edge= 0;
    

                                    }
                                
                        else {
                            (JavaTemps(), edge= Math::min(across, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep((i -1 +(this->threshold_ -previous) /javaDivisor((value -previous))) *step)))))));
    

                        }
                            

                        if(inside && !wasInside)
                        
                                    {
                                    start= edge;
    

                                    }
                                
wasInside= inside;
    

                        if(!inside || i == cells)
                        
                                    {
                                    
                        if((JavaTemps(), size +4 > result.javaLength()))
                        
                                    {
                                    (JavaTemps(), result= Arrays::copyOf(result, JavaTemps().keep(result.javaLength() *2)));
    

                                    }
                                

    int32_t end = inside
                        ?
                                across
                                :

                            edge;;
    

    int32_t thickness = (JavaTemps(), Math::min(2, along -offset));;
    

                        if(end == start)
                        
                                    {
                                    previous= value;
    


                        continue;
                    

                                    }
                                

                        if((JavaTemps(), size >= 4 && result[size -4 +axis] == start && result[size -2 +axis] == end -start && result[size -3 -axis] +result[size -1 -axis] == offset))
                        
                                    {
                                    (JavaTemps(), result[size -1 -axis] += javaAddend(javaAdded(thickness)));
    
previous= value;
    


                        continue;
                    

                                    }
                                
(JavaTemps(), result[size++]= vertical
                        ?
                                offset
                                :

                            start);
    
(JavaTemps(), result[size++]= vertical
                        ?
                                start
                                :

                            offset);
    
(JavaTemps(), result[size++]= vertical
                        ?
                                thickness
                                :

                            end -start);
    
(JavaTemps(), result[size++]= vertical
                        ?
                                end -start
                                :

                            thickness);
    

                                    }
                                

                                    }
                                
previous= value;
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Arrays::copyOf(result, size));;
}


    auto GDMarchingField::draw() -> void{

                        if(this->dirty)
                        
                                    {
                                    (JavaTemps(), this->runs= javaFresh(this->spans(false)));
    

                        if((JavaTemps(), this->pixels.javaLength() > 0))
                        
                                    {
                                    (JavaTemps(), Arrays::fill(javaRaw(this->pixels), int32_t(0)));
    
this->firstRow= this->height_;
    
this->lastRow= 0;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->runs.javaLength()); i += 4)
        {

    int32_t top = (JavaTemps(), this->runs[i +1]);;
    

    int32_t bottom = (JavaTemps(), top +this->runs[i +3]);;
    
(JavaTemps(), this->firstRow= javaFresh(Math::min(javaRaw(this->firstRow), top)));
    
(JavaTemps(), this->lastRow= javaFresh(Math::max(javaRaw(this->lastRow), bottom)));
    



        
                        for (
    int32_t y = top;y < bottom; y++)
        {

    int32_t start = (JavaTemps(), this->width_ *y +this->runs[i]);;
    
(JavaTemps(), Arrays::fill(javaRaw(this->pixels), start, JavaTemps().keep(start +this->runs[i +2]), javaRaw(this->fill)));
    
}

}


                                    }
                                
this->dirty= false;
    

                                    }
                                
}


    auto GDMarchingField::updateHitboxes() -> void{

                        if(this->hitboxesDirty)
                        
                                    {
                                    (JavaTemps(), this->bounds= javaFresh(this->spans(true)));
    
this->hitboxesDirty= false;
    

                                    }
                                
}


    auto GDMarchingField::hitboxes() -> JavaArray<int32_t>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->bounds;
}


    auto GDMarchingField::paintFill(Graphics* graphics) -> void{

                        if(this->lastRow > this->firstRow)
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), this->firstRow *this->width_, javaRaw(this->width_), int32_t(0), javaRaw(this->firstRow), javaRaw(this->width_), this->lastRow -this->firstRow, true));
    

                                    }
                                
}


    auto GDMarchingField::paint(Graphics* graphics, GDWorldImage* image, int32_t x, int32_t y) -> void{

    JavaArray<int32_t> spans = this->runs;;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < spans.javaLength()); i += 4)
        {
(JavaTemps(), javaHere(image)->region(graphics, x, y, JavaTemps().keep(spans[i]), JavaTemps().keep(spans[i +1]), JavaTemps().keep(spans[i +2]), JavaTemps().keep(spans[i +3])));
    
}

}


    auto GDMarchingField::javaFields() -> void{
this->threshold_= 1;
    
this->territoryBorder= 19;
    
(JavaTemps(), this->runs= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->bounds= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->floodQueue= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDMARCHINGFIELD_CPP
