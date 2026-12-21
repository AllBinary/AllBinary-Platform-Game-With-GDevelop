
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGAMESTARTCANVAS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMESTARTCANVAS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class GDGameSoftwareInfo;
class GDGameMenuPaintable;
class CommandListener;
class NullCommandListener;
class GDGameStaticInitializerFactory;
class GDGameLayerManager;
class PreLogUtil;
class GameInfo;
class GameMode;
class GameTypeFactory;
class PlayerTypesFactory;
class GameSpeed;
#include <org/allbinary/game/displayable/canvas/DemoCanvas.h>
class GameCanvasRunnableInterface;
class AllBinaryGameLayerManager;
class ColorFillPaintableFactory;
class BasicHighScoresFactory;
class BasicColorFactory;
class FormPaintable;
class NullInitUpdatePaintable;
class NullPaintable;
class AbeClientInformationInterface;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimation.h") && __has_include("GD0SpecialAnimation.h")
#include "GD0SpecialAnimation.h"
#else
class GD0SpecialAnimation;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGameGameCanvas.h") && __has_include("GDGameGameCanvas.h")
#include "GDGameGameCanvas.h"
#else
class GDGameGameCanvas;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameStartCanvas: public DemoCanvas {

    private: const int32_t WAIT;

public: GDGameStartCanvas(AbeClientInformationInterface* abeClientInformation, CommandListener* commandListener);

                //@Throws(Exception.constructor)
            
    public: void initPostPaint();

    /*protected*/ public: int32_t getNextRandom();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: AllBinaryGameLayerManager* createGameLayerManager(int32_t randomValue);

                //@Throws(Exception.constructor)
            
    public: GameCanvasRunnableInterface* createRunnable(int32_t randomValue);


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGAMESTARTCANVAS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGAMESTARTCANVAS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGAMESTARTCANVAS_H_COMPLETE
        #if __has_include(<org/allbinary/game/canvas/GDGameSoftwareInfo.h>)
#include <org/allbinary/game/canvas/GDGameSoftwareInfo.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDGameMenuPaintable.h>)
#include <org/allbinary/game/canvas/GDGameMenuPaintable.h>
#endif
#if __has_include(<javax/microedition/lcdui/CommandListener.h>)
#include <javax/microedition/lcdui/CommandListener.h>
#endif
#if __has_include(<javax/microedition/lcdui/NullCommandListener.h>)
#include <javax/microedition/lcdui/NullCommandListener.h>
#endif
#if __has_include(<org/allbinary/game/init/GDGameStaticInitializerFactory.h>)
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayerManager.h>)
#include <org/allbinary/game/layer/GDGameLayerManager.h>
#endif
#if __has_include(<org/allbinary/logic/communication/log/PreLogUtil.h>)
#include <org/allbinary/logic/communication/log/PreLogUtil.h>
#endif
#if __has_include(<org/allbinary/game/GameInfo.h>)
#include <org/allbinary/game/GameInfo.h>
#endif
#if __has_include(<org/allbinary/game/GameMode.h>)
#include <org/allbinary/game/GameMode.h>
#endif
#if __has_include(<org/allbinary/game/GameTypeFactory.h>)
#include <org/allbinary/game/GameTypeFactory.h>
#endif
#if __has_include(<org/allbinary/game/PlayerTypesFactory.h>)
#include <org/allbinary/game/PlayerTypesFactory.h>
#endif
#if __has_include(<org/allbinary/game/configuration/GameSpeed.h>)
#include <org/allbinary/game/configuration/GameSpeed.h>
#endif
#if __has_include(<org/allbinary/game/displayable/canvas/DemoCanvas.h>)
#include <org/allbinary/game/displayable/canvas/DemoCanvas.h>
#endif
#if __has_include(<org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h>)
#include <org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h>
#endif
#if __has_include(<org/allbinary/game/layer/AllBinaryGameLayerManager.h>)
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>
#endif
#if __has_include(<org/allbinary/game/paint/ColorFillPaintableFactory.h>)
#include <org/allbinary/game/paint/ColorFillPaintableFactory.h>
#endif
#if __has_include(<org/allbinary/game/score/BasicHighScoresFactory.h>)
#include <org/allbinary/game/score/BasicHighScoresFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorFactory.h>)
#include <org/allbinary/graphics/color/BasicColorFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/form/FormPaintable.h>)
#include <org/allbinary/graphics/form/FormPaintable.h>
#endif
#if __has_include(<org/allbinary/graphics/paint/NullInitUpdatePaintable.h>)
#include <org/allbinary/graphics/paint/NullInitUpdatePaintable.h>
#endif
#if __has_include(<org/allbinary/graphics/paint/NullPaintable.h>)
#include <org/allbinary/graphics/paint/NullPaintable.h>
#endif
#if __has_include(<org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>)
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimation.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGameCanvas.h")
#include "org/allbinary/game/canvas/GDGameGameCanvas.h"
#endif

        #endif
    
