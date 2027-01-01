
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMESTARTCANVAS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMESTARTCANVAS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGameStartCanvas.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/canvas/GDGameSoftwareInfo.h>

      
#include <org/allbinary/game/canvas/GDGameMenuPaintable.h>

      
#include <javax/microedition/lcdui/CommandListener.h>

      
#include <javax/microedition/lcdui/NullCommandListener.h>

      
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>

      
#include <org/allbinary/game/layer/GDGameLayerManager.h>

      
#include <org/allbinary/logic/communication/log/PreLogUtil.h>

      
#include <org/allbinary/game/GameInfo.h>

      
#include <org/allbinary/game/GameMode.h>

      
#include <org/allbinary/game/GameTypeFactory.h>

      
#include <org/allbinary/game/PlayerTypesFactory.h>

      
#include <org/allbinary/game/configuration/GameSpeed.h>

      
#include <org/allbinary/game/displayable/canvas/DemoCanvas.h>

      
#include <org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h>

      
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>

      
#include <org/allbinary/game/paint/ColorFillPaintableFactory.h>

      
#include <org/allbinary/game/score/BasicHighScoresFactory.h>

      
#include <org/allbinary/graphics/color/BasicColorFactory.h>

      
#include <org/allbinary/graphics/form/FormPaintable.h>

      
#include <org/allbinary/graphics/paint/NullInitUpdatePaintable.h>

      
#include <org/allbinary/graphics/paint/NullPaintable.h>

      
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GD0SpecialAnimation.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimation.h"
#elif __has_include("GD0SpecialAnimation.h")
#include "GD0SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGameCanvas.h")
#include "org/allbinary/game/canvas/GDGameGameCanvas.h"
#elif __has_include("GDGameGameCanvas.h")
#include "GDGameGameCanvas.h"
#endif
#if __has_include("org/allbinary/game/canvas/StatePaintable.h")
#include "org/allbinary/game/canvas/StatePaintable.h"
#elif __has_include("StatePaintable.h")
#include "StatePaintable.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScrollSelectionForm.h")
#include "org/allbinary/game/canvas/ScrollSelectionForm.h"
#elif __has_include("ScrollSelectionForm.h")
#include "ScrollSelectionForm.h"
#endif
#if __has_include("org/allbinary/game/canvas/SpecialAnimation.h")
#include "org/allbinary/game/canvas/SpecialAnimation.h"
#elif __has_include("SpecialAnimation.h")
#include "SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/Paintable.h")
#include "org/allbinary/game/canvas/Paintable.h"
#elif __has_include("Paintable.h")
#include "Paintable.h"
#endif


GDGameStartCanvas::GDGameStartCanvas(JavaBlank javaBlank) : DemoCanvas(javaBlank) {
            (void) javaBlank;
        }

        
GDGameStartCanvas::GDGameStartCanvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener) : GDGameStartCanvas(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(abeClientInformation, commandListener));
        }
        
auto GDGameStartCanvas::javaConstruct(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener) -> void
            {

        static JavaOverrideCache javaCache1;
        using JavaOverride1 = JavaConstructionOverride<GDGameStartCanvas, void ()>;
        JavaOverride1 javaOverride1{this, "initPostPaint", &GDGameStartCanvas::initPostPaint, javaCache1};

        static JavaOverrideCache javaCache2;
        using JavaOverride2 = JavaConstructionOverride<GDGameStartCanvas, int32_t ()>;
        JavaOverride2 javaOverride2{this, "getNextRandom", &GDGameStartCanvas::getNextRandom, javaCache2};

        static JavaOverrideCache javaCache3;
        using JavaOverride3 = JavaConstructionOverride<GDGameStartCanvas, GameCanvasRunnableInterface* (int32_t randomValue)>;
        JavaOverride3 javaOverride3{this, "createRunnable", &GDGameStartCanvas::createRunnable, javaCache3};
        (JavaTemps(), JavaSuper<DemoCanvas>{this,javaOrdered( abeClientInformation),javaOrdered( commandListener), JavaTemps().keep(JavaNew<BasicHighScoresFactory>(javaOrdered(abeClientInformation), JavaTemps().keep(GDGameSoftwareInfo::getInstance())).get()), JavaTemps().keep(NullPaintable::getInstance()), JavaTemps().keep(NullInitUpdatePaintable::getInstance()), JavaTemps().keep(JavaNew<GDGameStaticInitializerFactory>().get()), false});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
(JavaTemps(), this->setWait_construct(javaRaw(this->WAIT)));
    
(JavaTemps(), GD0SpecialAnimation::getInstance(this, JavaTemps().keep(AllBinaryGameLayerManager::getNullInstance())));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameStartCanvas::initPostPaint() -> void{
(JavaTemps(), this->setBasicGameDemoPaintable_construct(JavaTemps().keep(JavaNew<GDGameMenuPaintable>(JavaTemps().keep(JavaNew<FormPaintable>(JavaTemps().keep(this->getMenuForm_construct())).get())).get())));
    
(JavaTemps(), this->setSpecialAnimationInterface_construct(JavaTemps().keep(GD0SpecialAnimation::getInstance())));
    
(JavaTemps(), this->setDefaultPaintableInterface_construct(JavaTemps().keep(javaHere(JavaTemps().keep(ColorFillPaintableFactory::getInstance()))->getInstance(JavaTemps().keep(javaHere(JavaTemps().keep(BasicColorFactory::getInstance()))->RED), false))));
    
}


    auto GDGameStartCanvas::getNextRandom() -> int32_t{
(JavaTemps(), PreLogUtil::put("******************Demo Next Random Is Always 1", this, "getNextRandom"));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1;
}


                //@Throws(Exception.constructor)
            
    auto GDGameStartCanvas::createGameLayerManager(int32_t randomValue) -> AllBinaryGameLayerManager*{

    JavaFin<GameInfo*> gameInfo = (JavaTemps(), javaFresh(JavaNew<GameInfo>(JavaTemps().keep(javaHere(JavaTemps().keep(GameTypeFactory::getInstance()))->BOT),javaOrdered( javaRaw(GameMode::SERVER)), JavaTemps().keep(javaHere(JavaTemps().keep(PlayerTypesFactory::getInstance()))->PLAYER_TYPE_ONE), javaRaw(GDGameLayerManager::MAX_LEVEL), randomValue).get()));;
    

    JavaFin<BasicColorFactory*> basicColorFactory = (JavaTemps(), javaFresh(BasicColorFactory::getInstance()));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDGameLayerManager>(JavaTemps().keep(basicColorFactory->NULL_COLOR), JavaTemps().keep(basicColorFactory->NULL_COLOR), javaRaw(gameInfo)).get());
}


                //@Throws(Exception.constructor)
            
    auto GDGameStartCanvas::createRunnable(int32_t randomValue) -> GameCanvasRunnableInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDGameGameCanvas>{javaOrdered(javaRaw(this->abeClientInformation)),javaOrdered( javaRaw(NullCommandListener::NULL_COMMAND_LISTENER)), JavaTemps().keep(this->createGameLayerManager_construct(JavaTemps().keep(this->getNextRandom_construct())))}.get());
}


    auto GDGameStartCanvas::javaFields() -> void{
(JavaTemps(), this->WAIT= javaFresh(((javaHere(JavaTemps().keep(GameSpeed::getInstance()))->getDelay() *3)>>1)));
    
}


    auto GDGameStartCanvas::setWait_construct(int32_t wait) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (int32_t wait)>(this, "setWait", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), wait);
(JavaTemps(), this->setWait(wait));
    
}


    auto GDGameStartCanvas::setBasicGameDemoPaintable_construct(StatePaintable* basicGameDemoPaintable) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (StatePaintable* basicGameDemoPaintable)>(this, "setBasicGameDemoPaintable", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), basicGameDemoPaintable);
(JavaTemps(), this->setBasicGameDemoPaintable(basicGameDemoPaintable));
    
}


    auto GDGameStartCanvas::getMenuForm_construct() -> ScrollSelectionForm*{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<ScrollSelectionForm* ()>(this, "getMenuForm", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getMenuForm());;
}


    auto GDGameStartCanvas::setSpecialAnimationInterface_construct(SpecialAnimation* specialAnimationInterface) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (SpecialAnimation* specialAnimationInterface)>(this, "setSpecialAnimationInterface", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), specialAnimationInterface);
(JavaTemps(), this->setSpecialAnimationInterface(specialAnimationInterface));
    
}


    auto GDGameStartCanvas::setDefaultPaintableInterface_construct(Paintable* defaultPaintableInterface) -> void{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<void (Paintable* defaultPaintableInterface)>(this, "setDefaultPaintableInterface", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), defaultPaintableInterface);
(JavaTemps(), this->setDefaultPaintableInterface(defaultPaintableInterface));
    
}


    auto GDGameStartCanvas::createGameLayerManager_construct(int32_t randomValue) -> AllBinaryGameLayerManager*{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<AllBinaryGameLayerManager* (int32_t randomValue)>(this, "createGameLayerManager", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)), randomValue);



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->createGameLayerManager(randomValue));;
}


    auto GDGameStartCanvas::getNextRandom_construct() -> int32_t{
static JavaOverrideCache javaCache;
if (auto* concrete = javaConstructionOverride<int32_t ()>(this, "getNextRandom", javaCache)) return concrete->call(JavaTemps().keep(javaCast<void*>(this)));



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->getNextRandom());;
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMESTARTCANVAS_CPP
