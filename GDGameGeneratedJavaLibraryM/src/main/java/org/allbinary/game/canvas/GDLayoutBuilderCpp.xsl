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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19171" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="node19564" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="node19911" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node19973" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="node20035" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="node20149" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="node20263" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="node20359" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20608" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="node20882" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="node22250" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node22392" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="node22429" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12090"/>
<xsl:call-template name="part24263"/>
<xsl:call-template name="part36367"/>
<xsl:call-template name="part48486"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part53008"/>
<xsl:call-template name="part65082"/>
<xsl:call-template name="part77181"/>
<xsl:call-template name="part89254"/>
<xsl:call-template name="part101347"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONBUILDER_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONBUILDER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        






class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
class GameGlobalsFactory;
class GDExtensionGDNodes;
class GameInputProcessorUtil;
class GameInputProcessor;

class GDNode;
class TempGameLayerUtil;
class GameTickDisplayInfoSingleton;







class BaseGDNodeStats;

class GDNodeStatsFactory;
class GDObjectStrings;

class PointFactory;


class SmallBasicColorCacheFactory;
class BasicColorUtil;

class MotionGestureInput;
class TouchMotionGestureFactory;

#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;
class MotionGestureEvent;
class LogUtil;
class CommonStrings;

class StringMaker;


class BasicArrayList;
class BasicArrayListD;

class NullUtil;
class ArrayUtil;
class SmallIntegerSingletonFactory;
class GDUtil;
















                                        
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
#if !__has_include("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h") &amp;&amp; __has_include("GDGlobalsGDObjectsFactory.h")
#include "GDGlobalsGDObjectsFactory.h"
#else
class GDGlobalsGDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h") &amp;&amp; __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#else
class GD0GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#else
class GD0SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationTouchImageResources.h") &amp;&amp; __has_include("GD0SpecialAnimationTouchImageResources.h")
#include "GD0SpecialAnimationTouchImageResources.h"
#else
class GD0SpecialAnimationTouchImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h") &amp;&amp; __has_include("GDGlobalSpecialAnimationImageResources.h")
#include "GDGlobalSpecialAnimationImageResources.h"
#else
class GDGlobalSpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobalsGDResources.h") &amp;&amp; __has_include("GDGlobalsGDResources.h")
#include "GDGlobalsGDResources.h"
#else
class GDGlobalsGDResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalEventGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationExternalEventGDNodes.h")
#include "GD0SpecialAnimationExternalEventGDNodes.h"
#else
class GD0SpecialAnimationExternalEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalLayoutGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationExternalLayoutGDNodes.h")
#include "GD0SpecialAnimationExternalLayoutGDNodes.h"
#else
class GD0SpecialAnimationExternalLayoutGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalActionGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationExternalActionGDNodes.h")
#include "GD0SpecialAnimationExternalActionGDNodes.h"
#else
class GD0SpecialAnimationExternalActionGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalConditionGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationExternalConditionGDNodes.h")
#include "GD0SpecialAnimationExternalConditionGDNodes.h"
#else
class GD0SpecialAnimationExternalConditionGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalOtherEventGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationExternalOtherEventGDNodes.h")
#include "GD0SpecialAnimationExternalOtherEventGDNodes.h"
#else
class GD0SpecialAnimationExternalOtherEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalObjectEventGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationExternalObjectEventGDNodes.h")
#include "GD0SpecialAnimationExternalObjectEventGDNodes.h"
#else
class GD0SpecialAnimationExternalObjectEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationActionGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationActionGDNodes.h")
#include "GD0SpecialAnimationActionGDNodes.h"
#else
class GD0SpecialAnimationActionGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationConditionGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationConditionGDNodes.h")
#include "GD0SpecialAnimationConditionGDNodes.h"
#else
class GD0SpecialAnimationConditionGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationOtherEventGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationOtherEventGDNodes.h")
#include "GD0SpecialAnimationOtherEventGDNodes.h"
#else
class GD0SpecialAnimationOtherEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationObjectEventGDNodes.h") &amp;&amp; __has_include("GD0SpecialAnimationObjectEventGDNodes.h")
#include "GD0SpecialAnimationObjectEventGDNodes.h"
#else
class GD0SpecialAnimationObjectEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game0CreateInstance.h") &amp;&amp; __has_include("GD0Game0CreateInstance.h")
#include "GD0Game0CreateInstance.h"
#else
class GD0Game0CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game1CreateInstance.h") &amp;&amp; __has_include("GD0Game1CreateInstance.h")
#include "GD0Game1CreateInstance.h"
#else
class GD0Game1CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game2CreateInstance.h") &amp;&amp; __has_include("GD0Game2CreateInstance.h")
#include "GD0Game2CreateInstance.h"
#else
class GD0Game2CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game3CreateInstance.h") &amp;&amp; __has_include("GD0Game3CreateInstance.h")
#include "GD0Game3CreateInstance.h"
#else
class GD0Game3CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game4CreateInstance.h") &amp;&amp; __has_include("GD0Game4CreateInstance.h")
#include "GD0Game4CreateInstance.h"
#else
class GD0Game4CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game5CreateInstance.h") &amp;&amp; __has_include("GD0Game5CreateInstance.h")
#include "GD0Game5CreateInstance.h"
#else
class GD0Game5CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game6CreateInstance.h") &amp;&amp; __has_include("GD0Game6CreateInstance.h")
#include "GD0Game6CreateInstance.h"
#else
class GD0Game6CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game7CreateInstance.h") &amp;&amp; __has_include("GD0Game7CreateInstance.h")
#include "GD0Game7CreateInstance.h"
#else
class GD0Game7CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0Game8CreateInstance.h") &amp;&amp; __has_include("GD0Game8CreateInstance.h")
#include "GD0Game8CreateInstance.h"
#else
class GD0Game8CreateInstance;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutBuilder name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationBuilder: public SpecialAnimation {

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: PointFactory* pointFactory;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDObjectStrings* objectStrings;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0SpecialAnimationGlobals* globals;

    private: GDGlobalsGDObjectsFactory* gdGlobalsObjectsFactory;

    private: GD0GDObjectsFactory* gdObjectsFactory;

    private: GD0SpecialAnimationImageResources* createSpecialAnimationImageResources();

    private: GD0SpecialAnimationTouchImageResources* createSpecialAnimationTouchImageResources();

    private: GD0SpecialAnimationGDResources* createSpecialAnimationGDResources();

    public: GDGlobalSpecialAnimationImageResources* createGlobalSpecialAnimationImageResources();

    public: GDGlobalsGDResources* createGlobalsSpecialAnimationGDResources();

public: GD0SpecialAnimationBuilder();

    public: void build();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONBUILDER_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONBUILDER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONBUILDER_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/GameInputProcessorUtil.h&gt;)
#include &lt;org/allbinary/game/input/GameInputProcessorUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/GameInputProcessor.h&gt;)
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;)
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif







#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObjectStrings.h&gt;)
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part12090">
<xsl:text>#endif

#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif


#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h")
#include "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationTouchImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationTouchImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsGDResources.h")
#include "org/allbinary/game/canvas/GDGlobalsGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalLayoutGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalLayoutGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalActionGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalActionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalConditionGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalConditionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalOtherEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalOtherEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalObjectEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalObjectEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationActionGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationActionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationConditionGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationConditionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationOtherEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationOtherEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationObjectEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationObjectEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game0CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game0CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game1CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game1CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game2CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game2CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game3CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game3CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game4CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game4CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game5CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game5CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game6CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game6CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game7CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game7CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game8CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game8CreateInstance.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONBUILDER_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONBUILDER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationBuilder.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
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
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part24263">
<xsl:text>#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;
#include &lt;string&gt;
#include &lt;type_traits&gt;
#include &lt;vector&gt;
template&lt;class T, class A&gt; static bool cppDesktopNull(const std::vector&lt;T,A&gt;&amp; value) { return value.empty(); }
template&lt;class T&gt; static bool cppDesktopNull(const T&amp; value) {
    if constexpr (std::is_same_v&lt;T, std::string&gt;) return value.empty();
    else if constexpr (std::is_pointer_v&lt;T&gt;) return value == nullptr;
    else return false;
}


            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessorUtil.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEvent.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventListener.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDInitialVariables.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/util/event/AllBinaryEventObject.h&gt;

      
#include &lt;org/allbinary/thread/NullRunnable.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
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
#if __has_include("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h")
#include "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h"
#elif __has_include("GDGlobalsGDObjectsFactory.h")
#include "GDGlobalsGDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#elif __has_include("GD0GDObjectsFactory.h")
#include "GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#elif __has_include("GD0SpecialAnimationImageResources.h")
#include "GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationTouchImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationTouchImageResources.h"
#elif __has_include("GD0SpecialAnimationTouchImageResources.h")
#include "GD0SpecialAnimationTouchImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
#elif __has_include("GDGlobalSpecialAnimationImageResources.h")
#include "GDGlobalSpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsGDResources.h")
#include "org/allbinary/game/canvas/GDGlobalsGDResources.h"
#elif __has_include("GDGlobalsGDResources.h")
#include "GDGlobalsGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalEventGDNodes.h"
#elif __has_include("GD0SpecialAnimationExternalEventGDNodes.h")
#include "GD0SpecialAnimationExternalEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalLayoutGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalLayoutGDNodes.h"
#elif __has_include("GD0SpecialAnimationExternalLayoutGDNodes.h")
#include "GD0SpecialAnimationExternalLayoutGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalActionGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalActionGDNodes.h"
#elif __has_include("GD0SpecialAnimationExternalActionGDNodes.h")
#include "GD0SpecialAnimationExternalActionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalConditionGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalConditionGDNodes.h"
#elif __has_include("GD0SpecialAnimationExternalConditionGDNodes.h")
#include "GD0SpecialAnimationExternalConditionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalOtherEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalOtherEventGDNodes.h"
#elif __has_include("GD0SpecialAnimationExternalOtherEventGDNodes.h")
#include "GD0SpecialAnimationExternalOtherEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationExternalObjectEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationExternalObjectEventGDNodes.h"
#elif __has_include("GD0SpecialAnimationExternalObjectEventGDNodes.h")
#include "GD0SpecialAnimationExternalObjectEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationActionGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationActionGDNodes.h"
#elif __has_include("GD0SpecialAnimationActionGDNodes.h")
#include "GD0SpecialAnimationActionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationConditionGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationConditionGDNodes.h"
#elif __has_include("GD0SpecialAnimationConditionGDNodes.h")
#include "GD0SpecialAnimationConditionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationOtherEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationOtherEventGDNodes.h"
#elif __has_include("GD0SpecialAnimationOtherEventGDNodes.h")
#include "GD0SpecialAnimationOtherEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationObjectEventGDNodes.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationObjectEventGDNodes.h"
#elif __has_include("GD0SpecialAnimationObjectEventGDNodes.h")
#include "GD0SpecialAnimationObjectEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game0CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game0CreateInstance.h"
#elif __has_include("GD0Game0CreateInstance.h")
#include "GD0Game0CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game1CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game1CreateInstance.h"
#elif __has_include("GD0Game1CreateInstance.h")
#include "GD0Game1CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game2CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game2CreateInstance.h"
#elif __has_include("GD0Game2CreateInstance.h")
#include "GD0Game2CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game3CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game3CreateInstance.h"
#elif __has_include("GD0Game3CreateInstance.h")
#include "GD0Game3CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game4CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game4CreateInstance.h"
#elif __has_include("GD0Game4CreateInstance.h")
#include "GD0Game4CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game5CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game5CreateInstance.h"
#elif __has_include("GD0Game5CreateInstance.h")
#include "GD0Game5CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game6CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game6CreateInstance.h"
#elif __has_include("GD0Game6CreateInstance.h")
#include "GD0Game6CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game7CreateInstance.h")
#include "org/allbinary/game/canvas/GD0Game7CreateInstance.h"
#elif __has_include("GD0Game7CreateInstance.h")
#include "GD0Game7CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0Game8CreateInstance.h")
</xsl:text>
</xsl:template>

<xsl:template name="part36367">
<xsl:text>#include "org/allbinary/game/canvas/GD0Game8CreateInstance.h"
#elif __has_include("GD0Game8CreateInstance.h")
#include "GD0Game8CreateInstance.h"
#endif
//LayoutBuilder name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>

    auto GD0SpecialAnimationBuilder::createSpecialAnimationImageResources() -&gt; GD0SpecialAnimationImageResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD0SpecialAnimationImageResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("GD0SpecialAnimationImageResources"), this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD0SpecialAnimationBuilder::createSpecialAnimationTouchImageResources() -&gt; GD0SpecialAnimationTouchImageResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD0SpecialAnimationTouchImageResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("GD0SpecialAnimationTouchImageResources"), this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD0SpecialAnimationBuilder::createSpecialAnimationGDResources() -&gt; GD0SpecialAnimationGDResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD0SpecialAnimationGDResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD0SpecialAnimationBuilder::createGlobalSpecialAnimationImageResources() -&gt; GDGlobalSpecialAnimationImageResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGlobalSpecialAnimationImageResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("GDGlobalSpecialAnimationImageResources"), this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD0SpecialAnimationBuilder::createGlobalsSpecialAnimationGDResources() -&gt; GDGlobalsGDResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGlobalsGDResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


GD0SpecialAnimationBuilder::GD0SpecialAnimationBuilder() : SpecialAnimation(AnimationBehavior::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), pointFactory(PointFactory::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), objectStrings(GDObjectStrings::getInstance()), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdGlobalsObjectsFactory(GDGlobalsGDObjectsFactory::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    
this-&gt;logUtil-&gt;putF(JavaString::valueOf((new StringMaker())-&gt;append(this-&gt;commonStrings-&gt;START)-&gt;append(":GD0SpecialAnimationBuilder scale: ")-&gt;appendfloat(scale)), this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

//inner=true member= isStatic=
class MouseBaseMotionGestureEventListener: public GDMotionGestureEventListener {

    private: GameGlobalsFactory* gameGlobalsFactory = GameGlobalsFactory::getInstance();

    private: GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();

    public: void onMotionGestureEvent(MotionGestureEvent* motionGestureEvent){

        try {
            
                        if(!this-&gt;initialized)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this-&gt;gameGlobalsFactory-&gt;point= motionGestureEvent-&gt;getCurrentPoint();
    
this-&gt;globals-&gt;motionEventListOfList[this-&gt;globals-&gt;inUseMotionEventListIndex]-&gt;add(motionGestureEvent);
    

                //: 
} catch(Exception&amp; e) 
            {

    LogUtil* logUtil = LogUtil::getInstance();;
    

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
logUtil-&gt;put(commonStrings-&gt;EXCEPTION, this, commonStrings-&gt;PROCESS, &amp;e);
    
}

}


    public: void onScrolledMotionGestureEvent(MotionGestureEvent* motionGestureEvent){
this-&gt;globals-&gt;scrollingMotionEventListOfList[this-&gt;globals-&gt;inUseScrollingMotionEventListIndex]-&gt;add(motionGestureEvent);
    
}


};

            

                    //Otherwise - statement - EmptyStmt

this-&gt;globals-&gt;eventListenerInterfaceLastPoint= new MouseBaseMotionGestureEventListener();
    
this-&gt;globals-&gt;lastPointGDNode= [&amp;]() {
    static thread_local GD0SpecialAnimationBuilder* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationBuilder* outer = anonymousOuter0;

    TouchMotionGestureFactory* touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    };
    return new Anonymous0( -14489);
}();
    
this-&gt;globals-&gt;mouseButtonGDNode_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>= [&amp;]() {
    static thread_local GD0SpecialAnimationBuilder* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationBuilder* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);;
}

                //@Throws(Exception.constructor)
            
    public: bool processReleased(){



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>]-&gt;processReleased();;
}

    };
    return new Anonymous0( -</xsl:text><xsl:value-of select="$node19564"/><xsl:text>);
}();
    

    GD0SpecialAnimationExternalEventGDNodes* externalEventNodes;;
    

    GD0SpecialAnimationExternalLayoutGDNodes* externalLayoutNodes;;
    

    GD0SpecialAnimationExternalActionGDNodes* externalActionNodes;;
    

    GD0SpecialAnimationExternalConditionGDNodes* externalConditionNodes;;
    

    GD0SpecialAnimationExternalOtherEventGDNodes* externalOtherEventNodes;;
    

    GD0SpecialAnimationExternalObjectEventGDNodes* externalObjectEventNodes;;
    

    GD0SpecialAnimationActionGDNodes* actionNodes;;
    

    GD0SpecialAnimationConditionGDNodes* conditionNodes;;
    

    GD0SpecialAnimationOtherEventGDNodes* otherEventNodes;;
    

    GD0SpecialAnimationObjectEventGDNodes* objectEventNodes;;
    

    std::vector&lt;GDNode*&gt; nodeArray = this-&gt;gameGlobals-&gt;nodeArray;;
    

    int32_t size = static_cast&lt;int32_t&gt;(nodeArray.size());;
    

    GDGlobalSpecialAnimationImageResources* globalImageResources = this-&gt;createGlobalSpecialAnimationImageResources();;
    

    GD0SpecialAnimationImageResources* imageResources = this-&gt;createSpecialAnimationImageResources();;
    

    GD0SpecialAnimationTouchImageResources* touchImageResources = this-&gt;createSpecialAnimationTouchImageResources();;
    

    GDGlobalsGDResources* globalResources = this-&gt;createGlobalsSpecialAnimationGDResources();;
    

    GD0SpecialAnimationGDResources* resources = this-&gt;createSpecialAnimationGDResources();;
    
externalEventNodes= GD0SpecialAnimationExternalEventGDNodes::getInstance();
    
externalLayoutNodes= GD0SpecialAnimationExternalLayoutGDNodes::getInstance();
    
externalActionNodes= GD0SpecialAnimationExternalActionGDNodes::getInstance();
    
externalConditionNodes= GD0SpecialAnimationExternalConditionGDNodes::getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="part48486">
<xsl:text>    
externalOtherEventNodes= GD0SpecialAnimationExternalOtherEventGDNodes::getInstance();
    
externalObjectEventNodes= GD0SpecialAnimationExternalObjectEventGDNodes::getInstance();
    
actionNodes= GD0SpecialAnimationActionGDNodes::getInstance();
    
conditionNodes= GD0SpecialAnimationConditionGDNodes::getInstance();
    
otherEventNodes= GD0SpecialAnimationOtherEventGDNodes::getInstance();
    
objectEventNodes= GD0SpecialAnimationObjectEventGDNodes::getInstance();
    

        try {
            GD0Game0CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD0Game1CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD0Game2CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD0Game3CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD0Game4CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD0Game5CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD0Game6CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD0Game7CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD0Game8CreateInstance::getInstance()-&gt;init(imageResources, resources);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

this-&gt;build();
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}


    auto GD0SpecialAnimationBuilder::build() -&gt; void{

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;PROCESS);
    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    TempGameLayerUtil* tempGameLayerUtil = TempGameLayerUtil::getInstance();;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>]-&gt;process();
    

    BasicArrayList* nodeList</xsl:text><xsl:value-of select="$node19171"/><xsl:text> = new BasicArrayListD();;
    

    BasicArrayList* nodeList</xsl:text><xsl:value-of select="$node20149"/><xsl:text> = new BasicArrayListD();;
    

    BasicArrayList* nodeList</xsl:text><xsl:value-of select="$node20263"/><xsl:text> = new BasicArrayListD();;
    

    BasicArrayList* nodeList</xsl:text><xsl:value-of select="$node20359"/><xsl:text> = new BasicArrayListD();;
    

    BasicArrayList* nodeList</xsl:text><xsl:value-of select="$node20608"/><xsl:text> = new BasicArrayListD();;
    

    BasicArrayList* nodeList</xsl:text><xsl:value-of select="$node20882"/><xsl:text> = new BasicArrayListD();;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>]-&gt;process();
    

                        if(this-&gt;globals-&gt;anyKeyProcessorArray[0] == 
                                    nullptr
                                )
                        
                                    {
                                    this-&gt;globals-&gt;anyKeyProcessorArray[0]= GameInputProcessor::getInstance();
    

                                    }
                                
GameInputProcessorUtil::init(this-&gt;globals-&gt;inputProcessorArray);
    
GameInputProcessorUtil::init(this-&gt;globals-&gt;unmappedInputProcessorArray);
    
this-&gt;logUtil-&gt;putF("DepartScene - completed newCanvas is now false", this, this-&gt;commonStrings-&gt;PROCESS);
    
this-&gt;gameGlobalsFactory-&gt;newCanvas= false;
    
this-&gt;globals-&gt;eventListenerInterfaceLastPoint-&gt;initialized= true;
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}

this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;PROCESS);
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONBUILDER_CPP</xsl:text>
</xsl:template>

<xsl:template name="part53008">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONBUILDER_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONBUILDER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        





class GDConfig;
class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
class GameGlobalsFactory;
class GDExtensionGDNodes;
class GameInputProcessorUtil;
class GameInputProcessor;

class GDNode;
class TempGameLayerUtil;
class GameTickDisplayInfoSingleton;







class BaseGDNodeStats;

class GDNodeStatsFactory;
class GDObjectStrings;

class PointFactory;


class SmallBasicColorCacheFactory;
class BasicColorUtil;

class MotionGestureInput;
class TouchMotionGestureFactory;

#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;
class MotionGestureEvent;
class LogUtil;
class CommonStrings;

class StringMaker;





class NullUtil;
class ArrayUtil;
class SmallIntegerSingletonFactory;
class GDUtil;
















                                        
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
#if !__has_include("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h") &amp;&amp; __has_include("GDGlobalsGDObjectsFactory.h")
#include "GDGlobalsGDObjectsFactory.h"
#else
class GDGlobalsGDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h") &amp;&amp; __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#else
class GD1GDObjectsFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h") &amp;&amp; __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#else
class GD1SpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationTouchImageResources.h") &amp;&amp; __has_include("GD1SpecialAnimationTouchImageResources.h")
#include "GD1SpecialAnimationTouchImageResources.h"
#else
class GD1SpecialAnimationTouchImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#else
class GD1SpecialAnimationGDResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h") &amp;&amp; __has_include("GDGlobalSpecialAnimationImageResources.h")
#include "GDGlobalSpecialAnimationImageResources.h"
#else
class GDGlobalSpecialAnimationImageResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobalsGDResources.h") &amp;&amp; __has_include("GDGlobalsGDResources.h")
#include "GDGlobalsGDResources.h"
#else
class GDGlobalsGDResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalEventGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationExternalEventGDNodes.h")
#include "GD1SpecialAnimationExternalEventGDNodes.h"
#else
class GD1SpecialAnimationExternalEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalLayoutGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationExternalLayoutGDNodes.h")
#include "GD1SpecialAnimationExternalLayoutGDNodes.h"
#else
class GD1SpecialAnimationExternalLayoutGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalActionGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationExternalActionGDNodes.h")
#include "GD1SpecialAnimationExternalActionGDNodes.h"
#else
class GD1SpecialAnimationExternalActionGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalConditionGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationExternalConditionGDNodes.h")
#include "GD1SpecialAnimationExternalConditionGDNodes.h"
#else
class GD1SpecialAnimationExternalConditionGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalOtherEventGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationExternalOtherEventGDNodes.h")
#include "GD1SpecialAnimationExternalOtherEventGDNodes.h"
#else
class GD1SpecialAnimationExternalOtherEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalObjectEventGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationExternalObjectEventGDNodes.h")
#include "GD1SpecialAnimationExternalObjectEventGDNodes.h"
#else
class GD1SpecialAnimationExternalObjectEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationActionGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationActionGDNodes.h")
#include "GD1SpecialAnimationActionGDNodes.h"
#else
class GD1SpecialAnimationActionGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationConditionGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationConditionGDNodes.h")
#include "GD1SpecialAnimationConditionGDNodes.h"
#else
class GD1SpecialAnimationConditionGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationOtherEventGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationOtherEventGDNodes.h")
#include "GD1SpecialAnimationOtherEventGDNodes.h"
#else
class GD1SpecialAnimationOtherEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationObjectEventGDNodes.h") &amp;&amp; __has_include("GD1SpecialAnimationObjectEventGDNodes.h")
#include "GD1SpecialAnimationObjectEventGDNodes.h"
#else
class GD1SpecialAnimationObjectEventGDNodes;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1Game0CreateInstance.h") &amp;&amp; __has_include("GD1Game0CreateInstance.h")
#include "GD1Game0CreateInstance.h"
#else
class GD1Game0CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1Game1CreateInstance.h") &amp;&amp; __has_include("GD1Game1CreateInstance.h")
#include "GD1Game1CreateInstance.h"
#else
class GD1Game1CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1Game2CreateInstance.h") &amp;&amp; __has_include("GD1Game2CreateInstance.h")
#include "GD1Game2CreateInstance.h"
#else
class GD1Game2CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1Game3CreateInstance.h") &amp;&amp; __has_include("GD1Game3CreateInstance.h")
#include "GD1Game3CreateInstance.h"
#else
class GD1Game3CreateInstance;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1Game4CreateInstance.h") &amp;&amp; __has_include("GD1Game4CreateInstance.h")
#include "GD1Game4CreateInstance.h"
#else
class GD1Game4CreateInstance;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutBuilder name=Title
class GD1SpecialAnimationBuilder: public SpecialAnimation {

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: PointFactory* pointFactory;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDObjectStrings* objectStrings;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1SpecialAnimationGlobals* globals;

    private: GDGlobalsGDObjectsFactory* gdGlobalsObjectsFactory;

    private: GD1GDObjectsFactory* gdObjectsFactory;

    private: GD1SpecialAnimationImageResources* createSpecialAnimationImageResources();

    private: GD1SpecialAnimationTouchImageResources* createSpecialAnimationTouchImageResources();

    private: GD1SpecialAnimationGDResources* createSpecialAnimationGDResources();

    public: GDGlobalSpecialAnimationImageResources* createGlobalSpecialAnimationImageResources();

    public: GDGlobalsGDResources* createGlobalsSpecialAnimationGDResources();

public: GD1SpecialAnimationBuilder();

    public: void build();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONBUILDER_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONBUILDER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONBUILDER_H_COMPLETE
        




#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/GameInputProcessorUtil.h&gt;)
#include &lt;org/allbinary/game/input/GameInputProcessorUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/GameInputProcessor.h&gt;)
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;)
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif







#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObjectStrings.h&gt;)
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif
</xsl:text>
</xsl:template>

<xsl:template name="part65082">
<xsl:text>
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/string/StringMaker.h&gt;)
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;
#endif





#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GDGameGlobals.h")
#include "org/allbinary/game/canvas/GDGameGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h")
#include "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationTouchImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationTouchImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsGDResources.h")
#include "org/allbinary/game/canvas/GDGlobalsGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalLayoutGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalLayoutGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalActionGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalActionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalConditionGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalConditionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalOtherEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalOtherEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalObjectEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalObjectEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationActionGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationActionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationConditionGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationConditionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationOtherEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationOtherEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationObjectEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationObjectEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game0CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game0CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game1CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game1CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game2CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game2CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game3CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game3CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game4CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game4CreateInstance.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONBUILDER_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONBUILDER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationBuilder.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/graphics/form/CommandCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollCurrentSelectionForm.h&gt;
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h&gt;
#include &lt;org/allbinary/graphics/form/ScrollSelectionForm.h&gt;
#include &lt;org/allbinary/game/ag/ai/sequence/SequenceAI.h&gt;
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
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
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#include &lt;org/allbinary/layer/LayerManagerLogging.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;
#include &lt;string&gt;
#include &lt;type_traits&gt;
#include &lt;vector&gt;
template&lt;class T, class A&gt; static bool cppDesktopNull(const std::vector&lt;T,A&gt;&amp; value) { return value.empty(); }
template&lt;class T&gt; static bool cppDesktopNull(const T&amp; value) {
    if constexpr (std::is_same_v&lt;T, std::string&gt;) return value.empty();
    else if constexpr (std::is_pointer_v&lt;T&gt;) return value == nullptr;
    else return false;
}


            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part77181">
<xsl:text>
      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessorUtil.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEvent.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventListener.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDInitialVariables.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/util/event/AllBinaryEventObject.h&gt;

      
#include &lt;org/allbinary/thread/NullRunnable.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDUtil.h&gt;

      
















                                        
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
#if __has_include("org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h")
#include "org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.h"
#elif __has_include("GDGlobalsGDObjectsFactory.h")
#include "GDGlobalsGDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#elif __has_include("GD1GDObjectsFactory.h")
#include "GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#elif __has_include("GD1SpecialAnimationImageResources.h")
#include "GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationTouchImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationTouchImageResources.h"
#elif __has_include("GD1SpecialAnimationTouchImageResources.h")
#include "GD1SpecialAnimationTouchImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#elif __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.h"
#elif __has_include("GDGlobalSpecialAnimationImageResources.h")
#include "GDGlobalSpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobalsGDResources.h")
#include "org/allbinary/game/canvas/GDGlobalsGDResources.h"
#elif __has_include("GDGlobalsGDResources.h")
#include "GDGlobalsGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalEventGDNodes.h"
#elif __has_include("GD1SpecialAnimationExternalEventGDNodes.h")
#include "GD1SpecialAnimationExternalEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalLayoutGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalLayoutGDNodes.h"
#elif __has_include("GD1SpecialAnimationExternalLayoutGDNodes.h")
#include "GD1SpecialAnimationExternalLayoutGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalActionGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalActionGDNodes.h"
#elif __has_include("GD1SpecialAnimationExternalActionGDNodes.h")
#include "GD1SpecialAnimationExternalActionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalConditionGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalConditionGDNodes.h"
#elif __has_include("GD1SpecialAnimationExternalConditionGDNodes.h")
#include "GD1SpecialAnimationExternalConditionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalOtherEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalOtherEventGDNodes.h"
#elif __has_include("GD1SpecialAnimationExternalOtherEventGDNodes.h")
#include "GD1SpecialAnimationExternalOtherEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationExternalObjectEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationExternalObjectEventGDNodes.h"
#elif __has_include("GD1SpecialAnimationExternalObjectEventGDNodes.h")
#include "GD1SpecialAnimationExternalObjectEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationActionGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationActionGDNodes.h"
#elif __has_include("GD1SpecialAnimationActionGDNodes.h")
#include "GD1SpecialAnimationActionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationConditionGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationConditionGDNodes.h"
#elif __has_include("GD1SpecialAnimationConditionGDNodes.h")
#include "GD1SpecialAnimationConditionGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationOtherEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationOtherEventGDNodes.h"
#elif __has_include("GD1SpecialAnimationOtherEventGDNodes.h")
#include "GD1SpecialAnimationOtherEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationObjectEventGDNodes.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationObjectEventGDNodes.h"
#elif __has_include("GD1SpecialAnimationObjectEventGDNodes.h")
#include "GD1SpecialAnimationObjectEventGDNodes.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game0CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game0CreateInstance.h"
#elif __has_include("GD1Game0CreateInstance.h")
#include "GD1Game0CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game1CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game1CreateInstance.h"
#elif __has_include("GD1Game1CreateInstance.h")
#include "GD1Game1CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game2CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game2CreateInstance.h"
#elif __has_include("GD1Game2CreateInstance.h")
#include "GD1Game2CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game3CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game3CreateInstance.h"
#elif __has_include("GD1Game3CreateInstance.h")
#include "GD1Game3CreateInstance.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1Game4CreateInstance.h")
#include "org/allbinary/game/canvas/GD1Game4CreateInstance.h"
#elif __has_include("GD1Game4CreateInstance.h")
#include "GD1Game4CreateInstance.h"
#endif
//LayoutBuilder name=Title

    auto GD1SpecialAnimationBuilder::createSpecialAnimationImageResources() -&gt; GD1SpecialAnimationImageResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD1SpecialAnimationImageResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("GD1SpecialAnimationImageResources"), this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD1SpecialAnimationBuilder::createSpecialAnimationTouchImageResources() -&gt; GD1SpecialAnimationTouchImageResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD1SpecialAnimationTouchImageResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("GD1SpecialAnimationTouchImageResources"), this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD1SpecialAnimationBuilder::createSpecialAnimationGDResources() -&gt; GD1SpecialAnimationGDResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GD1SpecialAnimationGDResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
</xsl:text>
</xsl:template>

<xsl:template name="part89254">
<xsl:text>this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD1SpecialAnimationBuilder::createGlobalSpecialAnimationImageResources() -&gt; GDGlobalSpecialAnimationImageResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGlobalSpecialAnimationImageResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("GDGlobalSpecialAnimationImageResources"), this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


    auto GD1SpecialAnimationBuilder::createGlobalsSpecialAnimationGDResources() -&gt; GDGlobalsGDResources*{

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGlobalsGDResources::getInstanceOrCreate();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return nullptr;
}


GD1SpecialAnimationBuilder::GD1SpecialAnimationBuilder() : SpecialAnimation(AnimationBehavior::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), pointFactory(PointFactory::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), objectStrings(GDObjectStrings::getInstance()), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdGlobalsObjectsFactory(GDGlobalsGDObjectsFactory::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    
this-&gt;logUtil-&gt;putF(JavaString::valueOf((new StringMaker())-&gt;append(this-&gt;commonStrings-&gt;START)-&gt;append(":GD1SpecialAnimationBuilder scale: ")-&gt;appendfloat(scale)), this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

//inner=true member= isStatic=
class MouseBaseMotionGestureEventListener: public GDMotionGestureEventListener {

    private: GameGlobalsFactory* gameGlobalsFactory = GameGlobalsFactory::getInstance();

    private: GD1SpecialAnimationGlobals* globals = GD1SpecialAnimationGlobals::getInstance();

    public: void onMotionGestureEvent(MotionGestureEvent* motionGestureEvent){

        try {
            
                        if(!this-&gt;initialized)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this-&gt;gameGlobalsFactory-&gt;point= motionGestureEvent-&gt;getCurrentPoint();
    
this-&gt;globals-&gt;motionEventListOfList[this-&gt;globals-&gt;inUseMotionEventListIndex]-&gt;add(motionGestureEvent);
    

                //: 
} catch(Exception&amp; e) 
            {

    LogUtil* logUtil = LogUtil::getInstance();;
    

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
logUtil-&gt;put(commonStrings-&gt;EXCEPTION, this, commonStrings-&gt;PROCESS, &amp;e);
    
}

}


    public: void onScrolledMotionGestureEvent(MotionGestureEvent* motionGestureEvent){
this-&gt;globals-&gt;scrollingMotionEventListOfList[this-&gt;globals-&gt;inUseScrollingMotionEventListIndex]-&gt;add(motionGestureEvent);
    
}


};

            

                    //Otherwise - statement - EmptyStmt

this-&gt;globals-&gt;eventListenerInterfaceLastPoint= new MouseBaseMotionGestureEventListener();
    
this-&gt;globals-&gt;lastPointGDNode= [&amp;]() {
    static thread_local GD1SpecialAnimationBuilder* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD1SpecialAnimationBuilder* outer = anonymousOuter0;

    TouchMotionGestureFactory* touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    };
    return new Anonymous0( -21310);
}();
    
this-&gt;globals-&gt;mouseButtonGDNode_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>= [&amp;]() {
    static thread_local GD1SpecialAnimationBuilder* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD1SpecialAnimationBuilder* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);;
}

                //@Throws(Exception.constructor)
            
    public: bool processReleased(){



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>]-&gt;processReleased();;
}

    };
    return new Anonymous0( -</xsl:text><xsl:value-of select="$node22392"/><xsl:text>);
}();
    

    GD1SpecialAnimationExternalEventGDNodes* externalEventNodes;;
    

    GD1SpecialAnimationExternalLayoutGDNodes* externalLayoutNodes;;
    

    GD1SpecialAnimationExternalActionGDNodes* externalActionNodes;;
    

    GD1SpecialAnimationExternalConditionGDNodes* externalConditionNodes;;
    

    GD1SpecialAnimationExternalOtherEventGDNodes* externalOtherEventNodes;;
    

    GD1SpecialAnimationExternalObjectEventGDNodes* externalObjectEventNodes;;
    

    GD1SpecialAnimationActionGDNodes* actionNodes;;
    

    GD1SpecialAnimationConditionGDNodes* conditionNodes;;
    

    GD1SpecialAnimationOtherEventGDNodes* otherEventNodes;;
    

    GD1SpecialAnimationObjectEventGDNodes* objectEventNodes;;
    

    std::vector&lt;GDNode*&gt; nodeArray = this-&gt;gameGlobals-&gt;nodeArray;;
    

    int32_t size = static_cast&lt;int32_t&gt;(nodeArray.size());;
    

    GDGlobalSpecialAnimationImageResources* globalImageResources = this-&gt;createGlobalSpecialAnimationImageResources();;
    

    GD1SpecialAnimationImageResources* imageResources = this-&gt;createSpecialAnimationImageResources();;
    

    GD1SpecialAnimationTouchImageResources* touchImageResources = this-&gt;createSpecialAnimationTouchImageResources();;
    

    GDGlobalsGDResources* globalResources = this-&gt;createGlobalsSpecialAnimationGDResources();;
    

    GD1SpecialAnimationGDResources* resources = this-&gt;createSpecialAnimationGDResources();;
    
externalEventNodes= GD1SpecialAnimationExternalEventGDNodes::getInstance();
    
externalLayoutNodes= GD1SpecialAnimationExternalLayoutGDNodes::getInstance();
    
externalActionNodes= GD1SpecialAnimationExternalActionGDNodes::getInstance();
    
externalConditionNodes= GD1SpecialAnimationExternalConditionGDNodes::getInstance();
    
externalOtherEventNodes= GD1SpecialAnimationExternalOtherEventGDNodes::getInstance();
    
externalObjectEventNodes= GD1SpecialAnimationExternalObjectEventGDNodes::getInstance();
    
actionNodes= GD1SpecialAnimationActionGDNodes::getInstance();
    
conditionNodes= GD1SpecialAnimationConditionGDNodes::getInstance();
    
otherEventNodes= GD1SpecialAnimationOtherEventGDNodes::getInstance();
    
objectEventNodes= GD1SpecialAnimationObjectEventGDNodes::getInstance();
    

        try {
            GD1Game0CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD1Game1CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD1Game2CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD1Game3CreateInstance::getInstance()-&gt;init(imageResources, resources);
    
GD1Game4CreateInstance::getInstance()-&gt;init(imageResources, resources);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

this-&gt;build();
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}


    auto GD1SpecialAnimationBuilder::build() -&gt; void{

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;PROCESS);
    

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    TempGameLayerUtil* tempGameLayerUtil = TempGameLayerUtil::getInstance();;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22250"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>]-&gt;process();
    

                        if(this-&gt;globals-&gt;anyKeyProcessorArray[0] == 
                                    nullptr
                                )
                        
                                    {
                                    this-&gt;globals-&gt;anyKeyProcessorArray[0]= GameInputProcessor::getInstance();
    

                                    }
                                
</xsl:text>
</xsl:template>

<xsl:template name="part101347">
<xsl:text>GameInputProcessorUtil::init(this-&gt;globals-&gt;inputProcessorArray);
    
GameInputProcessorUtil::init(this-&gt;globals-&gt;unmappedInputProcessorArray);
    
this-&gt;logUtil-&gt;putF("DepartScene - completed newCanvas is now false", this, this-&gt;commonStrings-&gt;PROCESS);
    
this-&gt;gameGlobalsFactory-&gt;newCanvas= false;
    
this-&gt;globals-&gt;eventListenerInterfaceLastPoint-&gt;initialized= true;
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}

this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;PROCESS);
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONBUILDER_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
