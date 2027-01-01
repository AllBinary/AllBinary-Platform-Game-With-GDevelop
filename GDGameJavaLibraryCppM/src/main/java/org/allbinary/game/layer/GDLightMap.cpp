
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDLightMap.h"
        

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

      
#include <javax/microedition/lcdui/Image.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/layer/Light.h"
//#include "org/allbinary/game/layer/Obstacle.h"
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCameraProjection.h")
#include "org/allbinary/game/layer/GDCameraProjection.h"
#elif __has_include("GDCameraProjection.h")
#include "GDCameraProjection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#elif __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#endif
// Additive colored lights with a polar depth buffer for polygon shadows. 

GDLightMap::GDLightMap() : GDLightMap(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDLightMap::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDLightMap::GDLightMap(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDLightMap::NONE_owner() -> JavaVar<GDLightMap*>& { static JavaOnce<JavaVar<GDLightMap*>> value; return value.get([](JavaVar<GDLightMap*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDLightMap>().get())); }); }
/*final*/JavaFin<GDLightMap*> GDLightMap::NONE = std::move(GDLightMap::NONE_owner());
//@Synchronized

    auto GDLightMap::reset() -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
this->ready= false;
    
(JavaTemps(), javaHere(this->lights)->clear());
    
(JavaTemps(), javaHere(this->obstacles)->clear());
    
this->width= 0;
    
}


    auto GDLightMap::initialized() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->width > 0;
}


    auto GDLightMap::begin(int32_t width, int32_t height, int32_t red, int32_t green, int32_t blue) -> void{
this->width= width;
    
this->height= height;
    
this->ambient= (red<<16) | (green<<8) | blue;
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(width *height)));
    
(JavaTemps(), this->colors= javaFresh(JavaArray<int32_t>(width *height)));
    
}


                //@Throws(Exception.constructor)
            
    auto GDLightMap::addLight(BasicArrayList* layers, int32_t radius, int32_t red, int32_t green, int32_t blue, std::string texture) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {

    JavaFin<GDGameLayer*> layer = (JavaTemps(), javaFresh(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))));;
    

                        if((JavaTemps(), JavaString::isEmpty(javaRaw(this->lights))))
                        
                                    {
                                    (JavaTemps(), javaHere(layer)->lightMap= this);
    

                                    }
                                
(JavaTemps(), javaHere(this->lights)->add(JavaTemps().keep(JavaNew<Light>(javaRaw(layer), radius, red, green, blue, texture).get())));
    
}

}


    auto GDLightMap::addObstacle(BasicArrayList* layers, double width, double height, JavaArray<double> points) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(layers)->size()); i++)
        {
(JavaTemps(), javaHere(this->obstacles)->add(JavaTemps().keep(JavaNew<Obstacle>(JavaTemps().keep(javaCast<GDGameLayer*>(JavaTemps().keep(javaHere(layers)->get(i)))), width, height, points).get())));
    
}

}


    auto GDLightMap::finish() -> void{
this->ready= true;
    
}

//@Synchronized

    auto GDLightMap::paint(Graphics* graphics) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

                        if((JavaTemps(), !this->ready || this->width == 0 || !javaHere(JavaTemps().keep(GDCameraProjection::getInstance()))->readFrame(graphics, javaRaw(this->pixels), javaRaw(this->width), javaRaw(this->height))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), Arrays::fill(javaRaw(this->colors), javaRaw(this->ambient)));
    

                        for (JavaFin<Obstacle*> obstacle : javaRange([&] { return javaIterable(javaRaw(this->obstacles)); }))
                            {
(JavaTemps(), obstacle->update());
    
}


                        for (JavaFin<Light*> light : javaRange([&] { return javaIterable(javaRaw(this->lights)); }))
                            {

                        if((JavaTemps(), !javaHere(JavaTemps().keep(light->layer))->isVisible() || !javaHere(JavaTemps().keep(light->layer))->sceneLayerVisible))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t radius = (JavaTemps(), light->radius);;
    
(JavaTemps(), Arrays::fill(JavaTemps().keep(light->reach), radius *radius));
    

                        for (JavaFin<Obstacle*> obstacle : javaRange([&] { return javaIterable(javaRaw(this->obstacles)); }))
                            {

                        if((JavaTemps(), javaHere(JavaTemps().keep(obstacle->layer))->isVisible() && javaHere(JavaTemps().keep(obstacle->layer))->sceneLayerVisible))
                        
                                    {
                                    (JavaTemps(), light->shadow(JavaTemps().keep(obstacle->world)));
    

                                    }
                                
}


    int32_t cx = (JavaTemps(), javaHere(JavaTemps().keep(light->layer))->getXP());;
    

    int32_t cy = (JavaTemps(), javaHere(JavaTemps().keep(light->layer))->getYP());;
    

    int32_t angle = (JavaTemps(), light->textured
                        ?
                                javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(light->layer))->gdObject))->Angle()
                                :

                            0);;
    

    double cos = (JavaTemps(), Math::cos(JavaTemps().keep(Math::toRadians(angle))));;
    

    double sin = (JavaTemps(), Math::sin(JavaTemps().keep(Math::toRadians(angle))));;
    

    int32_t right = (JavaTemps(), Math::min(cx +radius, javaRaw(this->width)));;
    

    int32_t bottom = (JavaTemps(), Math::min(cy +radius, javaRaw(this->height)));;
    

    int32_t left = (JavaTemps(), Math::max(int32_t(0), cx -radius));;
    



        
                        for (
    int32_t y = (JavaTemps(), Math::max(int32_t(0), cy -radius));y < bottom; y++)
        {

    int32_t dy = y -cy;;
    

    int32_t index = y *this->width +left;;
    

    int32_t sample = (dy +radius) *radius *2 +left -cx +radius;;
    



        
                        for (
    int32_t x = left;x < right; x++, index++, sample++)
        {

    int32_t dx = x -cx;;
    

    int32_t rgb= 0;;
    

                        if(angle == 0)
                        
                                    {
                                    (JavaTemps(), rgb= light->tint[sample]);
    

                                    }
                                
                        else {
                            
    int32_t u = (JavaTemps(), radius +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(dx *cos +dy *sin))));;
    

    int32_t v = (JavaTemps(), radius +javaNumberCast<int32_t>(JavaTemps().keep(Math::round(dy *cos -dx *sin))));;
    

                        if(u < 0 || v < 0 || u >= radius *2 || v >= radius *2)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), rgb= light->tint[v *radius *2 +u]);
    

                        }
                            

                        if((JavaTemps(), rgb == 0 || dx *dx +dy *dy > light->reach[light->ray[sample]]))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    int32_t old = (JavaTemps(), this->colors[index]);;
    
(JavaTemps(), this->colors[index]= javaFresh((Math::min(255, (old>>16) +(rgb>>16))<<16) | (Math::min(255, ((old>>8)&255) +((rgb>>8)&255))<<8) | Math::min(255, (old&255) +(rgb&255))));
    
}

}

}




        
                        for (
    int32_t index = 0;(JavaTemps(), index < this->pixels.javaLength()); index++)
        {

    int32_t pixel = (JavaTemps(), this->pixels[index]);;
    

    int32_t color = (JavaTemps(), this->colors[index]);;
    
(JavaTemps(), this->pixels[index]= (-16777216 /*0xff000000*/) | (((pixel>>16&255) *(color>>16) /255)<<16) | (((pixel>>8&255) *(color>>8&255) /255)<<8) | (pixel&255) *(color&255) /255);
    
}

(JavaTemps(), javaHere(graphics)->drawRGB(javaRaw(this->pixels), int32_t(0), javaRaw(this->width), int32_t(0), int32_t(0), javaRaw(this->width), javaRaw(this->height), false));
    
}


GDLightMap::Light::Light(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDLightMap::Light::Light(GDGameLayer* layer, int32_t radius, int32_t red, int32_t green, int32_t blue, std::string texture) : Light(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(layer), radius, red, green, blue, texture));
        }
        
auto GDLightMap::Light::javaConstruct(GDGameLayer* layer, int32_t radius, int32_t red, int32_t green, int32_t blue, std::string texture) -> void
            {
        (JavaTemps(), this->javaFields());
this->layer= layer;
    
(JavaTemps(), this->textured= javaFresh(!JavaString::isEmpty(texture)));;
    
this->radius= radius;
    

    int32_t side = radius *2;;
    
(JavaTemps(), this->tint= javaFresh(JavaArray<int32_t>(side *side)));
    
(JavaTemps(), this->ray= javaFresh(JavaArray<int16_t>(side *side)));
    

    int32_t width = 1;;
    

    int32_t height = 1;;
    

    JavaArray<int32_t> source = { -1};;
    

                        if((JavaTemps(), !JavaString::isEmpty(texture)))
                        
                                    {
                                    
    JavaFin<Image*> image = (JavaTemps(), javaFresh(GDWorldImage::load(texture)));;
    
(JavaTemps(), width= image->getWidth());
    
(JavaTemps(), height= image->getHeight());
    
(JavaTemps(), source= JavaArray<int32_t>(width *height));
    
(JavaTemps(), image->getRGB(source, int32_t(0), width, int32_t(0), int32_t(0), width, height));
    

                                    }
                                



        
                        for (
    int32_t i = 0;i < GDLightMap::RAYS; i++)
        {
(JavaTemps(), this->dx[i]= javaFresh(Math::cos(i *GDLightMap::ANGLE)));
    
(JavaTemps(), this->dy[i]= javaFresh(Math::sin(i *GDLightMap::ANGLE)));
    
}




        
                        for (
    int32_t y = 0;y < side; y++)
        {



        
                        for (
    int32_t x = 0;x < side; x++)
        {

    int32_t index = y *side +x;;
    

    double distance = (JavaTemps(), Math::hypot(x -radius, y -radius));;
    

                        if(distance >= radius)
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double angle = (JavaTemps(), Math::atan2(y -radius, x -radius));;
    
(JavaTemps(), this->ray[index]= javaFresh(javaNumberCast<int16_t>(JavaTemps().keep((javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(angle /javaDivisor(javaRaw(GDLightMap::ANGLE))))))&(GDLightMap::RAYS -1))))));
    

    int32_t pixel = (JavaTemps(), source[+[&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep((y *height /javaDivisor(side)) *width)); return javaOrdered1 +x *width /javaDivisor(side); }()]);;
    

    double strength = (JavaTemps(), (1 -distance /javaDivisor(radius)) *(pixel>> JavaUnsignedShift() >>24) *(pixel&255) /65025.0);;
    
(JavaTemps(), this->tint[index]= (javaNumberCast<int32_t>((red *strength))<<16) | (javaNumberCast<int32_t>((green *strength))<<8) | javaNumberCast<int32_t>((blue *strength)));
    
}

}

}


    auto GDLightMap::Light::shadow(JavaArray<double> points) -> void{

    int32_t x = (JavaTemps(), javaHere(this->layer)->getXP());;
    

    int32_t y = (JavaTemps(), javaHere(this->layer)->getYP());;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < points.javaLength()); i += 2)
        {

    int32_t j = (JavaTemps(), javaRemainder((i +2), JavaTemps().keep(points.javaLength())));;
    

    double ax = (JavaTemps(), points[i] -x);;
    

    double ay = (JavaTemps(), points[i +1] -y);;
    

    double ex = (JavaTemps(), points[j] -points[i]);;
    

    double ey = (JavaTemps(), points[j +1] -points[i +1]);;
    

    double cross = ax *ey -ay *ex;;
    



        
                        for (
    int32_t rayIndex = 0;rayIndex < GDLightMap::RAYS; rayIndex++)
        {

    double determinant = (JavaTemps(), this->dx[rayIndex] *ey -this->dy[rayIndex] *ex);;
    

                        if((JavaTemps(), Math::abs(determinant) < 0.000001))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double distance = (JavaTemps(), cross /javaDivisor(determinant));;
    

                        if((JavaTemps(), distance < 0 || distance *distance >= this->reach[rayIndex]))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    double position = (JavaTemps(), (ax *this->dy[rayIndex] -ay *this->dx[rayIndex]) /javaDivisor(determinant));;
    

                        if(position >= 0 && position <= 1)
                        
                                    {
                                    (JavaTemps(), this->reach[rayIndex]= distance *distance);
    

                                    }
                                
}

}

}


    auto GDLightMap::Light::javaFields() -> void{
(JavaTemps(), this->reach= javaFresh(JavaArray<double>(javaRaw(GDLightMap::RAYS))));
    
(JavaTemps(), this->dx= javaFresh(JavaArray<double>(javaRaw(GDLightMap::RAYS))));
    
(JavaTemps(), this->dy= javaFresh(JavaArray<double>(javaRaw(GDLightMap::RAYS))));
    
}


GDLightMap::Obstacle::Obstacle(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDLightMap::Obstacle::Obstacle(GDGameLayer* layer, double width, double height, JavaArray<double> vertices) : Obstacle(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(layer), width, height, vertices));
        }
        
auto GDLightMap::Obstacle::javaConstruct(GDGameLayer* layer, double width, double height, JavaArray<double> vertices) -> void
            {
this->layer= layer;
    
this->width= width;
    
this->height= height;
    
this->vertices= vertices;
    
(JavaTemps(), this->world= javaFresh(JavaArray<double>(JavaTemps().keep(vertices.javaLength()))));
    
}


    auto GDLightMap::Obstacle::update() -> void{

    double angle = (JavaTemps(), Math::toRadians(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(this->layer)->gdObject))->Angle())));;
    

    double cos = (JavaTemps(), Math::cos(angle));;
    

    double sin = (JavaTemps(), Math::sin(angle));;
    

    int32_t w = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->layer)->gdObject))->width);;
    

    int32_t h = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(this->layer)->gdObject))->height);;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->vertices.javaLength()); i += 2)
        {

    double x = (JavaTemps(), (this->vertices[i] /javaDivisor(javaRaw(this->width)) -0.5) *w);;
    

    double y = (JavaTemps(), (this->vertices[i +1] /javaDivisor(javaRaw(this->height)) -0.5) *h);;
    
(JavaTemps(), this->world[i]= javaFresh(javaHere(this->layer)->getXP() +w *0.5 +cos *x -sin *y));
    
(JavaTemps(), this->world[i +1]= javaFresh(javaHere(this->layer)->getYP() +h *0.5 +sin *x +cos *y));
    
}

}


    auto GDLightMap::javaFields() -> void{
(JavaTemps(), this->lights= javaFresh(JavaNew<ArrayList<Light*>>().get()));
    
(JavaTemps(), this->obstacles= javaFresh(JavaNew<ArrayList<Obstacle*>>().get()));
    
(JavaTemps(), this->pixels= javaFresh(JavaArray<int32_t>(0)));
    
(JavaTemps(), this->colors= javaFresh(JavaArray<int32_t>(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_CPP
