
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H
        #define ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
class Graphics;
class Image;
#include <org/allbinary/game/layer/GDCameraProjection.h>
class GDUtil;
class EclipseTransform;
class EclipseImageData;
class SwtMutableImage;
class EclipseDisplay;
#include <org/microemu/device/swt/SwtDisplayGraphics.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/init/EclipseImage.h") && __has_include("EclipseImage.h")
#include "EclipseImage.h"
#else
class EclipseImage;
#endif
//class WidthGraphics;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSwtCameraProjection: public GDCameraProjection {
private: class WidthGraphics;

//inner= member=true isStatic=static
private: class WidthGraphics: public SwtDisplayGraphics {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit WidthGraphics(JavaBlank javaBlank);
        
    public: /*final*/float scale = {};

    public: /*final*/int32_t origin = {};

public: WidthGraphics(SwtDisplayGraphics* graphics, float scale, int32_t origin);
public: void javaConstruct(SwtDisplayGraphics* graphics, float scale, int32_t origin);

    public: void drawImage(Image* image, int32_t x, int32_t y, int32_t anchor);


};

            

            
    public: GDSwtCameraProjection();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSwtCameraProjection(JavaBlank javaBlank);
        
    public: bool readFrame(Graphics* graphics, JavaArray<int32_t> pixels, int32_t width, int32_t height);
    public: //array parameters by reference: temporaries

    public: bool viewport(Graphics* graphics, int32_t x, int32_t y, float scaleX, float scaleY);

    public: bool supportsSliderRotation();

    public: void rotateSlider(Graphics* graphics, double zoom, int32_t angle, int32_t centerX, int32_t centerY);

    public: bool supportsWidthScale();

    public: Graphics* scaleWidth(Graphics* graphics, float widthScale, int32_t originX);

    public: void reflect(Graphics* graphics, double zoom, int32_t y, int32_t height);

    public: void transform(Graphics* graphics, double zoom);


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDCameraProjection.h>)
#include <org/allbinary/game/layer/GDCameraProjection.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDUtil.h>)
#include <org/allbinary/game/layout/GDUtil.h>
#endif
#if __has_include(<org/eclipse/swt/graphics/EclipseTransform.h>)
#include <org/eclipse/swt/graphics/EclipseTransform.h>
#endif
#if __has_include(<org/eclipse/swt/graphics/EclipseImageData.h>)
#include <org/eclipse/swt/graphics/EclipseImageData.h>
#endif
#if __has_include(<org/microemu/device/swt/SwtMutableImage.h>)
#include <org/microemu/device/swt/SwtMutableImage.h>
#endif
#if __has_include(<org/eclipse/swt/widgets/EclipseDisplay.h>)
#include <org/eclipse/swt/widgets/EclipseDisplay.h>
#endif
#if __has_include(<org/microemu/device/swt/SwtDisplayGraphics.h>)
#include <org/microemu/device/swt/SwtDisplayGraphics.h>
#endif
#if __has_include("org/allbinary/game/init/EclipseImage.h")
#include "org/allbinary/game/init/EclipseImage.h"
#endif

        #endif
    
