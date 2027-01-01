
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDMutableGrid.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/Arrays.h>

      
#include <javax/microedition/lcdui/Image.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
// One editable square-tile layer, with shared visual and platform state. 

GDMutableGrid::GDMutableGrid(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDMutableGrid::EMPTY_owner() -> JavaVar<GDMutableGrid*>& { static JavaOnce<JavaVar<GDMutableGrid*>> value; return value.get([](JavaVar<GDMutableGrid*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDMutableGrid>().get())); }); }
/*final*/JavaFin<GDMutableGrid*> GDMutableGrid::EMPTY = std::move(GDMutableGrid::EMPTY_owner());

GDMutableGrid::GDMutableGrid() : GDMutableGrid(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDMutableGrid::javaConstruct() -> void
            {
        (JavaTemps(), this->javaFields());
}


GDMutableGrid::GDMutableGrid(GDGameLayer* map, std::string resource, int32_t columns, int32_t rows, int32_t size, std::string cells, std::string collision) : GDMutableGrid(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(map, resource, columns, rows, size, cells, collision));
        }
        
auto GDMutableGrid::javaConstruct(GDGameLayer* map, std::string resource, int32_t columns, int32_t rows, int32_t size, std::string cells, std::string collision) -> void
            {
        (JavaTemps(), this->javaFields());
this->columns= columns;
    
this->rows= rows;
    
this->size= size;
    

    JavaFin<Image*> image = (JavaTemps(), javaFresh(GDWorldImage::load(resource)));;
    
(JavaTemps(), this->stride= javaFresh(image->getWidth()));
    
(JavaTemps(), this->source= javaFresh(JavaArray<int32_t>(JavaTemps().keep(this->stride *image->getHeight()))));
    
(JavaTemps(), image->getRGB(javaRaw(this->source), int32_t(0), javaRaw(this->stride), int32_t(0), int32_t(0), javaRaw(this->stride), JavaTemps().keep(image->getHeight())));
    
(JavaTemps(), this->solid= javaFresh(JavaArray<bool>(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->stride /javaDivisor(size))); return javaOrdered1 *(image->getHeight() /javaDivisor(size)); }()))));
    

                        for (std::string token : javaRange([&] { return javaIterable(JavaTemps().keep(JavaString::split(collision, ","))); }))
                            {

                        if((JavaTemps(), !JavaString::isEmpty(JavaTemps().keep(JavaString::trim(token)))))
                        
                                    {
                                    (JavaTemps(), this->solid[Integer.parseInt(JavaTemps().keep(JavaString::trim(token)))]= true);
    

                                    }
                                
}

(JavaTemps(), this->picture= javaFresh(JavaArray<int32_t>(columns *rows *size *size)));
    

    JavaArray<std::string> tokens = (JavaTemps(), JavaString::split(cells, ","));;
    

                        if((JavaTemps(), tokens.javaLength() != columns *rows))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Bad grid length"));

                                    }
                                
(JavaTemps(), this->ids= javaFresh(JavaArray<int32_t>(JavaTemps().keep(tokens.javaLength()))));
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->ids.javaLength()); i++)
        {
(JavaTemps(), this->ids[i]= javaFresh(Integer.parseInt(JavaTemps().keep(tokens[i]))));
    
(JavaTemps(), this->copyCell(i));
    
}

(JavaTemps(), this->rebuild(map));
    
}


    auto GDMutableGrid::copyCell(int32_t at) -> void{

    int32_t id = (JavaTemps(), this->ids[at]);;
    

    int32_t across = (JavaTemps(), this->stride /javaDivisor(javaRaw(this->size)));;
    

    int32_t from = (JavaTemps(), ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(id /javaDivisor(across) *this->stride)); return javaOrdered1 +id % javaDivisor(across); }()) *this->size);;
    

    int32_t width = this->columns *this->size;;
    

    int32_t to = (JavaTemps(), ([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(at /javaDivisor(javaRaw(this->columns)) *width)); return javaOrdered1 +at % javaDivisor(javaRaw(this->columns)); }()) *this->size);;
    



        
                        for (
    int32_t y = 0;y < this->size; y++)
        {

                        if(id < 0)
                        
                                    {
                                    (JavaTemps(), Arrays::fill(javaRaw(this->picture), to +y *width, to +y *width +this->size, int32_t(0)));
    

                                    }
                                
                        else {
                            (JavaTemps(), System.arraycopy(javaRaw(this->source), from +y *this->stride, javaRaw(this->picture), to +y *width, javaRaw(this->size)));
    

                        }
                            
}

}


    auto GDMutableGrid::rebuild(GDGameLayer* map) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(map)->worldImage[0]))->setFrame(javaRaw(this->picture)));
    

    JavaArray<int32_t> rectangles = (JavaTemps(), JavaArray<int32_t>(JavaTemps().keep(this->ids.javaLength() *4)));;
    

    int32_t used = 0;;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->ids.javaLength()); i++)
        {

    int32_t id = (JavaTemps(), this->ids[i]);;
    

                        if((JavaTemps(), id < 0 || !this->solid[id]))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t x = (JavaTemps(), i % javaDivisor(javaRaw(this->columns)));;
    

    int32_t y = (JavaTemps(), i /javaDivisor(javaRaw(this->columns)));;
    

    int32_t left = (JavaTemps(), x *javaHere(JavaTemps().keep(javaHere(map)->gdObject))->width /javaDivisor(javaRaw(this->columns)));;
    

    int32_t top = (JavaTemps(), y *javaHere(JavaTemps().keep(javaHere(map)->gdObject))->height /javaDivisor(javaRaw(this->rows)));;
    
(JavaTemps(), rectangles[used++]= left);
    
(JavaTemps(), rectangles[used++]= top);
    
(JavaTemps(), rectangles[used++]= javaFresh((x +1) *javaHere(JavaTemps().keep(javaHere(map)->gdObject))->width /javaDivisor(javaRaw(this->columns)) -left));
    
(JavaTemps(), rectangles[used++]= javaFresh((y +1) *javaHere(JavaTemps().keep(javaHere(map)->gdObject))->height /javaDivisor(javaRaw(this->rows)) -top));
    
}

(JavaTemps(), this->bounds= javaFresh(Arrays::copyOf(rectangles, used)));
    
(JavaTemps(), javaHere(map)->tileSurfaces= javaFresh(Arrays::copyOf(javaRaw(this->bounds), JavaTemps().keep(this->bounds.javaLength()))));
    



        
                        for (
    int32_t r = 0;r < used; r += 4)
        {
(JavaTemps(), javaHere(map)->tileSurfaces[r +2] += javaAddend(javaAdded(JavaTemps().keep(javaHere(map)->tileSurfaces[r]))));
    
(JavaTemps(), javaHere(map)->tileSurfaces[r +3] += javaAddend(javaAdded(JavaTemps().keep(javaHere(map)->tileSurfaces[r +1]))));
    
}

}


    auto GDMutableGrid::at(GDGameLayer* map, GDGameLayer* cursor) -> int32_t{

    int32_t x = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(cursor)->gdObject))->CenterX())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(map)->gdObject))->X(); }());;
    

    int32_t y = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(cursor)->gdObject))->CenterY())); return javaOrdered1 -javaHere(JavaTemps().keep(javaHere(map)->gdObject))->Y(); }());;
    

                        if((JavaTemps(), x < 0 || y < 0 || x >= javaHere(JavaTemps().keep(javaHere(map)->gdObject))->width || y >= javaHere(JavaTemps().keep(javaHere(map)->gdObject))->height))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return  -1;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((y *this->rows /javaDivisor(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(map)->gdObject))->height))) *this->columns)); return javaOrdered1 +x *this->columns /javaDivisor(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(map)->gdObject))->width)); }());
}


    auto GDMutableGrid::id(int32_t cell) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(cell < 0 || cell >= this->ids.javaLength()
                        ?
                                 -1
                                :

                            javaRaw(this->ids[cell]));;
}


    auto GDMutableGrid::set(GDGameLayer* map, int32_t cell, int32_t value) -> void{

                        if((JavaTemps(), cell < 0 || cell >= this->ids.javaLength() || value <  -1 || value >= this->solid.javaLength() || this->ids[cell] == value))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), this->ids[cell]= value);
    
(JavaTemps(), this->copyCell(cell));
    
(JavaTemps(), this->rebuild(map));
    
}


                //@Throws(Exception.constructor)
            
    auto GDMutableGrid::snap(GDGameLayer* map, GDGameLayer* cursor, int32_t cell) -> void{

                        if(cell < 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t x = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(map)->gdObject))->X())); return javaOrdered1 +(2 *(cell % javaDivisor(javaRaw(this->columns))) +1) *javaHere(JavaTemps().keep(javaHere(map)->gdObject))->width /javaDivisor((2 *this->columns)); }());;
    

    int32_t y = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(map)->gdObject))->Y())); return javaOrdered1 +(2 *(cell /javaDivisor(javaRaw(this->columns))) +1) *javaHere(JavaTemps().keep(javaHere(map)->gdObject))->height /javaDivisor((2 *this->rows)); }());;
    
(JavaTemps(), javaHere(cursor)->setPosition(JavaTemps().keep(x -javaHere(JavaTemps().keep(javaHere(cursor)->gdObject))->width /2), JavaTemps().keep(y -javaHere(JavaTemps().keep(javaHere(cursor)->gdObject))->height /2), JavaTemps().keep(javaHere(cursor)->getZP())));
    
(JavaTemps(), javaHere(cursor)->updateGDObject(int32_t(0)));
    
}


    auto GDMutableGrid::javaFields() -> void{
(JavaTemps(), this->ids= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->source= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->picture= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->solid= javaFresh(JavaArray<bool>(0)));
    
(JavaTemps(), this->bounds= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDMUTABLEGRID_CPP
