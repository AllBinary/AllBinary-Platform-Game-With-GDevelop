
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/HashMap.h>
class Image;
class GDWorldImage;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Rule;
//class Hsl;
#if !__has_include("org/allbinary/game/canvas/GDInstructionOperands.h") && __has_include("GDInstructionOperands.h")
#include "GDInstructionOperands.h"
#else
class GDInstructionOperands;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
class GDRecolorizer
            : public virtual Object
             {
public: class Hsl;
public: class Rule;

    private: static JavaVar<GDRecolorizer*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDRecolorizer*>, &EMPTY_owner> EMPTY;

//inner= member=true isStatic=static
public: class Hsl
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Hsl(JavaBlank javaBlank);
        
    public: double hue = {};

    public: double saturation = {};

    public: double lightness = {};

public: Hsl(int32_t color);
public: void javaConstruct(int32_t color);

    public: void set(int32_t color);

};

            
//inner= member=true isStatic=static
public: class Rule
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*/
    public: static double clamp(double value);

    public: static double wrap(double value);
/**/


    public: using JavaTwoStep = void;
    public: explicit Rule(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<Hsl*> from = {};

    public: /*final*/JavaFin<Hsl*> to = {};

    public: /*final*/double hueScope = {};

    public: /*final*/double saturationScope = {};

    public: /*final*/double lightnessScope = {};

public: Rule(int32_t from, int32_t to, double hue, double saturation, double lightness);
public: void javaConstruct(int32_t from, int32_t to, double hue, double saturation, double lightness);

    public: bool matches(Hsl* pixel);

    public: int32_t rgb(Hsl* pixel);

};

            
    public: static void apply(JavaArray<int32_t> pixels, JavaArray<Rule*> rules);
    public: //array parameters by reference: temporaries

    public: using JavaTwoStep = void;
    public: explicit GDRecolorizer(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<JavaArray<Rule*>> rules = {};

    private: /*final*/JavaFin<JavaArray<JavaArray<GDWorldImage*>>> sources = {};

    private: /*final*/JavaFin<HashMap<GDWorldImage*, GDWorldImage*>*> rendered = {};

private: GDRecolorizer();
public: void javaConstruct();

public: GDRecolorizer(GDRecolorizer* previous, JavaArray<JavaArray<GDWorldImage*>> sources, Rule* rule);
public: void javaConstruct(GDRecolorizer* previous, JavaArray<JavaArray<GDWorldImage*>> sources, Rule* rule);
    public: //array parameters by reference: temporaries

    public: GDWorldImage* frame(int32_t animation, int32_t frame);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H_COMPLETE
        #if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDWorldImage.h>)
#include <org/allbinary/game/layer/GDWorldImage.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#endif

        #endif
    
