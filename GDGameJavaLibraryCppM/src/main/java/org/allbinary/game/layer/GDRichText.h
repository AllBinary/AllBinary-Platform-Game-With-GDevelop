
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H
        #define ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
class Graphics;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif
//class Renderer;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Text properties used by BBText and label-effect events. 
class GDRichText
            : public virtual Object
             {
public: class Renderer;

//inner= member=true isStatic=static
public: class Renderer
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Renderer();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Renderer(JavaBlank javaBlank);
        
    public: virtual bool paint(GDRichText* style, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y);

};

            
    private: static JavaVar<GDRichText*>& NONE_owner();
    public: static JavaOwned<JavaVar<GDRichText*>, &NONE_owner> NONE;

    private: static JavaVar<Renderer*>& renderer_owner();
    private: static JavaVar<Renderer*> renderer;

    public: static void install(Renderer* renderer);

    public: static int32_t rgb(std::string value);


            
    public: GDRichText();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDRichText(JavaBlank javaBlank);
        
    public: bool markup = {};

    public: std::string family = {};

    public: std::string align = {};

    public: int32_t size = {};

    public: double fontScale = {};

    public: double fontPixels = {};

    public: double naturalWrap = {};

    public: void refreshDimensions();

    public: int32_t wrap = {};

    public: int32_t color = {};

    public: int32_t outline = {};

    public: int32_t outlineWidth = {};

    public: bool shadow = {};

    public: int32_t shadowColor = {};

    public: int32_t distance = {};

    public: double direction = {};

    public: int32_t drawnLines = {};

    public: int32_t drawnStyles = {};

    public: void configure(std::string font, std::string alignment, int32_t fontSize, int32_t color, int32_t width);

    public: void configureOutlined(std::string alignment, int32_t fontSize, int32_t color, int32_t width, std::string strokeColor, int32_t strokeWidth);

    public: bool paint(Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
