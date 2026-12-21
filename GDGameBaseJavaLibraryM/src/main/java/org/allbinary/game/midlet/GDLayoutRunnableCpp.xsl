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
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part10952"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
        



        #ifndef ORG_ALLBINARY_GAME_MIDLET_GDGAMEPHASE1CANVASRUNNABLE_H
        #define ORG_ALLBINARY_GAME_MIDLET_GDGAMEPHASE1CANVASRUNNABLE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Runnable.h"
        
class GDGameMIDlet;
class CommonStrings;
class LogUtil;
class ProgressCanvasFactory;
class MyCommandsFactory;
template&lt;typename T1, typename T2&gt; class ABHashtable;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/midlet/DemoGameMidletEvent.h") &amp;&amp; __has_include("DemoGameMidletEvent.h")
#include "DemoGameMidletEvent.h"
#else
class DemoGameMidletEvent;
#endif
#if !__has_include("org/allbinary/game/midlet/DemoGameMidletStateFactory.h") &amp;&amp; __has_include("DemoGameMidletStateFactory.h")
#include "DemoGameMidletStateFactory.h"
#else
class DemoGameMidletStateFactory;
#endif
#if !__has_include("org/allbinary/game/midlet/DemoGameMidlet.h") &amp;&amp; __has_include("DemoGameMidlet.h")
#include "DemoGameMidlet.h"
#else
class DemoGameMidlet;
#endif
#if !__has_include("org/allbinary/game/midlet/DemoGameMidletEventHandler.h") &amp;&amp; __has_include("DemoGameMidletEventHandler.h")
#include "DemoGameMidletEventHandler.h"
#else
class DemoGameMidletEventHandler;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable
            : public virtual Object
            , public virtual Runnable {

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: GDGameMIDlet* demoGameMidlet = {};

    private: ABHashtable&lt;Object*, Object*&gt;* hashtable = {};

    private: DemoGameMidletEvent* startGameMidletEvent = {};

public: GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable(DemoGameMidlet* demoGameMidlet, ABHashtable&lt;Object*, Object*&gt;* hashtable);

    public: void run();

};

            


        #endif //ORG_ALLBINARY_GAME_MIDLET_GDGAMEPHASE1CANVASRUNNABLE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_MIDLET_GDGAMEPHASE1CANVASRUNNABLE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_MIDLET_GDGAMEPHASE1CANVASRUNNABLE_H_COMPLETE
        #if __has_include(&lt;org/allbinary/game/GDGameMIDlet.h&gt;)
#include &lt;org/allbinary/game/GDGameMIDlet.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;)
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;)
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ABHashtable.h&gt;)
#include &lt;org/allbinary/util/ABHashtable.h&gt;
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEvent.h")
#include "org/allbinary/game/midlet/DemoGameMidletEvent.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletStateFactory.h")
#include "org/allbinary/game/midlet/DemoGameMidletStateFactory.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidlet.h")
#include "org/allbinary/game/midlet/DemoGameMidlet.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEventHandler.h")
#include "org/allbinary/game/midlet/DemoGameMidletEventHandler.h"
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
        



        #ifndef ORG_ALLBINARY_GAME_MIDLET_GDGAMEPHASE1CANVASRUNNABLE_CPP
        #define ORG_ALLBINARY_GAME_MIDLET_GDGAMEPHASE1CANVASRUNNABLE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/midlet/GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable.h"
        
#include &lt;org/allbinary/game/GDGameMIDlet.h&gt;
#include &lt;org/allbinary/game/midlet/GameMidlet.h&gt;
#include &lt;org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h&gt;
#include &lt;org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/PressGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/terrain/TerrainEventHandler.h&gt;
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h&gt;
#include &lt;org/allbinary/view/event/ViewPositionEventHandler.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Runnable.h"
        
#include &lt;org/allbinary/game/GDGameMIDlet.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/midlet/DemoGameMidletEvent.h")
#include "org/allbinary/game/midlet/DemoGameMidletEvent.h"
#elif __has_include("DemoGameMidletEvent.h")
#include "DemoGameMidletEvent.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletStateFactory.h")
#include "org/allbinary/game/midlet/DemoGameMidletStateFactory.h"
#elif __has_include("DemoGameMidletStateFactory.h")
#include "DemoGameMidletStateFactory.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidlet.h")
#include "org/allbinary/game/midlet/DemoGameMidlet.h"
#elif __has_include("DemoGameMidlet.h")
#include "DemoGameMidlet.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEventHandler.h")
#include "org/allbinary/game/midlet/DemoGameMidletEventHandler.h"
#elif __has_include("DemoGameMidletEventHandler.h")
#include "DemoGameMidletEventHandler.h"
#endif


GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable::GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable(DemoGameMidlet* demoGameMidlet, ABHashtable&lt;Object*, Object*&gt;* hashtable) : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()){
this-&gt;demoGameMidlet= dynamic_cast&lt;GDGameMIDlet*&gt;(demoGameMidlet);
    
this-&gt;hashtable= hashtable;
    
this-&gt;startGameMidletEvent= new DemoGameMidletEvent(this, DemoGameMidletStateFactory::getInstance()-&gt;START_GAME);
    
}


    auto GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable::run() -&gt; void{

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START_RUNNABLE, this, this-&gt;commonStrings-&gt;RUN);
    
this-&gt;demoGameMidlet-&gt;commandAction(MyCommandsFactory::getInstance()-&gt;SET_DISPLAYABLE, ProgressCanvasFactory::getInstance());
    
this-&gt;demoGameMidlet-&gt;stopGameCanvasRunnableInterface();
    
this-&gt;demoGameMidlet-&gt;setGameCanvasRunnableInterface(this-&gt;demoGameMidlet-&gt;createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface());
    
this-&gt;demoGameMidlet-&gt;getGameCanvasRunnableInterface()-&gt;setLoadStateHashtable(this-&gt;hashtable);
    
this-&gt;demoGameMidlet-&gt;startGameCanvasRunnableInterface();
    
DemoGameMidletEventHandler::getInstance()-&gt;fireEvent(this-&gt;startGameMidletEvent);
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END_RUNNABLE, this, this-&gt;commonStrings-&gt;RUN);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;RUN, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_MIDLET_GDGAMEPHASE1CANVASRUNNABLE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part10952">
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
        



        #ifndef ORG_ALLBINARY_GAME_MIDLET_GDGAMETITLECANVASRUNNABLE_H
        #define ORG_ALLBINARY_GAME_MIDLET_GDGAMETITLECANVASRUNNABLE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Runnable.h"
        
class GDGameMIDlet;
class CommonStrings;
class LogUtil;
class ProgressCanvasFactory;
class MyCommandsFactory;
template&lt;typename T1, typename T2&gt; class ABHashtable;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/midlet/DemoGameMidletEvent.h") &amp;&amp; __has_include("DemoGameMidletEvent.h")
#include "DemoGameMidletEvent.h"
#else
class DemoGameMidletEvent;
#endif
#if !__has_include("org/allbinary/game/midlet/DemoGameMidletStateFactory.h") &amp;&amp; __has_include("DemoGameMidletStateFactory.h")
#include "DemoGameMidletStateFactory.h"
#else
class DemoGameMidletStateFactory;
#endif
#if !__has_include("org/allbinary/game/midlet/DemoGameMidlet.h") &amp;&amp; __has_include("DemoGameMidlet.h")
#include "DemoGameMidlet.h"
#else
class DemoGameMidlet;
#endif
#if !__has_include("org/allbinary/game/midlet/DemoGameMidletEventHandler.h") &amp;&amp; __has_include("DemoGameMidletEventHandler.h")
#include "DemoGameMidletEventHandler.h"
#else
class DemoGameMidletEventHandler;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameTitleCanvasRunnable
            : public virtual Object
            , public virtual Runnable {

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: GDGameMIDlet* demoGameMidlet = {};

    private: ABHashtable&lt;Object*, Object*&gt;* hashtable = {};

    private: DemoGameMidletEvent* startGameMidletEvent = {};

public: GDGameTitleCanvasRunnable(DemoGameMidlet* demoGameMidlet, ABHashtable&lt;Object*, Object*&gt;* hashtable);

    public: void run();

};

            


        #endif //ORG_ALLBINARY_GAME_MIDLET_GDGAMETITLECANVASRUNNABLE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_MIDLET_GDGAMETITLECANVASRUNNABLE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_MIDLET_GDGAMETITLECANVASRUNNABLE_H_COMPLETE
        #if __has_include(&lt;org/allbinary/game/GDGameMIDlet.h&gt;)
#include &lt;org/allbinary/game/GDGameMIDlet.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;)
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;)
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ABHashtable.h&gt;)
#include &lt;org/allbinary/util/ABHashtable.h&gt;
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEvent.h")
#include "org/allbinary/game/midlet/DemoGameMidletEvent.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletStateFactory.h")
#include "org/allbinary/game/midlet/DemoGameMidletStateFactory.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidlet.h")
#include "org/allbinary/game/midlet/DemoGameMidlet.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEventHandler.h")
#include "org/allbinary/game/midlet/DemoGameMidletEventHandler.h"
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
        



        #ifndef ORG_ALLBINARY_GAME_MIDLET_GDGAMETITLECANVASRUNNABLE_CPP
        #define ORG_ALLBINARY_GAME_MIDLET_GDGAMETITLECANVASRUNNABLE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/midlet/GDGameTitleCanvasRunnable.h"
        
#include &lt;org/allbinary/game/GDGameMIDlet.h&gt;
#include &lt;org/allbinary/game/midlet/GameMidlet.h&gt;
#include &lt;org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h&gt;
#include &lt;org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/PressGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/terrain/TerrainEventHandler.h&gt;
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h&gt;
#include &lt;org/allbinary/view/event/ViewPositionEventHandler.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Runnable.h"
        
#include &lt;org/allbinary/game/GDGameMIDlet.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/command/MyCommandsFactory.h&gt;

      
#include &lt;org/allbinary/util/ABHashtable.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/midlet/DemoGameMidletEvent.h")
#include "org/allbinary/game/midlet/DemoGameMidletEvent.h"
#elif __has_include("DemoGameMidletEvent.h")
#include "DemoGameMidletEvent.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletStateFactory.h")
#include "org/allbinary/game/midlet/DemoGameMidletStateFactory.h"
#elif __has_include("DemoGameMidletStateFactory.h")
#include "DemoGameMidletStateFactory.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidlet.h")
#include "org/allbinary/game/midlet/DemoGameMidlet.h"
#elif __has_include("DemoGameMidlet.h")
#include "DemoGameMidlet.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEventHandler.h")
#include "org/allbinary/game/midlet/DemoGameMidletEventHandler.h"
#elif __has_include("DemoGameMidletEventHandler.h")
#include "DemoGameMidletEventHandler.h"
#endif


GDGameTitleCanvasRunnable::GDGameTitleCanvasRunnable(DemoGameMidlet* demoGameMidlet, ABHashtable&lt;Object*, Object*&gt;* hashtable) : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()){
this-&gt;demoGameMidlet= dynamic_cast&lt;GDGameMIDlet*&gt;(demoGameMidlet);
    
this-&gt;hashtable= hashtable;
    
this-&gt;startGameMidletEvent= new DemoGameMidletEvent(this, DemoGameMidletStateFactory::getInstance()-&gt;START_GAME);
    
}


    auto GDGameTitleCanvasRunnable::run() -&gt; void{

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START_RUNNABLE, this, this-&gt;commonStrings-&gt;RUN);
    
this-&gt;demoGameMidlet-&gt;commandAction(MyCommandsFactory::getInstance()-&gt;SET_DISPLAYABLE, ProgressCanvasFactory::getInstance());
    
this-&gt;demoGameMidlet-&gt;stopGameCanvasRunnableInterface();
    
this-&gt;demoGameMidlet-&gt;setGameCanvasRunnableInterface(this-&gt;demoGameMidlet-&gt;createGDGameTitleCanvasRunnableInterface());
    
this-&gt;demoGameMidlet-&gt;getGameCanvasRunnableInterface()-&gt;setLoadStateHashtable(this-&gt;hashtable);
    
this-&gt;demoGameMidlet-&gt;startGameCanvasRunnableInterface();
    
DemoGameMidletEventHandler::getInstance()-&gt;fireEvent(this-&gt;startGameMidletEvent);
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END_RUNNABLE, this, this-&gt;commonStrings-&gt;RUN);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;RUN, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_MIDLET_GDGAMETITLECANVASRUNNABLE_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
