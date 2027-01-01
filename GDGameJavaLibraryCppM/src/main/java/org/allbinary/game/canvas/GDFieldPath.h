
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/Arrays.h>
class GDGameLayer;
class GDMarchingField;
class GDPrimitiveDrawing;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
class GDFieldPath
            : public virtual Object
             {

    public: using JavaTwoStep = void;
    public: explicit GDFieldPath(JavaBlank javaBlank);
        
    private: /*final*/double width = {};

    private: /*final*/double height = {};

    private: /*final*/double minimumLength = {};

    private: JavaArray<double> x = {};

    private: JavaArray<double> y = {};

    private: int32_t count = {};

    private: int64_t frame = {};

    private: double length = {};

    private: bool start = {};

    private: bool vertex = {};

    private: bool done = {};

    private: bool drawing = {};

    public: double hitX = {};

    public: double hitY = {};

public: GDFieldPath(double width, double height, double minimumLength);
public: void javaConstruct(double width, double height, double minimumLength);

    private: void append(double x, double y);

    public: void reset(bool down, double x, double y);

    public: bool step(int64_t frame, bool down, double x, double y);

    public: bool condition(std::string type);

    private: bool crossed();

    public: bool intersects(GDMarchingField* field, double x, double y);

    public: void deposit(GDMarchingField* field);

    public: void display(GDGameLayer* layer, double x, double y);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDFIELDPATH_H_COMPLETE
        #if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDMarchingField.h>)
#include <org/allbinary/game/layer/GDMarchingField.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDPrimitiveDrawing.h>)
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>
#endif

        #endif
    
