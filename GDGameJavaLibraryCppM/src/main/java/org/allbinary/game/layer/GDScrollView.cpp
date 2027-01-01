
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDScrollView.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
// A vertical ScrollableText surface with a fixed track and a draggable thumb. 

GDScrollView::GDScrollView(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDScrollView::EMPTY_owner() -> JavaVar<GDScrollView*>& { static JavaOnce<JavaVar<GDScrollView*>> value; return value.get([](JavaVar<GDScrollView*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDScrollView>().get())); }); }
/*final*/JavaFin<GDScrollView*> GDScrollView::EMPTY = std::move(GDScrollView::EMPTY_owner());

GDScrollView::GDScrollView() : GDScrollView(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDScrollView::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


GDScrollView::GDScrollView(std::string asset, int32_t width, int32_t height, int32_t track, int32_t thumb) : GDScrollView(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(asset, width, height, track, thumb));
        }
        
auto GDScrollView::javaConstruct(std::string asset, int32_t width, int32_t height, int32_t track, int32_t thumb) -> void
            {
        (JavaTemps(), this->javaFields());

    JavaFin<Image*> atlas = (JavaTemps(), javaFresh(GDWorldImage::load(asset)));;
    
this->width= width;
    
this->height= height;
    
this->track= track;
    
this->thumb= thumb;
    
(JavaTemps(), this->stride= javaFresh(atlas->getWidth()));
    
(JavaTemps(), this->limit= javaFresh(atlas->getHeight() -height));
    

                        if(this->limit < 0 || this->stride < width +track || thumb > height)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(asset));

                                    }
                                
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(JavaTemps().keep(this->stride *atlas->getHeight()))));
    
(JavaTemps(), this->view= javaFresh(JavaArray<int32_t>(width *height)));
    
(JavaTemps(), atlas->getRGB(javaRaw(this->pixels), int32_t(0), javaRaw(this->stride), int32_t(0), int32_t(0), javaRaw(this->stride), JavaTemps().keep(atlas->getHeight())));
    
}


    auto GDScrollView::position() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->offset;
}


    auto GDScrollView::range() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->limit;
}


    auto GDScrollView::thumbY(int32_t position) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->limit == 0
                        ?
                                0
                                :

                            Math::round(JavaTemps().keep(static_cast<float>(position) *(this->height -this->thumb) /javaDivisor(javaRaw(this->limit)))));;
}


    auto GDScrollView::drag(int32_t id, int32_t x, int32_t y, int32_t currentY, bool released) -> void{

                        if(this->limit == 0 || x < 0 || y < 0 || x >= this->width || y >= this->height)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->pointer ==  -1)
                        
                                    {
                                    this->pointer= id;
    
this->initial= this->offset;
    
this->start= y;
    
this->thumbDrag= this->track > 0 && x >= this->width -this->track;
    

    int32_t top = (JavaTemps(), this->thumbY(javaRaw(this->offset)));;
    
this->page= this->thumbDrag && (y < top || y >= top +this->thumb);
    

                                    }
                                

                        if(this->pointer != id)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(this->page)
                        
                                    {
                                    
                        if(released)
                        
                                    {
                                    (JavaTemps(), this->offset= javaFresh(currentY < this->thumbY(javaRaw(this->initial))
                        ?
                                0
                                :

                            javaRaw(this->limit)));
    

                                    }
                                

                                    }
                                
                        else {
                            
    int32_t delta = currentY -this->start;;
    

    int32_t change = (JavaTemps(), this->thumbDrag
                        ?
                                Math::round(JavaTemps().keep(static_cast<float>(delta) *this->limit /javaDivisor(JavaTemps().keep(Math::max(1, this->height -this->thumb)))))
                                :

                             -delta);;
    
(JavaTemps(), this->offset= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(javaRaw(this->limit), this->initial +change)))));
    

                        }
                            

                        if(released)
                        
                                    {
                                    this->pointer=  -1;
    

                                    }
                                
}


    auto GDScrollView::end() -> void{
this->pointer=  -1;
    
}


    auto GDScrollView::paint(Graphics* graphics, int32_t x, int32_t y) -> void{

    int32_t position = this->offset;;
    

    int32_t top = (JavaTemps(), this->thumbY(position));;
    

    int32_t textWidth = this->width -this->track;;
    



        
                        for (
    int32_t row = 0;row < this->height; row++)
        {

    int32_t dest = row *this->width;;
    
(JavaTemps(), System.arraycopy(javaRaw(this->pixels), (position +row) *this->stride, javaRaw(this->view), dest, textWidth));
    

                        if(this->track == 0)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), System.arraycopy(javaRaw(this->pixels), row *this->stride +textWidth, javaRaw(this->view), dest +textWidth, javaRaw(this->track)));
    

                        if(row >= top && row < top +this->thumb)
                        
                                    {
                                    
    int32_t start = (row -top) *this->stride +this->width;;
    



        
                        for (
    int32_t col = 0;col < this->track; col++)
        {

    int32_t color = (JavaTemps(), this->pixels[start +col]);;
    

                        if((JavaTemps(), (color>> JavaUnsignedShift() >>24) > 127))
                        
                                    {
                                    (JavaTemps(), this->view[dest +textWidth +col]= color);
    

                                    }
                                
}


                                    }
                                
}

(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->view), int32_t(0), javaRaw(this->width), x, y, javaRaw(this->width), javaRaw(this->height), true));
    
}


    auto GDScrollView::javaFields() -> void{
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->view= javaFresh(JavaArray<int32_t>(0)));
    
this->pointer=  -1;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_CPP
