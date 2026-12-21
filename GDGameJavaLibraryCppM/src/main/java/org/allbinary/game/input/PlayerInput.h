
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
        



        #ifndef ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H
        #define ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/game/input/event/DownKeyEventListenerInterface.h>
#include <org/allbinary/game/input/event/UpKeyEventListenerInterface.h>

class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/input/PlayerGameInput.h"
#if !__has_include("org/allbinary/game/input/GameKeyEvent.h") && __has_include("GameKeyEvent.h")
#include "GameKeyEvent.h"
#else
class GameKeyEvent;
#endif
#if !__has_include("org/allbinary/game/input/AllBinaryEventObject.h") && __has_include("AllBinaryEventObject.h")
#include "AllBinaryEventObject.h"
#else
class AllBinaryEventObject;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class PlayerInput: public PlayerGameInput, public virtual DownKeyEventListenerInterface, public virtual UpKeyEventListenerInterface {

    private: BasicArrayList* keyEventList = {};

    private: BasicArrayList* removalKeyEventList = {};

public: PlayerInput(BasicArrayList* keyEventList, BasicArrayList* removalKeyEventList, BasicArrayList* gameKeyEventList, BasicArrayList* removalGameKeyEventList, int32_t playerInputId);
//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void onDownKey(int32_t keyInteger);
//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void onUpKeyEvent(int32_t keyInteger);
//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void addKey(int32_t keyInteger);
//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void addKeyForRemoval(int32_t keyInteger);
//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: bool isKeyForRemoval(int32_t keyInteger);
//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void clear();
//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void removeNonAIInputGameKeyEvents();
//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void update();

    public: using PlayerGameInput::onDownKeyEvent;
    public: void onDownKeyEvent(GameKeyEvent* keyInteger) override { return PlayerGameInput::onDownKeyEvent(keyInteger); } //inherited interface method
    public: using PlayerGameInput::onEvent;
    public: void onEvent(AllBinaryEventObject* eventObject) override { return PlayerGameInput::onEvent(eventObject); } //inherited interface method

};

            


        #endif //ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_H_COMPLETE
        #if __has_include(<org/allbinary/game/input/event/DownKeyEventListenerInterface.h>)
#include <org/allbinary/game/input/event/DownKeyEventListenerInterface.h>
#endif
#if __has_include(<org/allbinary/game/input/event/UpKeyEventListenerInterface.h>)
#include <org/allbinary/game/input/event/UpKeyEventListenerInterface.h>
#endif

#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/input/PlayerGameInput.h")
#include "org/allbinary/game/input/PlayerGameInput.h"
#endif
#if __has_include("org/allbinary/game/input/GameKeyEvent.h")
#include "org/allbinary/game/input/GameKeyEvent.h"
#endif
#if __has_include("org/allbinary/game/input/AllBinaryEventObject.h")
#include "org/allbinary/game/input/AllBinaryEventObject.h"
#endif

        #endif
    
