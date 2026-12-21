<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:template match="/">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12153"/>
<xsl:call-template name="part24231"/>
<xsl:call-template name="part36316"/>
</xsl:template>

<xsl:template name="part0">
<xsl:text>/*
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
        



        #ifndef ORG_ALLBINARY_GAME_GDGAMEMIDLET_H
        #define ORG_ALLBINARY_GAME_GDGAMEMIDLET_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
class Command;
class Displayable;
class GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas;
class GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable;
class GDGameTitleCanvas;
class GDGameTitleCanvasRunnable;
class RunnableCanvas;
class GDGameInputMappingHelpPaintable;

class GameCommandsFactory;
class GDGameLayerManager;
class GDGameSoundsFactory;


class PreLogUtil;
class GameGlobalsFactory;
class GameInfo;
class GameMode;
class GameTypeFactory;
class LicenseCheckRunnableFactory;
class LicensedDemoSetupFactory;
class PlayerTypesFactory;
class HighScoresCanvasNoInputProcessorFactory;
class GameCanvasRunnableInterface;
class GroupFactory;
class AllBinaryGameLayerManager;
class GroupLayerManagerListener;
class LicenseLevelUtil;
class LicenseLoadingTypeFactory;
#include &lt;org/allbinary/game/midlet/SpecialDemoGameMidlet.h&gt;
class HelpPaintable;

class NoHighScoresFactory;
class HighScoresPaintable;
class HighScoresCanvas;
class ProgressCanvasFactory;
class BasicColor;
class BasicColorFactory;
class OpenGLESImageExclusionUtil;
class StdUtil;
class StringMaker;
class ClientInformationFactory;
class AllBinaryMediaManagerShutdown;
class EarlySoundsFactory;
class MidletStrings;
class PrimaryThreadPool;
class GameTickTimeDelayHelper;
class GameTickTimeDelayHelperFactory;
template&lt;typename T1, typename T2&gt; class ABHashtable;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/GDGameCommandFactory.h") &amp;&amp; __has_include("GDGameCommandFactory.h")
#include "GDGameCommandFactory.h"
#else
class GDGameCommandFactory;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameMIDlet: public SpecialDemoGameMidlet {

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: GameGlobalsFactory* gameGlobalsFactory;

public: GDGameMIDlet(ClientInformationFactory* clientInformationFactory);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: HelpPaintable* getHelpPaintable();

                //@Throws(Exception.constructor)
            
    public: GameCanvasRunnableInterface* createDemoGameCanvasRunnableInterface();

                //@Throws(Exception.constructor)
            
    public: GameCanvasRunnableInterface* createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface();

                //@Throws(Exception.constructor)
            
    public: GameCanvasRunnableInterface* createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface(AllBinaryGameLayerManager* allBinaryGameLayerManager);

                //@Throws(Exception.constructor)
            //@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void setGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface();

                //@Throws(Exception.constructor)
            
    public: GameCanvasRunnableInterface* createGameCanvasRunnable(AllBinaryGameLayerManager* allBinaryGameLayerManager);

                //@Throws(Exception.constructor)
            
    public: GameCanvasRunnableInterface* createGDGameTitleCanvasRunnableInterface();

                //@Throws(Exception.constructor)
            
    public: GameCanvasRunnableInterface* createGDGameTitleCanvasRunnableInterface(AllBinaryGameLayerManager* allBinaryGameLayerManager);

                //@Throws(Exception.constructor)
            //@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void setGDGameTitleCanvasRunnableInterface();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: HighScoresCanvas* createHighScoresCanvas();

    public: int32_t getHighestLevel();

    /*protected*/ public: AllBinaryGameLayerManager* createGameLayerManager();

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void mediaShutdown();

    /*protected*/ public: void setDisplay(Displayable* newDisplay);

                //@Throws(Exception.constructor)
            
    public: void startGameCanvasRunnableInterface();
//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    public: void commandAction(Command* command, Displayable* displayable2);


};

            


        #endif //ORG_ALLBINARY_GAME_GDGAMEMIDLET_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_GDGAMEMIDLET_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_GDGAMEMIDLET_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Command.h&gt;)
#include &lt;javax/microedition/lcdui/Command.h&gt;
#endif
#if __has_include(&lt;javax/microedition/lcdui/Displayable.h&gt;)
#include &lt;javax/microedition/lcdui/Displayable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable.h&gt;)
#include &lt;org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameTitleCanvas.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameTitleCanvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/midlet/GDGameTitleCanvasRunnable.h&gt;)
#include &lt;org/allbinary/game/midlet/GDGameTitleCanvasRunnable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/canvas/RunnableCanvas.h&gt;)
#include &lt;org/allbinary/canvas/RunnableCanvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDGameInputMappingHelpPaintable.h&gt;)
#include &lt;org/allbinary/game/canvas/GDGameInputMappingHelpPaintable.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;)
#include &lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/GDGameSoundsFactory.h&gt;)
#include &lt;org/allbinary/media/audio/GDGameSoundsFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/communication/log/PreLogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/PreLogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/GameInfo.h&gt;)
#include &lt;org/allbinary/game/GameInfo.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/GameMode.h&gt;)
#include &lt;org/allbinary/game/GameMode.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/GameTypeFactory.h&gt;)
#include &lt;org/allbinary/game/GameTypeFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/midlet/LicenseCheckRunnableFactory.h&gt;)
#include &lt;org/allbinary/game/midlet/LicenseCheckRunnableFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/midlet/LicensedDemoSetupFactory.h&gt;)
#include &lt;org/allbinary/game/midlet/LicensedDemoSetupFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/PlayerTypesFactory.h&gt;)
#include &lt;org/allbinary/game/PlayerTypesFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory.h&gt;)
#include &lt;org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h&gt;)
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/identification/GroupFactory.h&gt;)
#include &lt;org/allbinary/game/identification/GroupFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;)
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/midlet/LicenseLevelUtil.h&gt;)
#include &lt;org/allbinary/game/midlet/LicenseLevelUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/midlet/LicenseLoadingTypeFactory.h&gt;)
#include &lt;org/allbinary/game/midlet/LicenseLoadingTypeFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/midlet/SpecialDemoGameMidlet.h&gt;)
#include &lt;org/allbinary/game/midlet/SpecialDemoGameMidlet.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/paint/help/HelpPaintable.h&gt;)
#include &lt;org/allbinary/game/paint/help/HelpPaintable.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/score/NoHighScoresFactory.h&gt;)
#include &lt;org/allbinary/game/score/NoHighScoresFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/score/HighScoresPaintable.h&gt;)
#include &lt;org/allbinary/game/score/HighScoresPaintable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/score/displayable/HighScoresCanvas.h&gt;)
#include &lt;org/allbinary/game/score/displayable/HighScoresCanvas.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;)
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColor.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/image/opengles/OpenGLESImageExclusionUtil.h&gt;)
#include &lt;org/allbinary/image/opengles/OpenGLESImageExclusionUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/StdUtil.h&gt;)
#include &lt;org/allbinary/logic/StdUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/system/security/licensing/ClientInformationFactory.h&gt;)
</xsl:text>
</xsl:template>

<xsl:template name="part12153">
<xsl:text>#include &lt;org/allbinary/logic/system/security/licensing/ClientInformationFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/AllBinaryMediaManagerShutdown.h&gt;)
#include &lt;org/allbinary/media/audio/AllBinaryMediaManagerShutdown.h&gt;
#endif
#if __has_include(&lt;org/allbinary/media/audio/EarlySoundsFactory.h&gt;)
#include &lt;org/allbinary/media/audio/EarlySoundsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/midlet/MidletStrings.h&gt;)
#include &lt;org/allbinary/midlet/MidletStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/thread/PrimaryThreadPool.h&gt;)
#include &lt;org/allbinary/thread/PrimaryThreadPool.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ABHashtable.h&gt;)
#include &lt;org/allbinary/util/ABHashtable.h&gt;
#endif
#if __has_include("org/allbinary/game/GDGameCommandFactory.h")
#include "org/allbinary/game/GDGameCommandFactory.h"
#endif

        #endif
//@@ABSOURCE@@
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
        



        #ifndef ORG_ALLBINARY_GAME_GDGAMEMIDLET_CPP
        #define ORG_ALLBINARY_GAME_GDGAMEMIDLET_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/GDGameMIDlet.h"
        
#include &lt;org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas.h&gt;
#include &lt;org/allbinary/game/canvas/GDGameTitleCanvas.h&gt;
#include &lt;org/allbinary/game/GDGameMIDlet.h&gt;
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/game/midlet/GameMidlet.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameInputMapping.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameInputMapping.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDRotationBehavior.h&gt;
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/audio/PCClipWavPlayer.h&gt;
#include &lt;org/allbinary/thread/MusicThreadPool.h&gt;
#include &lt;org/allbinary/thread/PathFindingThreadPool.h&gt;
#include &lt;org/allbinary/thread/PrimaryThreadPool.h&gt;
#include &lt;org/allbinary/thread/SecondaryThreadPool.h&gt;
#include &lt;org/allbinary/time/NoTimeDelayHelper.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
#include &lt;javax/microedition/lcdui/Command.h&gt;

      
#include &lt;javax/microedition/lcdui/Displayable.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas.h&gt;

      
#include &lt;org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameTitleCanvas.h&gt;

      
#include &lt;org/allbinary/game/midlet/GDGameTitleCanvasRunnable.h&gt;

      
#include &lt;org/allbinary/canvas/RunnableCanvas.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameInputMappingHelpPaintable.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDGameSoftwareInfo.h&gt;

      
#include &lt;org/allbinary/game/commands/GameCommandsFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerManager.h&gt;

      
#include &lt;org/allbinary/media/audio/GDGameSoundsFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/PreLogUtil.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/GameInfo.h&gt;

      
#include &lt;org/allbinary/game/GameMode.h&gt;

      
#include &lt;org/allbinary/game/GameTypeFactory.h&gt;

      
#include &lt;org/allbinary/game/midlet/LicenseCheckRunnableFactory.h&gt;

      
#include &lt;org/allbinary/game/midlet/LicensedDemoSetupFactory.h&gt;

      
#include &lt;org/allbinary/game/PlayerTypesFactory.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface.h&gt;

      
#include &lt;org/allbinary/game/identification/GroupFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/midlet/LicenseLevelUtil.h&gt;

      
#include &lt;org/allbinary/game/midlet/LicenseLoadingTypeFactory.h&gt;

      
#include &lt;org/allbinary/game/midlet/SpecialDemoGameMidlet.h&gt;

      
#include &lt;org/allbinary/game/paint/help/HelpPaintable.h&gt;

      
#include &lt;org/allbinary/game/score/BasicHighScoresFactory.h&gt;

      
#include &lt;org/allbinary/game/score/NoHighScoresFactory.h&gt;

      
#include &lt;org/allbinary/game/score/HighScoresPaintable.h&gt;

      
#include &lt;org/allbinary/game/score/displayable/HighScoresCanvas.h&gt;

      
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorFactory.h&gt;

      
#include &lt;org/allbinary/image/opengles/OpenGLESImageExclusionUtil.h&gt;

      
#include &lt;org/allbinary/logic/StdUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/system/security/licensing/ClientInformationFactory.h&gt;

      
#include &lt;org/allbinary/media/audio/AllBinaryMediaManagerShutdown.h&gt;

      
#include &lt;org/allbinary/media/audio/EarlySoundsFactory.h&gt;

      
#include &lt;org/allbinary/midlet/MidletStrings.h&gt;

      
#include &lt;org/allbinary/thread/PrimaryThreadPool.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/GDGameCommandFactory.h")
#include "org/allbinary/game/GDGameCommandFactory.h"
#elif __has_include("GDGameCommandFactory.h")
#include "GDGameCommandFactory.h"
#endif


GDGameMIDlet::GDGameMIDlet(ClientInformationFactory* clientInformationFactory) : SpecialDemoGameMidlet(clientInformationFactory, LicenseLoadingTypeFactory::getIntance()-&gt;OTHER, new LicensedDemoSetupFactory(), new LicenseCheckRunnableFactory()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    int32_t SIZE = 26;;
    

    std::vector&lt;std::string&gt; groupNames = std::vector&lt;std::string&gt;(SIZE);;
    

    std::string GROUP_ = "Group ";;
    

    StringMaker* stringBuilder = new StringMaker();;
    



        
                        for (
    int32_t index = 0;index &lt; SIZE; index++)
        {
stringBuilder-&gt;delete_(int32_t(0), stringBuilder-&gt;length());
    
groupNames[index]= JavaString::valueOf(stringBuilder-&gt;append(GROUP_)-&gt;appendint(index));
    
}

GroupFactory::getInstance()-&gt;init(static_cast&lt;int16_t&gt;(SIZE), groupNames);
    
GroupLayerManagerListener::getInstance()-&gt;init(SIZE);
    

    OpenGLESImageExclusionUtil* openGLESImageExclusionUtil = OpenGLESImageExclusionUtil::getInstance();;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::getHelpPaintable() -&gt; HelpPaintable*{
</xsl:text>
</xsl:template>

<xsl:template name="part24231">
<xsl:text>


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGameInputMappingHelpPaintable::getInstance();;
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::createDemoGameCanvasRunnableInterface() -&gt; GameCanvasRunnableInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface();;
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface() -&gt; GameCanvasRunnableInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas(this-&gt;abeClientInformation, this, this-&gt;createGameLayerManager());
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface(AllBinaryGameLayerManager* allBinaryGameLayerManager) -&gt; GameCanvasRunnableInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas(this-&gt;abeClientInformation, this, allBinaryGameLayerManager);
}


                //@Throws(Exception.constructor)
            //@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto GDGameMIDlet::setGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface() -&gt; void{
java::lang::Object::MonitorGuard methodMonitor(this);
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, "setGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas");
    
ProgressCanvasFactory::getInstance()-&gt;start();
    

    ABHashtable&lt;Object*, Object*&gt;* hashtable = this-&gt;getStartStateHashtable();;
    
this-&gt;setStartStateHashtable(StdUtil::getInstance()-&gt;NULL_TABLE);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;runTask(values...)) { if (auto* widget = dynamic_cast&lt;MusicThreadPool*&gt;(receiver)) return widget-&gt;MusicThreadPool::runTask(values...); if (auto* widget = dynamic_cast&lt;PathFindingThreadPool*&gt;(receiver)) return widget-&gt;PathFindingThreadPool::runTask(values...); if (auto* widget = dynamic_cast&lt;PrimaryThreadPool*&gt;(receiver)) return widget-&gt;PrimaryThreadPool::runTask(values...); if (auto* widget = dynamic_cast&lt;SecondaryThreadPool*&gt;(receiver)) return widget-&gt;SecondaryThreadPool::runTask(values...); return receiver-&gt;runTask(values...); }(PrimaryThreadPool::getInstance(), new GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable(this, hashtable)));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::createGameCanvasRunnable(AllBinaryGameLayerManager* allBinaryGameLayerManager) -&gt; GameCanvasRunnableInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;createGDGameTitleCanvasRunnableInterface(allBinaryGameLayerManager);;
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::createGDGameTitleCanvasRunnableInterface() -&gt; GameCanvasRunnableInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGameTitleCanvas(this-&gt;abeClientInformation, this, this-&gt;createGameLayerManager());
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::createGDGameTitleCanvasRunnableInterface(AllBinaryGameLayerManager* allBinaryGameLayerManager) -&gt; GameCanvasRunnableInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGameTitleCanvas(this-&gt;abeClientInformation, this, allBinaryGameLayerManager);
}


                //@Throws(Exception.constructor)
            //@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto GDGameMIDlet::setGDGameTitleCanvasRunnableInterface() -&gt; void{
java::lang::Object::MonitorGuard methodMonitor(this);
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, "setGDGameTitleCanvas");
    
ProgressCanvasFactory::getInstance()-&gt;start();
    

    ABHashtable&lt;Object*, Object*&gt;* hashtable = this-&gt;getStartStateHashtable();;
    
this-&gt;setStartStateHashtable(StdUtil::getInstance()-&gt;NULL_TABLE);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;runTask(values...)) { if (auto* widget = dynamic_cast&lt;MusicThreadPool*&gt;(receiver)) return widget-&gt;MusicThreadPool::runTask(values...); if (auto* widget = dynamic_cast&lt;PathFindingThreadPool*&gt;(receiver)) return widget-&gt;PathFindingThreadPool::runTask(values...); if (auto* widget = dynamic_cast&lt;PrimaryThreadPool*&gt;(receiver)) return widget-&gt;PrimaryThreadPool::runTask(values...); if (auto* widget = dynamic_cast&lt;SecondaryThreadPool*&gt;(receiver)) return widget-&gt;SecondaryThreadPool::runTask(values...); return receiver-&gt;runTask(values...); }(PrimaryThreadPool::getInstance(), new GDGameTitleCanvasRunnable(this, hashtable)));;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::createHighScoresCanvas() -&gt; HighScoresCanvas*{

    AllBinaryGameLayerManager* layerManager = this-&gt;createGameLayerManager();;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new HighScoresCanvas(this, layerManager, layerManager-&gt;getGameInfo(), new HighScoresPaintable(), NoHighScoresFactory::getInstance(), new HighScoresCanvasNoInputProcessorFactory());
}


    auto GDGameMIDlet::getHighestLevel() -&gt; int32_t{
PreLogUtil::put("******************Demo Level Limited To: 6", this, "getMaxLevel");
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return LicenseLevelUtil::getInstance()-&gt;getMaxLevel(GDGameLayerManager::MAX_LEVEL, 6);;
}


    auto GDGameMIDlet::createGameLayerManager() -&gt; AllBinaryGameLayerManager*{

    GameInfo* gameInfo = new GameInfo(GameTypeFactory::getInstance()-&gt;SINGLE_PLAYER, GameMode::SERVER, PlayerTypesFactory::getInstance()-&gt;PLAYER_TYPE_ONE, this-&gt;getHighestLevel(), 1);;
    

    BasicColorFactory* basicColorFactory = BasicColorFactory::getInstance();;
    

    BasicColor* backgroundBasicColor = basicColorFactory-&gt;BLACK;;
    

    BasicColor* foregroundBasicColor = basicColorFactory-&gt;WHITE;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo);
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::mediaShutdown() -&gt; void{
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
    
AllBinaryMediaManagerShutdown::shutdown(EarlySoundsFactory::getInstance());
    
AllBinaryMediaManagerShutdown::shutdown(GDGameSoundsFactory::getInstance());
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
    
}


    auto GDGameMIDlet::setDisplay(Displayable* newDisplay) -&gt; void{
this-&gt;gameGlobalsFactory-&gt;newDisplaybleTime= System.currentTimeMillis();
    
SpecialDemoGameMidlet::setDisplay(newDisplay);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameMIDlet::startGameCanvasRunnableInterface() -&gt; void{
this-&gt;gameGlobalsFactory-&gt;newCanvas= true;
    
SpecialDemoGameMidlet::startGameCanvasRunnableInterface();
    
}

//@Synchronized //TWB - This is not allowed for CPP native. Instead use Coroutine logic instead.

    auto GDGameMIDlet::commandAction(Command* command, Displayable* displayable2) -&gt; void{
java::lang::Object::MonitorGuard methodMonitor(this);

        try {
            
    GDGameCommandFactory* gdGameCommandFactory = GDGameCommandFactory::getInstance();;
    

    Displayable* displayable = this-&gt;getCurrentDisplayable();;
    

                        if(
                                        (dynamic_cast&lt;const RunnableCanvas*&gt;(displayable) != nullptr)
                                    )
                        
                                    {
                                    
    RunnableCanvas* runnableCanvas = dynamic_cast&lt;RunnableCanvas*&gt;(displayable);;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;end2(values...)) { if (auto* widget = dynamic_cast&lt;GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas*&gt;(receiver)) return widget-&gt;GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas::end2(values...); if (auto* widget = dynamic_cast&lt;GDGameTitleCanvas*&gt;(receiver)) return widget-&gt;GDGameTitleCanvas::end2(values...); return receiver-&gt;end2(values...); }(runnableCanvas));;
    

                                    }
                                

                        if(JavaObjects::equals(command, gdGameCommandFactory-&gt;PHASE1_GD_LAYOUT))
                        
                                    {
                                    
                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;isTimeTNT(values...)) { if (auto* widget = dynamic_cast&lt;NoTimeDelayHelper*&gt;(receiver)) return widget-&gt;NoTimeDelayHelper::isTimeTNT(values...); return receiver-&gt;isTimeTNT(values...); }(this-&gt;gameStartTimeHelper)))
                        
                                    {
                                    this-&gt;setGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface();
    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("Starting Game Too Often", this, MidletStrings::getInstance()-&gt;COMMAND_ACTION);
    

                        }
                            

                                    }
                                
                             else 
                        if(JavaObjects::equals(command, gdGameCommandFactory-&gt;TITLE_GD_LAYOUT))
                        
                                    {
                                    
</xsl:text>
</xsl:template>

<xsl:template name="part36316">
<xsl:text>                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;isTimeTNT(values...)) { if (auto* widget = dynamic_cast&lt;NoTimeDelayHelper*&gt;(receiver)) return widget-&gt;NoTimeDelayHelper::isTimeTNT(values...); return receiver-&gt;isTimeTNT(values...); }(this-&gt;gameStartTimeHelper)))
                        
                                    {
                                    this-&gt;setGDGameTitleCanvasRunnableInterface();
    

                                    }
                                
                        else {
                            this-&gt;logUtil-&gt;putF("Starting Game Too Often", this, MidletStrings::getInstance()-&gt;COMMAND_ACTION);
    

                        }
                            

                                    }
                                
                        else {
                            SpecialDemoGameMidlet::commandAction(command, displayable2);
    

                        }
                            

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, MidletStrings::getInstance()-&gt;COMMAND_ACTION, &amp;e);
    

                        if((dynamic_cast&lt;const void*&gt;(command) != dynamic_cast&lt;const void*&gt;(GameCommandsFactory::getInstance()-&gt;EXIT_COMMAND)))
                        
                                    {
                                    this-&gt;exitProgress(false);
    

                                    }
                                
}

}




        #endif //ORG_ALLBINARY_GAME_GDGAMEMIDLET_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
