
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H
        #define ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class Graphics;
class IndexedAnimation;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDCameraProjection
            : public virtual Object
             {

    private: static JavaVar<GDCameraProjection*>& instance_owner();
    private: static JavaVar<GDCameraProjection*> instance;

    public: static GDCameraProjection* getInstance();

    public: static void install(GDCameraProjection* projection);


            
    public: GDCameraProjection();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDCameraProjection(JavaBlank javaBlank);
        
    public: virtual void prepareSprite(IndexedAnimation* animation);

    public: virtual float beginOpacity(Graphics* graphics, float fraction);

    public: virtual void endOpacity(Graphics* graphics, float previous);

                //@Throws(Exception.constructor)
            
    public: virtual void textBackdrop(GDGameLayer* layer, std::string resource);

    public: virtual void labelButtons(BasicArrayList* buttons);

    public: virtual Graphics* beginLighting(Graphics* graphics);

    public: virtual void finishLighting(Graphics* screen, Graphics* scene);

    public: virtual void publishFrame(Graphics* scene);

    public: virtual bool readFrame(Graphics* graphics, JavaArray<int32_t> pixels, int32_t width, int32_t height);
    public: //array parameters by reference: temporaries

    public: virtual int32_t clipViewport(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);

    public: virtual void restoreViewport(Graphics* graphics, int32_t saved, int32_t x, int32_t y, int32_t width, int32_t height);

    public: virtual bool viewport(Graphics* graphics, int32_t x, int32_t y, float scaleX, float scaleY);

    public: virtual bool supportsSliderRotation();

    public: virtual void rotateSlider(Graphics* graphics, double zoom, int32_t angle, int32_t centerX, int32_t centerY);

    public: virtual bool supportsWidthScale();

    public: virtual Graphics* scaleWidth(Graphics* graphics, float widthScale, int32_t originX);

    public: virtual void reflect(Graphics* graphics, double zoom, int32_t y, int32_t height);

    public: virtual void transform(Graphics* graphics, double zoom);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
