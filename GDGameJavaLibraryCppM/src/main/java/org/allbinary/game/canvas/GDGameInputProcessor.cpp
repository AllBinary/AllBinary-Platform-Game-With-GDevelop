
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameInputProcessor.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/util/WeakHashMap.h>

      
#include <java/util/concurrent/ConcurrentLinkedQueue.h>

      
#include <javax/microedition/lcdui/Canvas.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/game/input/GDRGameInputProcessor.h>

      
#include <org/allbinary/animation/special/SpecialAnimation.h>

      
#include <org/allbinary/game/input/GameInputStrings.h>

      
#include <org/allbinary/game/input/PlayerGameInput.h>

      
#include <org/allbinary/game/input/PlayerInput.h>

      
#include <org/allbinary/game/input/event/GameKeyEvent.h>

      
#include <org/allbinary/layer/AllBinaryLayerManager.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif
//#include "org/allbinary/game/canvas/PhysicalKey.h"
#if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#elif __has_include("GDSpecialAnimation.h")
#include "GDSpecialAnimation.h"
#endif


GDGameInputProcessor::GDGameInputProcessor() : GDGameInputProcessor(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameInputProcessor::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDGameInputProcessor::GDGameInputProcessor(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDGameInputProcessor::LETTER_SCENES_owner() -> JavaVar<WeakHashMap<GDSceneGlobals*, ConcurrentLinkedQueue<int32_t>*>*>& { static JavaOnce<JavaVar<WeakHashMap<GDSceneGlobals*, ConcurrentLinkedQueue<int32_t>*>*>> value; return value.get([](JavaVar<WeakHashMap<GDSceneGlobals*, ConcurrentLinkedQueue<int32_t>*>*>& made) { made = (JavaTemps(), javaFresh(JavaNew<WeakHashMap<GDSceneGlobals*, ConcurrentLinkedQueue<int32_t>*>>().get())); }); }
/*final*/JavaFin<WeakHashMap<GDSceneGlobals*, ConcurrentLinkedQueue<int32_t>*>*> GDGameInputProcessor::LETTER_SCENES __attribute__((init_priority(1000))) = std::move(GDGameInputProcessor::LETTER_SCENES_owner());
auto GDGameInputProcessor::NO_LETTERS_owner() -> JavaVar<ConcurrentLinkedQueue<int32_t>*>& { static JavaOnce<JavaVar<ConcurrentLinkedQueue<int32_t>*>> value; return value.get([](JavaVar<ConcurrentLinkedQueue<int32_t>*>& made) { made = (JavaTemps(), javaFresh(JavaNew<ConcurrentLinkedQueue<int32_t>>().get())); }); }
/*final*/JavaFin<ConcurrentLinkedQueue<int32_t>*> GDGameInputProcessor::NO_LETTERS __attribute__((init_priority(1000))) = std::move(GDGameInputProcessor::NO_LETTERS_owner());
decltype(GDGameInputProcessor::activeLetters) GDGameInputProcessor::activeLetters = GDGameInputProcessor::NO_LETTERS;

    auto GDGameInputProcessor::enqueueBoundLetter(int32_t letter, bool down) -> bool{

                        if((JavaTemps(), letter < 'A' || letter > 'Z' || (GDGameInputProcessor::boundLetters&(1<<javaDistance((letter -'A')))) == 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDGameInputProcessor::enqueueLetter(letter, down));;
}


    auto GDGameInputProcessor::registerLetterInput(GDSceneGlobals* scene) -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (GDGameInputProcessor::LETTER_SCENES != nullptr ? javaRaw(GDGameInputProcessor::LETTER_SCENES) : javaRaw(GDGameInputProcessor::LETTER_SCENES_owner()))));


                        if((JavaTemps(), !javaHere(GDGameInputProcessor::LETTER_SCENES)->containsKey(scene)))
                        
                                    {
                                    (JavaTemps(), javaHere(GDGameInputProcessor::LETTER_SCENES)->put(scene, JavaTemps().keep(JavaNew<ConcurrentLinkedQueue<int32_t>>().get())));
    

                                    }
                                


}

}


    auto GDGameInputProcessor::enqueueLetter(int32_t letter, bool down) -> bool{

    JavaFin<ConcurrentLinkedQueue<int32_t>*> events = GDGameInputProcessor::activeLetters;;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(events)) == dynamic_cast<const void*>(javaRaw(GDGameInputProcessor::NO_LETTERS))) || letter < 'A' || letter > 'Z'))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), javaHere(events)->offer(down
                        ?
                                letter
                                :

                             -letter));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDGameInputProcessor::processLetters(GDSceneGlobals* globals, AllBinaryLayerManager* manager) -> void{

    JavaVar<ConcurrentLinkedQueue<int32_t>*> events;;
    

    int32_t polled = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->instructions))->polledLetterMask());;
    
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (GDGameInputProcessor::LETTER_SCENES != nullptr ? javaRaw(GDGameInputProcessor::LETTER_SCENES) : javaRaw(GDGameInputProcessor::LETTER_SCENES_owner()))));


                        if((JavaTemps(), polled != 0 && !javaHere(GDGameInputProcessor::LETTER_SCENES)->containsKey(javaRaw(globals))))
                        
                                    {
                                    (JavaTemps(), GDGameInputProcessor::registerLetterInput(javaRaw(globals)));
    

                                    }
                                

                        if((JavaTemps(), !javaHere(GDGameInputProcessor::LETTER_SCENES)->containsKey(javaRaw(globals))))
                        
                                    {
                                    


        
                        for (
    int32_t key = 'a';(JavaTemps(), key <= 'z' && key < javaHere(globals)->inputProcessorArray.javaLength()); key++)
        {

                        if(
                                        (JavaTemps(), (dynamic_cast<const GDRGameInputProcessor*>(JavaTemps().keep(javaHere(globals)->inputProcessorArray[key])) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), GDGameInputProcessor::registerLetterInput(javaRaw(globals)));
    
break;

                    

                                    }
                                
}


                                    }
                                
(JavaTemps(), events= javaFresh(javaHere(GDGameInputProcessor::LETTER_SCENES)->getOrDefault(javaRaw(globals), javaRaw(GDGameInputProcessor::NO_LETTERS))));
    


}


                        if(this->currentLetters != events)
                        
                                    {
                                    


        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->heldLetters.javaLength()); i++)
        {
(JavaTemps(), this->heldLetters[i]= false);
    
}

this->currentLetters= events;
    

                                    }
                                
GDGameInputProcessor::activeLetters= events;
    

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(events)) == dynamic_cast<const void*>(javaRaw(GDGameInputProcessor::NO_LETTERS)))))
                        
                                    {
                                    GDGameInputProcessor::boundLetters= 0;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaNullable<int32_t> edge = (JavaTemps(), javaHere(events)->poll());;
    

                        if(edge != 
                                    nullptr
                                )
                        
                                    {
                                    
    int32_t letter = (JavaTemps(), Math::abs(edge));;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->instructions))->key(letter, edge > 0));
    
(JavaTemps(), this->heldLetters[letter -'A']= edge > 0);
    

                                    }
                                

    int32_t bindings = polled;;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < this->heldLetters.javaLength()); i++)
        {

    int32_t code = 'a' +i;;
    

                        if((JavaTemps(), code >= javaHere(globals)->inputProcessorArray.javaLength() || !((dynamic_cast<const GDRGameInputProcessor*>(JavaTemps().keep(javaHere(globals)->inputProcessorArray[code])) != nullptr))))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                
(JavaTemps(), bindings |= 1<<javaDistance(i));
    

    bool released = edge != 
                                    nullptr
                                 && edge ==  -('A' +i);;
    

                        if((JavaTemps(), !this->heldLetters[i] && !released))
                        
                                    {
                                    

                        continue;
                    

                                    }
                                

    JavaVar<GameKeyEvent*> key = (JavaTemps(), javaFresh(GameKeyEvent::createEvent(this, int32_t(0), code)));;
    

                        if(released)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->inputProcessorArray[code]))->processReleasedEvent(manager, javaRaw(key)));
    

                                    }
                                
                        else {
                            (JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->inputProcessorArray[code]))->processEvent(manager, javaRaw(key)));
    

                        }
                            
}

GDGameInputProcessor::boundLetters= bindings;
    
}


GDGameInputProcessor::PhysicalKey::PhysicalKey(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDGameInputProcessor::PhysicalKey::PhysicalKey(int32_t code) : PhysicalKey(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(code));
        }
        
auto GDGameInputProcessor::PhysicalKey::javaConstruct(int32_t code) -> void
            {
        (JavaTemps(), this->javaFields());
this->code= code;
    
}


    auto GDGameInputProcessor::PhysicalKey::enqueue(bool down) -> bool{

                        if(!this->bound)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), javaHere(this->edges)->offer(down));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}


                //@Throws(Exception.constructor)
            
    auto GDGameInputProcessor::PhysicalKey::process(GDSceneGlobals* globals, AllBinaryLayerManager* manager, GameKeyEvent* key) -> void{

    bool hasHandler = (JavaTemps(), (dynamic_cast<const GDRGameInputProcessor*>(JavaTemps().keep(javaHere(globals)->inputProcessorArray[this->code])) != nullptr));;
    

                        if((JavaTemps(), !hasHandler && !javaHere(JavaTemps().keep(javaHere(globals)->instructions))->pollsPhysicalKey(javaRaw(this->code))))
                        
                                    {
                                    
                        if(this->bound)
                        
                                    {
                                    this->bound= false;
    
(JavaTemps(), javaHere(this->edges)->clear());
    

                                    }
                                
this->held= false;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->bound= true;
    

    JavaNullable<bool> edge = (JavaTemps(), javaHere(this->edges)->poll());;
    

                        if(edge != 
                                    nullptr
                                )
                        
                                    {
                                    this->held= edge;
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->instructions))->key(javaRaw(this->code), javaRaw(this->held)));
    

                        if(!this->held && hasHandler)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->inputProcessorArray[this->code]))->processReleasedEvent(manager, javaRaw(key)));
    

                                    }
                                

                                    }
                                

                        if(this->held && hasHandler)
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->inputProcessorArray[this->code]))->processEvent(manager, javaRaw(key)));
    

                                    }
                                
}


    auto GDGameInputProcessor::PhysicalKey::javaFields() -> void{
(JavaTemps(), this->edges= javaFresh(JavaNew<ConcurrentLinkedQueue<bool>>().get()));
    
}

auto GDGameInputProcessor::SPACE_owner() -> JavaVar<PhysicalKey*>& { static JavaOnce<JavaVar<PhysicalKey*>> value; return value.get([](JavaVar<PhysicalKey*>& made) { made = (JavaTemps(), javaFresh(JavaNew<PhysicalKey>(32).get())); }); }
/*final*/decltype(GDGameInputProcessor::SPACE) GDGameInputProcessor::SPACE = std::move(GDGameInputProcessor::SPACE_owner());
auto GDGameInputProcessor::CONTROL_owner() -> JavaVar<PhysicalKey*>& { static JavaOnce<JavaVar<PhysicalKey*>> value; return value.get([](JavaVar<PhysicalKey*>& made) { made = (JavaTemps(), javaFresh(JavaNew<PhysicalKey>(17).get())); }); }
/*final*/decltype(GDGameInputProcessor::CONTROL) GDGameInputProcessor::CONTROL = std::move(GDGameInputProcessor::CONTROL_owner());
auto GDGameInputProcessor::RETURN_owner() -> JavaVar<PhysicalKey*>& { static JavaOnce<JavaVar<PhysicalKey*>> value; return value.get([](JavaVar<PhysicalKey*>& made) { made = (JavaTemps(), javaFresh(JavaNew<PhysicalKey>(javaRaw(Canvas::KEY_NUM0)).get())); }); }
/*final*/decltype(GDGameInputProcessor::RETURN) GDGameInputProcessor::RETURN = std::move(GDGameInputProcessor::RETURN_owner());
decltype(GDGameInputProcessor::DIGITS) GDGameInputProcessor::DIGITS = (JavaTemps(), GDGameInputProcessor::createDigitKeys());

    auto GDGameInputProcessor::createDigitKeys() -> JavaArray<PhysicalKey*>{

    JavaArray<PhysicalKey*> keys = (JavaTemps(), JavaArray<PhysicalKey*>(10));;
    
(JavaTemps(), keys[0]= GDGameInputProcessor::RETURN);
    



        
                        for (
    int32_t digit = 1;(JavaTemps(), digit < keys.javaLength()); digit++)
        {
(JavaTemps(), keys[digit]= javaFresh(JavaNew<PhysicalKey>(Canvas::KEY_NUM0 +digit).get()));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return keys;
}


    auto GDGameInputProcessor::createDigitEvents() -> JavaArray<GameKeyEvent*>{

    JavaArray<GameKeyEvent*> events = (JavaTemps(), JavaArray<GameKeyEvent*>(JavaTemps().keep(GDGameInputProcessor::DIGITS.javaLength())));;
    



        
                        for (
    int32_t digit = 0;(JavaTemps(), digit < events.javaLength()); digit++)
        {
(JavaTemps(), events[digit]= javaFresh(GameKeyEvent::createEvent(this, int32_t(0), JavaTemps().keep(javaHere(JavaTemps().keep(GDGameInputProcessor::DIGITS[digit]))->code))));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(events);
}


    auto GDGameInputProcessor::enqueueDigit(int32_t digit, bool down) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(GDGameInputProcessor::DIGITS[digit]))->enqueue(down));;
}


    auto GDGameInputProcessor::enqueueControl(bool down) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(GDGameInputProcessor::CONTROL)->enqueue(down));;
}


    auto GDGameInputProcessor::enqueueSpace(bool down) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(GDGameInputProcessor::SPACE)->enqueue(down));;
}


    auto GDGameInputProcessor::enqueueReturn(bool down) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(GDGameInputProcessor::RETURN)->enqueue(down));;
}


                //@Throws(Exception.constructor)
            
    auto GDGameInputProcessor::process(AllBinaryLayerManager* allbinaryLayerManager, Animation* specialAnimation) -> void{

                        if((JavaTemps(), (dynamic_cast<const void*>(javaRaw(specialAnimation)) == dynamic_cast<const void*>(JavaTemps().keep(SpecialAnimation::getInstance())))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<GDSceneGlobals*> globals = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep((javaCast<GDSpecialAnimation*>(javaRaw(specialAnimation)))))->getGlobals()));;
    
(JavaTemps(), this->processLetters(javaRaw(globals), allbinaryLayerManager));
    
(JavaTemps(), javaHere(GDGameInputProcessor::SPACE)->process(javaRaw(globals), allbinaryLayerManager, javaRaw(this->physicalSpace)));
    
(JavaTemps(), javaHere(GDGameInputProcessor::CONTROL)->process(javaRaw(globals), allbinaryLayerManager, javaRaw(this->physicalControl)));
    



        
                        for (
    int32_t digit = 0;(JavaTemps(), digit < GDGameInputProcessor::DIGITS.javaLength()); digit++)
        {
(JavaTemps(), javaHere(JavaTemps().keep(GDGameInputProcessor::DIGITS[digit]))->process(javaRaw(globals), allbinaryLayerManager, JavaTemps().keep(this->digitEvents[digit])));
    
}


    JavaVar<GameKeyEvent*> gameKeyEvent;;
    

    int32_t size = (JavaTemps(), javaHere(this->gameKeyEventList)->size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), gameKeyEvent= javaFresh(javaCast<GameKeyEvent*>(JavaTemps().keep(javaHere(this->gameKeyEventList)->get(index)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->instructions))->key(JavaTemps().keep(gameKeyEvent->getKey()), true));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->inputProcessorArray[gameKeyEvent->getKey()]))->processEvent(allbinaryLayerManager, javaRaw(gameKeyEvent)));
    
}


    int32_t size2 = (JavaTemps(), javaHere(this->removalGameKeyEventList)->size());;
    



        
                        for (
    int32_t index = 0;index < size2; index++)
        {
(JavaTemps(), gameKeyEvent= javaFresh(javaCast<GameKeyEvent*>(JavaTemps().keep(javaHere(this->removalGameKeyEventList)->get(index)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->instructions))->key(JavaTemps().keep(gameKeyEvent->getKey()), false));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->inputProcessorArray[gameKeyEvent->getKey()]))->processReleasedEvent(allbinaryLayerManager, javaRaw(gameKeyEvent)));
    
}


    JavaNullable<int32_t> keyAsInteger;;
    

    int32_t size3 = (JavaTemps(), javaHere(this->keyEventList)->size());;
    

                        if(size3 > 0)
                        
                                    {
                                    (JavaTemps(), keyAsInteger= JavaBoxes::unbox<JavaNullable<int32_t>>(JavaTemps().keep(javaHere(this->keyEventList)->get(int32_t(0)))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->anyKeyProcessorArray[0]))->process(allbinaryLayerManager, keyAsInteger));
    

                                    }
                                



        
                        for (
    int32_t index = 0;index < size3; index++)
        {
(JavaTemps(), keyAsInteger= JavaBoxes::unbox<JavaNullable<int32_t>>(JavaTemps().keep(javaHere(this->keyEventList)->get(index))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->unmappedInputProcessorArray[javaNumberCast<int32_t>(JavaTemps().keep(JavaBoxes::value<int32_t>(keyAsInteger)))]))->process(allbinaryLayerManager, keyAsInteger));
    
}


    int32_t size4 = (JavaTemps(), javaHere(this->removalKeyEventList)->size());;
    



        
                        for (
    int32_t index = 0;index < size4; index++)
        {
(JavaTemps(), keyAsInteger= JavaBoxes::unbox<JavaNullable<int32_t>>(JavaTemps().keep(javaHere(this->removalKeyEventList)->get(index))));
    
(JavaTemps(), javaHere(JavaTemps().keep(javaHere(globals)->unmappedInputProcessorArray[javaNumberCast<int32_t>(JavaTemps().keep(JavaBoxes::value<int32_t>(keyAsInteger)))]))->processReleased(allbinaryLayerManager, keyAsInteger));
    
}

(JavaTemps(), this->processInput(allbinaryLayerManager));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameInputProcessor::processInput(AllBinaryLayerManager* allbinaryLayerManager) -> void{

        try {
            (JavaTemps(), javaHere(this->playerGameInput)->update());
    

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    
(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(commonStrings->EXCEPTION), this, JavaTemps().keep(javaHere(this->gameInputStrings)->PROCESS_INPUT)));
    
}

}


    auto GDGameInputProcessor::getPlayerGameInput() -> PlayerGameInput*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->playerGameInput;
}


    auto GDGameInputProcessor::getGameKeyEventList() -> BasicArrayList*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->gameKeyEventList;
}


    auto GDGameInputProcessor::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->gameInputStrings= javaFresh(GameInputStrings::getInstance()));
    
(JavaTemps(), this->heldLetters= javaFresh(JavaArray<bool>(26)));
    
this->currentLetters= GDGameInputProcessor::NO_LETTERS;
    
(JavaTemps(), this->digitEvents= javaFresh(this->createDigitEvents()));
    
(JavaTemps(), this->physicalSpace= javaFresh(GameKeyEvent::createEvent(this, int32_t(0), JavaTemps().keep(javaHere(GDGameInputProcessor::SPACE)->code))));
    
(JavaTemps(), this->physicalControl= javaFresh(GameKeyEvent::createEvent(this, int32_t(0), JavaTemps().keep(javaHere(GDGameInputProcessor::CONTROL)->code))));
    
(JavaTemps(), this->gameKeyEventList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->removalGameKeyEventList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->keyEventList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->removalKeyEventList= javaFresh(JavaNew<BasicArrayListD>().get()));
    
(JavaTemps(), this->playerGameInput= javaFresh(JavaNew<PlayerInput>(javaOrdered(javaRaw(this->keyEventList)),javaOrdered( javaRaw(this->removalKeyEventList)),javaOrdered( javaRaw(this->gameKeyEventList)),javaOrdered( javaRaw(this->removalGameKeyEventList)), int32_t(0)).get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_CPP
