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
<xsl:call-template name="part12120"/>
<xsl:call-template name="part24197"/>
<xsl:call-template name="part36270"/>
<xsl:call-template name="part48561"/>
<xsl:call-template name="part60651"/>
<xsl:call-template name="part72726"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part80490"/>
<xsl:call-template name="part92562"/>
<xsl:call-template name="part104702"/>
<xsl:call-template name="part116935"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGDRESOURCES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGDRESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        


class GDConfig;
class AnimationBehavior;
class AnimationInterfaceFactoryInterface;
class AnimationInterfaceFactoryInterfaceComposite;
class BaseAnimationInterfaceFactoryInterfaceComposite;
class BasicAnimationInterfaceFactoryInterface;


class GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

class NullAnimationFactory;

class CustomTextAnimationFactory;
class GDGameLayerFactory;
class GDCustomGameLayerFactory;
class Group;




class GDAnimationBehaviorBaseFactory;










class GDObject;

class PointFactory;
class Rectangle;
class BasicColor;
class BasicColorUtil;
class SmallBasicColorCacheFactory;




class BasicArrayList;
class BasicArrayListD;

class GDRotationBehaviorFactory;


class NullGDGameLayerFactory;
class NullUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#else
class GD0SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationResources.h") &amp;&amp; __has_include("GD0SpecialAnimationResources.h")
#include "GD0SpecialAnimationResources.h"
#else
class GD0SpecialAnimationResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXTCustomTextAnimationFactory.h") &amp;&amp; __has_include("ScoreTEXTCustomTextAnimationFactory.h")
#include "ScoreTEXTCustomTextAnimationFactory.h"
#else
class ScoreTEXTCustomTextAnimationFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreTEXTLayerInfo.h") &amp;&amp; __has_include("ScoreTEXTLayerInfo.h")
#include "ScoreTEXTLayerInfo.h"
#else
class ScoreTEXTLayerInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUMCustomTextAnimationFactory.h") &amp;&amp; __has_include("ScoreNUMCustomTextAnimationFactory.h")
#include "ScoreNUMCustomTextAnimationFactory.h"
#else
class ScoreNUMCustomTextAnimationFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/ScoreNUMLayerInfo.h") &amp;&amp; __has_include("ScoreNUMLayerInfo.h")
#include "ScoreNUMLayerInfo.h"
#else
class ScoreNUMLayerInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/CountCustomTextAnimationFactory.h") &amp;&amp; __has_include("CountCustomTextAnimationFactory.h")
#include "CountCustomTextAnimationFactory.h"
#else
class CountCustomTextAnimationFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/CountLayerInfo.h") &amp;&amp; __has_include("CountLayerInfo.h")
#include "CountLayerInfo.h"
#else
class CountLayerInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUMCustomTextAnimationFactory.h") &amp;&amp; __has_include("BombTextNUMCustomTextAnimationFactory.h")
#include "BombTextNUMCustomTextAnimationFactory.h"
#else
class BombTextNUMCustomTextAnimationFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/BombTextNUMLayerInfo.h") &amp;&amp; __has_include("BombTextNUMLayerInfo.h")
#include "BombTextNUMLayerInfo.h"
#else
class BombTextNUMLayerInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/EnemyGDGameLayerFactoryList.h") &amp;&amp; __has_include("EnemyGDGameLayerFactoryList.h")
#include "EnemyGDGameLayerFactoryList.h"
#else
class EnemyGDGameLayerFactoryList;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutGDResources name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationGDResources: public SpecialAnimation {

    private: static Object* instance;

                //@Throws(Exception.constructor)
            
    public: static GD0SpecialAnimationGDResources* getInstanceOrCreate();

    public: static GD0SpecialAnimationGDResources* getInstance();

    private: PointFactory* pointFactory;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0SpecialAnimationResources* specialAnimationResources;

    private: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* animationInterfaceFactoryInterfaceFactory;

    public: BasicArrayList* EnemyGDGameLayerFactoryList;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Invader1AnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Invader1ProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* Invader1LayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; Invader1RectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Invader2AnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Invader2ProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* Invader2LayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; Invader2RectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Invader3AnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Invader3ProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* Invader3LayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; Invader3RectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; ShipAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; ShipProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* ShipLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; ShipRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BackgroundAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BackgroundProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* BackgroundLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; BackgroundRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BulletAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BulletProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* BulletLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; BulletRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; LeftAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; LeftProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* LeftLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; LeftRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; RightAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; RightProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* RightLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; RightRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; FireAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; FireProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* FireLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; FireRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; ScoreTEXTAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* ScoreTEXTLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; ScoreTEXTRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; ScoreNUMAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* ScoreNUMLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; ScoreNUMRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; UFOAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; UFOProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* UFOLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; UFORectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BombAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BombProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* BombLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; BombRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; CountAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; CountProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* CountLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; CountRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BombTextNUMAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* BombTextNUMLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; BombTextNUMRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BaseAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BaseProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* BaseLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; BaseRectangleArrayOfArrays;

    public: GDGameLayerFactory* Invader1GDGameLayerFactory;

    public: GDGameLayerFactory* Invader2GDGameLayerFactory;

    public: GDGameLayerFactory* Invader3GDGameLayerFactory;

    public: GDGameLayerFactory* ShipGDGameLayerFactory;

    public: GDGameLayerFactory* BackgroundGDGameLayerFactory;

    public: GDGameLayerFactory* BulletGDGameLayerFactory;

    public: GDGameLayerFactory* LeftGDGameLayerFactory;

    public: GDGameLayerFactory* RightGDGameLayerFactory;

    public: GDGameLayerFactory* FireGDGameLayerFactory;

    public: GDGameLayerFactory* ScoreTEXTGDGameLayerFactory;

    public: GDGameLayerFactory* ScoreNUMGDGameLayerFactory;
</xsl:text>
</xsl:template>

<xsl:template name="part12120">
<xsl:text>
    public: GDGameLayerFactory* UFOGDGameLayerFactory;

    public: GDGameLayerFactory* BombGDGameLayerFactory;

    public: GDGameLayerFactory* CountGDGameLayerFactory;

    public: GDGameLayerFactory* BombTextNUMGDGameLayerFactory;

    public: GDGameLayerFactory* BaseGDGameLayerFactory;

private: GD0SpecialAnimationGDResources();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGDRESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGDRESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGDRESOURCES_H_COMPLETE
        

#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;)
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;
#endif


#if __has_include(&lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;)
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/NullAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/NullAnimationFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;)
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/identification/Group.h&gt;)
#include &lt;org/allbinary/game/identification/Group.h&gt;
#endif




#if __has_include(&lt;org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h&gt;)
#include &lt;org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h&gt;
#endif










#if __has_include(&lt;org/allbinary/game/layout/GDObject.h&gt;)
#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColor.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif




#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layer/GDRotationBehaviorFactory.h&gt;)
#include &lt;org/allbinary/game/layer/GDRotationBehaviorFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layer/NullGDGameLayerFactory.h&gt;)
#include &lt;org/allbinary/game/layer/NullGDGameLayerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/ScoreTEXTCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTLayerInfo.h")
#include "org/allbinary/game/canvas/ScoreTEXTLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/ScoreNUMCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMLayerInfo.h")
#include "org/allbinary/game/canvas/ScoreNUMLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/CountCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountLayerInfo.h")
#include "org/allbinary/game/canvas/CountLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/BombTextNUMCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMLayerInfo.h")
#include "org/allbinary/game/canvas/BombTextNUMLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerFactoryList.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerFactoryList.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGDRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGDRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
        
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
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
#include &lt;org/allbinary/game/input/J2MEGameInputMapping.h&gt;
#include &lt;org/allbinary/game/input/PCGameInputMapping.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/RotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/animation/compound/SliderAnimationInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/NullAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/NullRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/identification/Group.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDSingleAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDAnimationBehaviorBase.h&gt;

      
#include &lt;org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory.h&gt;

      
</xsl:text>
</xsl:template>

<xsl:template name="part24197">
<xsl:text>#include &lt;org/allbinary/game/layer/form/GDSliderAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/form/GDTextInputAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/media/ScaleProperties.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRotationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/NullGDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGlobals.h"
#elif __has_include("GD0SpecialAnimationGlobals.h")
#include "GD0SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationResources.h"
#elif __has_include("GD0SpecialAnimationResources.h")
#include "GD0SpecialAnimationResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/ScoreTEXTCustomTextAnimationFactory.h"
#elif __has_include("ScoreTEXTCustomTextAnimationFactory.h")
#include "ScoreTEXTCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreTEXTLayerInfo.h")
#include "org/allbinary/game/canvas/ScoreTEXTLayerInfo.h"
#elif __has_include("ScoreTEXTLayerInfo.h")
#include "ScoreTEXTLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/ScoreNUMCustomTextAnimationFactory.h"
#elif __has_include("ScoreNUMCustomTextAnimationFactory.h")
#include "ScoreNUMCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/ScoreNUMLayerInfo.h")
#include "org/allbinary/game/canvas/ScoreNUMLayerInfo.h"
#elif __has_include("ScoreNUMLayerInfo.h")
#include "ScoreNUMLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/CountCustomTextAnimationFactory.h"
#elif __has_include("CountCustomTextAnimationFactory.h")
#include "CountCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/CountLayerInfo.h")
#include "org/allbinary/game/canvas/CountLayerInfo.h"
#elif __has_include("CountLayerInfo.h")
#include "CountLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/BombTextNUMCustomTextAnimationFactory.h"
#elif __has_include("BombTextNUMCustomTextAnimationFactory.h")
#include "BombTextNUMCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombTextNUMLayerInfo.h")
#include "org/allbinary/game/canvas/BombTextNUMLayerInfo.h"
#elif __has_include("BombTextNUMLayerInfo.h")
#include "BombTextNUMLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerFactoryList.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerFactoryList.h"
#elif __has_include("EnemyGDGameLayerFactoryList.h")
#include "EnemyGDGameLayerFactoryList.h"
#endif
//LayoutGDResources name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimationGDResources::instance) GD0SpecialAnimationGDResources::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

                //@Throws(Exception.constructor)
            
    auto GD0SpecialAnimationGDResources::getInstanceOrCreate() -&gt; GD0SpecialAnimationGDResources*{

                        if(GD0SpecialAnimationGDResources::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD0SpecialAnimationGDResources::instance= new GD0SpecialAnimationGDResources();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0SpecialAnimationGDResources*&gt;(GD0SpecialAnimationGDResources::instance);
}


    auto GD0SpecialAnimationGDResources::getInstance() -&gt; GD0SpecialAnimationGDResources*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD0SpecialAnimationGDResources*&gt;(GD0SpecialAnimationGDResources::instance);
}


GD0SpecialAnimationGDResources::GD0SpecialAnimationGDResources() : SpecialAnimation(AnimationBehavior::getInstance()), pointFactory(PointFactory::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), specialAnimationResources(GD0SpecialAnimationResources::getInstance()), animationInterfaceFactoryInterfaceFactory(new GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()), EnemyGDGameLayerFactoryList(new BasicArrayListD()), Invader1GDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), Invader2GDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), Invader3GDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), ShipGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), BackgroundGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), BulletGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), LeftGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), RightGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), FireGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), ScoreTEXTGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), ScoreNUMGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), UFOGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), BombGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), CountGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), BombTextNUMGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), BaseGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GDConfig::getInstance()-&gt;getScaleThreed(GD0LayoutUtil::getInstance()-&gt;scale);;
    
this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;init(int32_t(0));
    

    int32_t colorAsInt = 0;;
    

    BasicColor* basicColor;;
    

    int32_t size = 0;;
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite1 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INVADER1_ANIMATION_NAME));;
    
this-&gt;Invader1AnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite1-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite1 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INVADER1_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;Invader1ProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite1-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;Invader1LayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;INVADER1_RECTANGLE_NAME);
    
this-&gt;Invader1RectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;INVADER1_ANIMATION_NAME);
    

    BasicArrayList* Invader1BehaviorList = new BasicArrayListD();;
    
this-&gt;Invader1GDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;Invader1GDGameLayerList, this-&gt;globals-&gt;Invader1GDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;EnemyGroupInterface,this-&gt;globals-&gt;Invader1GroupInterface
                                                }, Invader1BehaviorList, this-&gt;Invader1AnimationInterfaceFactoryInterfaceArray, this-&gt;Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;Invader1LayerInfo, this-&gt;Invader1RectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite2 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INVADER2_ANIMATION_NAME));;
    
this-&gt;Invader2AnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite2-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite2 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INVADER2_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;Invader2ProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite2-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
</xsl:text>
</xsl:template>

<xsl:template name="part36270">
<xsl:text>    
this-&gt;Invader2LayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;INVADER2_RECTANGLE_NAME);
    
this-&gt;Invader2RectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;INVADER2_ANIMATION_NAME);
    

    BasicArrayList* Invader2BehaviorList = new BasicArrayListD();;
    
this-&gt;Invader2GDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;Invader2GDGameLayerList, this-&gt;globals-&gt;Invader2GDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;EnemyGroupInterface,this-&gt;globals-&gt;Invader2GroupInterface
                                                }, Invader2BehaviorList, this-&gt;Invader2AnimationInterfaceFactoryInterfaceArray, this-&gt;Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;Invader2LayerInfo, this-&gt;Invader2RectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite3 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INVADER3_ANIMATION_NAME));;
    
this-&gt;Invader3AnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite3-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite3 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INVADER3_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;Invader3ProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite3-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;Invader3LayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;INVADER3_RECTANGLE_NAME);
    
this-&gt;Invader3RectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;INVADER3_ANIMATION_NAME);
    

    BasicArrayList* Invader3BehaviorList = new BasicArrayListD();;
    
this-&gt;Invader3GDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;Invader3GDGameLayerList, this-&gt;globals-&gt;Invader3GDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;EnemyGroupInterface,this-&gt;globals-&gt;Invader3GroupInterface
                                                }, Invader3BehaviorList, this-&gt;Invader3AnimationInterfaceFactoryInterfaceArray, this-&gt;Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;Invader3LayerInfo, this-&gt;Invader3RectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite4 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;SHIP_ANIMATION_NAME));;
    
this-&gt;ShipAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite4-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite4 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;SHIP_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;ShipProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite4-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;ShipLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;SHIP_RECTANGLE_NAME);
    
this-&gt;ShipRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;SHIP_ANIMATION_NAME);
    

    BasicArrayList* ShipBehaviorList = new BasicArrayListD();;
    
this-&gt;ShipGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;ShipGDGameLayerList, this-&gt;globals-&gt;ShipGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;ShipGroupInterface
                                                }, ShipBehaviorList, this-&gt;ShipAnimationInterfaceFactoryInterfaceArray, this-&gt;ShipProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;ShipLayerInfo, this-&gt;ShipRectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite5 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BACKGROUND_ANIMATION_NAME));;
    
this-&gt;BackgroundAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite5-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite5 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BACKGROUND_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;BackgroundProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite5-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;BackgroundLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;BACKGROUND_RECTANGLE_NAME);
    
this-&gt;BackgroundRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BACKGROUND_ANIMATION_NAME);
    

    BasicArrayList* BackgroundBehaviorList = new BasicArrayListD();;
    
this-&gt;BackgroundGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;BackgroundGDGameLayerList, this-&gt;globals-&gt;BackgroundGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;BackgroundGroupInterface
                                                }, BackgroundBehaviorList, this-&gt;BackgroundAnimationInterfaceFactoryInterfaceArray, this-&gt;BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;BackgroundLayerInfo, this-&gt;BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite6 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BULLET_ANIMATION_NAME));;
    
this-&gt;BulletAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite6-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite6 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BULLET_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;BulletProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite6-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;BulletLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;BULLET_RECTANGLE_NAME);
    
this-&gt;BulletRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BULLET_ANIMATION_NAME);
    

    BasicArrayList* BulletBehaviorList = new BasicArrayListD();;
    
this-&gt;BulletGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;BulletGDGameLayerList, this-&gt;globals-&gt;BulletGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;BulletGroupInterface
                                                }, BulletBehaviorList, this-&gt;BulletAnimationInterfaceFactoryInterfaceArray, this-&gt;BulletProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;BulletLayerInfo, this-&gt;BulletRectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite7 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;LEFT_ANIMATION_NAME));;
    
this-&gt;LeftAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite7-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite7 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;LEFT_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;LeftProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite7-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;LeftLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;LEFT_RECTANGLE_NAME);
    
this-&gt;LeftRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;LEFT_ANIMATION_NAME);
    

    BasicArrayList* LeftBehaviorList = new BasicArrayListD();;
    
this-&gt;LeftGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;LeftGDGameLayerList, this-&gt;globals-&gt;LeftGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part48561">
<xsl:text>                                                {
                                                    this-&gt;globals-&gt;LeftGroupInterface
                                                }, LeftBehaviorList, this-&gt;LeftAnimationInterfaceFactoryInterfaceArray, this-&gt;LeftProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;LeftLayerInfo, this-&gt;LeftRectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite8 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;RIGHT_ANIMATION_NAME));;
    
this-&gt;RightAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite8-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite8 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;RIGHT_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;RightProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite8-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;RightLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;RIGHT_RECTANGLE_NAME);
    
this-&gt;RightRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;RIGHT_ANIMATION_NAME);
    

    BasicArrayList* RightBehaviorList = new BasicArrayListD();;
    
this-&gt;RightGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;RightGDGameLayerList, this-&gt;globals-&gt;RightGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;RightGroupInterface
                                                }, RightBehaviorList, this-&gt;RightAnimationInterfaceFactoryInterfaceArray, this-&gt;RightProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;RightLayerInfo, this-&gt;RightRectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite9 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;FIRE_ANIMATION_NAME));;
    
this-&gt;FireAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite9-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite9 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;FIRE_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;FireProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite9-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;FireLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;FIRE_RECTANGLE_NAME);
    
this-&gt;FireRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;FIRE_ANIMATION_NAME);
    

    BasicArrayList* FireBehaviorList = new BasicArrayListD();;
    
this-&gt;FireGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;FireGDGameLayerList, this-&gt;globals-&gt;FireGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;FireGroupInterface
                                                }, FireBehaviorList, this-&gt;FireAnimationInterfaceFactoryInterfaceArray, this-&gt;FireProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;FireLayerInfo, this-&gt;FireRectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite10 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;SCORETEXT_ANIMATION_NAME));;
    
this-&gt;ScoreTEXTAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite10-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite10 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;SCORETEXT_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite10-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;ScoreTEXTLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;SCORETEXT_RECTANGLE_NAME);
    
this-&gt;ScoreTEXTRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;SCORETEXT_ANIMATION_NAME);
    

    BasicArrayList* ScoreTEXTBehaviorList = new BasicArrayListD();;
    
colorAsInt= this-&gt;basicColorUtil-&gt;getARGB(255, 255, 255, 255);
    
basicColor= this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(colorAsInt);
    

    CustomTextAnimationFactory* ScoreTEXTCustomTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;ScoreTEXTAnimationInterfaceFactoryInterfaceArray[0]);;
    
ScoreTEXTCustomTextAnimationFactory-&gt;basicColor= basicColor;
    
this-&gt;ScoreTEXTLayerInfo-&gt;setWidth(static_cast&lt;int32_t&gt;((ScoreTEXTCustomTextAnimationFactory-&gt;getWidth() /scale)));
    
this-&gt;ScoreTEXTLayerInfo-&gt;setHeight(static_cast&lt;int32_t&gt;((ScoreTEXTCustomTextAnimationFactory-&gt;getHeight())));
    
this-&gt;ScoreTEXTGDGameLayerFactory= [&amp;]() {
    static thread_local GD0SpecialAnimationGDResources* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local float anonymous0_scale{};
    anonymous0_scale = scale;
    static thread_local CustomTextAnimationFactory* anonymous0_ScoreTEXTCustomTextAnimationFactory{};
    anonymous0_ScoreTEXTCustomTextAnimationFactory = ScoreTEXTCustomTextAnimationFactory;
    class Anonymous0 : public GDCustomGameLayerFactory {
    public:
    using GDCustomGameLayerFactory::GDCustomGameLayerFactory;
    GD0SpecialAnimationGDResources* outer = anonymousOuter0;
    float scale = anonymous0_scale;
    CustomTextAnimationFactory* ScoreTEXTCustomTextAnimationFactory = anonymous0_ScoreTEXTCustomTextAnimationFactory;

    PointFactory* pointFactory = PointFactory::getInstance();
    public: Rectangle* init(GDObject* gdObject, float scaleX, float scaleY){

    CustomTextAnimationFactory* customTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;animationInterfaceFactoryInterfaceArray[0]);;
    
gdObject-&gt;width= static_cast&lt;int32_t&gt;((ScoreTEXTCustomTextAnimationFactory-&gt;getWidth() /scale));
    
gdObject-&gt;height= static_cast&lt;int32_t&gt;((customTextAnimationFactory-&gt;getHeight()));
    

    Rectangle* rectangle = new Rectangle(this-&gt;pointFactory-&gt;ZERO_ZERO, static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getWidth())), static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getHeight())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return rectangle;
}

    };
    return new Anonymous0(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;ScoreTEXTGDGameLayerList, this-&gt;globals-&gt;ScoreTEXTGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;ScoreTEXTGroupInterface
                                                }, ScoreTEXTBehaviorList, this-&gt;ScoreTEXTAnimationInterfaceFactoryInterfaceArray, this-&gt;ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;ScoreTEXTLayerInfo, this-&gt;ScoreTEXTRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory::getInstance());
}();
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite11 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;SCORENUM_ANIMATION_NAME));;
    
this-&gt;ScoreNUMAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite11-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite11 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;SCORENUM_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite11-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;ScoreNUMLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;SCORENUM_RECTANGLE_NAME);
    
this-&gt;ScoreNUMRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;SCORENUM_ANIMATION_NAME);
    

    BasicArrayList* ScoreNUMBehaviorList = new BasicArrayListD();;
    
colorAsInt= this-&gt;basicColorUtil-&gt;getARGB(255, 255, 255, 255);
    
basicColor= this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(colorAsInt);
    

    CustomTextAnimationFactory* ScoreNUMCustomTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;ScoreNUMAnimationInterfaceFactoryInterfaceArray[0]);;
    
ScoreNUMCustomTextAnimationFactory-&gt;basicColor= basicColor;
    
this-&gt;ScoreNUMLayerInfo-&gt;setWidth(static_cast&lt;int32_t&gt;((ScoreNUMCustomTextAnimationFactory-&gt;getWidth() /scale)));
    
this-&gt;ScoreNUMLayerInfo-&gt;setHeight(static_cast&lt;int32_t&gt;((ScoreNUMCustomTextAnimationFactory-&gt;getHeight())));
    
this-&gt;ScoreNUMGDGameLayerFactory= [&amp;]() {
</xsl:text>
</xsl:template>

<xsl:template name="part60651">
<xsl:text>    static thread_local GD0SpecialAnimationGDResources* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local float anonymous0_scale{};
    anonymous0_scale = scale;
    static thread_local CustomTextAnimationFactory* anonymous0_ScoreNUMCustomTextAnimationFactory{};
    anonymous0_ScoreNUMCustomTextAnimationFactory = ScoreNUMCustomTextAnimationFactory;
    class Anonymous0 : public GDCustomGameLayerFactory {
    public:
    using GDCustomGameLayerFactory::GDCustomGameLayerFactory;
    GD0SpecialAnimationGDResources* outer = anonymousOuter0;
    float scale = anonymous0_scale;
    CustomTextAnimationFactory* ScoreNUMCustomTextAnimationFactory = anonymous0_ScoreNUMCustomTextAnimationFactory;

    PointFactory* pointFactory = PointFactory::getInstance();
    public: Rectangle* init(GDObject* gdObject, float scaleX, float scaleY){

    CustomTextAnimationFactory* customTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;animationInterfaceFactoryInterfaceArray[0]);;
    
gdObject-&gt;width= static_cast&lt;int32_t&gt;((ScoreNUMCustomTextAnimationFactory-&gt;getWidth() /scale));
    
gdObject-&gt;height= static_cast&lt;int32_t&gt;((customTextAnimationFactory-&gt;getHeight()));
    

    Rectangle* rectangle = new Rectangle(this-&gt;pointFactory-&gt;ZERO_ZERO, static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getWidth())), static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getHeight())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return rectangle;
}

    };
    return new Anonymous0(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;ScoreNUMGDGameLayerList, this-&gt;globals-&gt;ScoreNUMGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;ScoreNUMGroupInterface
                                                }, ScoreNUMBehaviorList, this-&gt;ScoreNUMAnimationInterfaceFactoryInterfaceArray, this-&gt;ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;ScoreNUMLayerInfo, this-&gt;ScoreNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory::getInstance());
}();
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite12 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;UFO_ANIMATION_NAME));;
    
this-&gt;UFOAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite12-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite12 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;UFO_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;UFOProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite12-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;UFOLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;UFO_RECTANGLE_NAME);
    
this-&gt;UFORectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;UFO_ANIMATION_NAME);
    

    BasicArrayList* UFOBehaviorList = new BasicArrayListD();;
    
this-&gt;UFOGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;UFOGDGameLayerList, this-&gt;globals-&gt;UFOGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;UFOGroupInterface
                                                }, UFOBehaviorList, this-&gt;UFOAnimationInterfaceFactoryInterfaceArray, this-&gt;UFOProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;UFOLayerInfo, this-&gt;UFORectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite13 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BOMB_ANIMATION_NAME));;
    
this-&gt;BombAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite13-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite13 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BOMB_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;BombProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite13-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;BombLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;BOMB_RECTANGLE_NAME);
    
this-&gt;BombRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BOMB_ANIMATION_NAME);
    

    BasicArrayList* BombBehaviorList = new BasicArrayListD();;
    
this-&gt;BombGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;BombGDGameLayerList, this-&gt;globals-&gt;BombGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;BombGroupInterface
                                                }, BombBehaviorList, this-&gt;BombAnimationInterfaceFactoryInterfaceArray, this-&gt;BombProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;BombLayerInfo, this-&gt;BombRectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite14 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;COUNT_ANIMATION_NAME));;
    
this-&gt;CountAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite14-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite14 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;COUNT_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;CountProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite14-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;CountLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;COUNT_RECTANGLE_NAME);
    
this-&gt;CountRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;COUNT_ANIMATION_NAME);
    

    BasicArrayList* CountBehaviorList = new BasicArrayListD();;
    
colorAsInt= this-&gt;basicColorUtil-&gt;getARGB(255, 255, 255, 255);
    
basicColor= this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(colorAsInt);
    

    CustomTextAnimationFactory* CountCustomTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;CountAnimationInterfaceFactoryInterfaceArray[0]);;
    
CountCustomTextAnimationFactory-&gt;basicColor= basicColor;
    
this-&gt;CountLayerInfo-&gt;setWidth(static_cast&lt;int32_t&gt;((CountCustomTextAnimationFactory-&gt;getWidth() /scale)));
    
this-&gt;CountLayerInfo-&gt;setHeight(static_cast&lt;int32_t&gt;((CountCustomTextAnimationFactory-&gt;getHeight())));
    
this-&gt;CountGDGameLayerFactory= [&amp;]() {
    static thread_local GD0SpecialAnimationGDResources* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local float anonymous0_scale{};
    anonymous0_scale = scale;
    static thread_local CustomTextAnimationFactory* anonymous0_CountCustomTextAnimationFactory{};
    anonymous0_CountCustomTextAnimationFactory = CountCustomTextAnimationFactory;
    class Anonymous0 : public GDCustomGameLayerFactory {
    public:
    using GDCustomGameLayerFactory::GDCustomGameLayerFactory;
    GD0SpecialAnimationGDResources* outer = anonymousOuter0;
    float scale = anonymous0_scale;
    CustomTextAnimationFactory* CountCustomTextAnimationFactory = anonymous0_CountCustomTextAnimationFactory;

    PointFactory* pointFactory = PointFactory::getInstance();
    public: Rectangle* init(GDObject* gdObject, float scaleX, float scaleY){

    CustomTextAnimationFactory* customTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;animationInterfaceFactoryInterfaceArray[0]);;
    
gdObject-&gt;width= static_cast&lt;int32_t&gt;((CountCustomTextAnimationFactory-&gt;getWidth() /scale));
    
gdObject-&gt;height= static_cast&lt;int32_t&gt;((customTextAnimationFactory-&gt;getHeight()));
    

    Rectangle* rectangle = new Rectangle(this-&gt;pointFactory-&gt;ZERO_ZERO, static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getWidth())), static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getHeight())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return rectangle;
}

    };
    return new Anonymous0(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;CountGDGameLayerList, this-&gt;globals-&gt;CountGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;CountGroupInterface
                                                }, CountBehaviorList, this-&gt;CountAnimationInterfaceFactoryInterfaceArray, this-&gt;CountProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;CountLayerInfo, this-&gt;CountRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory::getInstance());
}();
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite15 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BOMBTEXTNUM_ANIMATION_NAME));;
    
this-&gt;BombTextNUMAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite15-&gt;getAnimationInterfaceFactoryInterfaceArray());
    
</xsl:text>
</xsl:template>

<xsl:template name="part72726">
<xsl:text>
    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite15 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite15-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;BombTextNUMLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;BOMBTEXTNUM_RECTANGLE_NAME);
    
this-&gt;BombTextNUMRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BOMBTEXTNUM_ANIMATION_NAME);
    

    BasicArrayList* BombTextNUMBehaviorList = new BasicArrayListD();;
    
colorAsInt= this-&gt;basicColorUtil-&gt;getARGB(255, 255, 255, 255);
    
basicColor= this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(colorAsInt);
    

    CustomTextAnimationFactory* BombTextNUMCustomTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;BombTextNUMAnimationInterfaceFactoryInterfaceArray[0]);;
    
BombTextNUMCustomTextAnimationFactory-&gt;basicColor= basicColor;
    
this-&gt;BombTextNUMLayerInfo-&gt;setWidth(static_cast&lt;int32_t&gt;((BombTextNUMCustomTextAnimationFactory-&gt;getWidth() /scale)));
    
this-&gt;BombTextNUMLayerInfo-&gt;setHeight(static_cast&lt;int32_t&gt;((BombTextNUMCustomTextAnimationFactory-&gt;getHeight())));
    
this-&gt;BombTextNUMGDGameLayerFactory= [&amp;]() {
    static thread_local GD0SpecialAnimationGDResources* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local float anonymous0_scale{};
    anonymous0_scale = scale;
    static thread_local CustomTextAnimationFactory* anonymous0_BombTextNUMCustomTextAnimationFactory{};
    anonymous0_BombTextNUMCustomTextAnimationFactory = BombTextNUMCustomTextAnimationFactory;
    class Anonymous0 : public GDCustomGameLayerFactory {
    public:
    using GDCustomGameLayerFactory::GDCustomGameLayerFactory;
    GD0SpecialAnimationGDResources* outer = anonymousOuter0;
    float scale = anonymous0_scale;
    CustomTextAnimationFactory* BombTextNUMCustomTextAnimationFactory = anonymous0_BombTextNUMCustomTextAnimationFactory;

    PointFactory* pointFactory = PointFactory::getInstance();
    public: Rectangle* init(GDObject* gdObject, float scaleX, float scaleY){

    CustomTextAnimationFactory* customTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;animationInterfaceFactoryInterfaceArray[0]);;
    
gdObject-&gt;width= static_cast&lt;int32_t&gt;((BombTextNUMCustomTextAnimationFactory-&gt;getWidth() /scale));
    
gdObject-&gt;height= static_cast&lt;int32_t&gt;((customTextAnimationFactory-&gt;getHeight()));
    

    Rectangle* rectangle = new Rectangle(this-&gt;pointFactory-&gt;ZERO_ZERO, static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getWidth())), static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getHeight())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return rectangle;
}

    };
    return new Anonymous0(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;BombTextNUMGDGameLayerList, this-&gt;globals-&gt;BombTextNUMGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;BombTextNUMGroupInterface
                                                }, BombTextNUMBehaviorList, this-&gt;BombTextNUMAnimationInterfaceFactoryInterfaceArray, this-&gt;BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;BombTextNUMLayerInfo, this-&gt;BombTextNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory::getInstance());
}();
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite16 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BASE_ANIMATION_NAME));;
    
this-&gt;BaseAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite16-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite16 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BASE_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;BaseProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite16-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;BaseLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;BASE_RECTANGLE_NAME);
    
this-&gt;BaseRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BASE_ANIMATION_NAME);
    

    BasicArrayList* BaseBehaviorList = new BasicArrayListD();;
    
this-&gt;BaseGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;BaseGDGameLayerList, this-&gt;globals-&gt;BaseGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;BaseGroupInterface
                                                }, BaseBehaviorList, this-&gt;BaseAnimationInterfaceFactoryInterfaceArray, this-&gt;BaseProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;BaseLayerInfo, this-&gt;BaseRectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDGameLayerFactoryList, this-&gt;Invader1GDGameLayerFactory));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDGameLayerFactoryList, this-&gt;Invader2GDGameLayerFactory));;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;EnemyGDGameLayerFactoryList, this-&gt;Invader3GDGameLayerFactory));;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONGDRESOURCES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part80490">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGDRESOURCES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGDRESOURCES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        


class GDConfig;
class AnimationBehavior;
class AnimationInterfaceFactoryInterface;
class AnimationInterfaceFactoryInterfaceComposite;
class BaseAnimationInterfaceFactoryInterfaceComposite;
class BasicAnimationInterfaceFactoryInterface;


class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

class NullAnimationFactory;

class CustomTextAnimationFactory;
class GDGameLayerFactory;
class GDCustomGameLayerFactory;
class Group;




class GDAnimationBehaviorBaseFactory;










class GDObject;

class PointFactory;
class Rectangle;
class BasicColor;
class BasicColorUtil;
class SmallBasicColorCacheFactory;




class BasicArrayList;
class BasicArrayListD;

class GDRotationBehaviorFactory;


class NullGDGameLayerFactory;
class NullUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h") &amp;&amp; __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#else
class GD1SpecialAnimationGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationResources.h") &amp;&amp; __has_include("GD1SpecialAnimationResources.h")
#include "GD1SpecialAnimationResources.h"
#else
class GD1SpecialAnimationResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/TitleCustomTextAnimationFactory.h") &amp;&amp; __has_include("TitleCustomTextAnimationFactory.h")
#include "TitleCustomTextAnimationFactory.h"
#else
class TitleCustomTextAnimationFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/TitleLayerInfo.h") &amp;&amp; __has_include("TitleLayerInfo.h")
#include "TitleLayerInfo.h"
#else
class TitleLayerInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1CustomTextAnimationFactory.h") &amp;&amp; __has_include("Instruction1CustomTextAnimationFactory.h")
#include "Instruction1CustomTextAnimationFactory.h"
#else
class Instruction1CustomTextAnimationFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1LayerInfo.h") &amp;&amp; __has_include("Instruction1LayerInfo.h")
#include "Instruction1LayerInfo.h"
#else
class Instruction1LayerInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2CustomTextAnimationFactory.h") &amp;&amp; __has_include("Instruction2CustomTextAnimationFactory.h")
#include "Instruction2CustomTextAnimationFactory.h"
#else
class Instruction2CustomTextAnimationFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction2LayerInfo.h") &amp;&amp; __has_include("Instruction2LayerInfo.h")
#include "Instruction2LayerInfo.h"
#else
class Instruction2LayerInfo;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1bCustomTextAnimationFactory.h") &amp;&amp; __has_include("Instruction1bCustomTextAnimationFactory.h")
#include "Instruction1bCustomTextAnimationFactory.h"
#else
class Instruction1bCustomTextAnimationFactory;
#endif
#if !__has_include("org/allbinary/game/canvas/Instruction1bLayerInfo.h") &amp;&amp; __has_include("Instruction1bLayerInfo.h")
#include "Instruction1bLayerInfo.h"
#else
class Instruction1bLayerInfo;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutGDResources name=Title
class GD1SpecialAnimationGDResources: public SpecialAnimation {

    private: static Object* instance;

                //@Throws(Exception.constructor)
            
    public: static GD1SpecialAnimationGDResources* getInstanceOrCreate();

    public: static GD1SpecialAnimationGDResources* getInstance();

    private: PointFactory* pointFactory;

    private: BasicColorUtil* basicColorUtil;

    private: SmallBasicColorCacheFactory* smallBasicColorCacheFactory;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1SpecialAnimationResources* specialAnimationResources;

    private: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* animationInterfaceFactoryInterfaceFactory;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; BackgroundAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; BackgroundProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* BackgroundLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; BackgroundRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; TitleAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; TitleProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* TitleLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; TitleRectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Instruction1AnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* Instruction1LayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; Instruction1RectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Instruction2AnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* Instruction2LayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; Instruction2RectangleArrayOfArrays;

    public: std::vector&lt;AnimationInterfaceFactoryInterface*&gt; Instruction1bAnimationInterfaceFactoryInterfaceArray;

    public: std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt; Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray;

    public: Rectangle* Instruction1bLayerInfo = {};

    public: std::vector&lt;std::vector&lt;Rectangle*&gt;&gt; Instruction1bRectangleArrayOfArrays;

    public: GDGameLayerFactory* BackgroundGDGameLayerFactory;

    public: GDGameLayerFactory* TitleGDGameLayerFactory;

    public: GDGameLayerFactory* Instruction1GDGameLayerFactory;

    public: GDGameLayerFactory* Instruction2GDGameLayerFactory;

    public: GDGameLayerFactory* Instruction1bGDGameLayerFactory;

private: GD1SpecialAnimationGDResources();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGDRESOURCES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGDRESOURCES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGDRESOURCES_H_COMPLETE
        

#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;)
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;)
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;)
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;
#endif


#if __has_include(&lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;)
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/NullAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/NullAnimationFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;)
#include &lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;)
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/identification/Group.h&gt;)
#include &lt;org/allbinary/game/identification/Group.h&gt;
#endif




#if __has_include(&lt;org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h&gt;)
#include &lt;org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h&gt;
#endif










#if __has_include(&lt;org/allbinary/game/layout/GDObject.h&gt;)
#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/PointFactory.h&gt;)
#include &lt;org/allbinary/graphics/PointFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/Rectangle.h&gt;)
#include &lt;org/allbinary/graphics/Rectangle.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColor.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;)
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;)
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;
#endif




#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/BasicArrayListD.h&gt;)
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layer/GDRotationBehaviorFactory.h&gt;)
#include &lt;org/allbinary/game/layer/GDRotationBehaviorFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layer/NullGDGameLayerFactory.h&gt;)
#include &lt;org/allbinary/game/layer/NullGDGameLayerFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleCustomTextAnimationFactory.h")
</xsl:text>
</xsl:template>

<xsl:template name="part92562">
<xsl:text>#include "org/allbinary/game/canvas/TitleCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleLayerInfo.h")
#include "org/allbinary/game/canvas/TitleLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1CustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/Instruction1CustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1LayerInfo.h")
#include "org/allbinary/game/canvas/Instruction1LayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2CustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/Instruction2CustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2LayerInfo.h")
#include "org/allbinary/game/canvas/Instruction2LayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/Instruction1bCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bLayerInfo.h")
#include "org/allbinary/game/canvas/Instruction1bLayerInfo.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGDRESOURCES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGDRESOURCES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
        
#include &lt;org/allbinary/animation/image/ImageBaseRotationAnimation.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextAnimation.h&gt;
#include &lt;org/allbinary/graphics/form/PaintableForm.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h&gt;
#include &lt;org/allbinary/graphics/displayable/MyCanvas.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/J2MEGameInputMapping.h&gt;
#include &lt;org/allbinary/game/input/PCGameInputMapping.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.h&gt;

      
#include &lt;org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h&gt;

      
#include &lt;org/allbinary/animation/RotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/animation/compound/SliderAnimationInterfaceFactory.h&gt;

      
#include &lt;org/allbinary/animation/NullAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/NullRotationAnimationFactory.h&gt;

      
#include &lt;org/allbinary/animation/text/CustomTextAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDCustomGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/identification/Group.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/GDSingleAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDAnimationBehaviorBase.h&gt;

      
#include &lt;org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingLinesOnlyAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDPrimitiveDrawingAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRectOnlyPrimitiveDrawingAnimationFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/form/GDSliderAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/form/GDTextInputAnimationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/special/GDConditionWithGroupActions.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/PointFactory.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColor.h&gt;

      
#include &lt;org/allbinary/graphics/color/BasicColorUtil.h&gt;

      
#include &lt;org/allbinary/graphics/color/SmallBasicColorCacheFactory.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/media/ScaleProperties.h&gt;

      
#include &lt;org/allbinary/game/layer/GDRotationBehaviorFactory.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/graphics/opengles/OpenGLFeatureFactory.h&gt;

      
#include &lt;org/allbinary/game/layer/NullGDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGlobals.h"
#elif __has_include("GD1SpecialAnimationGlobals.h")
#include "GD1SpecialAnimationGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationResources.h"
#elif __has_include("GD1SpecialAnimationResources.h")
#include "GD1SpecialAnimationResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/TitleCustomTextAnimationFactory.h"
#elif __has_include("TitleCustomTextAnimationFactory.h")
#include "TitleCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/TitleLayerInfo.h")
#include "org/allbinary/game/canvas/TitleLayerInfo.h"
#elif __has_include("TitleLayerInfo.h")
#include "TitleLayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1CustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/Instruction1CustomTextAnimationFactory.h"
#elif __has_include("Instruction1CustomTextAnimationFactory.h")
#include "Instruction1CustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1LayerInfo.h")
#include "org/allbinary/game/canvas/Instruction1LayerInfo.h"
#elif __has_include("Instruction1LayerInfo.h")
#include "Instruction1LayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2CustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/Instruction2CustomTextAnimationFactory.h"
#elif __has_include("Instruction2CustomTextAnimationFactory.h")
#include "Instruction2CustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction2LayerInfo.h")
#include "org/allbinary/game/canvas/Instruction2LayerInfo.h"
#elif __has_include("Instruction2LayerInfo.h")
#include "Instruction2LayerInfo.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bCustomTextAnimationFactory.h")
#include "org/allbinary/game/canvas/Instruction1bCustomTextAnimationFactory.h"
#elif __has_include("Instruction1bCustomTextAnimationFactory.h")
#include "Instruction1bCustomTextAnimationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/Instruction1bLayerInfo.h")
#include "org/allbinary/game/canvas/Instruction1bLayerInfo.h"
#elif __has_include("Instruction1bLayerInfo.h")
#include "Instruction1bLayerInfo.h"
#endif
//LayoutGDResources name=Title
decltype(GD1SpecialAnimationGDResources::instance) GD1SpecialAnimationGDResources::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

                //@Throws(Exception.constructor)
            
    auto GD1SpecialAnimationGDResources::getInstanceOrCreate() -&gt; GD1SpecialAnimationGDResources*{

                        if(GD1SpecialAnimationGDResources::instance == NullUtil::getInstance()-&gt;NULL_OBJECT)
                        
                                    {
                                    GD1SpecialAnimationGDResources::instance= new GD1SpecialAnimationGDResources();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return dynamic_cast&lt;GD1SpecialAnimationGDResources*&gt;(GD1SpecialAnimationGDResources::instance);
}


    auto GD1SpecialAnimationGDResources::getInstance() -&gt; GD1SpecialAnimationGDResources*{



                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part104702">
<xsl:text>                        
                        
                        return dynamic_cast&lt;GD1SpecialAnimationGDResources*&gt;(GD1SpecialAnimationGDResources::instance);
}


GD1SpecialAnimationGDResources::GD1SpecialAnimationGDResources() : SpecialAnimation(AnimationBehavior::getInstance()), pointFactory(PointFactory::getInstance()), basicColorUtil(BasicColorUtil::getInstance()), smallBasicColorCacheFactory(SmallBasicColorCacheFactory::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), specialAnimationResources(GD1SpecialAnimationResources::getInstance()), animationInterfaceFactoryInterfaceFactory(new GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()), BackgroundGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), TitleGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), Instruction1GDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), Instruction2GDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY), Instruction1bGDGameLayerFactory(NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GDConfig::getInstance()-&gt;getScaleThreed(GD1LayoutUtil::getInstance()-&gt;scale);;
    
this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;init(1);
    

    int32_t colorAsInt = 0;;
    

    BasicColor* basicColor;;
    

    int32_t size = 0;;
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite1 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BACKGROUND_ANIMATION_NAME));;
    
this-&gt;BackgroundAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite1-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite1 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;BACKGROUND_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;BackgroundProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite1-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;BackgroundLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;BACKGROUND_RECTANGLE_NAME);
    
this-&gt;BackgroundRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;BACKGROUND_ANIMATION_NAME);
    

    BasicArrayList* BackgroundBehaviorList = new BasicArrayListD();;
    
this-&gt;BackgroundGDGameLayerFactory= new GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;BackgroundGDGameLayerList, this-&gt;globals-&gt;BackgroundGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;BackgroundGroupInterface
                                                }, BackgroundBehaviorList, this-&gt;BackgroundAnimationInterfaceFactoryInterfaceArray, this-&gt;BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;BackgroundLayerInfo, this-&gt;BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory::getInstance());
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite2 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;TITLE_ANIMATION_NAME));;
    
this-&gt;TitleAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite2-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite2 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;TITLE_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;TitleProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite2-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;TitleLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;TITLE_RECTANGLE_NAME);
    
this-&gt;TitleRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;TITLE_ANIMATION_NAME);
    

    BasicArrayList* TitleBehaviorList = new BasicArrayListD();;
    
colorAsInt= this-&gt;basicColorUtil-&gt;getARGB(255, 178, int32_t(0), int32_t(0));
    
basicColor= this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(colorAsInt);
    

    CustomTextAnimationFactory* TitleCustomTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;TitleAnimationInterfaceFactoryInterfaceArray[0]);;
    
TitleCustomTextAnimationFactory-&gt;basicColor= basicColor;
    
this-&gt;TitleLayerInfo-&gt;setWidth(static_cast&lt;int32_t&gt;((TitleCustomTextAnimationFactory-&gt;getWidth() /scale)));
    
this-&gt;TitleLayerInfo-&gt;setHeight(static_cast&lt;int32_t&gt;((TitleCustomTextAnimationFactory-&gt;getHeight())));
    
this-&gt;TitleGDGameLayerFactory= [&amp;]() {
    static thread_local GD1SpecialAnimationGDResources* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local float anonymous0_scale{};
    anonymous0_scale = scale;
    static thread_local CustomTextAnimationFactory* anonymous0_TitleCustomTextAnimationFactory{};
    anonymous0_TitleCustomTextAnimationFactory = TitleCustomTextAnimationFactory;
    class Anonymous0 : public GDCustomGameLayerFactory {
    public:
    using GDCustomGameLayerFactory::GDCustomGameLayerFactory;
    GD1SpecialAnimationGDResources* outer = anonymousOuter0;
    float scale = anonymous0_scale;
    CustomTextAnimationFactory* TitleCustomTextAnimationFactory = anonymous0_TitleCustomTextAnimationFactory;

    PointFactory* pointFactory = PointFactory::getInstance();
    public: Rectangle* init(GDObject* gdObject, float scaleX, float scaleY){

    CustomTextAnimationFactory* customTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;animationInterfaceFactoryInterfaceArray[0]);;
    
gdObject-&gt;width= static_cast&lt;int32_t&gt;((TitleCustomTextAnimationFactory-&gt;getWidth() /scale));
    
gdObject-&gt;height= static_cast&lt;int32_t&gt;((customTextAnimationFactory-&gt;getHeight()));
    

    Rectangle* rectangle = new Rectangle(this-&gt;pointFactory-&gt;ZERO_ZERO, static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getWidth())), static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getHeight())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return rectangle;
}

    };
    return new Anonymous0(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;TitleGDGameLayerList, this-&gt;globals-&gt;TitleGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;TitleGroupInterface
                                                }, TitleBehaviorList, this-&gt;TitleAnimationInterfaceFactoryInterfaceArray, this-&gt;TitleProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;TitleLayerInfo, this-&gt;TitleRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory::getInstance());
}();
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite3 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INSTRUCTION1_ANIMATION_NAME));;
    
this-&gt;Instruction1AnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite3-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite3 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INSTRUCTION1_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite3-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;Instruction1LayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;INSTRUCTION1_RECTANGLE_NAME);
    
this-&gt;Instruction1RectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;INSTRUCTION1_ANIMATION_NAME);
    

    BasicArrayList* Instruction1BehaviorList = new BasicArrayListD();;
    
colorAsInt= this-&gt;basicColorUtil-&gt;getARGB(255, 250, 251, 133);
    
basicColor= this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(colorAsInt);
    

    CustomTextAnimationFactory* Instruction1CustomTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;Instruction1AnimationInterfaceFactoryInterfaceArray[0]);;
    
Instruction1CustomTextAnimationFactory-&gt;basicColor= basicColor;
    
this-&gt;Instruction1LayerInfo-&gt;setWidth(static_cast&lt;int32_t&gt;((Instruction1CustomTextAnimationFactory-&gt;getWidth() /scale)));
    
this-&gt;Instruction1LayerInfo-&gt;setHeight(static_cast&lt;int32_t&gt;((Instruction1CustomTextAnimationFactory-&gt;getHeight())));
    
this-&gt;Instruction1GDGameLayerFactory= [&amp;]() {
    static thread_local GD1SpecialAnimationGDResources* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local float anonymous0_scale{};
    anonymous0_scale = scale;
    static thread_local CustomTextAnimationFactory* anonymous0_Instruction1CustomTextAnimationFactory{};
    anonymous0_Instruction1CustomTextAnimationFactory = Instruction1CustomTextAnimationFactory;
    class Anonymous0 : public GDCustomGameLayerFactory {
    public:
    using GDCustomGameLayerFactory::GDCustomGameLayerFactory;
    GD1SpecialAnimationGDResources* outer = anonymousOuter0;
    float scale = anonymous0_scale;
    CustomTextAnimationFactory* Instruction1CustomTextAnimationFactory = anonymous0_Instruction1CustomTextAnimationFactory;

    PointFactory* pointFactory = PointFactory::getInstance();
    public: Rectangle* init(GDObject* gdObject, float scaleX, float scaleY){

    CustomTextAnimationFactory* customTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;animationInterfaceFactoryInterfaceArray[0]);;
</xsl:text>
</xsl:template>

<xsl:template name="part116935">
<xsl:text>    
gdObject-&gt;width= static_cast&lt;int32_t&gt;((Instruction1CustomTextAnimationFactory-&gt;getWidth() /scale));
    
gdObject-&gt;height= static_cast&lt;int32_t&gt;((customTextAnimationFactory-&gt;getHeight()));
    

    Rectangle* rectangle = new Rectangle(this-&gt;pointFactory-&gt;ZERO_ZERO, static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getWidth())), static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getHeight())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return rectangle;
}

    };
    return new Anonymous0(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;Instruction1GDGameLayerList, this-&gt;globals-&gt;Instruction1GDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;Instruction1GroupInterface
                                                }, Instruction1BehaviorList, this-&gt;Instruction1AnimationInterfaceFactoryInterfaceArray, this-&gt;Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;Instruction1LayerInfo, this-&gt;Instruction1RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory::getInstance());
}();
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite4 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INSTRUCTION2_ANIMATION_NAME));;
    
this-&gt;Instruction2AnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite4-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite4 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INSTRUCTION2_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite4-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;Instruction2LayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;INSTRUCTION2_RECTANGLE_NAME);
    
this-&gt;Instruction2RectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;INSTRUCTION2_ANIMATION_NAME);
    

    BasicArrayList* Instruction2BehaviorList = new BasicArrayListD();;
    
colorAsInt= this-&gt;basicColorUtil-&gt;getARGB(255, 145, 218, 76);
    
basicColor= this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(colorAsInt);
    

    CustomTextAnimationFactory* Instruction2CustomTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;Instruction2AnimationInterfaceFactoryInterfaceArray[0]);;
    
Instruction2CustomTextAnimationFactory-&gt;basicColor= basicColor;
    
this-&gt;Instruction2LayerInfo-&gt;setWidth(static_cast&lt;int32_t&gt;((Instruction2CustomTextAnimationFactory-&gt;getWidth() /scale)));
    
this-&gt;Instruction2LayerInfo-&gt;setHeight(static_cast&lt;int32_t&gt;((Instruction2CustomTextAnimationFactory-&gt;getHeight())));
    
this-&gt;Instruction2GDGameLayerFactory= [&amp;]() {
    static thread_local GD1SpecialAnimationGDResources* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local float anonymous0_scale{};
    anonymous0_scale = scale;
    static thread_local CustomTextAnimationFactory* anonymous0_Instruction2CustomTextAnimationFactory{};
    anonymous0_Instruction2CustomTextAnimationFactory = Instruction2CustomTextAnimationFactory;
    class Anonymous0 : public GDCustomGameLayerFactory {
    public:
    using GDCustomGameLayerFactory::GDCustomGameLayerFactory;
    GD1SpecialAnimationGDResources* outer = anonymousOuter0;
    float scale = anonymous0_scale;
    CustomTextAnimationFactory* Instruction2CustomTextAnimationFactory = anonymous0_Instruction2CustomTextAnimationFactory;

    PointFactory* pointFactory = PointFactory::getInstance();
    public: Rectangle* init(GDObject* gdObject, float scaleX, float scaleY){

    CustomTextAnimationFactory* customTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;animationInterfaceFactoryInterfaceArray[0]);;
    
gdObject-&gt;width= static_cast&lt;int32_t&gt;((Instruction2CustomTextAnimationFactory-&gt;getWidth() /scale));
    
gdObject-&gt;height= static_cast&lt;int32_t&gt;((customTextAnimationFactory-&gt;getHeight()));
    

    Rectangle* rectangle = new Rectangle(this-&gt;pointFactory-&gt;ZERO_ZERO, static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getWidth())), static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getHeight())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return rectangle;
}

    };
    return new Anonymous0(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;Instruction2GDGameLayerList, this-&gt;globals-&gt;Instruction2GDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;Instruction2GroupInterface
                                                }, Instruction2BehaviorList, this-&gt;Instruction2AnimationInterfaceFactoryInterfaceArray, this-&gt;Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;Instruction2LayerInfo, this-&gt;Instruction2RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory::getInstance());
}();
    

    AnimationInterfaceFactoryInterfaceComposite* animationInterfaceFactoryInterfaceComposite5 = dynamic_cast&lt;AnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INSTRUCTION1B_ANIMATION_NAME));;
    
this-&gt;Instruction1bAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;AnimationInterfaceFactoryInterface*&gt;&gt;(animationInterfaceFactoryInterfaceComposite5-&gt;getAnimationInterfaceFactoryInterfaceArray());
    

    BaseAnimationInterfaceFactoryInterfaceComposite* baseAnimationInterfaceFactoryInterfaceComposite5 = (dynamic_cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite*&gt;(this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getBasicAnimationInterfaceFactoryInstance(this-&gt;specialAnimationResources-&gt;INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME)));;
    
this-&gt;Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray= JavaBoxes::unbox&lt;std::vector&lt;BasicAnimationInterfaceFactoryInterface*&gt;&gt;(baseAnimationInterfaceFactoryInterfaceComposite5-&gt;getBasicAnimationInterfaceFactoryInterfaceArray());
    
this-&gt;Instruction1bLayerInfo= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangle(this-&gt;specialAnimationResources-&gt;INSTRUCTION1B_RECTANGLE_NAME);
    
this-&gt;Instruction1bRectangleArrayOfArrays= this-&gt;animationInterfaceFactoryInterfaceFactory-&gt;getRectangleArrayOfArrays(this-&gt;specialAnimationResources-&gt;INSTRUCTION1B_ANIMATION_NAME);
    

    BasicArrayList* Instruction1bBehaviorList = new BasicArrayListD();;
    
colorAsInt= this-&gt;basicColorUtil-&gt;getARGB(255, 250, 251, 133);
    
basicColor= this-&gt;smallBasicColorCacheFactory-&gt;getAndOrCreate(colorAsInt);
    

    CustomTextAnimationFactory* Instruction1bCustomTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;Instruction1bAnimationInterfaceFactoryInterfaceArray[0]);;
    
Instruction1bCustomTextAnimationFactory-&gt;basicColor= basicColor;
    
this-&gt;Instruction1bLayerInfo-&gt;setWidth(static_cast&lt;int32_t&gt;((Instruction1bCustomTextAnimationFactory-&gt;getWidth() /scale)));
    
this-&gt;Instruction1bLayerInfo-&gt;setHeight(static_cast&lt;int32_t&gt;((Instruction1bCustomTextAnimationFactory-&gt;getHeight())));
    
this-&gt;Instruction1bGDGameLayerFactory= [&amp;]() {
    static thread_local GD1SpecialAnimationGDResources* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local float anonymous0_scale{};
    anonymous0_scale = scale;
    static thread_local CustomTextAnimationFactory* anonymous0_Instruction1bCustomTextAnimationFactory{};
    anonymous0_Instruction1bCustomTextAnimationFactory = Instruction1bCustomTextAnimationFactory;
    class Anonymous0 : public GDCustomGameLayerFactory {
    public:
    using GDCustomGameLayerFactory::GDCustomGameLayerFactory;
    GD1SpecialAnimationGDResources* outer = anonymousOuter0;
    float scale = anonymous0_scale;
    CustomTextAnimationFactory* Instruction1bCustomTextAnimationFactory = anonymous0_Instruction1bCustomTextAnimationFactory;

    PointFactory* pointFactory = PointFactory::getInstance();
    public: Rectangle* init(GDObject* gdObject, float scaleX, float scaleY){

    CustomTextAnimationFactory* customTextAnimationFactory = dynamic_cast&lt;CustomTextAnimationFactory*&gt;(this-&gt;animationInterfaceFactoryInterfaceArray[0]);;
    
gdObject-&gt;width= static_cast&lt;int32_t&gt;((Instruction1bCustomTextAnimationFactory-&gt;getWidth() /scale));
    
gdObject-&gt;height= static_cast&lt;int32_t&gt;((customTextAnimationFactory-&gt;getHeight()));
    

    Rectangle* rectangle = new Rectangle(this-&gt;pointFactory-&gt;ZERO_ZERO, static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getWidth())), static_cast&lt;int32_t&gt;((this-&gt;layerInfo-&gt;getHeight())));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return rectangle;
}

    };
    return new Anonymous0(NullAnimationFactory::getFactoryInstance(), this-&gt;globals-&gt;Instruction1bGDGameLayerList, this-&gt;globals-&gt;Instruction1bGDGameLayerDestroyedList, std::vector&lt;Group*&gt;
                                                {
                                                    this-&gt;globals-&gt;Instruction1bGroupInterface
                                                }, Instruction1bBehaviorList, this-&gt;Instruction1bAnimationInterfaceFactoryInterfaceArray, this-&gt;Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, this-&gt;Instruction1bLayerInfo, this-&gt;Instruction1bRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory::getInstance());
}();
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONGDRESOURCES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
