
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H
        #define ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Arrays.h>
class Graphics;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
class GDStrokeSurface
            : public virtual Object
             {

    private: static JavaVar<GDStrokeSurface*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDStrokeSurface*>, &EMPTY_owner> EMPTY;

    public: using JavaTwoStep = void;
    public: explicit GDStrokeSurface(JavaBlank javaBlank);
        
    private: /*final*/int32_t stride = {};

    private: /*final*/int32_t rows = {};

    private: /*final*/JavaFin<JavaArray<int32_t>> pixels = {};

    private: int32_t left_ = {};

    private: int32_t top_ = {};

    private: int32_t right = {};

    private: int32_t bottom = {};

    private: int32_t color = {};

public: GDStrokeSurface(int32_t width, int32_t height);
public: void javaConstruct(int32_t width, int32_t height);

    public: int32_t width();

    public: int32_t height();

    public: int32_t left();

    public: int32_t top();

    public: void setColor(int32_t rgb);

    public: void clear();

    public: void stroke(double x1, double y1, double x2, double y2, double diameter);

    public: int32_t pixel(int32_t x, int32_t y);

    public: GDStrokeSurface* snapshot();

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDSTROKESURFACE_H_COMPLETE
        #if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif

        #endif
    
