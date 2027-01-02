
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H
        #define ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
class Font;
class Graphics;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDRichText.h") && __has_include("GDRichText.h")
#include "GDRichText.h"
#else
class GDRichText;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Screen-space speech bubble with a multiline label and optional name tag. 
class GDChatBubble
            : public virtual Object
             {

    private: static JavaVar<GDChatBubble*>& NONE_owner();
    public: static JavaOwned<JavaVar<GDChatBubble*>, &NONE_owner> NONE;

    public: using JavaTwoStep = void;
    public: explicit GDChatBubble(JavaBlank javaBlank);
        
    private: /*final*/int32_t background = {};

    private: /*final*/int32_t tag = {};

    private: std::string message = {};

    private: std::string title = {};

    private: JavaArray<std::string> lines = {};

    private: int32_t x = {};

    private: int32_t y = {};

    private: int32_t width = {};

    private: int32_t height = {};

public: GDChatBubble(std::string background, std::string tag);
public: void javaConstruct(std::string background, std::string tag);

    public: void update(int32_t x, int32_t y, std::string message, std::string title);

    private: /*final*/JavaFin<GDRichText*> style = {};

    private: /*final*/JavaFin<GDRichText*> nameStyle = {};

    private: JavaArray<GDGameLayer*> nameLayers = {};

    public: void nameLayer(GDGameLayer* layer);

    private: JavaArray<int32_t> pixels = {};

    private: JavaArray<int32_t> heading = {};

    public: void paint(Graphics* graphics, GDGameLayer* layer);

    private: void fallback(Graphics* graphics);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Font.h>)
#include <javax/microedition/lcdui/Font.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
