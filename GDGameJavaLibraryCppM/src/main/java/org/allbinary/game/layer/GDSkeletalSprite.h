
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H
        #define ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H

        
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
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/HashMap.h>
class Image;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Factory;
#if !__has_include("org/allbinary/game/layer/GDWorldImage.h") && __has_include("GDWorldImage.h")
#include "GDWorldImage.h"
#else
class GDWorldImage;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // A single optional animation binding per live layer. 
class GDSkeletalSprite
            : public virtual Object
             {
public: class Factory;
/*protected*/ public: class Texture;

    private: static JavaVar<GDSkeletalSprite*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDSkeletalSprite*>, &EMPTY_owner> EMPTY;

    private: static JavaVar<HashMap<std::string, Factory*>*>& FACTORIES_owner();
    private: static /*final*/JavaFin<HashMap<std::string, Factory*>*> FACTORIES;

//inner= member=true isStatic=static
public: class Factory
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Factory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Factory(JavaBlank javaBlank);
        
                //@Throws(Exception.constructor)
            
    public: virtual GDSkeletalSprite* create(int32_t width, int32_t height);

};

            
//inner= member=true isStatic=static
/*protected*/ public: class Texture
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Texture(JavaBlank javaBlank);
        
    public: /*final*/int32_t width = {};

    public: /*final*/int32_t height = {};

    public: /*final*/JavaFin<JavaArray<int32_t>> pixels = {};

public: Texture(std::string asset);
public: void javaConstruct(std::string asset);

};

            
    public: static void register_(std::string key, Factory* factory);

                //@Throws(Exception.constructor)
            
    public: static void update(GDGameLayer* layer, std::string key, int64_t millis);


            
    public: GDSkeletalSprite();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSkeletalSprite(JavaBlank javaBlank);
        
    private: double fractionalMillis = {};

    /*protected*/ public: float horizontalAnchor = {};

    /*protected*/ public: float verticalAnchor = {};

    public: int32_t offsetX(int32_t width);

    public: int32_t offsetY(int32_t height);

    public: int64_t scaledMillis(int64_t elapsed, float speed);

    /*protected*/ public: virtual void setMixDuration(float seconds);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual JavaArray<int32_t> advance(std::string clip, int64_t millis);

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H_COMPLETE
        #if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
