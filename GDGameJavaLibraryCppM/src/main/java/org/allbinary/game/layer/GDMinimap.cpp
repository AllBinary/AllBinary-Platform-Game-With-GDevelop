
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDMinimap.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>

      
#include <java/util/Arrays.h>

      
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#elif __has_include("GDRichText.h")
#include "GDRichText.h"
#endif
// Projects live layer positions into a fixed map or a player-relative radar. 

GDMinimap::GDMinimap() : GDMinimap(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDMinimap::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDMinimap::GDMinimap(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDMinimap::NONE_owner() -> JavaVar<GDMinimap*>& { static JavaOnce<JavaVar<GDMinimap*>> value; return value.get([](JavaVar<GDMinimap*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDMinimap>().get())); }); }
/*final*/JavaFin<GDMinimap*> GDMinimap::NONE = std::move(GDMinimap::NONE_owner());

    auto GDMinimap::begin(GDGameLayer* map, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int32_t shiftX, int32_t shiftY, int64_t elapsed) -> void{
this->used= 0;
    
(JavaTemps(), this->width= javaFresh(javaHere(JavaTemps().keep(javaHere(map)->gdObject))->width));
    
(JavaTemps(), this->height= javaFresh(javaHere(JavaTemps().keep(javaHere(map)->gdObject))->height));
    
this->shiftX= shiftX;
    
this->shiftY= shiftY;
    
this->follow= follow;
    
this->round= round;
    
this->rotate= rotate;
    
this->speed= speed;
    
(JavaTemps(), this->sweep= javaFresh(javaRemainder((this->sweep +elapsed *speed *0.001), 360)));
    
this->focusX= left +areaWidth /2;
    
this->focusY= top +areaHeight /2;
    
this->angle= 0;
    
(JavaTemps(), this->radiusX= javaFresh(Math::max(1, this->width /2.0 -padding)));
    
(JavaTemps(), this->radiusY= javaFresh(Math::max(1, this->height /2.0 -padding)));
    
(JavaTemps(), this->scaleX= javaFresh(this->radiusX /javaDivisor(JavaTemps().keep(Math::max(1, follow
                        ?
                                range
                                :

                            areaWidth /2)))));
    
(JavaTemps(), this->scaleY= javaFresh(this->radiusY /javaDivisor(JavaTemps().keep(Math::max(1, follow
                        ?
                                range
                                :

                            areaHeight /2)))));
    
}


    auto GDMinimap::focus(BasicArrayList* candidates) -> void{

                        if((JavaTemps(), !this->follow || javaHere(candidates)->size() == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<GDGameLayer*> target = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(candidates)->get(int32_t(0))))));;
    
(JavaTemps(), this->focusX= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(target->gdObject))->CenterX())); return javaOrdered1_1 +this->shiftX; }())); return javaOrdered1 -target->viewOriginX; }()));
    
(JavaTemps(), this->focusY= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(target->gdObject))->CenterY())); return javaOrdered1_1 +this->shiftY; }())); return javaOrdered1 -target->viewOriginY; }()));
    

                        if(this->rotate)
                        
                                    {
                                    (JavaTemps(), this->angle= javaFresh(-javaHere(JavaTemps().keep(target->gdObject))->Angle()));;
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDMinimap::mark(BasicArrayList* layers, std::string color, std::string shape, double size, bool edge, bool rotateMarker) -> void{

    int32_t rgb = (JavaTemps(), GDRichText::rgb(color));;
    

    double cos = (JavaTemps(), Math::cos(JavaTemps().keep(Math::toRadians(javaRaw(this->angle)))));;
    

    double sin = (JavaTemps(), Math::sin(JavaTemps().keep(Math::toRadians(javaRaw(this->angle)))));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), layer->isDestroyed()))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double dx = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(layer->gdObject))->CenterX())); return javaOrdered2_1 +this->shiftX; }())); return javaOrdered1_1 -layer->viewOriginX; }())); return javaOrdered1 -this->focusX; }());;
    

    double dy = (JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1_1 = javaOrdered(JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered2_1 = javaOrdered(JavaTemps().keep(javaHere(JavaTemps().keep(layer->gdObject))->CenterY())); return javaOrdered2_1 +this->shiftY; }())); return javaOrdered1_1 -layer->viewOriginY; }())); return javaOrdered1 -this->focusY; }());;
    

    double x = (dx *cos -dy *sin) *this->scaleX;;
    

    double y = (dy *cos +dx *sin) *this->scaleY;;
    

    double distance = (JavaTemps(), this->round
                        ?
                                [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(x /javaDivisor(javaRaw(this->radiusX)))); return Math::hypot(std::move(javaOrdered1), JavaTemps().keep(y /javaDivisor(javaRaw(this->radiusY)))); }()
                                :

                            [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(Math::abs(JavaTemps().keep(x /javaDivisor(javaRaw(this->radiusX)))))); return Math::max(std::move(javaOrdered1), JavaTemps().keep(Math::abs(JavaTemps().keep(y /javaDivisor(javaRaw(this->radiusY)))))); }());;
    

                        if(distance > 1)
                        
                                    {
                                    
                        if(!edge)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), x /= javaDivisor(distance));
    
(JavaTemps(), y /= javaDivisor(distance));
    

                                    }
                                

                        if((JavaTemps(), this->used == javaHere(this->dots)->size()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->dots)->add(JavaTemps().keep((JavaArray<int32_t>(6)))));
    

                                    }
                                

    JavaArray<int32_t> dot = (JavaTemps(), javaHere(this->dots)->get(this->used++));;
    
(JavaTemps(), dot[0]= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(x)))));
    
(JavaTemps(), dot[1]= javaFresh(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(y)))));
    
(JavaTemps(), dot[2]= rgb);
    
(JavaTemps(), dot[3]= javaFresh(Math::max(1, JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(size /2)))))));
    
(JavaTemps(), dot[4]= javaFresh(JavaObjects::equals("Square", shape)
                        ?
                                4
                                :

                            (JavaObjects::equals("Triangle", shape)
                        ?
                                3
                                :

                            (JavaObjects::equals("Star", shape)
                        ?
                                10
                                :

                            (JavaObjects::equals("Diamond", shape)
                        ?
                                8
                                :

                            0)))));
    
(JavaTemps(), dot[5]= javaFresh([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaNumberCast<int32_t>(javaRaw(this->angle))); return javaOrdered1 +(rotateMarker
                        ?
                                javaHere(JavaTemps().keep(layer->gdObject))->Angle()
                                :

                            0); }()));
    
}

}


    auto GDMinimap::finish() -> void{
this->count= this->used;
    
}


    auto GDMinimap::line(int32_t x1, int32_t y1, int32_t x2, int32_t y2, int32_t rgb) -> void{

    int32_t length = (JavaTemps(), Math::max(1, JavaTemps().keep(Math::max(JavaTemps().keep(Math::abs(x2 -x1)), JavaTemps().keep(Math::abs(y2 -y1))))));;
    



        
                        for (
    int32_t i = 0;i <= length; i++)
        {

    int32_t x = (JavaTemps(), x1 +Math::round(JavaTemps().keep((x2 -x1) *static_cast<float>(i) /javaDivisor(length))));;
    

    int32_t y = (JavaTemps(), y1 +Math::round(JavaTemps().keep((y2 -y1) *static_cast<float>(i) /javaDivisor(length))));;
    

                        if(x >= 0 && x < this->width && y >= 0 && y < this->height)
                        
                                    {
                                    (JavaTemps(), this->pixels[y *this->width +x]= (-16777216 /*0xff000000*/) | rgb);
    

                                    }
                                
}

}


    auto GDMinimap::paint(Graphics* graphics, int32_t left, int32_t top) -> void{

                        if(this->width <= 0 || this->height <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), this->pixels.javaLength() != this->width *this->height))
                        
                                    {
                                    (JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(this->width *this->height)));
    

                                    }
                                
                        else {
                            (JavaTemps(), Arrays::fill(javaRaw(this->pixels), int32_t(0)));
    

                        }
                            

    int32_t cx = this->width /2;;
    

    int32_t cy = this->height /2;;
    

                        if(this->speed != 0)
                        
                                    {
                                    (JavaTemps(), this->line(cx, cy, JavaTemps().keep(cx +javaNumberCast<int32_t>(JavaTemps().keep((this->radiusX *Math::cos(JavaTemps().keep(Math::toRadians(javaRaw(this->sweep)))))))), JavaTemps().keep(cy +javaNumberCast<int32_t>(JavaTemps().keep((this->radiusY *Math::sin(JavaTemps().keep(Math::toRadians(javaRaw(this->sweep)))))))), 0x55bb99));
    

                                    }
                                



        
                        for (
    int32_t i = 0;i < this->count; i++)
        {

    JavaArray<int32_t> dot = (JavaTemps(), javaHere(this->dots)->get(i));;
    

    int32_t x = (JavaTemps(), cx +dot[0]);;
    

    int32_t y = (JavaTemps(), cy +dot[1]);;
    

    int32_t r = (JavaTemps(), dot[3]);;
    

                        if((JavaTemps(), dot[4] == 0 || dot[4] == 4))
                        
                                    {
                                    


        
                        for (
    int32_t row =  -r;row <= r; row++)
        {

    int32_t extent = (JavaTemps(), dot[4] == 4
                        ?
                                r
                                :

                            javaNumberCast<int32_t>(JavaTemps().keep(Math::sqrt(r *r -row *row))));;
    
(JavaTemps(), this->line(x -extent, y +row, x +extent, y +row, JavaTemps().keep(dot[2])));
    
}


                                    }
                                
                        else {
                            
    int32_t sides = (JavaTemps(), dot[4] == 8
                        ?
                                4
                                :

                            javaRaw(dot[4]));;
    

    int32_t previousX = x;;
    

    int32_t previousY = y;;
    



        
                        for (
    int32_t point = 0;point <= sides; point++)
        {

    double angle = (JavaTemps(), Math::toRadians(JavaTemps().keep(dot[5] +point *360.0 /javaDivisor(sides))));;
    

    int32_t radius = sides == 10 && point % 2 == 1
                        ?
                                r /2
                                :

                            r;;
    

    int32_t nextX = (JavaTemps(), x +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(radius *Math::cos(angle))))));;
    

    int32_t nextY = (JavaTemps(), y +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(radius *Math::sin(angle))))));;
    

                        if(point > 0)
                        
                                    {
                                    (JavaTemps(), this->line(previousX, previousY, nextX, nextY, JavaTemps().keep(dot[2])));
    

                                    }
                                
previousX= nextX;
    
previousY= nextY;
    
}


                        }
                            
}

(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), javaRaw(this->width), left, top, javaRaw(this->width), javaRaw(this->height), true));
    
}


    auto GDMinimap::javaFields() -> void{
(JavaTemps(), this->dots= javaFresh(JavaNew<ArrayList<JavaArray<int32_t>>>().get()));
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_CPP
