
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Random.h>
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Scene-local 2D simplex noise for procedural terrain expressions. 
class GDNoise2D
            : public virtual Object
             {

    private: static const /*final*/double SKEW;

    private: static const /*final*/double UNSKEW;

    private: static /*final*/JavaFin<JavaArray<int32_t>> X;

    private: static /*final*/JavaFin<JavaArray<int32_t>> Y;

    public: using JavaTwoStep = void;
    public: explicit GDNoise2D(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<JavaArray<int32_t>> permutation = {};

    private: int32_t seed_ = {};

public: GDNoise2D();
public: void javaConstruct();

    public: int32_t seed();

    public: void setSeed(int32_t seed_);

    private: double contribution(int32_t i, int32_t j, double x, double y);

    public: double value(double x, double y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H_COMPLETE
        #if __has_include(<java/util/Random.h>)
#include <java/util/Random.h>
#endif

        #endif
    
