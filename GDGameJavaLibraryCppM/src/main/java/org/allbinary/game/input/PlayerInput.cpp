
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
        



        #ifndef ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_CPP
        #define ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/input/PlayerInput.h"
        
#include <org/allbinary/game/score/displayable/HighScoreTextBox.h>
#include <org/allbinary/game/ag/ai/scroller/TerrainPatrolAI.h>
#include <org/allbinary/game/configuration/GameDifficultyOptions.h>
#include <org/allbinary/game/configuration/LoadGameForm.h>
#include <org/allbinary/game/displayable/canvas/GameInputMappingCanvas.h>
#include <org/allbinary/game/score/HighScoresCanvasLevelChangeInputProcessor.h>
#include <org/allbinary/input/motion/touch/action/ReleaseTouchInputToGameKeyEventAction.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/displayable/canvas/CheatGameInputProcessor.h>
#include <org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.h>
#include <org/allbinary/game/displayable/canvas/OverlayPaintable.h>
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>
#include <org/allbinary/game/input/GameInputProcessorComposite.h>
#include <org/allbinary/game/input/PlayerInput.h>
#include <org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <string>
#include <type_traits>
#include <vector>
template<class T, class A> static bool cppDesktopNull(const std::vector<T,A>& value) { return value.empty(); }
template<class T> static bool cppDesktopNull(const T& value) {
    if constexpr (std::is_same_v<T, std::string>) return value.empty();
    else if constexpr (std::is_pointer_v<T>) return value == nullptr;
    else return false;
}


            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/game/input/event/DownKeyEventListenerInterface.h>

      
#include <org/allbinary/game/input/event/UpKeyEventListenerInterface.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/input/PlayerGameInput.h")
#include "org/allbinary/game/input/PlayerGameInput.h"
#elif __has_include("PlayerGameInput.h")
#include "PlayerGameInput.h"
#endif
#if __has_include("org/allbinary/game/input/GameKeyEvent.h")
#include "org/allbinary/game/input/GameKeyEvent.h"
#elif __has_include("GameKeyEvent.h")
#include "GameKeyEvent.h"
#endif
#if __has_include("org/allbinary/game/input/AllBinaryEventObject.h")
#include "org/allbinary/game/input/AllBinaryEventObject.h"
#elif __has_include("AllBinaryEventObject.h")
#include "AllBinaryEventObject.h"
#endif


PlayerInput::PlayerInput(BasicArrayList* keyEventList, BasicArrayList* removalKeyEventList, BasicArrayList* gameKeyEventList, BasicArrayList* removalGameKeyEventList, int32_t playerInputId) : PlayerGameInput(gameKeyEventList, removalGameKeyEventList, playerInputId){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->keyEventList= keyEventList;
    
this->removalKeyEventList= removalKeyEventList;
    
}

//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto PlayerInput::onDownKey(int32_t keyInteger) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

                        if(keyInteger > 0)
                        
                                    {
                                    this->addKey(keyInteger);
    

                                    }
                                
                        else {
                            
                        }
                            
}

//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto PlayerInput::onUpKeyEvent(int32_t keyInteger) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

                        if(keyInteger > 0)
                        
                                    {
                                    this->addKeyForRemoval(keyInteger);
    

                                    }
                                
                        else {
                            
                        }
                            
}

//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto PlayerInput::addKey(int32_t keyInteger) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

                        if(this->isRemoveDuplicateKeyPresses && this->keyEventList->contains(keyInteger))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(true)
                        
                                    {
                                    ([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->keyEventList, keyInteger));;
    

                                    }
                                
                        else {
                            this->logUtil->putF("Danger Passed Null KeyEvent", this, this->commonStrings->ADD);
    

                        }
                            
}

//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto PlayerInput::addKeyForRemoval(int32_t keyInteger) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->removalKeyEventList, keyInteger));;
    
}

//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto PlayerInput::isKeyForRemoval(int32_t keyInteger) -> bool{
java::lang::Object::MonitorGuard methodMonitor(this);



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->removalKeyEventList->contains(keyInteger);;
}

//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto PlayerInput::clear() -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
PlayerGameInput::clear();
    
this->keyEventList->clear();
    
}

//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto PlayerInput::removeNonAIInputGameKeyEvents() -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
PlayerGameInput::removeNonAIInputGameKeyEvents();
    

    BasicArrayList* list = this->keyEventList;;
    



        
                        for (
    int32_t index = list->size();--index >= 0; )
        {
list->removeAt(index);
    
}

}

//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto PlayerInput::update() -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
PlayerGameInput::update();
    

    BasicArrayList* removeList = this->removalKeyEventList;;
    

    BasicArrayList* list = this->keyEventList;;
    

    int32_t size = removeList->size();;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

    Object* anyType = removeList->objectArray[index];;
    



        
                        for (
    int32_t index2 = list->size();--index2 >= 0; )
        {

                        if(list->objectArray[index2] == anyType)
                        
                                    {
                                    list->removeAt(index2);
    

                                    }
                                
}

}

removeList->clear();
    
}




        #endif //ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_CPP
