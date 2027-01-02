
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H
        #define ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H

        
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
        
class Graphics;
class Image;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDWorldImage.h") && __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#else
class GDWorldImage;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Grid and map buttons use the authored tile order, including snake layouts. 
class GDLevelSelector
            : public virtual Object
             {

    private: static JavaVar<GDLevelSelector*>& NONE_owner();
    public: static JavaOwned<JavaVar<GDLevelSelector*>, &NONE_owner> NONE;

    public: using JavaTwoStep = void;
    public: explicit GDLevelSelector(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<JavaArray<int32_t>> positions = {};

    private: /*final*/int32_t total = {};

    private: /*final*/int32_t slots = {};

    private: /*final*/JavaFin<JavaArray<Image*>> atlas = {};

    private: /*final*/bool showStars = {};

    private: JavaArray<Object*> stars = {};

    public: int32_t unlocked = {};

    public: int32_t chosen = {};

    public: int32_t page = {};

private: GDLevelSelector();
public: void javaConstruct();

public: GDLevelSelector(std::string resource, int32_t count, int32_t available, bool showStars, JavaArray<int32_t> positions);
public: void javaConstruct(std::string resource, int32_t count, int32_t available, bool showStars, JavaArray<int32_t> positions);
    public: //array parameters by reference: temporaries

    public: void setStars(JavaArray<Object*> values);
    public: //array parameters by reference: temporaries

    public: void goToLevel(int32_t level);

    public: void click(int32_t x, int32_t y);

    private: void region(Graphics* graphics, int32_t index, int32_t width, int32_t height, int32_t x, int32_t y);

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDLEVELSELECTOR_H_COMPLETE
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
    
