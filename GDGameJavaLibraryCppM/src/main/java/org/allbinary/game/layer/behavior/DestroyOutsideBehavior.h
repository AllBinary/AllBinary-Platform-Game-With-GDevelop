
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
                *  
                *  By agreeing to this license you and any business entity you represent are
                *  legally bound to the AllBinary Open License Version 1 legal agreement.
                *  
                *  You may obtain the AllBinary Open License Version 1 legal agreement from
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
                *  
                *  Created By: Travis Berthelot  
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class Graphics;
class GDGameLayer;
class GDObject;
class GDUtil;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/behavior/GDBehavior.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class DestroyOutsideBehavior: public GDBehavior {


            
    public: DestroyOutsideBehavior();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit DestroyOutsideBehavior(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<GDUtil*> gdUtil = {};

    public: virtual bool process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics);

    public: virtual bool process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics, double border);

    public: virtual bool process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics, double border, int32_t sceneWidth, int32_t sceneHeight);

    public: virtual int32_t SceneWindowWidth();

    public: virtual int32_t SceneWindowHeight();

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_DESTROYOUTSIDEBEHAVIOR_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDUtil.h>)
#include <org/allbinary/game/layout/GDUtil.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif

        #endif
    
