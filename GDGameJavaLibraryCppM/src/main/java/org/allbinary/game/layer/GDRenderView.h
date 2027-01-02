
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H
        #define ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class Graphics;
class GDProjectEditor;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h") && __has_include("AllBinaryGameLayerManager.h")
#include "AllBinaryGameLayerManager.h"
#else
class AllBinaryGameLayerManager;
#endif
#if !__has_include("org/allbinary/game/layer/GDCameraProjection.h") && __has_include("GDCameraProjection.h")
#include "GDCameraProjection.h"
#else
class GDCameraProjection;
#endif
#if !__has_include("org/allbinary/game/layer/GDGameLayer.h") && __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#else
class GDGameLayer;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
class GDRenderView
            : public virtual Object
             {

    private: static JavaVar<GDRenderView*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDRenderView*>, &EMPTY_owner> EMPTY;


            
    public: GDRenderView();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDRenderView(JavaBlank javaBlank);
        
    private: JavaVar<AllBinaryGameLayerManager*> layers = {};

    public: int32_t left = {};

    public: int32_t top = {};

    private: int32_t width = {};

    private: int32_t height = {};

    private: std::string excluded = {};

    private: std::string projectPart = {};

    public: void showProject(std::string part, int32_t width, int32_t height);

    public: void capture(AllBinaryGameLayerManager* layers, int32_t left, int32_t top, int32_t width, int32_t height, std::string excluded);

                //@Throws(Exception.constructor)
            
    public: bool paint(Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDProjectEditor.h>)
#include <org/allbinary/game/canvas/GDProjectEditor.h>
#endif
#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCameraProjection.h")
#include "org/allbinary/game/layer/GDCameraProjection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

        #endif
    
