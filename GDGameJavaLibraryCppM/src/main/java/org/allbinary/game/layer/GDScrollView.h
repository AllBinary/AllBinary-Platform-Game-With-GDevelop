
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H
        #define ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
class Graphics;
class Image;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDWorldImage.h") && __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#else
class GDWorldImage;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // A vertical ScrollableText surface with a fixed track and a draggable thumb. 
class GDScrollView
            : public virtual Object
             {

    private: static JavaVar<GDScrollView*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDScrollView*>, &EMPTY_owner> EMPTY;

    public: using JavaTwoStep = void;
    public: explicit GDScrollView(JavaBlank javaBlank);
        
    private: int32_t width = {};

    private: int32_t height = {};

    private: int32_t track = {};

    private: int32_t thumb = {};

    private: int32_t stride = {};

    private: int32_t limit = {};

    private: JavaArray<int32_t> pixels = {};

    private: JavaArray<int32_t> view = {};

    private: int32_t pointer = {};

    private: int32_t start = {};

    private: int32_t initial = {};

    private: bool thumbDrag = {};

    private: bool page = {};

    private: int32_t offset = {};

private: GDScrollView();
public: void javaConstruct();

public: GDScrollView(std::string asset, int32_t width, int32_t height, int32_t track, int32_t thumb);
public: void javaConstruct(std::string asset, int32_t width, int32_t height, int32_t track, int32_t thumb);

    public: int32_t position();

    public: int32_t range();

    private: int32_t thumbY(int32_t position);

    public: void drag(int32_t id, int32_t x, int32_t y, int32_t currentY, bool released);

    public: void end();

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDSCROLLVIEW_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif

        #endif
    
