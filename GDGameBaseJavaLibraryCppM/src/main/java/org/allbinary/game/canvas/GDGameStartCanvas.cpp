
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
        
#include <org/allbinary/game/canvas/GDGameStartCanvas.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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


GDGameStartCanvas::GDGameStartCanvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener) : DemoCanvas(abeClientInformation, commandListener, new BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo::getInstance()), NullPaintable::getInstance(), NullInitUpdatePaintable::getInstance(), new GDGameStaticInitializerFactory(), false), WAIT(((GameSpeed::getInstance()->getDelay() *3)>>1)){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->setWait(this->WAIT);
    
GD0SpecialAnimation::getInstance(this, AllBinaryGameLayerManager::getNullInstance());
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameStartCanvas::initPostPaint() -> void{
this->setBasicGameDemoPaintable(new GDGameMenuPaintable(new FormPaintable(this->getMenuForm())));
    
this->setSpecialAnimationInterface(GD0SpecialAnimation::getInstance());
    
this->setDefaultPaintableInterface(ColorFillPaintableFactory::getInstance()->getInstance(BasicColorFactory::getInstance()->RED, false));
    
}


    auto GDGameStartCanvas::getNextRandom() -> int32_t{
PreLogUtil::put("******************Demo Next Random Is Always 1", this, "getNextRandom");
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1;
}


                //@Throws(Exception.constructor)
            
    auto GDGameStartCanvas::createGameLayerManager(int32_t randomValue) -> AllBinaryGameLayerManager*{

    GameInfo* gameInfo = new GameInfo(GameTypeFactory::getInstance()->BOT, GameMode::SERVER, PlayerTypesFactory::getInstance()->PLAYER_TYPE_ONE, GDGameLayerManager::MAX_LEVEL, randomValue);;
    

    BasicColorFactory* basicColorFactory = BasicColorFactory::getInstance();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGameLayerManager(basicColorFactory->NULL_COLOR, basicColorFactory->NULL_COLOR, gameInfo);
}


                //@Throws(Exception.constructor)
            
    auto GDGameStartCanvas::createRunnable(int32_t randomValue) -> GameCanvasRunnableInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGameGameCanvas(this->abeClientInformation, NullCommandListener::NULL_COMMAND_LISTENER, this->createGameLayerManager(this->getNextRandom()));
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMESTARTCANVAS_CPP
