
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H
        #define ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/Math.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Clockwise phase follows the four edge durations, with a movable origin. 
class GDRectanglePath
            : public virtual Object
             {

    private: static JavaVar<GDRectanglePath*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDRectanglePath*>, &EMPTY_owner> EMPTY;

    public: using JavaTwoStep = void;
    public: explicit GDRectanglePath(JavaBlank javaBlank);
        
    private: double left = {};

    private: double right = {};

    private: double top = {};

    private: double bottom = {};

    private: double horizontal = {};

    private: double vertical = {};

    private: double progress = {};

    private: std::string easing = {};

    private: int32_t previousX = {};

    private: int32_t previousY = {};

    private: bool clockwise = {};

private: GDRectanglePath();
public: void javaConstruct();

public: GDRectanglePath(GDGameLayer* layer, double width, double height, double horizontal, double vertical, bool clockwise, std::string corner, std::string easing);
public: void javaConstruct(GDGameLayer* layer, double width, double height, double horizontal, double vertical, bool clockwise, std::string corner, std::string easing);

    private: double duration();

    public: void nearestCorner(double x, double y);

    public: void corner(std::string corner);

    private: int32_t edge();

    public: bool matches(std::string condition);

    public: double value(std::string property);

    public: void toggle();

    public: void set(std::string property, double value);

    private: double ease(double t);

                //@Throws(Exception.constructor)
            
    public: void step(GDGameLayer* layer, int64_t millis);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H_COMPLETE
        #if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
