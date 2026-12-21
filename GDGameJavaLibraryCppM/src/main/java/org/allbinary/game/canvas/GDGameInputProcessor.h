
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
class Animation;
class SpecialAnimation;
class GameInputStrings;
class PlayerGameInput;
class PlayerInput;
class GameKeyEvent;
class AllBinaryLayerManager;
class CommonStrings;
class LogUtil;
class BasicArrayList;
class BasicArrayListD;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDSpecialAnimation.h") && __has_include("GDSpecialAnimation.h")
#include "GDSpecialAnimation.h"
#else
class GDSpecialAnimation;
#endif
#if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") && __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameInputProcessor
            : public virtual Object
             {


            
    public: GDGameInputProcessor();
        
    /*protected*/ public: LogUtil* logUtil;

    private: GameInputStrings* gameInputStrings;

    private: BasicArrayList* gameKeyEventList;

    private: BasicArrayList* removalGameKeyEventList;

    private: BasicArrayList* keyEventList;

    private: BasicArrayList* removalKeyEventList;

    private: PlayerGameInput* playerGameInput;

                //@Throws(Exception.constructor)
            
    public: void process(AllBinaryLayerManager* allbinaryLayerManager, Animation* specialAnimation);

                //@Throws(Exception.constructor)
            
    public: void processInput(AllBinaryLayerManager* allbinaryLayerManager);

    public: PlayerGameInput* getPlayerGameInput();

    public: BasicArrayList* getGameKeyEventList();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H_COMPLETE
        #if __has_include(<org/allbinary/animation/Animation.h>)
#include <org/allbinary/animation/Animation.h>
#endif
#if __has_include(<org/allbinary/animation/special/SpecialAnimation.h>)
#include <org/allbinary/animation/special/SpecialAnimation.h>
#endif
#if __has_include(<org/allbinary/game/input/GameInputStrings.h>)
#include <org/allbinary/game/input/GameInputStrings.h>
#endif
#if __has_include(<org/allbinary/game/input/PlayerGameInput.h>)
#include <org/allbinary/game/input/PlayerGameInput.h>
#endif
#if __has_include(<org/allbinary/game/input/PlayerInput.h>)
#include <org/allbinary/game/input/PlayerInput.h>
#endif
#if __has_include(<org/allbinary/game/input/event/GameKeyEvent.h>)
#include <org/allbinary/game/input/event/GameKeyEvent.h>
#endif
#if __has_include(<org/allbinary/layer/AllBinaryLayerManager.h>)
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/LogUtil.h>)
#include <org/allbinary/logic/communication/log/LogUtil.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif

        #endif
    
