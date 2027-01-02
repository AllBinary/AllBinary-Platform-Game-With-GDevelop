
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H
        #define ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>
#include <java/util/Arrays.h>
class Graphics;
class Image;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Light;
//class Obstacle;
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/layer/GDCameraProjection.h") && __has_include("GDCameraProjection.h")
#include "GDCameraProjection.h"
#else
class GDCameraProjection;
#endif
#if !__has_include("org/allbinary/game/layer/GDWorldImage.h") && __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#else
class GDWorldImage;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Additive colored lights with a polar depth buffer for polygon shadows. 
class GDLightMap
            : public virtual Object
             {
private: class Light;
private: class Obstacle;

    private: static JavaVar<GDLightMap*>& NONE_owner();
    public: static JavaOwned<JavaVar<GDLightMap*>, &NONE_owner> NONE;

    private: static inline const /*final*/int32_t RAYS = 1024;

    private: static inline const /*final*/double ANGLE = 2 *Math::PI /GDLightMap::RAYS;

//inner= member=true isStatic=static
private: class Light
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Light(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDGameLayer*> layer = {};

    public: /*final*/bool textured = {};

    public: /*final*/int32_t radius = {};

    public: /*final*/JavaFin<JavaArray<int32_t>> tint = {};

    public: /*final*/JavaFin<JavaArray<int16_t>> ray = {};

    public: /*final*/JavaFin<JavaArray<double>> reach = {};

    public: /*final*/JavaFin<JavaArray<double>> dx = {};

    public: /*final*/JavaFin<JavaArray<double>> dy = {};

public: Light(GDGameLayer* layer, int32_t radius, int32_t red, int32_t green, int32_t blue, std::string texture);
public: void javaConstruct(GDGameLayer* layer, int32_t radius, int32_t red, int32_t green, int32_t blue, std::string texture);

    public: void shadow(JavaArray<double> points);
    public: //array parameters by reference: temporaries

    public: void javaFields();

};

            
//inner= member=true isStatic=static
private: class Obstacle
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Obstacle(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDGameLayer*> layer = {};

    public: /*final*/JavaFin<JavaArray<double>> vertices = {};

    public: /*final*/JavaFin<JavaArray<double>> world = {};

    public: /*final*/double width = {};

    public: /*final*/double height = {};

public: Obstacle(GDGameLayer* layer, double width, double height, JavaArray<double> vertices);
public: void javaConstruct(GDGameLayer* layer, double width, double height, JavaArray<double> vertices);
    public: //array parameters by reference: temporaries

    public: void update();

};

            

            
    public: GDLightMap();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDLightMap(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<ArrayList<Light*>*> lights = {};

    private: /*final*/JavaFin<ArrayList<Obstacle*>*> obstacles = {};

    private: JavaArray<int32_t> pixels = {};

    private: JavaArray<int32_t> colors = {};

    private: int32_t width = {};

    private: int32_t height = {};

    private: int32_t ambient = {};

    private: bool ready = {};
//@Synchronized

    public: void reset();

    public: bool initialized();

    public: void begin(int32_t width, int32_t height, int32_t red, int32_t green, int32_t blue);

                //@Throws(Exception.constructor)
            
    public: void addLight(BasicArrayList* layers, int32_t radius, int32_t red, int32_t green, int32_t blue, std::string texture);

    public: void addObstacle(BasicArrayList* layers, double width, double height, JavaArray<double> points);
    public: //array parameters by reference: temporaries

    public: void finish();
//@Synchronized

    public: void paint(Graphics* graphics);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/Arrays.h>)
#include <java/util/Arrays.h>
#endif
#if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCameraProjection.h")
#include "org/allbinary/game/layer/GDCameraProjection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif

        #endif
    
