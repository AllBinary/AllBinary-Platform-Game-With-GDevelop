
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H
        #define ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Arrays.h>
class Graphics;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/GDRichText.h") && __has_include("GDRichText.h")
#include "GDRichText.h"
#else
class GDRichText;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Screen controls and outline for a primitive drawing object. 
class GDViewControl
            : public virtual Object
             {

    private: static JavaVar<GDViewControl*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDViewControl*>, &EMPTY_owner> EMPTY;


            
    public: GDViewControl();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDViewControl(JavaBlank javaBlank);
        
    private: int32_t width = {};

    private: int32_t size = {};

    private: int32_t color = {};

    private: int32_t trackHeight = {};

    private: double low = {};

    private: double high = {};

    private: double spacing = {};

    private: double value_ = {};

    private: bool checkbox_ = {};

    private: bool checked_ = {};

    private: bool readOnly = {};

    private: bool topAligned = {};

    public: void meter(int32_t width, int32_t height, double maximum, double value_);

    public: double maximum();

    public: bool isMeter();

    private: bool border = {};

    private: int32_t left = {};

    private: int32_t top = {};

    private: int32_t right = {};

    private: int32_t bottom = {};

    public: int32_t outline = {};

    public: int32_t thickness = {};

    private: bool drawBorder = {};

    public: int32_t parseColor(std::string tint);

    public: void slider(int32_t length, int32_t height, int32_t thumb, int32_t tint, double minimum, double maximum, double interval, double initial);

    public: void checkbox(int32_t side, int32_t tint, bool initial);

    public: void setChecked(bool value_);

    public: void setReadOnly(bool readOnly);

    public: bool checked();

    public: void setValue(double next);

    public: void setMaximum(double maximum);

    public: double value();

    public: bool contains(int32_t x, int32_t y);

    public: void input(int32_t x, bool press);

    public: void rectangle(int32_t x1, int32_t y1, int32_t x2, int32_t y2, int32_t tint);

    public: void beginFrame();

    private: JavaArray<int32_t> pixels = {};

    private: int32_t lineColor = {};

    private: int32_t filledWidth = {};

    private: void paintMeter(Graphics* graphics, int32_t x, int32_t y);

    private: void edge(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);

    public: void paint(Graphics* graphics, int32_t x, int32_t y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDVIEWCONTROL_H_COMPLETE
        #if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif

        #endif
    
