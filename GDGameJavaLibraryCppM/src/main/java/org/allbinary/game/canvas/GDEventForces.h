
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/WeakHashMap.h>
class GDGameLayer;
class GDObject;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Motion;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
class GDEventForces
            : public virtual Object
             {
private: class Motion;

//inner= member=true isStatic=static
private: class Motion
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Motion();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Motion(JavaBlank javaBlank);
        
    public: double vx = {};

    public: double vy = {};

    public: double xFraction = {};

    public: double yFraction = {};

    public: double angleFraction = {};

    public: int64_t impulseFrame = {};

    public: double frameX = {};

    public: double frameY = {};

    public: void javaFields();

};

            

            
    public: GDEventForces();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDEventForces(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<WeakHashMap<GDObject*, Motion*>*> motions = {};

    public: void setVelocity(GDGameLayer* layer, double x, double y);

    public: void add(GDGameLayer* layer, double degrees, double speed);

    public: double speed(GDGameLayer* layer);

    public: double angle(GDGameLayer* layer);

    public: void reflectNormal(GDGameLayer* layer, double nx, double ny);

    public: void reflect(GDGameLayer* layer, bool horizontal, int32_t sign);

    public: void stop(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: void impulse(GDGameLayer* layer, double degrees, double speed, int64_t elapsed);

    public: double component(GDGameLayer* layer, bool horizontal, int64_t frame);

    public: void impulseXY(GDGameLayer* layer, double vx, double vy, int64_t elapsed);

    public: void impulseXY(GDGameLayer* layer, double vx, double vy, int64_t elapsed, int64_t frame);

    public: void moveBy(GDGameLayer* layer, double dx, double dy, int64_t elapsed);

                //@Throws(Exception.constructor)
            
    public: void rotate(GDGameLayer* layer, double degrees);

    private: void advance(GDGameLayer* layer, Motion* motion, double x, double y, int64_t elapsed);

                //@Throws(Exception.constructor)
            
    public: void step(BasicArrayList* layers, int64_t elapsed);

    public: void reset();

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H_COMPLETE
        #if __has_include(<java/util/WeakHashMap.h>)
#include <java/util/WeakHashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif

        #endif
    
