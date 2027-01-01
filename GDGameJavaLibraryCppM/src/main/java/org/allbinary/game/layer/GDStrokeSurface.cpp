
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDStrokeSurface.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Arrays.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 

GDStrokeSurface::GDStrokeSurface(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDStrokeSurface::EMPTY_owner() -> JavaVar<GDStrokeSurface*>& { static JavaOnce<JavaVar<GDStrokeSurface*>> value; return value.get([](JavaVar<GDStrokeSurface*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDStrokeSurface>(javaOrdered(int32_t(0)), int32_t(0)).get())); }); }
/*final*/JavaFin<GDStrokeSurface*> GDStrokeSurface::EMPTY = std::move(GDStrokeSurface::EMPTY_owner());

GDStrokeSurface::GDStrokeSurface(int32_t width, int32_t height) : GDStrokeSurface(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(width, height));
        }
        
auto GDStrokeSurface::javaConstruct(int32_t width, int32_t height) -> void
            {
        (JavaTemps(), this->javaFields());
this->stride= width;
    
this->rows= height;
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(width *height)));
    
this->left_= width;
    
this->top_= height;
    
}


    auto GDStrokeSurface::width() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), this->right -this->left_));;
}


    auto GDStrokeSurface::height() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), this->bottom -this->top_));;
}


    auto GDStrokeSurface::left() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->left_;
}


    auto GDStrokeSurface::top() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->top_;
}


    auto GDStrokeSurface::setColor(int32_t rgb) -> void{

                        if(this != GDStrokeSurface::EMPTY)
                        
                                    {
                                    this->color= (-16777216 /*0xff000000*/) | rgb;
    

                                    }
                                
}


    auto GDStrokeSurface::clear() -> void{

                        if((JavaTemps(), this->width() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                



        
                        for (
    int32_t y = this->top_;y < this->bottom; y++)
        {
(JavaTemps(), Arrays::fill(javaRaw(this->pixels), y *this->stride +this->left_, y *this->stride +this->right, int32_t(0)));
    
}

this->left_= this->stride;
    
this->right= 0;
    
this->top_= this->rows;
    
this->bottom= 0;
    
}


    auto GDStrokeSurface::stroke(double x1, double y1, double x2, double y2, double diameter) -> void{

                        if(diameter <= 0 || this == GDStrokeSurface::EMPTY)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double radius = (JavaTemps(), Math::max(0.5, diameter /2));;
    

    int32_t minX = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep(Math::min(x1, x2) -radius)))))));;
    

    int32_t minY = (JavaTemps(), Math::max(int32_t(0), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::floor(JavaTemps().keep(Math::min(y1, y2) -radius)))))));;
    

    int32_t maxX = (JavaTemps(), Math::min(this->stride -1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(Math::max(x1, x2) +radius)))))));;
    

    int32_t maxY = (JavaTemps(), Math::min(this->rows -1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::ceil(JavaTemps().keep(Math::max(y1, y2) +radius)))))));;
    

    double dx = x2 -x1;;
    

    double dy = y2 -y1;;
    

    double squared = dx *dx +dy *dy;;
    



        
                        for (
    int32_t y = minY;y <= maxY; y++)
        {



        
                        for (
    int32_t x = minX;x <= maxX; x++)
        {

    double t = (JavaTemps(), squared == 0
                        ?
                                0
                                :

                            Math::max(int32_t(0), JavaTemps().keep(Math::min(1, JavaTemps().keep(((x -x1) *dx +(y -y1) *dy) /javaDivisor(squared))))));;
    

    double rx = x -x1 -t *dx;;
    

    double ry = y -y1 -t *dy;;
    

                        if(rx *rx +ry *ry <= radius *radius)
                        
                                    {
                                    (JavaTemps(), this->pixels[y *this->stride +x]= this->color);
    
(JavaTemps(), this->left_= javaFresh(Math::min(javaRaw(this->left_), x)));
    
(JavaTemps(), this->top_= javaFresh(Math::min(javaRaw(this->top_), y)));
    
(JavaTemps(), this->right= javaFresh(Math::max(javaRaw(this->right), x +1)));
    
(JavaTemps(), this->bottom= javaFresh(Math::max(javaRaw(this->bottom), y +1)));
    

                                    }
                                
}

}

}


    auto GDStrokeSurface::pixel(int32_t x, int32_t y) -> int32_t{

                        if(x < this->left_ || x >= this->right || y < this->top_ || y >= this->bottom)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->pixels[y *this->stride +x]);
}


    auto GDStrokeSurface::snapshot() -> GDStrokeSurface*{

                        if((JavaTemps(), this->width() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDStrokeSurface::EMPTY;

                                    }
                                

    JavaFin<GDStrokeSurface*> image = (JavaTemps(), javaFresh(JavaNew<GDStrokeSurface>(JavaTemps().keep(this->width()), JavaTemps().keep(this->height())).get()));;
    
(JavaTemps(), image->left_= 0);
    
(JavaTemps(), image->top_= 0);
    
(JavaTemps(), image->right= javaFresh(image->stride));
    
(JavaTemps(), image->bottom= javaFresh(image->rows));
    



        
                        for (
    int32_t row = 0;(JavaTemps(), row < image->rows); row++)
        {
(JavaTemps(), System.arraycopy(javaRaw(this->pixels), (row +this->top_) *this->stride +this->left_, JavaTemps().keep(image->pixels), JavaTemps().keep(row *image->stride), JavaTemps().keep(image->stride)));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(image);
}


    auto GDStrokeSurface::paint(Graphics* graphics, int32_t x, int32_t y) -> void{

                        if((JavaTemps(), this->width() > 0 && this->height() > 0))
                        
                                    {
                                    (JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), this->top_ *this->stride +this->left_, javaRaw(this->stride), x +this->left_, y +this->top_, JavaTemps().keep(this->width()), JavaTemps().keep(this->height()), true));
    

                                    }
                                
}


    auto GDStrokeSurface::javaFields() -> void{
this->color= (-16777216 /*0xff000000*/);
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_CPP
