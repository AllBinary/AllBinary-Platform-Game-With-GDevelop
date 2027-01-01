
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


PlayerInput::PlayerInput(JavaBlank javaBlank) : PlayerGameInput(javaBlank) {
            (void) javaBlank;
        }

        
PlayerInput::PlayerInput(BasicArrayList* keyEventList, BasicArrayList* removalKeyEventList, BasicArrayList* gameKeyEventList, BasicArrayList* removalGameKeyEventList, int32_t playerInputId) : PlayerInput(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId));
        }
        
auto PlayerInput::javaConstruct(BasicArrayList* keyEventList, BasicArrayList* removalKeyEventList, BasicArrayList* gameKeyEventList, BasicArrayList* removalGameKeyEventList, int32_t playerInputId) -> void
            {
        (JavaTemps(), JavaSuper<PlayerGameInput>{this, gameKeyEventList, removalGameKeyEventList, playerInputId});


                            //For kotlin this is before the body of the constructor.
                    
this->keyEventList= keyEventList;
    
this->removalKeyEventList= removalKeyEventList;
    
}

//@Synchronized

    auto PlayerInput::onDownKey(int32_t keyInteger) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

                        if((JavaTemps(), JavaBoxes::value<int32_t>(keyInteger) > 0))
                        
                                    {
                                    (JavaTemps(), this->addKey(keyInteger));
    

                                    }
                                
                        else {
                            
                        }
                            
}

//@Synchronized

    auto PlayerInput::onUpKeyEvent(int32_t keyInteger) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

                        if((JavaTemps(), JavaBoxes::value<int32_t>(keyInteger) > 0))
                        
                                    {
                                    (JavaTemps(), this->addKeyForRemoval(keyInteger));
    

                                    }
                                
                        else {
                            
                        }
                            
}

//@Synchronized

    auto PlayerInput::addKey(int32_t keyInteger) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);

                        if((JavaTemps(), this->isRemoveDuplicateKeyPresses && javaHere(this->keyEventList)->contains(keyInteger)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if(true)
                        
                                    {
                                    (JavaTemps(), javaHere(this->keyEventList)->add(keyInteger));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(this->logUtil)->putF("Danger Passed Null KeyEvent", this, JavaTemps().keep(javaHere(this->commonStrings)->ADD)));
    

                        }
                            
}

//@Synchronized

    auto PlayerInput::addKeyForRemoval(int32_t keyInteger) -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
(JavaTemps(), javaHere(this->removalKeyEventList)->add(keyInteger));
    
}

//@Synchronized

    auto PlayerInput::isKeyForRemoval(int32_t keyInteger) -> bool{
java::lang::Object::MonitorGuard methodMonitor(this);



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->removalKeyEventList)->contains(keyInteger));;
}

//@Synchronized

    auto PlayerInput::clear() -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
(JavaTemps(), PlayerGameInput::clear());
    
(JavaTemps(), javaHere(this->keyEventList)->clear());
    
}

//@Synchronized

    auto PlayerInput::removeNonAIInputGameKeyEvents() -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
(JavaTemps(), PlayerGameInput::removeNonAIInputGameKeyEvents());
    

    JavaFin<BasicArrayList*> list = this->keyEventList;;
    



        
                        for (
    int32_t index = (JavaTemps(), list->size());--index >= 0; )
        {
(JavaTemps(), list->removeAt(index));
    
}

}

//@Synchronized

    auto PlayerInput::update() -> void{
java::lang::Object::MonitorGuard methodMonitor(this);
(JavaTemps(), PlayerGameInput::update());
    

    JavaFin<BasicArrayList*> removeList = this->removalKeyEventList;;
    

    JavaFin<BasicArrayList*> list = this->keyEventList;;
    

    int32_t size = (JavaTemps(), removeList->size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

    JavaFin<Object*> anyType = (JavaTemps(), javaFresh(removeList->objectArray[index]));;
    



        
                        for (
    int32_t index2 = (JavaTemps(), list->size());--index2 >= 0; )
        {

                        if((JavaTemps(), list->objectArray[index2] == anyType))
                        
                                    {
                                    (JavaTemps(), list->removeAt(index2));
    

                                    }
                                
}

}

(JavaTemps(), removeList->clear());
    
}




        #endif //ORG_ALLBINARY_GAME_INPUT_PLAYERINPUT_CPP
