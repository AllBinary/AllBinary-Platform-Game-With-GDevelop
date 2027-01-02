
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H
        #define ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/HashMap.h>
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
#if !__has_include("org/allbinary/game/layer/StringBuilder.h") && __has_include("StringBuilder.h")
#include "StringBuilder.h"
#else
class StringBuilder;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
class GDBitmapText
            : public virtual Object
             {

    private: static JavaVar<GDBitmapText*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDBitmapText*>, &EMPTY_owner> EMPTY;

    public: using JavaTwoStep = void;
    public: explicit GDBitmapText(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<HashMap<int32_t, JavaArray<int32_t>>*> glyphs = {};

    private: int32_t lineHeight = {};

    private: int32_t wrap = {};

    private: int32_t atlasWidth = {};

    private: double scale = {};

    private: JavaArray<int32_t> atlas = {};

    private: JavaArray<int32_t> pixels = {};

    private: JavaArray<int32_t> mask = {};

    private: int32_t width_ = {};

    private: int32_t height_ = {};

    private: int32_t tint_ = {};

    private: std::string text_ = {};

    private: bool recolor = {};

    private: std::string outlined = {};

    private: int32_t buttonThickness = {};

    private: int32_t buttonColor = {};

    private: JavaArray<int32_t> buttonPixels = {};

    public: void buttonOutline(int32_t thickness, std::string color);

private: GDBitmapText();
public: void javaConstruct();

public: GDBitmapText(std::string asset, std::string metrics, double scale, int32_t wrap, int32_t tint_, std::string initial);
public: void javaConstruct(std::string asset, std::string metrics, double scale, int32_t wrap, int32_t tint_, std::string initial);

    public: std::string text();

    public: int32_t tint();

    public: int32_t width();

    public: int32_t height();

    public: void setTint(int32_t color);

    private: int32_t wordWidth(int32_t start);

    public: void colorGlyphs(std::string symbols, int32_t rgb);

    public: void setText(std::string value);

    private: void drawGlyph(JavaArray<int32_t> glyph, int32_t dx, int32_t dy);
    private: //array parameters by reference: temporaries

    private: void outline(JavaArray<int32_t> glyph, int32_t dx, int32_t dy);
    private: //array parameters by reference: temporaries

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDBITMAPTEXT_H_COMPLETE
        #if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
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
#if __has_include("org/allbinary/game/layer/StringBuilder.h")
#include "org/allbinary/game/layer/StringBuilder.h"
#endif

        #endif
    
