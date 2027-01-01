
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDCameraProjection.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDCameraProjection::GDCameraProjection() : GDCameraProjection(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDCameraProjection::javaConstruct() -> void {
        }
        
GDCameraProjection::GDCameraProjection(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDCameraProjection::instance_owner() -> JavaVar<GDCameraProjection*>& { static JavaOnce<JavaVar<GDCameraProjection*>> value; return value.get([](JavaVar<GDCameraProjection*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDCameraProjection>().get())); }); }
JavaVar<GDCameraProjection*> GDCameraProjection::instance = std::move(GDCameraProjection::instance_owner());

    auto GDCameraProjection::getInstance() -> GDCameraProjection*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDCameraProjection::instance;
}


    auto GDCameraProjection::install(GDCameraProjection* projection) -> void{
GDCameraProjection::instance= projection;
    
}


    auto GDCameraProjection::prepareSprite(IndexedAnimation* animation) -> void{
}


    auto GDCameraProjection::beginOpacity(Graphics* graphics, float fraction) -> float{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1.0f;
}


    auto GDCameraProjection::endOpacity(Graphics* graphics, float previous) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDCameraProjection::textBackdrop(GDGameLayer* layer, std::string resource) -> void{
}


    auto GDCameraProjection::labelButtons(BasicArrayList* buttons) -> void{
}


    auto GDCameraProjection::beginLighting(Graphics* graphics) -> Graphics*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return graphics;
}


    auto GDCameraProjection::finishLighting(Graphics* screen, Graphics* scene) -> void{
}


    auto GDCameraProjection::publishFrame(Graphics* scene) -> void{
}


    auto GDCameraProjection::readFrame(Graphics* graphics, JavaArray<int32_t> pixels, int32_t width, int32_t height) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDCameraProjection::clipViewport(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) -> int32_t{
(JavaTemps(), javaHere(graphics)->clipRect(x, y, width, height));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 0;
}


    auto GDCameraProjection::restoreViewport(Graphics* graphics, int32_t saved, int32_t x, int32_t y, int32_t width, int32_t height) -> void{
(JavaTemps(), javaHere(graphics)->setClip(x, y, width, height));
    
}


    auto GDCameraProjection::viewport(Graphics* graphics, int32_t x, int32_t y, float scaleX, float scaleY) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDCameraProjection::supportsSliderRotation() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDCameraProjection::rotateSlider(Graphics* graphics, double zoom, int32_t angle, int32_t centerX, int32_t centerY) -> void{
}


    auto GDCameraProjection::supportsWidthScale() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}


    auto GDCameraProjection::scaleWidth(Graphics* graphics, float widthScale, int32_t originX) -> Graphics*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return graphics;
}


    auto GDCameraProjection::reflect(Graphics* graphics, double zoom, int32_t y, int32_t height) -> void{
(JavaTemps(), this->transform(graphics, zoom));
    
}


    auto GDCameraProjection::transform(Graphics* graphics, double zoom) -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_CPP
