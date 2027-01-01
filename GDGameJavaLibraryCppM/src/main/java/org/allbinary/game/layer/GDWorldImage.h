
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H
        #define ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
class Graphics;
class Image;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Source;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Unscaled single-frame scene images, projected around the sprite center. 
class GDWorldImage
            : public virtual Object
             {
public: class Source;

//inner= member=true isStatic=static
public: class Source
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Source();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Source(JavaBlank javaBlank);
        
                //@Throws(Exception.constructor)
            
    public: virtual Image* load(std::string resource);

};

            
    private: static JavaVar<Source*>& loader_owner();
    private: static JavaVar<Source*> loader;

    public: static void install(Source* loader);

                //@Throws(Exception.constructor)
            
    public: static Image* load(std::string resource);

    private: static int32_t panelCoordinate(int32_t position, int32_t span, int32_t sourceSpan, int32_t start, int32_t end, bool tiled);

    private: static int32_t tint(int32_t pixel, int32_t tint);

    public: using JavaTwoStep = void;
    public: explicit GDWorldImage(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<Image*> source = {};

    private: /*final*/int32_t width = {};

    private: /*final*/int32_t height = {};

    private: JavaArray<int32_t> original = {};

    private: bool suppliedFrame = {};
//@Synchronized

    public: void setFrame(JavaArray<int32_t> pixels);
    public: //array parameters by reference: temporaries

    private: JavaArray<int32_t> rotated = {};

    private: int32_t lastWidth = {};

    private: int32_t lastHeight = {};

    private: int32_t lastAngle = {};

public: GDWorldImage(std::string resource);
public: void javaConstruct(std::string resource);

    public: Image* getSource();

public: GDWorldImage(Image* image);
public: void javaConstruct(Image* image);

    public: GDWorldImage* filter(std::string type, int32_t amount, int32_t color);

    private: JavaArray<int32_t> panelPixels = {};

    private: int32_t panelWidth = {};

    private: int32_t panelHeight = {};

    private: JavaArray<int32_t> panelBorders = {};

    private: bool tiledPanel = {};

    public: void panel(Graphics* graphics, int32_t x, int32_t y, int32_t w, int32_t h, JavaArray<int32_t> borders, bool tiled);
    public: //array parameters by reference: temporaries

    private: int32_t lastAlpha = {};

    private: JavaArray<Image*> translucent = {};

    private: Image* tileImage(int32_t opacity);

    private: JavaArray<Image*> repeated = {};

    private: Image* repeatedTile();

    public: void tile(Graphics* graphics, int32_t x, int32_t y, int32_t w, int32_t h, int32_t offsetX, int32_t offsetY, int32_t opacity);

    public: void region(Graphics* graphics, int32_t x, int32_t y, int32_t maskX, int32_t maskY, int32_t maskWidth, int32_t maskHeight);

    private: int32_t lastTint = {};

    public: void draw(Graphics* graphics, int32_t x, int32_t y, int32_t angle, int32_t w, int32_t h);
//@Synchronized

    public: void draw(Graphics* graphics, int32_t x, int32_t y, int32_t angle, int32_t w, int32_t h, int32_t tint);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif

        #endif
    
