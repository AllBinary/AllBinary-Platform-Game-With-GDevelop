
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H
        #define ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
class Graphics;
class Image;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDRichText.h") && __has_include("GDRichText.h")
#include "GDRichText.h"
#else
class GDRichText;
#endif
#if !__has_include("org/allbinary/game/layer/GDWorldImage.h") && __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#else
class GDWorldImage;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // State transitions for built-in sprite button effects with a single idle frame. 
class GDButtonEffect
            : public virtual Object
             {

    private: static JavaVar<GDButtonEffect*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDButtonEffect*>, &EMPTY_owner> EMPTY;

    public: using JavaTwoStep = void;
    public: explicit GDButtonEffect(JavaBlank javaBlank);
        
    private: std::string mode = {};

    private: std::string state = {};

    private: std::string target_ = {};

    private: std::string easing = {};

    private: int64_t start = {};

    private: int64_t duration = {};

    private: double from = {};

    private: double to = {};

    private: double value_ = {};

    private: int32_t color_ = {};

    private: int32_t fromColor = {};

    private: int32_t toColor = {};

    private: JavaArray<int32_t> source = {};

    private: JavaArray<int32_t> output = {};

    private: int32_t width = {};

    private: int32_t height = {};

    private: int32_t drawWidth = {};

    private: int32_t drawHeight = {};

    private: int32_t thickness = {};

    private: int32_t edge = {};

    private: bool outlined = {};

    private: JavaArray<int32_t> outline = {};

private: GDButtonEffect();
public: void javaConstruct();

public: GDButtonEffect(std::string mode, std::string asset, int32_t thickness, std::string outline);
public: void javaConstruct(std::string mode, std::string asset, int32_t thickness, std::string outline);

    public: std::string target();

    public: double value();

    public: int32_t color();

    private: double ease(double t);

                //@Throws(Exception.constructor)
            
    public: void update(GDGameLayer* layer, std::string next, std::string requested, int64_t now, std::string easing, int64_t millis);

    private: void rasterize(GDGameLayer* layer);

    public: bool paint(Graphics* graphics, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
