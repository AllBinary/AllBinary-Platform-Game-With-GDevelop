
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDFieldPath.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Arrays.h>

      
#include <org/allbinary/game/layer/GDGameLayer.h>

      
#include <org/allbinary/game/layer/GDMarchingField.h>

      
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 

GDFieldPath::GDFieldPath(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDFieldPath::GDFieldPath(double width, double height, double minimumLength) : GDFieldPath(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(width, height, minimumLength));
        }
        
auto GDFieldPath::javaConstruct(double width, double height, double minimumLength) -> void
            {
        (JavaTemps(), this->javaFields());
(JavaTemps(), this->width= javaFresh(Math::max(1, width)));
    
(JavaTemps(), this->height= javaFresh(Math::max(1, height)));
    
this->minimumLength= minimumLength;
    
}


    auto GDFieldPath::append(double x, double y) -> void{

                        if((JavaTemps(), this->count == this->x.javaLength()))
                        
                                    {
                                    (JavaTemps(), this->x= javaFresh(Arrays::copyOf(javaRaw(this->x), this->count *2)));
    
(JavaTemps(), this->y= javaFresh(Arrays::copyOf(javaRaw(this->y), this->count *2)));
    

                                    }
                                

                        if(this->count > 0)
                        
                                    {
                                    (JavaTemps(), this->length += Math::hypot(JavaTemps().keep(this->x[this->count -1] -x), JavaTemps().keep(this->y[this->count -1] -y)));
    

                                    }
                                
(JavaTemps(), this->x[this->count]= x);
    
(JavaTemps(), this->y[this->count]= y);
    
this->count++;
    
}


    auto GDFieldPath::reset(bool down, double x, double y) -> void{
this->start= false;
    
this->vertex= false;
    
this->done= false;
    
this->drawing= down;
    
this->count= 0;
    
this->length= 0;
    

                        if(down)
                        
                                    {
                                    (JavaTemps(), this->append(x, y));
    

                                    }
                                
}


    auto GDFieldPath::step(int64_t frame, bool down, double x, double y) -> bool{

                        if(this->frame == frame)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
this->frame= frame;
    
this->start= false;
    
this->vertex= false;
    
this->done= false;
    

                        if(!this->drawing && down)
                        
                                    {
                                    (JavaTemps(), this->reset(true, x, y));
    
this->start= true;
    

                                    }
                                
                             else 
                        if(this->drawing)
                        
                                    {
                                    
    int32_t last = this->count -1;;
    

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::floor(JavaTemps().keep(x /javaDivisor(javaRaw(this->width)))))); return javaOrdered1 != Math::floor(JavaTemps().keep(this->x[last] /javaDivisor(javaRaw(this->width)))); }() || [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::floor(JavaTemps().keep(y /javaDivisor(javaRaw(this->height)))))); return javaOrdered1 != Math::floor(JavaTemps().keep(this->y[last] /javaDivisor(javaRaw(this->height)))); }()))
                        
                                    {
                                    (JavaTemps(), this->append(x, y));
    
this->vertex= true;
    

                                    }
                                

                        if(!down)
                        
                                    {
                                    this->drawing= false;
    
this->done= this->length >= this->minimumLength;
    
this->vertex= false;
    

                                    }
                                

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDFieldPath::condition(std::string type) -> bool{

                        if((JavaTemps(), JavaString::endsWith(type, "::PathIsStarted")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->start;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(type, "::VertexIsAdded")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->vertex;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(type, "::PathIsDone")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->done;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(type, "::IsDrawingPath")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->drawing;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(type, "::PathIsLongEnough")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->length >= this->minimumLength;

                                    }
                                

                        if((JavaTemps(), JavaString::endsWith(type, "::HasIntersection")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->crossed());;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDFieldPath::crossed() -> bool{

    int32_t last = this->count -1;;
    

                        if(last < 3)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    double ax = (JavaTemps(), this->x[last -1]);;
    

    double ay = (JavaTemps(), this->y[last -1]);;
    

    double dx = (JavaTemps(), this->x[last] -ax);;
    

    double dy = (JavaTemps(), this->y[last] -ay);;
    



        
                        for (
    int32_t i = 1;i < last -1; i++)
        {

    double ex = (JavaTemps(), this->x[i] -this->x[i -1]);;
    

    double ey = (JavaTemps(), this->y[i] -this->y[i -1]);;
    

    double divisor = dx *ey -dy *ex;;
    

                        if(divisor == 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double ux = (JavaTemps(), this->x[i -1] -ax);;
    

    double uy = (JavaTemps(), this->y[i -1] -ay);;
    

    double t = (JavaTemps(), (ux *ey -uy *ex) /javaDivisor(divisor));;
    

    double u = (JavaTemps(), (ux *dy -uy *dx) /javaDivisor(divisor));;
    

                        if(t >= 0 && t <= 1 && u >= 0 && u <= 1)
                        
                                    {
                                    this->hitX= ax +t *dx;
    
this->hitY= ay +t *dy;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDFieldPath::intersects(GDMarchingField* field, double x, double y) -> bool{



        
                        for (
    int32_t i = 0;i <= this->count; i++)
        {

    double px = (JavaTemps(), i == this->count
                        ?
                                x
                                :

                            javaRaw(this->x[i]));;
    

    double py = (JavaTemps(), i == this->count
                        ?
                                y
                                :

                            javaRaw(this->y[i]));;
    

                        if((JavaTemps(), javaHere(field)->contains(px, py)))
                        
                                    {
                                    this->hitX= px;
    
this->hitY= py;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDFieldPath::deposit(GDMarchingField* field) -> void{



        
                        for (
    int32_t i = 1;i < this->count; i++)
        {
(JavaTemps(), javaHere(field)->stroke(JavaTemps().keep(this->x[i -1]), JavaTemps().keep(this->y[i -1]), JavaTemps().keep(this->x[i]), JavaTemps().keep(this->y[i]), 10, 1.5, false));
    
}

}


    auto GDFieldPath::display(GDGameLayer* layer, double x, double y) -> void{

                        if((JavaTemps(), !((dynamic_cast<const GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<GDPrimitiveDrawing*> painter = (JavaTemps(), javaFresh(javaCast<GDPrimitiveDrawing*>(JavaTemps().keep(javaHere(layer)->primitiveDrawing))));;
    
(JavaTemps(), painter->clearShapes());
    

                        if(!this->drawing)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        
                        for (
    int32_t i = 1;i <= this->count; i++)
        {

    double px = (JavaTemps(), i == this->count
                        ?
                                x
                                :

                            javaRaw(this->x[i]));;
    

    double py = (JavaTemps(), i == this->count
                        ?
                                y
                                :

                            javaRaw(this->y[i]));;
    
(JavaTemps(), painter->draw(false, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->x[i -1])) -javaHere(layer)->getXP()), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(this->y[i -1])) -javaHere(layer)->getYP()), JavaTemps().keep(javaNumberCast<int32_t>(px) -javaHere(layer)->getXP()), JavaTemps().keep(javaNumberCast<int32_t>(py) -javaHere(layer)->getYP()), 4));
    
}

}


    auto GDFieldPath::javaFields() -> void{
(JavaTemps(), this->x= javaFresh(JavaArray<double>(32)));
    
(JavaTemps(), this->y= javaFresh(JavaArray<double>(32)));
    
this->frame=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_CPP
