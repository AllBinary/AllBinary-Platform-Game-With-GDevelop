
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDSwtCameraProjection.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <javax/microedition/lcdui/Image.h>

      
#include <org/allbinary/game/layer/GDCameraProjection.h>

      
#include <org/allbinary/game/layout/GDUtil.h>

      
#include <org/eclipse/swt/graphics/EclipseTransform.h>

      
#include <org/eclipse/swt/graphics/EclipseImageData.h>

      
#include <org/microemu/device/swt/SwtMutableImage.h>

      
#include <org/eclipse/swt/widgets/EclipseDisplay.h>

      
#include <org/microemu/device/swt/SwtDisplayGraphics.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/init/EclipseImage.h")
#include "org/allbinary/game/init/EclipseImage.h"
#elif __has_include("EclipseImage.h")
#include "EclipseImage.h"
#endif
//#include "org/allbinary/game/init/WidthGraphics.h"


GDSwtCameraProjection::GDSwtCameraProjection() : GDSwtCameraProjection(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSwtCameraProjection::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDCameraProjection>{this});
        }
        
GDSwtCameraProjection::GDSwtCameraProjection(JavaBlank javaBlank) : GDCameraProjection(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDSwtCameraProjection::readFrame(Graphics* graphics, JavaArray<int32_t> pixels, int32_t width, int32_t height) -> bool{

                        if((JavaTemps(), !((dynamic_cast<const SwtDisplayGraphics*>(javaRaw(graphics)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<SwtDisplayGraphics*> display = (JavaTemps(), javaFresh(javaCast<SwtDisplayGraphics*>(javaRaw(graphics))));;
    

                        if((JavaTemps(), !((dynamic_cast<const SwtMutableImage*>(JavaTemps().keep(display->getImage())) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<SwtMutableImage*> image = (JavaTemps(), javaFresh(javaCast<SwtMutableImage*>(JavaTemps().keep(display->getImage()))));;
    

                        if((JavaTemps(), javaHere(image)->getWidth() < width || javaHere(image)->getHeight() < height))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<EclipseImageData*> data = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep((javaCast<EclipseImage*>(JavaTemps().keep(javaHere(image)->getImage())))))->getImageData()));;
    

                        if((JavaTemps(), !javaHere(JavaTemps().keep(data->palette))->isDirect))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



        
                        for (
    int32_t y = 0;y < height; y++)
        {
(JavaTemps(), data->getPixels(int32_t(0), y, width, pixels, y *width));
    
}


    int32_t red = (JavaTemps(), javaHere(JavaTemps().keep(data->palette))->redMask);;
    

    int32_t green = (JavaTemps(), javaHere(JavaTemps().keep(data->palette))->greenMask);;
    

    int32_t blue = (JavaTemps(), javaHere(JavaTemps().keep(data->palette))->blueMask);;
    

                        if(red != 0xff0000 || green != 0xff00 || blue != 0xff)
                        
                                    {
                                    
    int32_t r = (JavaTemps(), Integer.numberOfTrailingZeros(red));;
    

    int32_t g = (JavaTemps(), Integer.numberOfTrailingZeros(green));;
    

    int32_t b = (JavaTemps(), Integer.numberOfTrailingZeros(blue));;
    



        
                        for (
    int32_t i = 0;i < width *height; i++)
        {

    int32_t pixel = (JavaTemps(), pixels[i]);;
    
(JavaTemps(), pixels[i]= javaFresh((((pixel&red)>> JavaUnsignedShift() >>r)<<16) | (((pixel&green)>> JavaUnsignedShift() >>g)<<8) | ((pixel&blue)>> JavaUnsignedShift() >>b)));
    
}


                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDSwtCameraProjection::viewport(Graphics* graphics, int32_t x, int32_t y, float scaleX, float scaleY) -> bool{

                        if((JavaTemps(), !((dynamic_cast<const SwtDisplayGraphics*>(javaRaw(graphics)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<EclipseTransform*> transform = (JavaTemps(), javaFresh(JavaNew<EclipseTransform>(JavaTemps().keep(EclipseDisplay::getDefault())).get()));;
    

        {
        
        auto finallyFunction_N67447 = [&]() {
            (JavaTemps(), transform->dispose());
    

        };
        
        struct FinallyGuard_N67447 { decltype(finallyFunction_N67447)& function; bool active; ~FinallyGuard_N67447() noexcept(false) { if (active) function(); } } finallyGuard_N67447{finallyFunction_N67447, true};
        try {
        
        {
            (JavaTemps(), transform->setElements(scaleX, int32_t(0), int32_t(0), scaleY, x, y));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<SwtDisplayGraphics*>(javaRaw(graphics)))))->g))->setTransform(javaRaw(transform)));
    

        }

        } catch (...) {
            finallyGuard_N67447.active = false;
            (JavaTemps(), finallyFunction_N67447());
            throw;
        }
        }




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDSwtCameraProjection::supportsSliderRotation() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


    auto GDSwtCameraProjection::rotateSlider(Graphics* graphics, double zoom, int32_t angle, int32_t centerX, int32_t centerY) -> void{

                        if((JavaTemps(), !((dynamic_cast<const SwtDisplayGraphics*>(javaRaw(graphics)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<EclipseTransform*> matrix = (JavaTemps(), javaFresh(JavaNew<EclipseTransform>(JavaTemps().keep(EclipseDisplay::getDefault())).get()));;
    

        {
        
        auto finallyFunction_N67908 = [&]() {
            (JavaTemps(), matrix->dispose());
    

        };
        
        struct FinallyGuard_N67908 { decltype(finallyFunction_N67908)& function; bool active; ~FinallyGuard_N67908() noexcept(false) { if (active) function(); } } finallyGuard_N67908{finallyFunction_N67908, true};
        try {
        
        {
            
    JavaFin<SwtDisplayGraphics*> swt = (JavaTemps(), javaFresh(javaCast<SwtDisplayGraphics*>(javaRaw(graphics))));;
    

    JavaFin<GDUtil*> util = (JavaTemps(), javaFresh(GDUtil::getInstance()));;
    

    float scale = static_cast<float>(zoom);;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(util->SceneWindowWidth() *(1 -scale) /2)); return matrix->setElements(scale, int32_t(0), int32_t(0), scale, std::move(javaOrdered1), JavaTemps().keep(util->SceneWindowHeight() *(1 -scale) /2)); }());
    
(JavaTemps(), matrix->translate(centerX, centerY));
    
(JavaTemps(), matrix->rotate(angle));
    
(JavaTemps(), matrix->translate( -centerX,  -centerY));
    
(JavaTemps(), javaHere(JavaTemps().keep(swt->g))->setTransform(javaRaw(matrix)));
    

        }

        } catch (...) {
            finallyGuard_N67908.active = false;
            (JavaTemps(), finallyFunction_N67908());
            throw;
        }
        }

}


    auto GDSwtCameraProjection::supportsWidthScale() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


GDSwtCameraProjection::WidthGraphics::WidthGraphics(JavaBlank javaBlank) : SwtDisplayGraphics(javaBlank) {
            (void) javaBlank;
        }

        
GDSwtCameraProjection::WidthGraphics::WidthGraphics(SwtDisplayGraphics* graphics, float scale, int32_t origin) : WidthGraphics(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(graphics, scale, origin));
        }
        
auto GDSwtCameraProjection::WidthGraphics::javaConstruct(SwtDisplayGraphics* graphics, float scale, int32_t origin) -> void
            {
        (JavaTemps(), JavaSuper<SwtDisplayGraphics>{this, JavaTemps().keep(javaHere(graphics)->g), JavaTemps().keep(javaHere(graphics)->getImage())});


                            //For kotlin this is before the body of the constructor.
                    
this->scale= scale;
    
this->origin= origin;
    
}


    auto GDSwtCameraProjection::WidthGraphics::drawImage(Image* image, int32_t x, int32_t y, int32_t anchor) -> void{

    int32_t sourceWidth = (JavaTemps(), javaHere(image)->getWidth());;
    

    int32_t height = (JavaTemps(), javaHere(image)->getHeight());;
    

    int32_t width = (JavaTemps(), Math::round(sourceWidth *this->scale));;
    

                        if(width <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t left = (JavaTemps(), this->origin +Math::round((x -this->origin) *this->scale));;
    

    int32_t dx = (anchor&Graphics::RIGHT) != 0
                        ?
                                width
                                :

                            ((anchor&Graphics::HCENTER) != 0
                        ?
                                width /2
                                :

                            0);;
    

    int32_t dy = (anchor&Graphics::BOTTOM) != 0
                        ?
                                height
                                :

                            ((anchor&Graphics::VCENTER) != 0
                        ?
                                height /2
                                :

                            0);;
    
(JavaTemps(), javaHere(this->g)->drawImage(JavaTemps().keep(javaCast<EclipseImage*>(JavaTemps().keep(javaHere(image)->getImage()))), int32_t(0), int32_t(0), sourceWidth, height, left -dx, y -dy, width, height));
    
}


    auto GDSwtCameraProjection::scaleWidth(Graphics* graphics, float widthScale, int32_t originX) -> Graphics*{

                        if((JavaTemps(), !((dynamic_cast<const SwtDisplayGraphics*>(javaRaw(graphics)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return graphics;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<WidthGraphics>(JavaTemps().keep(javaCast<SwtDisplayGraphics*>(javaRaw(graphics))), widthScale, originX).get());
}


    auto GDSwtCameraProjection::reflect(Graphics* graphics, double zoom, int32_t y, int32_t height) -> void{

                        if((JavaTemps(), !((dynamic_cast<const SwtDisplayGraphics*>(javaRaw(graphics)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<EclipseTransform*> matrix = (JavaTemps(), javaFresh(JavaNew<EclipseTransform>(JavaTemps().keep(EclipseDisplay::getDefault())).get()));;
    

        {
        
        auto finallyFunction_N70100 = [&]() {
            (JavaTemps(), matrix->dispose());
    

        };
        
        struct FinallyGuard_N70100 { decltype(finallyFunction_N70100)& function; bool active; ~FinallyGuard_N70100() noexcept(false) { if (active) function(); } } finallyGuard_N70100{finallyFunction_N70100, true};
        try {
        
        {
            
    JavaFin<GDUtil*> util = (JavaTemps(), javaFresh(GDUtil::getInstance()));;
    

    float scale = static_cast<float>(zoom);;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(util->SceneWindowWidth() *(1 -scale) /2)); return matrix->setElements(scale, int32_t(0), int32_t(0),  -scale, std::move(javaOrdered1), JavaTemps().keep(util->SceneWindowHeight() *(1 -scale) /2 +(2 *y +height) *scale)); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<SwtDisplayGraphics*>(javaRaw(graphics)))))->g))->setTransform(javaRaw(matrix)));
    

        }

        } catch (...) {
            finallyGuard_N70100.active = false;
            (JavaTemps(), finallyFunction_N70100());
            throw;
        }
        }

}


    auto GDSwtCameraProjection::transform(Graphics* graphics, double zoom) -> void{

                        if((JavaTemps(), !((dynamic_cast<const SwtDisplayGraphics*>(javaRaw(graphics)) != nullptr))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<EclipseTransform*> matrix = (JavaTemps(), javaFresh(JavaNew<EclipseTransform>(JavaTemps().keep(EclipseDisplay::getDefault())).get()));;
    

        {
        
        auto finallyFunction_N70730 = [&]() {
            (JavaTemps(), matrix->dispose());
    

        };
        
        struct FinallyGuard_N70730 { decltype(finallyFunction_N70730)& function; bool active; ~FinallyGuard_N70730() noexcept(false) { if (active) function(); } } finallyGuard_N70730{finallyFunction_N70730, true};
        try {
        
        {
            
    JavaFin<GDUtil*> util = (JavaTemps(), javaFresh(GDUtil::getInstance()));;
    

    float scale = static_cast<float>(zoom);;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(util->SceneWindowWidth() *(1 -scale) /2)); return matrix->setElements(scale, int32_t(0), int32_t(0), scale, std::move(javaOrdered1), JavaTemps().keep(util->SceneWindowHeight() *(1 -scale) /2)); }());
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<SwtDisplayGraphics*>(javaRaw(graphics)))))->g))->setTransform(javaRaw(matrix)));
    

        }

        } catch (...) {
            finallyGuard_N70730.active = false;
            (JavaTemps(), finallyFunction_N70730());
            throw;
        }
        }

}




        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_CPP
