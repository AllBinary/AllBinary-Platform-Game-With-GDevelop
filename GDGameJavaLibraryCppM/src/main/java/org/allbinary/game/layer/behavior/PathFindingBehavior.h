
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class Graphics;
class GDGameLayer;
class PathFindingLayerInterface;
class GDObject;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/behavior/GDBehavior.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class PathFindingBehavior: public GDBehavior {

    private: static JavaVar<PathFindingBehavior*>& instance_owner();
    private: static /*final*/JavaFin<PathFindingBehavior*> instance;

    public: static PathFindingBehavior* getInstance();

    public: using JavaTwoStep = void;
    public: explicit PathFindingBehavior(JavaBlank javaBlank);
        
private: PathFindingBehavior();
public: void javaConstruct();

    public: virtual bool process(BasicArrayList* gameLayerList, int32_t index, Graphics* graphics);

                //@Throws(Exception.constructor)
            
    public: virtual void setTarget(GDGameLayer* sourceGameLayer, GDGameLayer* targetGameLayer, int32_t x, int32_t y);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_BEHAVIOR_PATHFINDINGBEHAVIOR_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Graphics.h>)
#include <javax/microedition/lcdui/Graphics.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/PathFindingLayerInterface.h>)
#include <org/allbinary/game/layer/PathFindingLayerInterface.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif

        #endif
    
