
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
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/util/WeakHashMap.h>
#include <java/util/concurrent/ConcurrentLinkedQueue.h>
class Canvas;
class Animation;
class GDRGameInputProcessor;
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
        #if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") && __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif
//class PhysicalKey;
#if !__has_include("org/allbinary/game/canvas/GDSpecialAnimation.h") && __has_include("GDSpecialAnimation.h")
#include "GDSpecialAnimation.h"
#else
class GDSpecialAnimation;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameInputProcessor
            : public virtual Object
             {
private: class PhysicalKey;

    private: static JavaVar<WeakHashMap<GDSceneGlobals*, ConcurrentLinkedQueue<int32_t>*>*>& LETTER_SCENES_owner();
    private: static /*final*/JavaFin<WeakHashMap<GDSceneGlobals*, ConcurrentLinkedQueue<int32_t>*>*> LETTER_SCENES;

    private: static JavaVar<ConcurrentLinkedQueue<int32_t>*>& NO_LETTERS_owner();
    private: static /*final*/JavaFin<ConcurrentLinkedQueue<int32_t>*> NO_LETTERS;

    private: static JavaVar<ConcurrentLinkedQueue<int32_t>*> activeLetters;

    private: static inline int32_t boundLetters= 0;

    public: static bool enqueueBoundLetter(int32_t letter, bool down);

    public: static void registerLetterInput(GDSceneGlobals* scene);

    public: static bool enqueueLetter(int32_t letter, bool down);
// Deliver physical keys to the active scene, one edge per game tick.
//inner= member=true isStatic=static
private: class PhysicalKey
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit PhysicalKey(JavaBlank javaBlank);
        
    public: /*final*/int32_t code = {};

    public: /*final*/JavaFin<ConcurrentLinkedQueue<bool>*> edges = {};

    public: bool bound = {};

    public: bool held = {};

public: PhysicalKey(int32_t code);
public: void javaConstruct(int32_t code);

    public: bool enqueue(bool down);

                //@Throws(Exception.constructor)
            
    public: void process(GDSceneGlobals* globals, AllBinaryLayerManager* manager, GameKeyEvent* key);

    public: void javaFields();

};

            
    private: static JavaVar<PhysicalKey*>& SPACE_owner();
    private: static /*final*/JavaFin<PhysicalKey*> SPACE;

    private: static JavaVar<PhysicalKey*>& CONTROL_owner();
    private: static /*final*/JavaFin<PhysicalKey*> CONTROL;

    private: static JavaVar<PhysicalKey*>& RETURN_owner();
    private: static /*final*/JavaFin<PhysicalKey*> RETURN;

    private: static /*final*/JavaFin<JavaArray<PhysicalKey*>> DIGITS;

    private: static JavaArray<PhysicalKey*> createDigitKeys();

    public: static bool enqueueDigit(int32_t digit, bool down);

    public: static bool enqueueControl(bool down);

    public: static bool enqueueSpace(bool down);

    public: static bool enqueueReturn(bool down);


            
    public: GDGameInputProcessor();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGameInputProcessor(JavaBlank javaBlank);
        
    /*protected*/ public: /*final*/JavaFin<LogUtil*> logUtil = {};

    private: /*final*/JavaFin<GameInputStrings*> gameInputStrings = {};

    private: /*final*/JavaFin<JavaArray<bool>> heldLetters = {};

    private: JavaVar<ConcurrentLinkedQueue<int32_t>*> currentLetters = {};

                //@Throws(Exception.constructor)
            
    private: void processLetters(GDSceneGlobals* globals, AllBinaryLayerManager* manager);

    private: /*final*/JavaFin<JavaArray<GameKeyEvent*>> digitEvents = {};

    private: JavaArray<GameKeyEvent*> createDigitEvents();

    private: /*final*/JavaFin<GameKeyEvent*> physicalSpace = {};

    private: /*final*/JavaFin<GameKeyEvent*> physicalControl = {};

    private: /*final*/JavaFin<BasicArrayList*> gameKeyEventList = {};

    private: /*final*/JavaFin<BasicArrayList*> removalGameKeyEventList = {};

    private: /*final*/JavaFin<BasicArrayList*> keyEventList = {};

    private: /*final*/JavaFin<BasicArrayList*> removalKeyEventList = {};

    private: /*final*/JavaFin<PlayerGameInput*> playerGameInput = {};

                //@Throws(Exception.constructor)
            
    public: virtual void process(AllBinaryLayerManager* allbinaryLayerManager, Animation* specialAnimation);

                //@Throws(Exception.constructor)
            
    public: virtual void processInput(AllBinaryLayerManager* allbinaryLayerManager);

    public: virtual PlayerGameInput* getPlayerGameInput();

    public: virtual BasicArrayList* getGameKeyEventList();

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMEINPUTPROCESSOR_H_COMPLETE
        #if __has_include(<java/util/WeakHashMap.h>)
#include <java/util/WeakHashMap.h>
#endif
#if __has_include(<java/util/concurrent/ConcurrentLinkedQueue.h>)
#include <java/util/concurrent/ConcurrentLinkedQueue.h>
#endif
#if __has_include(<javax/microedition/lcdui/Canvas.h>)
#include <javax/microedition/lcdui/Canvas.h>
#endif
#if __has_include(<org/allbinary/animation/Animation.h>)
#include <org/allbinary/animation/Animation.h>
#endif
#if __has_include(<org/allbinary/game/input/GDRGameInputProcessor.h>)
#include <org/allbinary/game/input/GDRGameInputProcessor.h>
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
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#endif

        #endif
    
