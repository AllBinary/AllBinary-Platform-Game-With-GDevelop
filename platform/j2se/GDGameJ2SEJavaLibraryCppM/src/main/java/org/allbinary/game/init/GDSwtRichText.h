
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H
        #define ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Float.h"
        
#include <java/awt/BasicStroke.h>
#include <java/awt/AwtColor.h>
#include <java/awt/AwtFont.h>
#include <java/awt/Graphics2D.h>
#include <java/awt/RenderingHints.h>
#include <java/awt/AwtShape.h>
#include <java/awt/font/FontRenderContext.h>
#include <java/awt/font/LineBreakMeasurer.h>
#include <java/awt/font/TextAttribute.h>
#include <java/awt/font/TextLayout.h>
#include <java/awt/geom/AffineTransform.h>
#include <java/awt/image/BufferedImage.h>
#include <java/awt/image/DataBufferInt.h>
#include <java/text/AttributedString.h>
#include <java/util/ArrayList.h>
#include <java/util/Locale.h>
#include <java/util/Objects.h>
#include <java/util/WeakHashMap.h>
class Graphics;
class GDGameLayer;
#include <org/allbinary/game/layer/GDRichText.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Frame;
//class Span;
#if !__has_include("org/allbinary/game/init/StringBuilder.h") && __has_include("StringBuilder.h")
#include "StringBuilder.h"
#else
class StringBuilder;
#endif
//class Line;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Lay out styled labels into transparent pixels for the existing game graphics surface. 
class GDSwtRichText: public GDRichText::Renderer {
private: class Span;
private: class Line;
private: class Frame;

    private: static JavaVar<FontRenderContext*>& CONTEXT_owner();
    private: static /*final*/JavaFin<FontRenderContext*> CONTEXT;

//inner= member=true isStatic=static
private: class Span
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*/
    public: static int32_t color(std::string value);
/**/


    public: using JavaTwoStep = void;
    public: explicit Span(JavaBlank javaBlank);
        
    public: int32_t begin = {};

    public: int32_t end = {};

    public: int32_t style = {};

    public: int32_t size = {};

    public: int32_t color_ = {};

    public: int32_t outline = {};

    public: int32_t shadow = {};

    public: float spacing = {};

    public: std::string family = {};

public: Span(GDRichText* base);
public: void javaConstruct(GDRichText* base);

public: Span(Span* source);
public: void javaConstruct(Span* source);

    public: bool apply(std::string tag);

    public: void attribute(AttributedString* text);

};

            
//inner= member=true isStatic=static
private: class Line
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Line(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<TextLayout*> layout = {};

    public: /*final*/int32_t start = {};

    public: /*final*/int32_t baseline = {};

public: Line(TextLayout* layout, int32_t start, int32_t baseline);
public: void javaConstruct(TextLayout* layout, int32_t start, int32_t baseline);

};

            
    private: static std::string parse(std::string source, GDRichText* base, ArrayList<Span*>* spans);

//inner= member=true isStatic=static
private: class Frame
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Frame(JavaBlank javaBlank);
        
    public: /*final*/std::string source = {};

    public: /*final*/int32_t signature = {};

    public: /*final*/int32_t width = {};

    public: /*final*/int32_t height = {};

    public: /*final*/JavaFin<JavaArray<int32_t>> pixels = {};

public: Frame(GDRichText* style, std::string source, int32_t signature);
public: void javaConstruct(GDRichText* style, std::string source, int32_t signature);

};

            

            
    public: GDSwtRichText();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSwtRichText(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<WeakHashMap<GDRichText*, Frame*>*> cache = {};

    public: bool paint(GDRichText* style, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y);

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_GDSWTRICHTEXT_H_COMPLETE
        #if __has_include(<java/awt/BasicStroke.h>)
#include <java/awt/BasicStroke.h>
#endif
#if __has_include(<java/awt/AwtColor.h>)
#include <java/awt/AwtColor.h>
#endif
#if __has_include(<java/awt/AwtFont.h>)
#include <java/awt/AwtFont.h>
#endif
#if __has_include(<java/awt/Graphics2D.h>)
#include <java/awt/Graphics2D.h>
#endif
#if __has_include(<java/awt/RenderingHints.h>)
#include <java/awt/RenderingHints.h>
#endif
#if __has_include(<java/awt/AwtShape.h>)
#include <java/awt/AwtShape.h>
#endif
#if __has_include(<java/awt/font/FontRenderContext.h>)
#include <java/awt/font/FontRenderContext.h>
#endif
#if __has_include(<java/awt/font/LineBreakMeasurer.h>)
#include <java/awt/font/LineBreakMeasurer.h>
#endif
#if __has_include(<java/awt/font/TextAttribute.h>)
#include <java/awt/font/TextAttribute.h>
#endif
#if __has_include(<java/awt/font/TextLayout.h>)
#include <java/awt/font/TextLayout.h>
#endif
#if __has_include(<java/awt/geom/AffineTransform.h>)
#include <java/awt/geom/AffineTransform.h>
#endif
#if __has_include(<java/awt/image/BufferedImage.h>)
#include <java/awt/image/BufferedImage.h>
#endif
#if __has_include(<java/awt/image/DataBufferInt.h>)
#include <java/awt/image/DataBufferInt.h>
#endif
#if __has_include(<java/text/AttributedString.h>)
#include <java/text/AttributedString.h>
#endif
#if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/Locale.h>)
#include <java/util/Locale.h>
#endif
#if __has_include(<java/util/Objects.h>)
#include <java/util/Objects.h>
#endif
#if __has_include(<java/util/WeakHashMap.h>)
#include <java/util/WeakHashMap.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDRichText.h>)
#include <org/allbinary/game/layer/GDRichText.h>
#endif
#if __has_include("org/allbinary/game/init/StringBuilder.h")
#include "org/allbinary/game/init/StringBuilder.h"
#endif

        #endif
    
