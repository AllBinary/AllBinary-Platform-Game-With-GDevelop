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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=$instance+1]"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0 and $item">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12069"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*externalLayouts - externalLayoutsGDNodes
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAMEEXTERNAL</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAMEEXTERNAL</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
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
#if !__has_include("org/allbinary/game/canvas/Base.h") &amp;&amp; __has_include("Base.h")
#include "Base.h"
#else
class Base;
#endif
#if !__has_include("org/allbinary/game/canvas/BaseGDGameLayer.h") &amp;&amp; __has_include("BaseGDGameLayer.h")
#include "BaseGDGameLayer.h"
#else
class BaseGDGameLayer;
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
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance
            : public virtual Object
             {

    private: static Object* instance;

    public: static GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* getInstance();

    /*protected*/ public: LogUtil* logUtil;

    private: CommonStrings* commonStrings;

    private: StringUtil* stringUtil;

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

private: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance();

    public: void init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources);

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAMEEXTERNAL</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAMEEXTERNAL</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAMEEXTERNAL</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_H_COMPLETE
        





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
#if __has_include("org/allbinary/game/canvas/Base.h")
#include "org/allbinary/game/canvas/Base.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseGDGameLayer.h")
#include "org/allbinary/game/canvas/BaseGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif

        #endif
//@@ABSOURCE@@
/*externalLayouts - externalLayoutsGDNodes
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAMEEXTERNAL</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAMEEXTERNAL</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance.h"
        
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

<xsl:template name="part12069">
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
#if __has_include("org/allbinary/game/canvas/Base.h")
#include "org/allbinary/game/canvas/Base.h"
#elif __has_include("Base.h")
#include "Base.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseGDGameLayer.h")
#include "org/allbinary/game/canvas/BaseGDGameLayer.h"
#elif __has_include("BaseGDGameLayer.h")
#include "BaseGDGameLayer.h"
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
decltype(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance) GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::getInstance() -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance* { static std::unique_ptr&lt;GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance&gt; value(new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance()); return value.get(); }


GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance() : logUtil(LogUtil::getInstance()), commonStrings(CommonStrings::getInstance()), stringUtil(StringUtil::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){
}


    auto GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance::init(GD0SpecialAnimationImageResources* imageResources, GD0SpecialAnimationGDResources* resources) -&gt; void{

        try {
            
    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    float baseLayerScale = scale;;
    

    ABToGBUtil* abToGBUtil = ABToGBUtil::getInstance();;
    

    AllBinaryGameLayerManager* allBinaryGameLayerManager = abToGBUtil-&gt;allBinaryGameLayerManager;;
    

                        if(true)
                        
                                    {
                                    
    int32_t width = static_cast&lt;int32_t&gt;(imageResources-&gt;BaseRectangle-&gt;getWidth());;
    

    int32_t height = static_cast&lt;int32_t&gt;(imageResources-&gt;BaseRectangle-&gt;getHeight());;
    

    float customScale = 1.0;;
    

    float tempX = </xsl:text><xsl:value-of select="$item/x"/><xsl:text> *baseLayerScale;;
    

    float tempY = </xsl:text><xsl:value-of select="$item/y"/><xsl:text> *baseLayerScale;;
    

    int32_t BaseX = static_cast&lt;int32_t&gt;(tempX);;
    

    int32_t BaseY = static_cast&lt;int32_t&gt;(tempY);;
    

                        if(this-&gt;globals-&gt;BaseGDGameLayerList-&gt;objectArray == this-&gt;nullUtil-&gt;NULL_OBJECT_ARRAY)
                        
                                    {
                                    this-&gt;globals-&gt;BaseGDGameLayerList-&gt;ensureCapacity(1);
    

                                    }
                                

    GD0GDObjectsFactory::Base* Base = dynamic_cast&lt;GD0GDObjectsFactory::Base*&gt;(this-&gt;gdObjectsFactory-&gt;BaseGDObjectFactory-&gt;get(width, height, this-&gt;globals-&gt;BASE_OBJECT_NAME));;
    
Base-&gt;set(StringUtil::getInstance()-&gt;EMPTY_STRING, BaseX, BaseY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>);
    
Base-&gt;customScale= customScale;
    

    int32_t index = this-&gt;globals-&gt;BaseGDGameLayerList-&gt;size();;
    

    StringMaker* stringBuilder = new StringMaker();;
    

    GDGameLayer* BaseGDGameLayer = ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;create(values...)) { if (auto* widget = dynamic_cast&lt;GDCustomGameLayerFactory*&gt;(receiver)) return widget-&gt;GDCustomGameLayerFactory::create(values...); return receiver-&gt;create(values...); }(resources-&gt;BaseGDGameLayerFactory, int32_t(0), JavaString::valueOf(stringBuilder-&gt;append(this-&gt;globals-&gt;BASE_OBJECT_NAME)-&gt;append(CommonSeps::getInstance()-&gt;UNDERSCORE)-&gt;appendint(index)), Base, scale, scale, GDConditionWithGroupActions::NULL_GD_CONDITION_WITH_GROUP_ACTIONS));;
    
BaseGDGameLayer-&gt;setAllBinaryGameLayerManager(allBinaryGameLayerManager);
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;BaseGDGameLayerList, BaseGDGameLayer));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;globals-&gt;BaseGDInstanceGDGameLayerList, BaseGDGameLayer));;
    
BaseGDGameLayer-&gt;updateGDObject(this-&gt;gdUtil-&gt;globalsGameTickTimeDelayHelper-&gt;timeDelta);
    
allBinaryGameLayerManager-&gt;insert(BaseGDGameLayer);
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GAMEEXTERNAL</xsl:text><xsl:value-of select="$instance"/><xsl:text>CREATEINSTANCE_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
