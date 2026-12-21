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
<xsl:variable name="item" select="$scene/instances[position()=$instance+1]"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0 and $instance=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12072"/>
</xsl:when>
<xsl:when test="$index=0 and $instance=1">
<xsl:call-template name="part20688"/>
<xsl:call-template name="part32801"/>
</xsl:when>
<xsl:when test="$index=0 and $instance=2">
<xsl:call-template name="part40830"/>
<xsl:call-template name="part52907"/>
</xsl:when>
<xsl:when test="$index=0 and $instance=3">
<xsl:call-template name="part61017"/>
<xsl:call-template name="part73130"/>
</xsl:when>
<xsl:when test="$index=0 and $instance=4">
<xsl:call-template name="part81159"/>
<xsl:call-template name="part93247"/>
</xsl:when>
<xsl:when test="$index=0 and $instance=5">
<xsl:call-template name="part101898"/>
<xsl:call-template name="part114004"/>
</xsl:when>
<xsl:when test="$index=0 and $instance=6">
<xsl:call-template name="part122281"/>
<xsl:call-template name="part134359"/>
</xsl:when>
<xsl:when test="$index=0 and $instance=7">
<xsl:call-template name="part143210"/>
<xsl:call-template name="part155304"/>
</xsl:when>
<xsl:when test="$index=0 and $instance=8">
<xsl:call-template name="part164233"/>
<xsl:call-template name="part176363"/>
</xsl:when>
<xsl:when test="$index=1 and $instance=0">
<xsl:call-template name="part184557"/>
<xsl:call-template name="part196686"/>
</xsl:when>
<xsl:when test="$index=1 and $instance=1">
<xsl:call-template name="part204828"/>
<xsl:call-template name="part216915"/>
</xsl:when>
<xsl:when test="$index=1 and $instance=2">
<xsl:call-template name="part225920"/>
<xsl:call-template name="part237995"/>
</xsl:when>
<xsl:when test="$index=1 and $instance=3">
<xsl:call-template name="part246259"/>
<xsl:call-template name="part258346"/>
</xsl:when>
<xsl:when test="$index=1 and $instance=4">
<xsl:call-template name="part267351"/>
<xsl:call-template name="part279450"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Ship.h") &amp;&amp; __has_include("Ship.h")
#include "Ship.h"
#else
class Ship;
#endif
#if !__has_include("org/allbinary/game/canvas/ShipGDGameLayer.h") &amp;&amp; __has_include("ShipGDGameLayer.h")
#include "ShipGDGameLayer.h"
#else
class ShipGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Ship.h")
#include "org/allbinary/game/canvas/Ship.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipGDGameLayer.h")
#include "org/allbinary/game/canvas/ShipGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part12072">
<xsl:text>
      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Ship.h")
#include "org/allbinary/game/canvas/Ship.h"
#elif __has_include("Ship.h")
#include "Ship.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipGDGameLayer.h")
#include "org/allbinary/game/canvas/ShipGDGameLayer.h"
#elif __has_include("ShipGDGameLayer.h")
#include "ShipGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
//CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(imageResources-&gt;ShipRectangle-&gt;getWidth());;
    

    int32_t height = static_cast&lt;int32_t&gt;(imageResources-&gt;ShipRectangle-&gt;getHeight());;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t ShipX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t ShipY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;ShipGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;ShipGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::Ship* Ship = dynamic_cast&lt;GD0GDObjectsFactory::Ship*&gt;(this-&gt;gdObjectsFactory-&gt;ShipGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;SHIP_OBJECT_NAME));;
    
Ship-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, ShipX, ShipY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
Ship-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;ShipGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* ShipGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;ShipGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;SHIP_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Ship, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
ShipGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;ShipGDGameLayerList, ShipGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;ShipGDInstanceGDGameLayerList, ShipGDGameLayer));;
    
ShipGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(ShipGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part20688">
<xsl:text>/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Left.h") &amp;&amp; __has_include("Left.h")
#include "Left.h"
#else
class Left;
#endif
#if !__has_include("org/allbinary/game/canvas/LeftGDGameLayer.h") &amp;&amp; __has_include("LeftGDGameLayer.h")
#include "LeftGDGameLayer.h"
#else
class LeftGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Left.h")
#include "org/allbinary/game/canvas/Left.h"
#endif
#if __has_include("org/allbinary/game/canvas/LeftGDGameLayer.h")
#include "org/allbinary/game/canvas/LeftGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part32801">
<xsl:text>
      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Left.h")
#include "org/allbinary/game/canvas/Left.h"
#elif __has_include("Left.h")
#include "Left.h"
#endif
#if __has_include("org/allbinary/game/canvas/LeftGDGameLayer.h")
#include "org/allbinary/game/canvas/LeftGDGameLayer.h"
#elif __has_include("LeftGDGameLayer.h")
#include "LeftGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
//CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(128);;
    

    int32_t height = static_cast&lt;int32_t&gt;(128);;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t LeftX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t LeftY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;LeftGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;LeftGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::Left* Left = dynamic_cast&lt;GD0GDObjectsFactory::Left*&gt;(this-&gt;gdObjectsFactory-&gt;LeftGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;LEFT_OBJECT_NAME));;
    
Left-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, LeftX, LeftY, 604);
    
Left-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;LeftGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* LeftGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;LeftGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;LEFT_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Left, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
LeftGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;LeftGDGameLayerList, LeftGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;LeftGDInstanceGDGameLayerList, LeftGDGameLayer));;
    
LeftGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(LeftGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part40830">
<xsl:text>/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Right.h") &amp;&amp; __has_include("Right.h")
#include "Right.h"
#else
class Right;
#endif
#if !__has_include("org/allbinary/game/canvas/RightGDGameLayer.h") &amp;&amp; __has_include("RightGDGameLayer.h")
#include "RightGDGameLayer.h"
#else
class RightGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Right.h")
#include "org/allbinary/game/canvas/Right.h"
#endif
#if __has_include("org/allbinary/game/canvas/RightGDGameLayer.h")
#include "org/allbinary/game/canvas/RightGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
</xsl:text>
</xsl:template>

<xsl:template name="part52907">
<xsl:text>#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Right.h")
#include "org/allbinary/game/canvas/Right.h"
#elif __has_include("Right.h")
#include "Right.h"
#endif
#if __has_include("org/allbinary/game/canvas/RightGDGameLayer.h")
#include "org/allbinary/game/canvas/RightGDGameLayer.h"
#elif __has_include("RightGDGameLayer.h")
#include "RightGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
//CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(128);;
    

    int32_t height = static_cast&lt;int32_t&gt;(128);;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t RightX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t RightY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;RightGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;RightGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::Right* Right = dynamic_cast&lt;GD0GDObjectsFactory::Right*&gt;(this-&gt;gdObjectsFactory-&gt;RightGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;RIGHT_OBJECT_NAME));;
    
Right-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, RightX, RightY, 604);
    
Right-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;RightGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* RightGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;RightGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;RIGHT_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Right, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
RightGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;RightGDGameLayerList, RightGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;RightGDInstanceGDGameLayerList, RightGDGameLayer));;
    
RightGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(RightGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part61017">
<xsl:text>/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Fire.h") &amp;&amp; __has_include("Fire.h")
#include "Fire.h"
#else
class Fire;
#endif
#if !__has_include("org/allbinary/game/canvas/FireGDGameLayer.h") &amp;&amp; __has_include("FireGDGameLayer.h")
#include "FireGDGameLayer.h"
#else
class FireGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Fire.h")
#include "org/allbinary/game/canvas/Fire.h"
#endif
#if __has_include("org/allbinary/game/canvas/FireGDGameLayer.h")
#include "org/allbinary/game/canvas/FireGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part73130">
<xsl:text>
      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Fire.h")
#include "org/allbinary/game/canvas/Fire.h"
#elif __has_include("Fire.h")
#include "Fire.h"
#endif
#if __has_include("org/allbinary/game/canvas/FireGDGameLayer.h")
#include "org/allbinary/game/canvas/FireGDGameLayer.h"
#elif __has_include("FireGDGameLayer.h")
#include "FireGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
//CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(128);;
    

    int32_t height = static_cast&lt;int32_t&gt;(128);;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t FireX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t FireY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;FireGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;FireGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::Fire* Fire = dynamic_cast&lt;GD0GDObjectsFactory::Fire*&gt;(this-&gt;gdObjectsFactory-&gt;FireGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;FIRE_OBJECT_NAME));;
    
Fire-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, FireX, FireY, 604);
    
Fire-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;FireGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* FireGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;FireGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;FIRE_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Fire, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
FireGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;FireGDGameLayerList, FireGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;FireGDInstanceGDGameLayerList, FireGDGameLayer));;
    
FireGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(FireGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part81159">
<xsl:text>/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Count.h") &amp;&amp; __has_include("Count.h")
#include "Count.h"
#else
class Count;
#endif
#if !__has_include("org/allbinary/game/canvas/CountGDGameLayer.h") &amp;&amp; __has_include("CountGDGameLayer.h")
#include "CountGDGameLayer.h"
#else
class CountGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Count.h")
#include "org/allbinary/game/canvas/Count.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountGDGameLayer.h")
#include "org/allbinary/game/canvas/CountGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part93247">
<xsl:text>
      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Count.h")
#include "org/allbinary/game/canvas/Count.h"
#elif __has_include("Count.h")
#include "Count.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountGDGameLayer.h")
#include "org/allbinary/game/canvas/CountGDGameLayer.h"
#elif __has_include("CountGDGameLayer.h")
#include "CountGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
//CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(imageResources-&gt;CountRectangle-&gt;getWidth());;
    

    int32_t height = static_cast&lt;int32_t&gt;(imageResources-&gt;CountRectangle-&gt;getHeight());;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t CountX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t CountY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;CountGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;CountGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::Count* Count = dynamic_cast&lt;GD0GDObjectsFactory::Count*&gt;(this-&gt;gdObjectsFactory-&gt;CountGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;COUNT_OBJECT_NAME));;
    
Count-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, CountX, CountY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
Count-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;CountGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* CountGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;CountGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;COUNT_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Count, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
CountGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;CountGDGameLayerList, CountGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;CountGDInstanceGDGameLayerList, CountGDGameLayer));;
    
CountGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(CountGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part101898">
<xsl:text>/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUM.h") &amp;&amp; __has_include("ScoreNUM.h")
#include "ScoreNUM.h"
#else
class ScoreNUM;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUMGDGameLayer.h") &amp;&amp; __has_include("ScoreNUMGDGameLayer.h")
#include "ScoreNUMGDGameLayer.h"
#else
class ScoreNUMGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUM.h")
#include "org/allbinary/game/canvas/ScoreNUM.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMGDGameLayer.h")
#include "org/allbinary/game/canvas/ScoreNUMGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part114004">
<xsl:text>
      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUM.h")
#include "org/allbinary/game/canvas/ScoreNUM.h"
#elif __has_include("ScoreNUM.h")
#include "ScoreNUM.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMGDGameLayer.h")
#include "org/allbinary/game/canvas/ScoreNUMGDGameLayer.h"
#elif __has_include("ScoreNUMGDGameLayer.h")
#include "ScoreNUMGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
//CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(89);;
    

    int32_t height = static_cast&lt;int32_t&gt;(20);;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t ScoreNUMX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t ScoreNUMY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;ScoreNUMGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;ScoreNUMGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::ScoreNUM* ScoreNUM = dynamic_cast&lt;GD0GDObjectsFactory::ScoreNUM*&gt;(this-&gt;gdObjectsFactory-&gt;ScoreNUMGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;SCORENUM_OBJECT_NAME));;
    
ScoreNUM-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, ScoreNUMX, ScoreNUMY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
ScoreNUM-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;ScoreNUMGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* ScoreNUMGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;ScoreNUMGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;SCORENUM_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), ScoreNUM, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
ScoreNUMGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;ScoreNUMGDGameLayerList, ScoreNUMGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;ScoreNUMGDInstanceGDGameLayerList, ScoreNUMGDGameLayer));;
    
ScoreNUMGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(ScoreNUMGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part122281">
<xsl:text>/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXT.h") &amp;&amp; __has_include("ScoreTEXT.h")
#include "ScoreTEXT.h"
#else
class ScoreTEXT;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h") &amp;&amp; __has_include("ScoreTEXTGDGameLayer.h")
#include "ScoreTEXTGDGameLayer.h"
#else
class ScoreTEXTGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXT.h")
#include "org/allbinary/game/canvas/ScoreTEXT.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h")
#include "org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
</xsl:text>
</xsl:template>

<xsl:template name="part134359">
<xsl:text>#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXT.h")
#include "org/allbinary/game/canvas/ScoreTEXT.h"
#elif __has_include("ScoreTEXT.h")
#include "ScoreTEXT.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h")
#include "org/allbinary/game/canvas/ScoreTEXTGDGameLayer.h"
#elif __has_include("ScoreTEXTGDGameLayer.h")
#include "ScoreTEXTGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
//CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(imageResources-&gt;ScoreTEXTRectangle-&gt;getWidth());;
    

    int32_t height = static_cast&lt;int32_t&gt;(imageResources-&gt;ScoreTEXTRectangle-&gt;getHeight());;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t ScoreTEXTX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t ScoreTEXTY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;ScoreTEXTGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;ScoreTEXTGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::ScoreTEXT* ScoreTEXT = dynamic_cast&lt;GD0GDObjectsFactory::ScoreTEXT*&gt;(this-&gt;gdObjectsFactory-&gt;ScoreTEXTGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;SCORETEXT_OBJECT_NAME));;
    
ScoreTEXT-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, ScoreTEXTX, ScoreTEXTY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
ScoreTEXT-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;ScoreTEXTGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* ScoreTEXTGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;ScoreTEXTGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;SCORETEXT_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), ScoreTEXT, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
ScoreTEXTGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;ScoreTEXTGDGameLayerList, ScoreTEXTGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;ScoreTEXTGDInstanceGDGameLayerList, ScoreTEXTGDGameLayer));;
    
ScoreTEXTGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(ScoreTEXTGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part143210">
<xsl:text>/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUM.h") &amp;&amp; __has_include("BombTextNUM.h")
#include "BombTextNUM.h"
#else
class BombTextNUM;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUMGDGameLayer.h") &amp;&amp; __has_include("BombTextNUMGDGameLayer.h")
#include "BombTextNUMGDGameLayer.h"
#else
class BombTextNUMGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUM.h")
#include "org/allbinary/game/canvas/BombTextNUM.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMGDGameLayer.h")
#include "org/allbinary/game/canvas/BombTextNUMGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part155304">
<xsl:text>
      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUM.h")
#include "org/allbinary/game/canvas/BombTextNUM.h"
#elif __has_include("BombTextNUM.h")
#include "BombTextNUM.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMGDGameLayer.h")
#include "org/allbinary/game/canvas/BombTextNUMGDGameLayer.h"
#elif __has_include("BombTextNUMGDGameLayer.h")
#include "BombTextNUMGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
//CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(imageResources-&gt;BombTextNUMRectangle-&gt;getWidth());;
    

    int32_t height = static_cast&lt;int32_t&gt;(imageResources-&gt;BombTextNUMRectangle-&gt;getHeight());;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t BombTextNUMX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t BombTextNUMY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;BombTextNUMGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;BombTextNUMGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::BombTextNUM* BombTextNUM = dynamic_cast&lt;GD0GDObjectsFactory::BombTextNUM*&gt;(this-&gt;gdObjectsFactory-&gt;BombTextNUMGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;BOMBTEXTNUM_OBJECT_NAME));;
    
BombTextNUM-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, BombTextNUMX, BombTextNUMY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
BombTextNUM-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;BombTextNUMGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* BombTextNUMGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;BombTextNUMGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;BOMBTEXTNUM_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), BombTextNUM, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
BombTextNUMGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;BombTextNUMGDGameLayerList, BombTextNUMGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;BombTextNUMGDInstanceGDGameLayerList, BombTextNUMGDGameLayer));;
    
BombTextNUMGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(BombTextNUMGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part164233">
<xsl:text>/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        






class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Background.h") &amp;&amp; __has_include("Background.h")
#include "Background.h"
#else
class Background;
#endif
#if !__has_include("org/allbinary/game/canvas/BackgroundGDGameLayer.h") &amp;&amp; __has_include("BackgroundGDGameLayer.h")
#include "BackgroundGDGameLayer.h"
#else
class BackgroundGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Background.h")
#include "org/allbinary/game/canvas/Background.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundGDGameLayer.h")
#include "org/allbinary/game/canvas/BackgroundGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=0
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part176363">
<xsl:text>
      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Background.h")
#include "org/allbinary/game/canvas/Background.h"
#elif __has_include("Background.h")
#include "Background.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundGDGameLayer.h")
#include "org/allbinary/game/canvas/BackgroundGDGameLayer.h"
#elif __has_include("BackgroundGDGameLayer.h")
#include "BackgroundGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
//CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(1000);;
    

    int32_t height = static_cast&lt;int32_t&gt;(600);;
    

    float customScale = 1.0;;
    

    float tempX =  -35 *baseLayerScale;;
    

    float tempY =  -32 *baseLayerScale;;
    

    int32_t BackgroundX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t BackgroundY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::Background* Background = dynamic_cast&lt;GD0GDObjectsFactory::Background*&gt;(this-&gt;gdObjectsFactory-&gt;BackgroundGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;BACKGROUND_OBJECT_NAME));;
    
Background-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, BackgroundX, BackgroundY, int32_t(0));
    
Background-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* BackgroundGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;BackgroundGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;BACKGROUND_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Background, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
BackgroundGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;BackgroundGDGameLayerList, BackgroundGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;BackgroundGDInstanceGDGameLayerList, BackgroundGDGameLayer));;
    
BackgroundGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(BackgroundGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part184557">
<xsl:text>/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        





class GDConfig;
class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h") &amp;&amp; __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#else
class GD1GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Title.h") &amp;&amp; __has_include("Title.h")
#include "Title.h"
#else
class Title;
#endif
#if !__has_include("org/allbinary/game/canvas/TitleGDGameLayer.h") &amp;&amp; __has_include("TitleGDGameLayer.h")
#include "TitleGDGameLayer.h"
#else
class TitleGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#else
class GD1SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#else
class GD1SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=Title
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Title.h")
#include "org/allbinary/game/canvas/Title.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleGDGameLayer.h")
#include "org/allbinary/game/canvas/TitleGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part196686">
<xsl:text>
      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#elif __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Title.h")
#include "org/allbinary/game/canvas/Title.h"
#elif __has_include("Title.h")
#include "Title.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleGDGameLayer.h")
#include "org/allbinary/game/canvas/TitleGDGameLayer.h"
#elif __has_include("TitleGDGameLayer.h")
#include "TitleGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#elif __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#elif __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#endif
//CreateInstance name=Title
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(339);;
    

    int32_t height = static_cast&lt;int32_t&gt;(40);;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t TitleX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t TitleY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;TitleGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;TitleGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD1GDObjectsFactory::Title* Title = dynamic_cast&lt;GD1GDObjectsFactory::Title*&gt;(this-&gt;gdObjectsFactory-&gt;TitleGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;TITLE_OBJECT_NAME));;
    
Title-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, TitleX, TitleY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
Title-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;TitleGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* TitleGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;TitleGDGameLayerFactory, 1, JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;TITLE_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Title, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
TitleGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;TitleGDGameLayerList, TitleGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;TitleGDInstanceGDGameLayerList, TitleGDGameLayer));;
    
TitleGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(TitleGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part204828">
<xsl:text>/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        





class GDConfig;
class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h") &amp;&amp; __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#else
class GD1GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2.h") &amp;&amp; __has_include("Instruction2.h")
#include "Instruction2.h"
#else
class Instruction2;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2GDGameLayer.h") &amp;&amp; __has_include("Instruction2GDGameLayer.h")
#include "Instruction2GDGameLayer.h"
#else
class Instruction2GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#else
class GD1SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#else
class GD1SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=Title
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2.h")
#include "org/allbinary/game/canvas/Instruction2.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2GDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction2GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part216915">
<xsl:text>
      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#elif __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2.h")
#include "org/allbinary/game/canvas/Instruction2.h"
#elif __has_include("Instruction2.h")
#include "Instruction2.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2GDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction2GDGameLayer.h"
#elif __has_include("Instruction2GDGameLayer.h")
#include "Instruction2GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#elif __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#elif __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#endif
//CreateInstance name=Title
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(imageResources-&gt;Instruction2Rectangle-&gt;getWidth());;
    

    int32_t height = static_cast&lt;int32_t&gt;(imageResources-&gt;Instruction2Rectangle-&gt;getHeight());;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t Instruction2X = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t Instruction2Y = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;Instruction2GDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;Instruction2GDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD1GDObjectsFactory::Instruction2* Instruction2 = dynamic_cast&lt;GD1GDObjectsFactory::Instruction2*&gt;(this-&gt;gdObjectsFactory-&gt;Instruction2GDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;INSTRUCTION2_OBJECT_NAME));;
    
Instruction2-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, Instruction2X, Instruction2Y, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
Instruction2-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;Instruction2GDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* Instruction2GDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;Instruction2GDGameLayerFactory, 1, JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;INSTRUCTION2_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Instruction2, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
Instruction2GDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;Instruction2GDGameLayerList, Instruction2GDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;Instruction2GDInstanceGDGameLayerList, Instruction2GDGameLayer));;
    
Instruction2GDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(Instruction2GDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part225920">
<xsl:text>/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        





class GDConfig;
class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h") &amp;&amp; __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#else
class GD1GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Background.h") &amp;&amp; __has_include("Background.h")
#include "Background.h"
#else
class Background;
#endif
#if !__has_include("org/allbinary/game/canvas/BackgroundGDGameLayer.h") &amp;&amp; __has_include("BackgroundGDGameLayer.h")
#include "BackgroundGDGameLayer.h"
#else
class BackgroundGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#else
class GD1SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#else
class GD1SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=Title
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Background.h")
#include "org/allbinary/game/canvas/Background.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundGDGameLayer.h")
#include "org/allbinary/game/canvas/BackgroundGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
</xsl:text>
</xsl:template>

<xsl:template name="part237995">
<xsl:text>#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#elif __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Background.h")
#include "org/allbinary/game/canvas/Background.h"
#elif __has_include("Background.h")
#include "Background.h"
#endif
#if __has_include("org/allbinary/game/canvas/BackgroundGDGameLayer.h")
#include "org/allbinary/game/canvas/BackgroundGDGameLayer.h"
#elif __has_include("BackgroundGDGameLayer.h")
#include "BackgroundGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#elif __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#elif __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#endif
//CreateInstance name=Title
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(1077);;
    

    int32_t height = static_cast&lt;int32_t&gt;(557);;
    

    float customScale = 1.0;;
    

    float tempX =  -15 *baseLayerScale;;
    

    float tempY =  -14 *baseLayerScale;;
    

    int32_t BackgroundX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t BackgroundY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD1GDObjectsFactory::Background* Background = dynamic_cast&lt;GD1GDObjectsFactory::Background*&gt;(this-&gt;gdObjectsFactory-&gt;BackgroundGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;BACKGROUND_OBJECT_NAME));;
    
Background-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, BackgroundX, BackgroundY, 197);
    
Background-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;BackgroundGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* BackgroundGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;BackgroundGDGameLayerFactory, 1, JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;BACKGROUND_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Background, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
BackgroundGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;BackgroundGDGameLayerList, BackgroundGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;BackgroundGDInstanceGDGameLayerList, BackgroundGDGameLayer));;
    
BackgroundGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(BackgroundGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part246259">
<xsl:text>/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        





class GDConfig;
class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h") &amp;&amp; __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#else
class GD1GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1.h") &amp;&amp; __has_include("Instruction1.h")
#include "Instruction1.h"
#else
class Instruction1;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1GDGameLayer.h") &amp;&amp; __has_include("Instruction1GDGameLayer.h")
#include "Instruction1GDGameLayer.h"
#else
class Instruction1GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#else
class GD1SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#else
class GD1SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=Title
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1.h")
#include "org/allbinary/game/canvas/Instruction1.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1GDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction1GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part258346">
<xsl:text>
      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#elif __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1.h")
#include "org/allbinary/game/canvas/Instruction1.h"
#elif __has_include("Instruction1.h")
#include "Instruction1.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1GDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction1GDGameLayer.h"
#elif __has_include("Instruction1GDGameLayer.h")
#include "Instruction1GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#elif __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#elif __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#endif
//CreateInstance name=Title
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(imageResources-&gt;Instruction1Rectangle-&gt;getWidth());;
    

    int32_t height = static_cast&lt;int32_t&gt;(imageResources-&gt;Instruction1Rectangle-&gt;getHeight());;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t Instruction1X = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t Instruction1Y = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;Instruction1GDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;Instruction1GDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD1GDObjectsFactory::Instruction1* Instruction1 = dynamic_cast&lt;GD1GDObjectsFactory::Instruction1*&gt;(this-&gt;gdObjectsFactory-&gt;Instruction1GDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;INSTRUCTION1_OBJECT_NAME));;
    
Instruction1-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, Instruction1X, Instruction1Y, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
Instruction1-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;Instruction1GDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* Instruction1GDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;Instruction1GDGameLayerFactory, 1, JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;INSTRUCTION1_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Instruction1, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
Instruction1GDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;Instruction1GDGameLayerList, Instruction1GDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;Instruction1GDInstanceGDGameLayerList, Instruction1GDGameLayer));;
    
Instruction1GDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(Instruction1GDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>

<xsl:template name="part267351">
<xsl:text>/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        





class GDConfig;
class GDUtil;





class GDConditionWithGroupActions;
class AllBinaryGameLayerManager;
class GDGameLayer;





class CommonStrings;
class CommonSeps;
class StringUtil;
class LogUtil;
class NullUtil;
class StringMaker;
class ArrayUtil;



















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDGameGlobals.h") &amp;&amp; __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#else
class GDGameGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h") &amp;&amp; __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#else
class GD1GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") &amp;&amp; __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1b.h") &amp;&amp; __has_include("Instruction1b.h")
#include "Instruction1b.h"
#else
class Instruction1b;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1bGDGameLayer.h") &amp;&amp; __has_include("Instruction1bGDGameLayer.h")
#include "Instruction1bGDGameLayer.h"
#else
class Instruction1bGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#else
class GD1SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#else
class GD1SpecialAnimationGDResources;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //CreateInstance name=Title
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;)
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;)
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif





#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonSeps.h&gt;)
#include &lt;org/allbinary/string/CommonSeps.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif



#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1b.h")
#include "org/allbinary/game/canvas/Instruction1b.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bGDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction1bGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*layoutIndex=1
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/DownKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/UpKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/GameKey.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameKey.h&gt;
#include &lt;org/allbinary/game/input/PCGameKey.h&gt;
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#include &lt;org/allbinary/game/score/RecordStoreHighScores.h&gt;
#include &lt;org/allbinary/image/ImageCache.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part279450">
<xsl:text>
      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#elif __has_include("GDGameGlobals.h")
#include "GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#elif __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#elif __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1b.h")
#include "org/allbinary/game/canvas/Instruction1b.h"
#elif __has_include("Instruction1b.h")
#include "Instruction1b.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bGDGameLayer.h")
#include "org/allbinary/game/canvas/Instruction1bGDGameLayer.h"
#elif __has_include("Instruction1bGDGameLayer.h")
#include "Instruction1bGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#elif __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#elif __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#endif
//CreateInstance name=Title
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD1SpecialAnimationImageResources* imageResources, GD1SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(imageResources-&gt;Instruction1bRectangle-&gt;getWidth());;
    

    int32_t height = static_cast&lt;int32_t&gt;(imageResources-&gt;Instruction1bRectangle-&gt;getHeight());;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t Instruction1bX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t Instruction1bY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;Instruction1bGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;Instruction1bGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD1GDObjectsFactory::Instruction1b* Instruction1b = dynamic_cast&lt;GD1GDObjectsFactory::Instruction1b*&gt;(this-&gt;gdObjectsFactory-&gt;Instruction1bGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;INSTRUCTION1B_OBJECT_NAME));;
    
Instruction1b-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, Instruction1bX, Instruction1bY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
Instruction1b-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;Instruction1bGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* Instruction1bGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;Instruction1bGDGameLayerFactory, 1, JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;INSTRUCTION1B_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Instruction1b, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
Instruction1bGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;Instruction1bGDGameLayerList, Instruction1bGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;Instruction1bGDInstanceGDGameLayerList, Instruction1bGDGameLayer));;
    
Instruction1bGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(Instruction1bGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAME</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
