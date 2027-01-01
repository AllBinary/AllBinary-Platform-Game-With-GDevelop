
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
#include <java/util/ArrayList.h>
#include <java/util/HashMap.h>
#include <java/util/WeakHashMap.h>
class GDGameLayer;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Track;
//class Motion;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
class GDCurvePath
            : public virtual Object
             {
private: class Track;
private: class Motion;

//inner= member=true isStatic=static
private: class Track
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Track();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Track(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<ArrayList<JavaArray<double>>*> points = {};

    public: double length = {};

    public: double x = {};

    public: double y = {};

    public: double cx = {};

    public: double cy = {};

    public: void add(double x, double y);

    public: void cubic(double a, double b, double c, double d, double e, double f);

    public: void parse(std::string svg);

    public: void javaFields();

};

            
//inner= member=true isStatic=static
private: class Motion
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Motion(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<Track*> track = {};

    public: /*final*/double x = {};

    public: /*final*/double y = {};

    public: /*final*/bool repeat = {};

    public: double speed_ = {};

    public: double target = {};

    public: double acceleration = {};

    public: double offset = {};

    public: double angle_ = {};

public: Motion(Track* track, GDGameLayer* layer, bool repeat);
public: void javaConstruct(Track* track, GDGameLayer* layer, bool repeat);

};

            

            
    public: GDCurvePath();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDCurvePath(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<HashMap<std::string, Track*>*> paths = {};

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, Motion*>*> motions = {};

    public: void create(std::string name, std::string svg);

    public: double endpoint(std::string name, bool horizontal);

    public: void scale(std::string name, double x, double y);

    public: void assign(GDGameLayer* owner, std::string name, bool repeat);

    public: void position(GDGameLayer* owner, double offset);

    public: void accelerate(GDGameLayer* owner, double target, double amount);

    public: double speed(GDGameLayer* owner);

    public: double angle(GDGameLayer* owner);

                //@Throws(Exception.constructor)
            
    public: void step(GDGameLayer* layer, int64_t delta);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<java/util/WeakHashMap.h>)
#include <java/util/WeakHashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif

        #endif
    
