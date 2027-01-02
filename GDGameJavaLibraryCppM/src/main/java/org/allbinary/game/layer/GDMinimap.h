
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H
        #define ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H

        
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
        
#include <java/util/ArrayList.h>
#include <java/util/Arrays.h>
class Graphics;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/layer/GDRichText.h") && __has_include("GDRichText.h")
#include "GDRichText.h"
#else
class GDRichText;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Projects live layer positions into a fixed map or a player-relative radar. 
class GDMinimap
            : public virtual Object
             {

    private: static JavaVar<GDMinimap*>& NONE_owner();
    public: static JavaOwned<JavaVar<GDMinimap*>, &NONE_owner> NONE;


            
    public: GDMinimap();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDMinimap(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<ArrayList<JavaArray<int32_t>>*> dots = {};

    private: JavaArray<int32_t> pixels = {};

    private: int32_t used = {};

    private: int32_t count = {};

    private: int32_t width = {};

    private: int32_t height = {};

    private: int32_t shiftX = {};

    private: int32_t shiftY = {};

    private: bool follow = {};

    private: bool round = {};

    private: bool rotate = {};

    private: double sweep = {};

    private: double speed = {};

    private: double focusX = {};

    private: double focusY = {};

    private: double angle = {};

    private: double radiusX = {};

    private: double radiusY = {};

    private: double scaleX = {};

    private: double scaleY = {};

    public: void begin(GDGameLayer* map, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int32_t shiftX, int32_t shiftY, int64_t elapsed);

    public: void focus(BasicArrayList* candidates);

                //@Throws(Exception.constructor)
            
    public: void mark(BasicArrayList* layers, std::string color, std::string shape, double size, bool edge, bool rotateMarker);

    public: void finish();

    private: void line(int32_t x1, int32_t y1, int32_t x2, int32_t y2, int32_t rgb);

    public: void paint(Graphics* graphics, int32_t left, int32_t top);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDMINIMAP_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif

        #endif
    
