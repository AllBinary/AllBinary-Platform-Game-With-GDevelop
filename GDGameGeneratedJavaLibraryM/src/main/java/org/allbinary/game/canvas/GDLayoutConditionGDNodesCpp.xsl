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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17961" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="node17981" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18246" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="node18306" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="node18375" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="node18380" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="node18461" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="node18463" select="number(substring(generate-id($conditions[8]),2)) - 65536"/>
<xsl:variable name="node18481" select="number(substring(generate-id($conditions[9]),2)) - 65536"/>
<xsl:variable name="node18506" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="node18528" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="node18615" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="node18617" select="number(substring(generate-id($conditions[11]),2)) - 65536"/>
<xsl:variable name="node18635" select="number(substring(generate-id($conditions[12]),2)) - 65536"/>
<xsl:variable name="node18660" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="node18682" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="node18775" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="node18777" select="number(substring(generate-id($conditions[14]),2)) - 65536"/>
<xsl:variable name="node18795" select="number(substring(generate-id($conditions[15]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="node18842" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="node18860" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="node18975" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="node19034" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="node19077" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="node19171" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="node19241" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="node19301" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="node19361" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="node19421" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="node19481" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="node19564" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="node19578" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="node19592" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="node19606" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="node19620" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="node19634" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="node19652" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="node19657" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="node19676" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="node19681" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19719" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="node19724" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="node19743" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="node19748" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="node19786" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="node19791" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="node19810" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="node19815" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="node19911" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node19925" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="node19930" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="node19973" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="node19987" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="node19992" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="node20035" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="node20049" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="node20054" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="node20149" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="node20263" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="node20359" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20460" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="node20548" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="node20608" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="node20722" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="node20727" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="node20749" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="node20833" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="node20882" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="node21019" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="node21177" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="node21179" select="number(substring(generate-id($conditions[50]),2)) - 65536"/>
<xsl:variable name="node21198" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21224" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="node22255" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node22392" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="node22406" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node22429" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node22440" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:template match="/">
<xsl:choose>
<xsl:when test="$index=0">
<xsl:call-template name="part0"/>
<xsl:call-template name="part12101"/>
<xsl:call-template name="part24214"/>
<xsl:call-template name="part36327"/>
<xsl:call-template name="part48404"/>
<xsl:call-template name="part60493"/>
<xsl:call-template name="part72611"/>
<xsl:call-template name="part84690"/>
<xsl:call-template name="part96766"/>
<xsl:call-template name="part108850"/>
<xsl:call-template name="part120927"/>
<xsl:call-template name="part133077"/>
<xsl:call-template name="part145184"/>
<xsl:call-template name="part157355"/>
<xsl:call-template name="part169453"/>
<xsl:call-template name="part181616"/>
<xsl:call-template name="part193699"/>
<xsl:call-template name="part205774"/>
<xsl:call-template name="part217942"/>
<xsl:call-template name="part230019"/>
<xsl:call-template name="part242102"/>
<xsl:call-template name="part254234"/>
<xsl:call-template name="part266316"/>
<xsl:call-template name="part278437"/>
<xsl:call-template name="part290532"/>
<xsl:call-template name="part302677"/>
<xsl:call-template name="part314759"/>
<xsl:call-template name="part326841"/>
<xsl:call-template name="part338927"/>
<xsl:call-template name="part351031"/>
<xsl:call-template name="part363120"/>
<xsl:call-template name="part375217"/>
</xsl:when>
<xsl:when test="$index=1">
<xsl:call-template name="part375571"/>
<xsl:call-template name="part387645"/>
<xsl:call-template name="part399825"/>
<xsl:call-template name="part411950"/>
</xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene or node partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="part0">
<xsl:text>/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONCONDITIONGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONCONDITIONGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Runnable.h"
        
class Canvas;






class GameGlobalsFactory;

class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
class GDExtensionGDNodes;


class GDRGameInputProcessor;


class GameInputProcessor;
class InputFactory;
class GameKeyEvent;
class GDGameLayer;


class GDNode;
class GDNodes;
class GDNodeUtil;

class BaseGDNodeStats;
class GDNodeStatsFactory;
class GDObject;


class GroupLayerManagerListener;
class GDObjectStrings;

class GPoint;

class GameTickDisplayInfoSingleton;

class MotionGestureInput;
class TouchMotionGestureFactory;
class MotionGestureEvent;
class AllBinaryLayerManager;
class CommonStrings;


class StringUtil;
class LogUtil;
class TouchScreenFactory;

class RectangleCollisionUtil;
class NullRunnable;
class GameTickTimeDelayHelper;
class GameTickTimeDelayHelperFactory;

class BasicArrayList;


class NullUtil;
class ArrayUtil;
class GDBehaviorUtil;

class SmallIntegerSingletonFactory;


class ABRunnable;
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
#if !__has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#else
class GD0SpecialAnimationGDResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD0LayoutUtil.h") &amp;&amp; __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#else
class GD0LayoutUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader1GDGameLayer.h") &amp;&amp; __has_include("Invader1GDGameLayer.h")
#include "Invader1GDGameLayer.h"
#else
class Invader1GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader1.h") &amp;&amp; __has_include("Invader1.h")
#include "Invader1.h"
#else
class Invader1;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader2GDGameLayer.h") &amp;&amp; __has_include("Invader2GDGameLayer.h")
#include "Invader2GDGameLayer.h"
#else
class Invader2GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader2.h") &amp;&amp; __has_include("Invader2.h")
#include "Invader2.h"
#else
class Invader2;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader3GDGameLayer.h") &amp;&amp; __has_include("Invader3GDGameLayer.h")
#include "Invader3GDGameLayer.h"
#else
class Invader3GDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Invader3.h") &amp;&amp; __has_include("Invader3.h")
#include "Invader3.h"
#else
class Invader3;
#endif
#if !__has_include("org/allbinary/game/canvas/EnemyGDGameLayer.h") &amp;&amp; __has_include("EnemyGDGameLayer.h")
#include "EnemyGDGameLayer.h"
#else
class EnemyGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Enemy.h") &amp;&amp; __has_include("Enemy.h")
#include "Enemy.h"
#else
class Enemy;
#endif
#if !__has_include("org/allbinary/game/canvas/BaseGDGameLayerList.h") &amp;&amp; __has_include("BaseGDGameLayerList.h")
#include "BaseGDGameLayerList.h"
#else
class BaseGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BaseGDGameLayer25.h") &amp;&amp; __has_include("BaseGDGameLayer25.h")
#include "BaseGDGameLayer25.h"
#else
class BaseGDGameLayer25;
#endif
#if !__has_include("org/allbinary/game/canvas/Base.h") &amp;&amp; __has_include("Base.h")
#include "Base.h"
#else
class Base;
#endif
#if !__has_include("org/allbinary/game/canvas/EnemyGDGameLayerList.h") &amp;&amp; __has_include("EnemyGDGameLayerList.h")
#include "EnemyGDGameLayerList.h"
#else
class EnemyGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/ShipGDGameLayer.h") &amp;&amp; __has_include("ShipGDGameLayer.h")
#include "ShipGDGameLayer.h"
#else
class ShipGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/BulletGDGameLayerList.h") &amp;&amp; __has_include("BulletGDGameLayerList.h")
#include "BulletGDGameLayerList.h"
#else
class BulletGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BulletGDGameLayer.h") &amp;&amp; __has_include("BulletGDGameLayer.h")
#include "BulletGDGameLayer.h"
#else
class BulletGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/Bullet.h") &amp;&amp; __has_include("Bullet.h")
#include "Bullet.h"
#else
class Bullet;
#endif
#if !__has_include("org/allbinary/game/canvas/EnemyGDGameLayerList25.h") &amp;&amp; __has_include("EnemyGDGameLayerList25.h")
#include "EnemyGDGameLayerList25.h"
#else
class EnemyGDGameLayerList25;
#endif
#if !__has_include("org/allbinary/game/canvas/EnemyGDGameLayer25.h") &amp;&amp; __has_include("EnemyGDGameLayer25.h")
#include "EnemyGDGameLayer25.h"
#else
class EnemyGDGameLayer25;
#endif
#if !__has_include("org/allbinary/game/canvas/BombGDGameLayerList.h") &amp;&amp; __has_include("BombGDGameLayerList.h")
#include "BombGDGameLayerList.h"
#else
class BombGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/BombGDGameLayer25.h") &amp;&amp; __has_include("BombGDGameLayer25.h")
#include "BombGDGameLayer25.h"
#else
class BombGDGameLayer25;
#endif
#if !__has_include("org/allbinary/game/canvas/Bomb.h") &amp;&amp; __has_include("Bomb.h")
#include "Bomb.h"
#else
class Bomb;
#endif
#if !__has_include("org/allbinary/game/canvas/BombGDGameLayer.h") &amp;&amp; __has_include("BombGDGameLayer.h")
#include "BombGDGameLayer.h"
#else
class BombGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/BulletGDGameLayer25.h") &amp;&amp; __has_include("BulletGDGameLayer25.h")
#include "BulletGDGameLayer25.h"
#else
class BulletGDGameLayer25;
#endif
#if !__has_include("org/allbinary/game/canvas/UFOGDGameLayerList.h") &amp;&amp; __has_include("UFOGDGameLayerList.h")
#include "UFOGDGameLayerList.h"
#else
class UFOGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/UFOGDGameLayer.h") &amp;&amp; __has_include("UFOGDGameLayer.h")
#include "UFOGDGameLayer.h"
#else
class UFOGDGameLayer;
#endif
#if !__has_include("org/allbinary/game/canvas/ShipGDGameLayerList.h") &amp;&amp; __has_include("ShipGDGameLayerList.h")
#include "ShipGDGameLayerList.h"
#else
class ShipGDGameLayerList;
#endif
#if !__has_include("org/allbinary/game/canvas/Ship.h") &amp;&amp; __has_include("Ship.h")
#include "Ship.h"
#else
class Ship;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutCondition name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
class GD0SpecialAnimationConditionGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD0SpecialAnimationConditionGDNodes* getInstance();

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: StringUtil* stringUtil;

    private: const std::string EMPTY_STRING;

    private: TouchScreenFactory* touchScreenFactory;

    private: TouchMotionGestureFactory* touchMotionGestureFactory;

    private: RectangleCollisionUtil* rectangleCollisionUtil;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GroupLayerManagerListener* groupLayerManagerListener;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDNodes* gdNodes;

    private: GDObjectStrings* objectStrings;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD0SpecialAnimationGlobals* globals;

    private: GD0GDObjectsFactory* gdObjectsFactory;

    private: GD0SpecialAnimationImageResources* imageResources;

    private: GD0SpecialAnimationGDResources* resources;

private: GD0SpecialAnimationConditionGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONCONDITIONGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONCONDITIONGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONCONDITIONGDNODES_H_COMPLETE
        #if __has_include(&lt;javax/microedition/lcdui/Canvas.h&gt;)
#include &lt;javax/microedition/lcdui/Canvas.h&gt;
#endif






#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/input/GDRGameInputProcessor.h&gt;)
#include &lt;org/allbinary/game/input/GDRGameInputProcessor.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/input/GameInputProcessor.h&gt;)
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/InputFactory.h&gt;)
#include &lt;org/allbinary/game/input/InputFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/input/event/GameKeyEvent.h&gt;)
#include &lt;org/allbinary/game/input/event/GameKeyEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodes.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObject.h&gt;)
</xsl:text>
</xsl:template>

<xsl:template name="part12101">
<xsl:text>#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;)
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObjectStrings.h&gt;)
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/GPoint.h&gt;)
#include &lt;org/allbinary/graphics/GPoint.h&gt;
#endif

#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;)
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#endif
#if __has_include(&lt;org/allbinary/string/CommonStrings.h&gt;)
#include &lt;org/allbinary/string/CommonStrings.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/logic/communication/log/LogUtil.h&gt;)
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;)
#include &lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/math/RectangleCollisionUtil.h&gt;)
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/thread/NullRunnable.h&gt;)
#include &lt;org/allbinary/thread/NullRunnable.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/util/BasicArrayList.h&gt;)
#include &lt;org/allbinary/util/BasicArrayList.h&gt;
#endif


#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;)
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;
#endif


#if __has_include(&lt;org/allbinary/thread/ABRunnable.h&gt;)
#include &lt;org/allbinary/thread/ABRunnable.h&gt;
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
#if __has_include("org/allbinary/game/canvas/GD0GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD0GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader1GDGameLayer.h")
#include "org/allbinary/game/canvas/Invader1GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader1.h")
#include "org/allbinary/game/canvas/Invader1.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader2GDGameLayer.h")
#include "org/allbinary/game/canvas/Invader2GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader2.h")
#include "org/allbinary/game/canvas/Invader2.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader3GDGameLayer.h")
#include "org/allbinary/game/canvas/Invader3GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader3.h")
#include "org/allbinary/game/canvas/Invader3.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayer.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Enemy.h")
#include "org/allbinary/game/canvas/Enemy.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseGDGameLayerList.h")
#include "org/allbinary/game/canvas/BaseGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseGDGameLayer25.h")
#include "org/allbinary/game/canvas/BaseGDGameLayer25.h"
#endif
#if __has_include("org/allbinary/game/canvas/Base.h")
#include "org/allbinary/game/canvas/Base.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerList.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipGDGameLayer.h")
#include "org/allbinary/game/canvas/ShipGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletGDGameLayerList.h")
#include "org/allbinary/game/canvas/BulletGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletGDGameLayer.h")
#include "org/allbinary/game/canvas/BulletGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Bullet.h")
#include "org/allbinary/game/canvas/Bullet.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerList25.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerList25.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayer25.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayer25.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombGDGameLayer25.h")
#include "org/allbinary/game/canvas/BombGDGameLayer25.h"
#endif
#if __has_include("org/allbinary/game/canvas/Bomb.h")
#include "org/allbinary/game/canvas/Bomb.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombGDGameLayer.h")
#include "org/allbinary/game/canvas/BombGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletGDGameLayer25.h")
#include "org/allbinary/game/canvas/BulletGDGameLayer25.h"
#endif
#if __has_include("org/allbinary/game/canvas/UFOGDGameLayerList.h")
#include "org/allbinary/game/canvas/UFOGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/UFOGDGameLayer.h")
#include "org/allbinary/game/canvas/UFOGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipGDGameLayerList.h")
#include "org/allbinary/game/canvas/ShipGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Ship.h")
#include "org/allbinary/game/canvas/Ship.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,Enemy,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONCONDITIONGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONCONDITIONGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD0SpecialAnimationConditionGDNodes.h"
        
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#include &lt;org/allbinary/game/layer/pickup/PickupLayer.h&gt;
#include &lt;org/allbinary/game/layer/weapon/WeaponLayer.h&gt;
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h&gt;
#include &lt;org/allbinary/game/view/TileLayerPositionIntoViewPosition.h&gt;
#include &lt;org/allbinary/view/StaticViewPosition.h&gt;
#include &lt;org/allbinary/canvas/GameStatisticsFactory.h&gt;
#include &lt;org/allbinary/game/combat/damage/AnimationDamageFloaters.h&gt;
#include &lt;org/allbinary/game/combat/damage/PtsDamageFloaters.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/layer/special/Special1GameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/Special1GameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/Special2GameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/Special2GameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/Special3GameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/Special3GameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/Special4GameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/Special4GameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/Special5GameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/Special5GameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialDownGameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialDownGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialFireGameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialFireGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialLeftGameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialLeftGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialRightGameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialRightGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialStrafeLeftGameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialStrafeLeftGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialStrafeRightGameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialStrafeRightGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialUpGameInputInterfaceProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/SpecialUpGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/weapon/CollidableDamageWeaponBehavior.h&gt;
#include &lt;org/allbinary/game/layer/weapon/CollidableWeaponBehavior.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/util/ImmutableBasicArrayList.h&gt;
#include &lt;org/allbinary/view/ViewPosition.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/collision/CollidableNeverCollideBehavior.h&gt;
#include &lt;org/allbinary/game/collision/Collision2DProcessor.h&gt;
#include &lt;org/allbinary/game/collision/CollisionThreedProcessor.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part24214">
<xsl:text>#include &lt;org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/GDRGameInputProcessor.h&gt;
#include &lt;org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior.h&gt;
#include &lt;org/allbinary/game/layer/special/GDCustomCollidableBehavior.h&gt;
#include &lt;org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.h&gt;
#include &lt;org/allbinary/game/layer/special/GDWithAllBinaryCollidableBehavior.h&gt;
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#include &lt;org/allbinary/graphics/CustomGPoint.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h&gt;
#include &lt;org/allbinary/layer/AllBinaryLayer.h&gt;
#include &lt;org/allbinary/layer/relationship/RelativeLayerRelationship.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;
#include &lt;org/allbinary/time/NoTimeDelayHelper.h&gt;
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

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Runnable.h"
        
#include &lt;javax/microedition/lcdui/Canvas.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/input/GDRGameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/score/HighScore.h&gt;

      
#include &lt;org/allbinary/game/score/HighScores.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/input/InputFactory.h&gt;

      
#include &lt;org/allbinary/game/input/event/GameKeyEvent.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDCustomGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/screen/DisplayPointScalar.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;

      
#include &lt;org/allbinary/math/LayerDistanceUtil.h&gt;

      
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;

      
#include &lt;org/allbinary/thread/NullRunnable.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/physics/velocity/VelocityProperties.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/logic/system/os/GenericOperatingSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/os/OperatingSystemFactory.h&gt;

      
#include &lt;org/allbinary/thread/ABRunnable.h&gt;

      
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
#if __has_include("org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD0SpecialAnimationGDResources.h"
#elif __has_include("GD0SpecialAnimationGDResources.h")
#include "GD0SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD0LayoutUtil.h")
#include "org/allbinary/game/canvas/GD0LayoutUtil.h"
#elif __has_include("GD0LayoutUtil.h")
#include "GD0LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader1GDGameLayer.h")
#include "org/allbinary/game/canvas/Invader1GDGameLayer.h"
#elif __has_include("Invader1GDGameLayer.h")
#include "Invader1GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader1.h")
#include "org/allbinary/game/canvas/Invader1.h"
#elif __has_include("Invader1.h")
#include "Invader1.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader2GDGameLayer.h")
#include "org/allbinary/game/canvas/Invader2GDGameLayer.h"
#elif __has_include("Invader2GDGameLayer.h")
#include "Invader2GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader2.h")
#include "org/allbinary/game/canvas/Invader2.h"
#elif __has_include("Invader2.h")
#include "Invader2.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader3GDGameLayer.h")
#include "org/allbinary/game/canvas/Invader3GDGameLayer.h"
#elif __has_include("Invader3GDGameLayer.h")
#include "Invader3GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Invader3.h")
#include "org/allbinary/game/canvas/Invader3.h"
#elif __has_include("Invader3.h")
#include "Invader3.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayer.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayer.h"
#elif __has_include("EnemyGDGameLayer.h")
#include "EnemyGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Enemy.h")
#include "org/allbinary/game/canvas/Enemy.h"
#elif __has_include("Enemy.h")
#include "Enemy.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseGDGameLayerList.h")
#include "org/allbinary/game/canvas/BaseGDGameLayerList.h"
#elif __has_include("BaseGDGameLayerList.h")
#include "BaseGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BaseGDGameLayer25.h")
#include "org/allbinary/game/canvas/BaseGDGameLayer25.h"
#elif __has_include("BaseGDGameLayer25.h")
#include "BaseGDGameLayer25.h"
#endif
#if __has_include("org/allbinary/game/canvas/Base.h")
#include "org/allbinary/game/canvas/Base.h"
#elif __has_include("Base.h")
#include "Base.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerList.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerList.h"
#elif __has_include("EnemyGDGameLayerList.h")
#include "EnemyGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipGDGameLayer.h")
#include "org/allbinary/game/canvas/ShipGDGameLayer.h"
#elif __has_include("ShipGDGameLayer.h")
#include "ShipGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletGDGameLayerList.h")
#include "org/allbinary/game/canvas/BulletGDGameLayerList.h"
#elif __has_include("BulletGDGameLayerList.h")
#include "BulletGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletGDGameLayer.h")
#include "org/allbinary/game/canvas/BulletGDGameLayer.h"
#elif __has_include("BulletGDGameLayer.h")
#include "BulletGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/Bullet.h")
#include "org/allbinary/game/canvas/Bullet.h"
</xsl:text>
</xsl:template>

<xsl:template name="part36327">
<xsl:text>#elif __has_include("Bullet.h")
#include "Bullet.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayerList25.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayerList25.h"
#elif __has_include("EnemyGDGameLayerList25.h")
#include "EnemyGDGameLayerList25.h"
#endif
#if __has_include("org/allbinary/game/canvas/EnemyGDGameLayer25.h")
#include "org/allbinary/game/canvas/EnemyGDGameLayer25.h"
#elif __has_include("EnemyGDGameLayer25.h")
#include "EnemyGDGameLayer25.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombGDGameLayerList.h")
#include "org/allbinary/game/canvas/BombGDGameLayerList.h"
#elif __has_include("BombGDGameLayerList.h")
#include "BombGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombGDGameLayer25.h")
#include "org/allbinary/game/canvas/BombGDGameLayer25.h"
#elif __has_include("BombGDGameLayer25.h")
#include "BombGDGameLayer25.h"
#endif
#if __has_include("org/allbinary/game/canvas/Bomb.h")
#include "org/allbinary/game/canvas/Bomb.h"
#elif __has_include("Bomb.h")
#include "Bomb.h"
#endif
#if __has_include("org/allbinary/game/canvas/BombGDGameLayer.h")
#include "org/allbinary/game/canvas/BombGDGameLayer.h"
#elif __has_include("BombGDGameLayer.h")
#include "BombGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/BulletGDGameLayer25.h")
#include "org/allbinary/game/canvas/BulletGDGameLayer25.h"
#elif __has_include("BulletGDGameLayer25.h")
#include "BulletGDGameLayer25.h"
#endif
#if __has_include("org/allbinary/game/canvas/UFOGDGameLayerList.h")
#include "org/allbinary/game/canvas/UFOGDGameLayerList.h"
#elif __has_include("UFOGDGameLayerList.h")
#include "UFOGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/UFOGDGameLayer.h")
#include "org/allbinary/game/canvas/UFOGDGameLayer.h"
#elif __has_include("UFOGDGameLayer.h")
#include "UFOGDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/canvas/ShipGDGameLayerList.h")
#include "org/allbinary/game/canvas/ShipGDGameLayerList.h"
#elif __has_include("ShipGDGameLayerList.h")
#include "ShipGDGameLayerList.h"
#endif
#if __has_include("org/allbinary/game/canvas/Ship.h")
#include "org/allbinary/game/canvas/Ship.h"
#elif __has_include("Ship.h")
#include "Ship.h"
#endif
//LayoutCondition name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
decltype(GD0SpecialAnimationConditionGDNodes::instance) GD0SpecialAnimationConditionGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD0SpecialAnimationConditionGDNodes::getInstance() -&gt; GD0SpecialAnimationConditionGDNodes* { static std::unique_ptr&lt;GD0SpecialAnimationConditionGDNodes&gt; value(new GD0SpecialAnimationConditionGDNodes()); return value.get(); }


GD0SpecialAnimationConditionGDNodes::GD0SpecialAnimationConditionGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), stringUtil(StringUtil::getInstance()), EMPTY_STRING(this-&gt;stringUtil-&gt;EMPTY_STRING), touchScreenFactory(TouchScreenFactory::getInstance()), touchMotionGestureFactory(TouchMotionGestureFactory::getInstance()), rectangleCollisionUtil(RectangleCollisionUtil::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), groupLayerManagerListener(GroupLayerManagerListener::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdNodes(GDNodeUtil::getInstance()-&gt;getOrCreateInstance(int32_t(0))), objectStrings(GDObjectStrings::getInstance()), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD0SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD0GDObjectsFactory::getInstance()), imageResources(GD0SpecialAnimationImageResources::getInstance()), resources(GD0SpecialAnimationGDResources::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

    float scale = GD0LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = 1.0;;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GameGlobalsFactory* gameGlobalsFactory = GameGlobalsFactory::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;gameGlobalsFactory-&gt;newCanvas)
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node17961"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17961"/><xsl:text> = "Condition nodeId=N83497 - </xsl:text><xsl:value-of select="$node17961"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;invader1Count &lt; 9)
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(this-&gt;globals-&gt;invader1Count &lt; 9)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17961"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
</xsl:text>
</xsl:template>

<xsl:template name="part48404">
<xsl:text>}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node17961"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17961"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17961"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17961"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node17961"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node17981"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17981"/><xsl:text> = "Condition nodeId=N83517 - </xsl:text><xsl:value-of select="$node17981"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;invader1Count &lt; 9)
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(this-&gt;globals-&gt;invader1Count &lt; 9)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17981"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node17981"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17981"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node17981"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node17981"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node17981"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18246"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GameTickTimeDelayHelper* gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18246"/><xsl:text> = "Condition nodeId=N83782 - </xsl:text><xsl:value-of select="$node18246"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

                        if(this-&gt;gameGlobals-&gt;controlsTimeoutTime ==  -1)
                        
                                    {
                                    result= true;
    

                                    }
                                
                        else {
                            
                        }
                            
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index){
SpecialAnimation::processIndexStats(index);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18246"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18246"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18246"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18246"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18246"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18246"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18306"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GameTickTimeDelayHelper* gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18306"/><xsl:text> = "Condition nodeId=N83842 - </xsl:text><xsl:value-of select="$node18306"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

                        if(this-&gt;gameGlobals-&gt;controlsTimeoutTime &lt; gameTickTimeDelayHelper-&gt;startTime -3000)
                        
                                    {
                                    result= true;
    

                                    }
                                
                        else {
                            
                        }
                            
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part60493">
<xsl:text>                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index){
SpecialAnimation::processIndexStats(index);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18306"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18306"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18306"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18306"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18306"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18306"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18380"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GameTickTimeDelayHelper* gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    GD0SpecialAnimationGDResources* resources = GD0SpecialAnimationGDResources::getInstance();
    const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node18375"/><xsl:text> = "Event - nodeId=N83911 - </xsl:text><xsl:value-of select="$node18375"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable=";
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18380"/><xsl:text> = "Condition nodeId=N83916 - </xsl:text><xsl:value-of select="$node18380"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;globals-&gt;InvaderTimerTimeDelayHelper-&gt;delay= static_cast&lt;int32_t&gt;((1000 *this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;delayNominator) /this-&gt;gdUtil-&gt;GlobalVariable(this-&gt;gameGlobals-&gt;defaultDenominator)));
    

                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;isTime(values...)) { if (auto* widget = dynamic_cast&lt;NoTimeDelayHelper*&gt;(receiver)) return widget-&gt;NoTimeDelayHelper::isTime(values...); return receiver-&gt;isTime(values...); }(this-&gt;globals-&gt;InvaderTimerTimeDelayHelper, this-&gt;gameTickTimeDelayHelper-&gt;startTime)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18380"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18380"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18380"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18380"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18380"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18380"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18461"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18461"/><xsl:text> = "Condition nodeId=N83997 - </xsl:text><xsl:value-of select="$node18461"/><xsl:text> type=BuiltinCommonInstructions::And parameters=";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = true;;
    

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18463"/><xsl:text>]-&gt;process())
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18481"/><xsl:text>]-&gt;process())
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processSub();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    

    bool result = true;;
    

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18463"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18481"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processMotionSub(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
</xsl:text>
</xsl:template>

<xsl:template name="part72611">
<xsl:text>            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

    bool result = true;;
    

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18463"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18481"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processArraySub(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: void processSub(){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18506"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18528"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18506"/><xsl:text>]-&gt;processEnd();
    
}

                //@Throws(Exception.constructor)
            
    public: void processMotionSub(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18506"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18528"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18506"/><xsl:text>]-&gt;processEnd();
    
}

                //@Throws(Exception.constructor)
            
    public: void processArraySub(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18506"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18528"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18506"/><xsl:text>]-&gt;processEnd();
    
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18461"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18461"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18461"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18461"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18461"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18463"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18463"/><xsl:text> = "Condition nodeId=N83999 - </xsl:text><xsl:value-of select="$node18463"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;bombCount &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;BOMB_MAX))
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* Invader1GDGameLayer = gameLayerArray[4];;
    

    GD0GDObjectsFactory::Invader1* Invader1 = dynamic_cast&lt;GD0GDObjectsFactory::Invader1*&gt;(Invader1GDGameLayer-&gt;gdObject);;
    

                        if(this-&gt;globals-&gt;bombCount &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;BOMB_MAX))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18463"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18463"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18463"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18463"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18463"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18463"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18481"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18481"/><xsl:text> = "Condition nodeId=N84017 - </xsl:text><xsl:value-of select="$node18481"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;randomValue &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;bombFrequency))
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* Invader1GDGameLayer = gameLayerArray[4];;
    

    GD0GDObjectsFactory::Invader1* Invader1 = dynamic_cast&lt;GD0GDObjectsFactory::Invader1*&gt;(Invader1GDGameLayer-&gt;gdObject);;
    

                        if(this-&gt;globals-&gt;randomValue &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;bombFrequency))
                        
                                    {
                                    
</xsl:text>
</xsl:template>

<xsl:template name="part84690">
<xsl:text>

                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18481"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18481"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18481"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18481"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18481"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18481"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18615"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18615"/><xsl:text> = "Condition nodeId=N84151 - </xsl:text><xsl:value-of select="$node18615"/><xsl:text> type=BuiltinCommonInstructions::And parameters=";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = true;;
    

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18617"/><xsl:text>]-&gt;process())
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18635"/><xsl:text>]-&gt;process())
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processSub();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    

    bool result = true;;
    

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18617"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18635"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processMotionSub(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

    bool result = true;;
    

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18617"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18635"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processArraySub(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: void processSub(){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18660"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18682"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18660"/><xsl:text>]-&gt;processEnd();
    
}

                //@Throws(Exception.constructor)
            
    public: void processMotionSub(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18660"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18682"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18660"/><xsl:text>]-&gt;processEnd();
    
}

                //@Throws(Exception.constructor)
            
    public: void processArraySub(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18660"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18682"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18660"/><xsl:text>]-&gt;processEnd();
    
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18615"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18615"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18615"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18615"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18615"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18617"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18617"/><xsl:text> = "Condition nodeId=N84153 - </xsl:text><xsl:value-of select="$node18617"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;bombCount &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;BOMB_MAX))
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    
</xsl:text>
</xsl:template>

<xsl:template name="part96766">
<xsl:text>


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* Invader2GDGameLayer = gameLayerArray[5];;
    

    GD0GDObjectsFactory::Invader2* Invader2 = dynamic_cast&lt;GD0GDObjectsFactory::Invader2*&gt;(Invader2GDGameLayer-&gt;gdObject);;
    

                        if(this-&gt;globals-&gt;bombCount &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;BOMB_MAX))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18617"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18617"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18617"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18617"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18617"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18617"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18635"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18635"/><xsl:text> = "Condition nodeId=N84171 - </xsl:text><xsl:value-of select="$node18635"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;randomValue &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;bombFrequency))
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* Invader2GDGameLayer = gameLayerArray[5];;
    

    GD0GDObjectsFactory::Invader2* Invader2 = dynamic_cast&lt;GD0GDObjectsFactory::Invader2*&gt;(Invader2GDGameLayer-&gt;gdObject);;
    

                        if(this-&gt;globals-&gt;randomValue &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;bombFrequency))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18635"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18635"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18635"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18635"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18635"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18635"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18775"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18775"/><xsl:text> = "Condition nodeId=N84311 - </xsl:text><xsl:value-of select="$node18775"/><xsl:text> type=BuiltinCommonInstructions::And parameters=";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = true;;
    

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18777"/><xsl:text>]-&gt;process())
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18795"/><xsl:text>]-&gt;process())
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processSub();
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    

    bool result = true;;
    

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18777"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18795"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processMotionSub(motionGestureEvent, lastMotionGestureInput);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

    bool result = true;;
    

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18777"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(!this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18795"/><xsl:text>]-&gt;processGD(gameLayerArray))
</xsl:text>
</xsl:template>

<xsl:template name="part108850">
<xsl:text>                        
                                    {
                                    result= false;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processArraySub(gameLayerArray);
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: void processSub(){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18842"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18860"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>]-&gt;processEnd();
    
}

                //@Throws(Exception.constructor)
            
    public: void processMotionSub(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>]-&gt;processCreate();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18842"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18860"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>]-&gt;processEnd();
    
}

                //@Throws(Exception.constructor)
            
    public: void processArraySub(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>]-&gt;processGD(this-&gt;gameGlobals-&gt;tempGameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18842"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18860"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>]-&gt;processEnd();
    
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18775"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18775"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18775"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18775"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18775"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18777"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18777"/><xsl:text> = "Condition nodeId=N84313 - </xsl:text><xsl:value-of select="$node18777"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;bombCount &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;BOMB_MAX))
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* Invader3GDGameLayer = gameLayerArray[6];;
    

    GD0GDObjectsFactory::Invader3* Invader3 = dynamic_cast&lt;GD0GDObjectsFactory::Invader3*&gt;(Invader3GDGameLayer-&gt;gdObject);;
    

                        if(this-&gt;globals-&gt;bombCount &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;BOMB_MAX))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18777"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18777"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18777"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18777"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18777"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18777"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18795"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18795"/><xsl:text> = "Condition nodeId=N84331 - </xsl:text><xsl:value-of select="$node18795"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;randomValue &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;bombFrequency))
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* Invader3GDGameLayer = gameLayerArray[6];;
    

    GD0GDObjectsFactory::Invader3* Invader3 = dynamic_cast&lt;GD0GDObjectsFactory::Invader3*&gt;(Invader3GDGameLayer-&gt;gdObject);;
    

                        if(this-&gt;globals-&gt;randomValue &lt; this-&gt;gdUtil-&gt;Variable(this-&gt;globals-&gt;bombFrequency))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
</xsl:text>
</xsl:template>

<xsl:template name="part120927">
<xsl:text>                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18795"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18795"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18795"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18795"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18795"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18795"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node18975"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18975"/><xsl:text> = "Condition nodeId=N84511 - </xsl:text><xsl:value-of select="$node18975"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* EnemyGDGameLayer = gameLayerArray[0];;
    

    GD0GDObjectsFactory::Enemy* Enemy = dynamic_cast&lt;GD0GDObjectsFactory::Enemy*&gt;(EnemyGDGameLayer-&gt;gdObject);;
    

                        if(EnemyGDGameLayer-&gt;getXP() &lt; 60)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node18975"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node18975"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18975"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node18975"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node18975"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node18975"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19034"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19034"/><xsl:text> = "Condition nodeId=N84570 - </xsl:text><xsl:value-of select="$node19034"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;delayNominator &gt; 0.1)
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* EnemyGDGameLayer = gameLayerArray[0];;
    

    GD0GDObjectsFactory::Enemy* Enemy = dynamic_cast&lt;GD0GDObjectsFactory::Enemy*&gt;(EnemyGDGameLayer-&gt;gdObject);;
    

                        if(this-&gt;globals-&gt;delayNominator &gt; 0.1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19034"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19034"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19034"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19034"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19034"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19034"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19077"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19077"/><xsl:text> = "Condition nodeId=N84613 - </xsl:text><xsl:value-of select="$node19077"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part133077">
<xsl:text>                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* EnemyGDGameLayer = gameLayerArray[0];;
    

    GD0GDObjectsFactory::Enemy* Enemy = dynamic_cast&lt;GD0GDObjectsFactory::Enemy*&gt;(EnemyGDGameLayer-&gt;gdObject);;
    

                        if(EnemyGDGameLayer-&gt;getXP() &gt; this-&gt;gdUtil-&gt;SceneWindowWidth())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19077"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19077"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19077"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19077"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19077"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19077"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19171"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19171"/><xsl:text> = "Condition nodeId=N84707 - </xsl:text><xsl:value-of select="$node19171"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    int32_t EnemySize2 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t EnemyIndex2 = 0;EnemyIndex2 &lt; EnemySize2; EnemyIndex2++)
        {

    BasicArrayList* gdGameLayerList2 = (dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(EnemyIndex2)));;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    

    int32_t index2 = 0;;
    

        while(index2 &lt; gdGameLayerList2-&gt;size())
        {

    int32_t initialSize2 = gdGameLayerList2-&gt;size();;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index2));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[44]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}


                        if(initialSize2 &gt; gdGameLayerList2-&gt;size())
                        
                                    {
                                    index2--;
    

                                    }
                                
index2++;
    
}

}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    int32_t EnemySize2 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t EnemyIndex2 = 0;EnemyIndex2 &lt; EnemySize2; EnemyIndex2++)
        {

    BasicArrayList* gdGameLayerList2 = (dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(EnemyIndex2)));;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index3));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[44]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt;&amp; gameLayerArray){

    bool result = false;;
    

        try {
            
    BasicArrayList* BaseGDGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    

                        if(BaseGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BaseGDGameLayer25 = dynamic_cast&lt;GDGameLayer*&gt;(BaseGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Base* Base25 = dynamic_cast&lt;GD0GDObjectsFactory::Base*&gt;(BaseGDGameLayer25-&gt;gdObject);;
    

    int32_t sizeG = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t indexG = 0;indexG &lt; sizeG; indexG++)
        {

    BasicArrayList* EnemyGDGameLayerList = dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(indexG));;
    

                        if(EnemyGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* EnemyGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(EnemyGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Enemy* Enemy = dynamic_cast&lt;GD0GDObjectsFactory::Enemy*&gt;(EnemyGDGameLayer-&gt;gdObject);;
    

                        if(BaseGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision(BaseGDGameLayer25, EnemyGDGameLayer))
                        
                                    {
                                    
</xsl:text>
</xsl:template>

<xsl:template name="part145184">
<xsl:text>                        if(BaseGDGameLayer25-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>) +JavaString::valueOf(" GD Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
gameLayerArray[0]= EnemyGDGameLayer;
    
gameLayerArray[44]= BaseGDGameLayer25;
    
result= true;
    

                                    }
                                
}


                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19171"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19171"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19171"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19241"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19241"/><xsl:text> = "Condition nodeId=N84777 - </xsl:text><xsl:value-of select="$node19241"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;enemyCount &lt; 3)
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(this-&gt;globals-&gt;enemyCount &lt; 3)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19241"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19241"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19241"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19241"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19241"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19241"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19301"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19301"/><xsl:text> = "Condition nodeId=N84837 - </xsl:text><xsl:value-of select="$node19301"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;enemyCount &lt; 7)
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(this-&gt;globals-&gt;enemyCount &lt; 7)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19301"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19301"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19301"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19301"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19301"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19301"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19361"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19361"/><xsl:text> = "Condition nodeId=N84897 - </xsl:text><xsl:value-of select="$node19361"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: ";
</xsl:text>
</xsl:template>

<xsl:template name="part157355">
<xsl:text>                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;enemyCount &lt; 12)
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(this-&gt;globals-&gt;enemyCount &lt; 12)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19361"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19361"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19361"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19361"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19361"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19361"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19421"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19421"/><xsl:text> = "Condition nodeId=N84957 - </xsl:text><xsl:value-of select="$node19421"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;enemyCount &lt; 18)
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(this-&gt;globals-&gt;enemyCount &lt; 18)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19421"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19421"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19421"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19421"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19421"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19421"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19481"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19481"/><xsl:text> = "Condition nodeId=N85017 - </xsl:text><xsl:value-of select="$node19481"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: ";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;globals-&gt;enemyCount &lt; 23)
                        
                                    {
                                    SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(this-&gt;globals-&gt;enemyCount &lt; 23)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19481"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19481"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19481"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    
</xsl:text>
</xsl:template>

<xsl:template name="part169453">
<xsl:text>

                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19481"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19481"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19481"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19564"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    TouchMotionGestureFactory* touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19564"/><xsl:text> = "Condition nodeId=N85100 - </xsl:text><xsl:value-of select="$node19564"/><xsl:text> type=SourisBouton parameters=,Left,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19578"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19592"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19606"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19620"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19634"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>]-&gt;process();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    bool released = true;
                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    

                        if(motionGestureEvent-&gt;getMotionGesture() == this-&gt;touchMotionGestureFactory-&gt;RELEASED)
                        
                                    {
                                    this-&gt;released= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if(motionGestureEvent-&gt;getMotionGesture() == this-&gt;touchMotionGestureFactory-&gt;PRESSED)
                        
                                    {
                                    this-&gt;released= false;
    

                                    }
                                

                        if(this-&gt;released)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19578"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19592"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19606"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19620"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19634"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processReleased(){
this-&gt;processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19578"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19592"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19606"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19620"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19634"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19652"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19719"/><xsl:text>]-&gt;processReleased();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19786"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19564"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19564"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19564"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19657"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    TouchMotionGestureFactory* touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
    RectangleCollisionUtil* rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19657"/><xsl:text> = "Condition nodeId=N85193 - </xsl:text><xsl:value-of select="$node19657"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,";
    Runnable* runnable = [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public ABRunnable {
    public:
    using ABRunnable::ABRunnable;
    Anonymous0* outer = anonymousOuter1;

    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    LogUtil* logUtil = LogUtil::getInstance();
    CommonStrings* commonStrings = CommonStrings::getInstance();
    BaseGDNodeStats* gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    public: void run(){

        try {
            ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;push(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::push(values...); return receiver-&gt;push(values...); }(this-&gt;gdNodeStatsFactory, int32_t(0), </xsl:text><xsl:value-of select="$node19657"/><xsl:text>));;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>]-&gt;process();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;push(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::push(values...); return receiver-&gt;push(values...); }(this-&gt;gdNodeStatsFactory, 1, </xsl:text><xsl:value-of select="$node19657"/><xsl:text>));;
</xsl:text>
</xsl:template>

<xsl:template name="part181616">
<xsl:text>    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("Runnable"), this, this-&gt;commonStrings-&gt;RUN, &amp;e);
    
}

}

    };
    return new Anonymous1();
}();
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;currentRunnable= this-&gt;runnable;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    

    int32_t size = this-&gt;globals-&gt;LeftGDGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;LeftGDGameLayerList-&gt;get(index));
    

    GPoint* point = motionGestureEvent-&gt;getCurrentPoint();;
    

                        if(this-&gt;rectangleCollisionUtil-&gt;isInside(gameLayer-&gt;getXP(), gameLayer-&gt;getYP() -2, gameLayer-&gt;getX2(), gameLayer-&gt;getY2() +2, ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(point)), ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(point))))
                        
                                    {
                                    
                        if((dynamic_cast&lt;const void*&gt;(lastMotionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;PRESSED)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                                    }
                                
                             else 
                        if((dynamic_cast&lt;const void*&gt;(lastMotionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;RELEASED)))
                        
                                    {
                                    this-&gt;processReleased();
    

                                    }
                                

                                    }
                                
                        else {
                            this-&gt;processReleased();
    

                        }
                            
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processReleased(){
SpecialAnimation::processReleasedStats();
    

                        if(this-&gt;currentRunnable != NullRunnable::getInstance())
                        
                                    {
                                    this-&gt;currentRunnable= NullRunnable::getInstance();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19676"/><xsl:text>]-&gt;processReleased();
    

                                    }
                                
                        else {
                            
                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19657"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19657"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19657"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19657"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19657"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19657"/><xsl:text>;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;gdNodes-&gt;runnableList, this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19657"/><xsl:text>]));;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19681"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19681"/><xsl:text> = "Condition nodeId=N85217 - </xsl:text><xsl:value-of select="$node19681"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    int32_t size = this-&gt;globals-&gt;ShipGDGameLayerList-&gt;size();;
    

    GDGameLayer* ShipGDGameLayer;;
    

    GDObject* Ship;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
ShipGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ShipGDGameLayerList-&gt;get(index));
    
Ship= ShipGDGameLayer-&gt;gdObject;
    

                        if(ShipGDGameLayer-&gt;getXP() &gt; 50)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(true)
                        
                                    throw RuntimeException();
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19681"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19681"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19681"/><xsl:text>] != 
</xsl:text>
</xsl:template>

<xsl:template name="part193699">
<xsl:text>                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19681"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19681"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19681"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19724"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    TouchMotionGestureFactory* touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
    RectangleCollisionUtil* rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19724"/><xsl:text> = "Condition nodeId=N85260 - </xsl:text><xsl:value-of select="$node19724"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,";
    Runnable* runnable = [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public ABRunnable {
    public:
    using ABRunnable::ABRunnable;
    Anonymous0* outer = anonymousOuter1;

    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    LogUtil* logUtil = LogUtil::getInstance();
    CommonStrings* commonStrings = CommonStrings::getInstance();
    BaseGDNodeStats* gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    public: void run(){

        try {
            ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;push(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::push(values...); return receiver-&gt;push(values...); }(this-&gt;gdNodeStatsFactory, int32_t(0), </xsl:text><xsl:value-of select="$node19724"/><xsl:text>));;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>]-&gt;process();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;push(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::push(values...); return receiver-&gt;push(values...); }(this-&gt;gdNodeStatsFactory, 1, </xsl:text><xsl:value-of select="$node19724"/><xsl:text>));;
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("Runnable"), this, this-&gt;commonStrings-&gt;RUN, &amp;e);
    
}

}

    };
    return new Anonymous1();
}();
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;currentRunnable= this-&gt;runnable;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    

    int32_t size = this-&gt;globals-&gt;RightGDGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;RightGDGameLayerList-&gt;get(index));
    

    GPoint* point = motionGestureEvent-&gt;getCurrentPoint();;
    

                        if(this-&gt;rectangleCollisionUtil-&gt;isInside(gameLayer-&gt;getXP(), gameLayer-&gt;getYP() -2, gameLayer-&gt;getX2(), gameLayer-&gt;getY2() +2, ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(point)), ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(point))))
                        
                                    {
                                    
                        if((dynamic_cast&lt;const void*&gt;(lastMotionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;PRESSED)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                                    }
                                
                             else 
                        if((dynamic_cast&lt;const void*&gt;(lastMotionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;RELEASED)))
                        
                                    {
                                    this-&gt;processReleased();
    

                                    }
                                

                                    }
                                
                        else {
                            this-&gt;processReleased();
    

                        }
                            
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processReleased(){
SpecialAnimation::processReleasedStats();
    

                        if(this-&gt;currentRunnable != NullRunnable::getInstance())
                        
                                    {
                                    this-&gt;currentRunnable= NullRunnable::getInstance();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19743"/><xsl:text>]-&gt;processReleased();
    

                                    }
                                
                        else {
                            
                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19724"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19724"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19724"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19724"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19724"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19724"/><xsl:text>;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;gdNodes-&gt;runnableList, this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19724"/><xsl:text>]));;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19748"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19748"/><xsl:text> = "Condition nodeId=N85284 - </xsl:text><xsl:value-of select="$node19748"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),";
</xsl:text>
</xsl:template>

<xsl:template name="part205774">
<xsl:text>                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    int32_t size = this-&gt;globals-&gt;ShipGDGameLayerList-&gt;size();;
    

    GDGameLayer* ShipGDGameLayer;;
    

    GDObject* Ship;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
ShipGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ShipGDGameLayerList-&gt;get(index));
    
Ship= ShipGDGameLayer-&gt;gdObject;
    

                        if(ShipGDGameLayer-&gt;getXP() &lt; this-&gt;gdUtil-&gt;SceneWindowWidth())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(true)
                        
                                    throw RuntimeException();
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19748"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19748"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19748"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19748"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19748"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19748"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19791"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    TouchMotionGestureFactory* touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
    RectangleCollisionUtil* rectangleCollisionUtil = RectangleCollisionUtil::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19791"/><xsl:text> = "Condition nodeId=N85327 - </xsl:text><xsl:value-of select="$node19791"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,";
    Runnable* runnable = [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public ABRunnable {
    public:
    using ABRunnable::ABRunnable;
    Anonymous0* outer = anonymousOuter1;

    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    LogUtil* logUtil = LogUtil::getInstance();
    CommonStrings* commonStrings = CommonStrings::getInstance();
    BaseGDNodeStats* gdNodeStatsFactory = GDNodeStatsFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    public: void run(){

        try {
            ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;push(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::push(values...); return receiver-&gt;push(values...); }(this-&gt;gdNodeStatsFactory, int32_t(0), </xsl:text><xsl:value-of select="$node19791"/><xsl:text>));;
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>]-&gt;process();
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;push(values...)) { if (auto* widget = dynamic_cast&lt;GDNodeStatsFactory*&gt;(receiver)) return widget-&gt;GDNodeStatsFactory::push(values...); return receiver-&gt;push(values...); }(this-&gt;gdNodeStatsFactory, 1, </xsl:text><xsl:value-of select="$node19791"/><xsl:text>));;
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(JavaString::valueOf(this-&gt;commonStrings-&gt;EXCEPTION_LABEL) +JavaString::valueOf("Runnable"), this, this-&gt;commonStrings-&gt;RUN, &amp;e);
    
}

}

    };
    return new Anonymous1();
}();
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;currentRunnable= this-&gt;runnable;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    

    int32_t size = this-&gt;globals-&gt;FireGDGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
gameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;FireGDGameLayerList-&gt;get(index));
    

    GPoint* point = motionGestureEvent-&gt;getCurrentPoint();;
    

                        if(this-&gt;rectangleCollisionUtil-&gt;isInside(gameLayer-&gt;getXP(), gameLayer-&gt;getYP() -2, gameLayer-&gt;getX2(), gameLayer-&gt;getY2() +2, ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getX(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getX(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getX(values...); return receiver-&gt;getX(values...); }(point)), ([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;getY(values...)) { if (auto* widget = dynamic_cast&lt;StaticTileLayerIntoPositionViewPosition*&gt;(receiver)) return widget-&gt;StaticTileLayerIntoPositionViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;TileLayerPositionIntoViewPosition*&gt;(receiver)) return widget-&gt;TileLayerPositionIntoViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;StaticViewPosition*&gt;(receiver)) return widget-&gt;StaticViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;ViewPosition*&gt;(receiver)) return widget-&gt;ViewPosition::getY(values...); if (auto* widget = dynamic_cast&lt;CustomGPoint*&gt;(receiver)) return widget-&gt;CustomGPoint::getY(values...); return receiver-&gt;getY(values...); }(point))))
                        
                                    {
                                    
                        if((dynamic_cast&lt;const void*&gt;(lastMotionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;PRESSED)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                                    }
                                
                             else 
                        if((dynamic_cast&lt;const void*&gt;(lastMotionGestureInput) == dynamic_cast&lt;const void*&gt;(this-&gt;touchMotionGestureFactory-&gt;RELEASED)))
                        
                                    {
                                    this-&gt;processReleased();
    

                                    }
                                

                                    }
                                
                        else {
                            this-&gt;processReleased();
    

                        }
                            
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processReleased(){
SpecialAnimation::processReleasedStats();
    

                        if(this-&gt;currentRunnable != NullRunnable::getInstance())
                        
                                    {
                                    this-&gt;currentRunnable= NullRunnable::getInstance();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19810"/><xsl:text>]-&gt;processReleased();
    

                                    }
                                
                        else {
                            
                        }
                            



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part217942">
<xsl:text>                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19791"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19791"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19791"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19791"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19791"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19791"/><xsl:text>;
    
([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;add(values...)) { if (auto* widget = dynamic_cast&lt;ImmutableBasicArrayList*&gt;(receiver)) return widget-&gt;ImmutableBasicArrayList::add(values...); return receiver-&gt;add(values...); }(this-&gt;gdNodes-&gt;runnableList, this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19791"/><xsl:text>]));;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19815"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GroupLayerManagerListener* groupLayerManagerListener = GroupLayerManagerListener::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19815"/><xsl:text> = "Condition nodeId=N85351 - </xsl:text><xsl:value-of select="$node19815"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = this-&gt;processC();;
    
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19815"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processC(){

    int32_t size = this-&gt;groupLayerManagerListener-&gt;getGroupSize(this-&gt;globals-&gt;BulletGroupInterface);;
    

                        if(size &lt; 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19815"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19815"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19815"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19815"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19815"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19911"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19911"/><xsl:text> = "Condition nodeId=N85447 - </xsl:text><xsl:value-of select="$node19911"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;logUtil-&gt;putF(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS);
    
this-&gt;globals-&gt;inputProcessorArray[Canvas::LEFT]= [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public GDRGameInputProcessor {
    public:
    using GDRGameInputProcessor::GDRGameInputProcessor;
    Anonymous0* outer = anonymousOuter1;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    bool hasPressed = false;
                //@Throws(Exception.constructor)
            
    public: void processEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
this-&gt;releasedGameInputProcessor-&gt;processEvent(allbinaryLayerManager, gameKeyEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>]-&gt;process();
    
}

                //@Throws(Exception.constructor)
            
    public: void processReleasedEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19925"/><xsl:text>]-&gt;processReleased();
    
this-&gt;releasedGameInputProcessor-&gt;processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
    
}

    };
    return new Anonymous1();
}();
    

    int32_t size = InputFactory::getInstance()-&gt;MAX;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(index != Canvas::LEFT)
                        
                                    {
                                    this-&gt;globals-&gt;unmappedInputProcessorArray[index]= [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public GameInputProcessor {
    public:
    using GameInputProcessor::GameInputProcessor;
    Anonymous0* outer = anonymousOuter1;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    bool hasPressed = false;
                //@Throws(Exception.constructor)
            
    public: void processEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
}

                //@Throws(Exception.constructor)
            
    public: void processReleasedEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
}

                //@Throws(Exception.constructor)
            
    public: void process(AllBinaryLayerManager* allbinaryLayerManager, int32_t keyAsInteger){
}

                //@Throws(Exception.constructor)
            
    public: void processReleased(AllBinaryLayerManager* allbinaryLayerManager, int32_t keyAsInteger){
}

    };
    return new Anonymous1();
}();
    

                                    }
                                
}

this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>]= new GDNode(</xsl:text><xsl:value-of select="$node19911"/><xsl:text>);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
</xsl:text>
</xsl:template>

<xsl:template name="part230019">
<xsl:text>    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19911"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19911"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19911"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19930"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19930"/><xsl:text> = "Condition nodeId=N85466 - </xsl:text><xsl:value-of select="$node19930"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    int32_t size = this-&gt;globals-&gt;ShipGDGameLayerList-&gt;size();;
    

    GDGameLayer* ShipGDGameLayer;;
    

    GDObject* Ship;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
ShipGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ShipGDGameLayerList-&gt;get(index));
    
Ship= ShipGDGameLayer-&gt;gdObject;
    

                        if(ShipGDGameLayer-&gt;getXP() &gt; 50)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(true)
                        
                                    throw RuntimeException();
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19930"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19930"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19930"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19930"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19930"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19930"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19973"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19973"/><xsl:text> = "Condition nodeId=N85509 - </xsl:text><xsl:value-of select="$node19973"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;logUtil-&gt;putF(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS);
    
this-&gt;globals-&gt;inputProcessorArray[Canvas::RIGHT]= [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public GDRGameInputProcessor {
    public:
    using GDRGameInputProcessor::GDRGameInputProcessor;
    Anonymous0* outer = anonymousOuter1;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    bool hasPressed = false;
                //@Throws(Exception.constructor)
            
    public: void processEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
this-&gt;releasedGameInputProcessor-&gt;processEvent(allbinaryLayerManager, gameKeyEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>]-&gt;process();
    
}

                //@Throws(Exception.constructor)
            
    public: void processReleasedEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19987"/><xsl:text>]-&gt;processReleased();
    
this-&gt;releasedGameInputProcessor-&gt;processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
    
}

    };
    return new Anonymous1();
}();
    

    int32_t size = InputFactory::getInstance()-&gt;MAX;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(index != Canvas::RIGHT)
                        
                                    {
                                    this-&gt;globals-&gt;unmappedInputProcessorArray[index]= [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public GameInputProcessor {
    public:
    using GameInputProcessor::GameInputProcessor;
    Anonymous0* outer = anonymousOuter1;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    bool hasPressed = false;
                //@Throws(Exception.constructor)
            
    public: void processEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
}

                //@Throws(Exception.constructor)
            
    public: void processReleasedEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
}

                //@Throws(Exception.constructor)
            
    public: void process(AllBinaryLayerManager* allbinaryLayerManager, int32_t keyAsInteger){
}

                //@Throws(Exception.constructor)
            
    public: void processReleased(AllBinaryLayerManager* allbinaryLayerManager, int32_t keyAsInteger){
}

    };
    return new Anonymous1();
}();
    

                                    }
                                
}

this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>]= new GDNode(</xsl:text><xsl:value-of select="$node19973"/><xsl:text>);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
</xsl:text>
</xsl:template>

<xsl:template name="part242102">
<xsl:text>} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19973"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19973"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19973"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node19992"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19992"/><xsl:text> = "Condition nodeId=N85528 - </xsl:text><xsl:value-of select="$node19992"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    int32_t size = this-&gt;globals-&gt;ShipGDGameLayerList-&gt;size();;
    

    GDGameLayer* ShipGDGameLayer;;
    

    GDObject* Ship;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {
ShipGDGameLayer= dynamic_cast&lt;GDGameLayer*&gt;(this-&gt;globals-&gt;ShipGDGameLayerList-&gt;get(index));
    
Ship= ShipGDGameLayer-&gt;gdObject;
    

                        if(ShipGDGameLayer-&gt;getXP() &lt; this-&gt;gdUtil-&gt;SceneWindowWidth() -50)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
                        if(true)
                        
                                    throw RuntimeException();
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node19992"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node19992"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19992"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node19992"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node19992"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node19992"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20035"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20035"/><xsl:text> = "Condition nodeId=N85571 - </xsl:text><xsl:value-of select="$node20035"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;logUtil-&gt;putF(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS);
    
this-&gt;globals-&gt;inputProcessorArray[Canvas::KEY_NUM0]= [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public GDRGameInputProcessor {
    public:
    using GDRGameInputProcessor::GDRGameInputProcessor;
    Anonymous0* outer = anonymousOuter1;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    bool hasPressed = false;
                //@Throws(Exception.constructor)
            
    public: void processEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
this-&gt;releasedGameInputProcessor-&gt;processEvent(allbinaryLayerManager, gameKeyEvent);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>]-&gt;process();
    
}

                //@Throws(Exception.constructor)
            
    public: void processReleasedEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20049"/><xsl:text>]-&gt;processReleased();
    
this-&gt;releasedGameInputProcessor-&gt;processReleasedEvent(allbinaryLayerManager, gameKeyEvent);
    
}

    };
    return new Anonymous1();
}();
    

    int32_t size = InputFactory::getInstance()-&gt;MAX;;
    



        
                        for (
    int32_t index = 0;index &lt; size; index++)
        {

                        if(index != Canvas::KEY_NUM0)
                        
                                    {
                                    this-&gt;globals-&gt;unmappedInputProcessorArray[index]= [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public GameInputProcessor {
    public:
    using GameInputProcessor::GameInputProcessor;
    Anonymous0* outer = anonymousOuter1;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    bool hasPressed = false;
                //@Throws(Exception.constructor)
            
    public: void processEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
}

                //@Throws(Exception.constructor)
            
    public: void processReleasedEvent(AllBinaryLayerManager* allbinaryLayerManager, GameKeyEvent* gameKeyEvent){
}

                //@Throws(Exception.constructor)
            
    public: void process(AllBinaryLayerManager* allbinaryLayerManager, int32_t keyAsInteger){
}

                //@Throws(Exception.constructor)
            
    public: void processReleased(AllBinaryLayerManager* allbinaryLayerManager, int32_t keyAsInteger){
}

    };
    return new Anonymous1();
}();
    

                                    }
                                
}

this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>]= new GDNode(</xsl:text><xsl:value-of select="$node20035"/><xsl:text>);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part254234">
<xsl:text>                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20035"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20035"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20035"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20054"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GroupLayerManagerListener* groupLayerManagerListener = GroupLayerManagerListener::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20054"/><xsl:text> = "Condition nodeId=N85590 - </xsl:text><xsl:value-of select="$node20054"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = this-&gt;processC();;
    
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20054"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processC(){

    int32_t size = this-&gt;groupLayerManagerListener-&gt;getGroupSize(this-&gt;globals-&gt;BulletGroupInterface);;
    

                        if(size &lt; 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20054"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20054"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20054"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20054"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20054"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20149"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20149"/><xsl:text> = "Condition nodeId=N85685 - </xsl:text><xsl:value-of select="$node20149"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

    int32_t EnemySize3 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t EnemyIndex3 = 0;EnemyIndex3 &lt; EnemySize3; EnemyIndex3++)
        {

    BasicArrayList* gdGameLayerList = (dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(EnemyIndex3)));;
    

    int32_t index2 = 0;;
    

        while(index2 &lt; gdGameLayerList2-&gt;size())
        {

    int32_t initialSize2 = gdGameLayerList2-&gt;size();;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index2));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[9]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[25]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}


                        if(initialSize2 &gt; gdGameLayerList2-&gt;size())
                        
                                    {
                                    index2--;
    

                                    }
                                
index2++;
    
}

}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

    int32_t EnemySize3 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t EnemyIndex3 = 0;EnemyIndex3 &lt; EnemySize3; EnemyIndex3++)
        {

    BasicArrayList* gdGameLayerList = (dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(EnemyIndex3)));;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index3));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
</xsl:text>
</xsl:template>

<xsl:template name="part266316">
<xsl:text>    
this-&gt;gameGlobals-&gt;tempGameLayerArray[9]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[25]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt;&amp; gameLayerArray){

    bool result = false;;
    

        try {
            
    BasicArrayList* BulletGDGameLayerList = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

                        if(BulletGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BulletGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(BulletGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Bullet* Bullet = dynamic_cast&lt;GD0GDObjectsFactory::Bullet*&gt;(BulletGDGameLayer-&gt;gdObject);;
    

    int32_t sizeG25 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t indexG25 = 0;indexG25 &lt; sizeG25; indexG25++)
        {

    BasicArrayList* EnemyGDGameLayerList25 = dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(indexG25));;
    

                        if(EnemyGDGameLayerList25-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* EnemyGDGameLayer25 = dynamic_cast&lt;GDGameLayer*&gt;(EnemyGDGameLayerList25-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Enemy* Enemy25 = dynamic_cast&lt;GD0GDObjectsFactory::Enemy*&gt;(EnemyGDGameLayer25-&gt;gdObject);;
    

                        if(EnemyGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision(EnemyGDGameLayer25, BulletGDGameLayer))
                        
                                    {
                                    
                        if(EnemyGDGameLayer25-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>) +JavaString::valueOf(" GD Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
gameLayerArray[9]= BulletGDGameLayer;
    
gameLayerArray[25]= EnemyGDGameLayer25;
    
result= true;
    

                                    }
                                
}


                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20149"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20149"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20149"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20263"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20263"/><xsl:text> = "Condition nodeId=N85799 - </xsl:text><xsl:value-of select="$node20263"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BombGDGameLayerList;;
    

    int32_t index2 = 0;;
    

        while(index2 &lt; gdGameLayerList2-&gt;size())
        {

    int32_t initialSize2 = gdGameLayerList2-&gt;size();;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index2));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[9]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[41]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}


                        if(initialSize2 &gt; gdGameLayerList2-&gt;size())
                        
                                    {
                                    index2--;
    

                                    }
                                
index2++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BombGDGameLayerList;;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index3));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[9]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[41]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
</xsl:text>
</xsl:template>

<xsl:template name="part278437">
<xsl:text>                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt;&amp; gameLayerArray){

    bool result = false;;
    

        try {
            
    BasicArrayList* BulletGDGameLayerList = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

                        if(BulletGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BulletGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(BulletGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Bullet* Bullet = dynamic_cast&lt;GD0GDObjectsFactory::Bullet*&gt;(BulletGDGameLayer-&gt;gdObject);;
    

    BasicArrayList* BombGDGameLayerList = this-&gt;globals-&gt;BombGDGameLayerList;;
    

                        if(BombGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BombGDGameLayer25 = dynamic_cast&lt;GDGameLayer*&gt;(BombGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Bomb* Bomb25 = dynamic_cast&lt;GD0GDObjectsFactory::Bomb*&gt;(BombGDGameLayer25-&gt;gdObject);;
    

                        if(BombGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision(BombGDGameLayer25, BulletGDGameLayer))
                        
                                    {
                                    
                        if(BombGDGameLayer25-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>) +JavaString::valueOf(" GD Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
gameLayerArray[9]= BulletGDGameLayer;
    
gameLayerArray[41]= BombGDGameLayer25;
    
result= true;
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20263"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20263"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20263"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20359"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20359"/><xsl:text> = "Condition nodeId=N85895 - </xsl:text><xsl:value-of select="$node20359"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    

    int32_t index2 = 0;;
    

        while(index2 &lt; gdGameLayerList2-&gt;size())
        {

    int32_t initialSize2 = gdGameLayerList2-&gt;size();;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index2));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[9]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[44]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}


                        if(initialSize2 &gt; gdGameLayerList2-&gt;size())
                        
                                    {
                                    index2--;
    

                                    }
                                
index2++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index3));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[9]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[44]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt;&amp; gameLayerArray){

    bool result = false;;
    

        try {
            
    BasicArrayList* BulletGDGameLayerList = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

                        if(BulletGDGameLayerList-&gt;size() == 0)
</xsl:text>
</xsl:template>

<xsl:template name="part290532">
<xsl:text>                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BulletGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(BulletGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Bullet* Bullet = dynamic_cast&lt;GD0GDObjectsFactory::Bullet*&gt;(BulletGDGameLayer-&gt;gdObject);;
    

    BasicArrayList* BaseGDGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    

                        if(BaseGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BaseGDGameLayer25 = dynamic_cast&lt;GDGameLayer*&gt;(BaseGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Base* Base25 = dynamic_cast&lt;GD0GDObjectsFactory::Base*&gt;(BaseGDGameLayer25-&gt;gdObject);;
    

                        if(BaseGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision(BaseGDGameLayer25, BulletGDGameLayer))
                        
                                    {
                                    
                        if(BaseGDGameLayer25-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>) +JavaString::valueOf(" GD Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
gameLayerArray[9]= BulletGDGameLayer;
    
gameLayerArray[44]= BaseGDGameLayer25;
    
result= true;
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20359"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20359"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20359"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20460"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20460"/><xsl:text> = "Condition nodeId=N85996 - </xsl:text><xsl:value-of select="$node20460"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* BulletGDGameLayer = gameLayerArray[9];;
    

    GD0GDObjectsFactory::Bullet* Bullet = dynamic_cast&lt;GD0GDObjectsFactory::Bullet*&gt;(BulletGDGameLayer-&gt;gdObject);;
    

                        if(BulletGDGameLayer-&gt;getYP() &lt;  -Bullet-&gt;Height(
                            nullptr))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20460"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20460"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20460"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20460"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20460"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20460"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20548"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GDExtensionGDNodes* gdExtensionGDNodes = GDExtensionGDNodes::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20548"/><xsl:text> = "Condition nodeId=N86084 - </xsl:text><xsl:value-of select="$node20548"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            
    GDGameLayer* BombGDGameLayer = gameLayerArray[16];;
    

    GD0GDObjectsFactory::Bomb* Bomb = dynamic_cast&lt;GD0GDObjectsFactory::Bomb*&gt;(BombGDGameLayer-&gt;gdObject);;
    

                        if(BombGDGameLayer-&gt;getYP() &gt; this-&gt;gdUtil-&gt;SceneWindowHeight())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20548"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20548"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20548"/><xsl:text>] != 
</xsl:text>
</xsl:template>

<xsl:template name="part302677">
<xsl:text>                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20548"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20548"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20548"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20608"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20608"/><xsl:text> = "Condition nodeId=N86144 - </xsl:text><xsl:value-of select="$node20608"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;BombGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    

    int32_t index2 = 0;;
    

        while(index2 &lt; gdGameLayerList2-&gt;size())
        {

    int32_t initialSize2 = gdGameLayerList2-&gt;size();;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index2));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[16]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[44]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}


                        if(initialSize2 &gt; gdGameLayerList2-&gt;size())
                        
                                    {
                                    index2--;
    

                                    }
                                
index2++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;BombGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index3));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[16]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[44]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt;&amp; gameLayerArray){

    bool result = false;;
    

        try {
            
    BasicArrayList* BombGDGameLayerList = this-&gt;globals-&gt;BombGDGameLayerList;;
    

                        if(BombGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BombGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(BombGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Bomb* Bomb = dynamic_cast&lt;GD0GDObjectsFactory::Bomb*&gt;(BombGDGameLayer-&gt;gdObject);;
    

    BasicArrayList* BaseGDGameLayerList = this-&gt;globals-&gt;BaseGDGameLayerList;;
    

                        if(BaseGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BaseGDGameLayer25 = dynamic_cast&lt;GDGameLayer*&gt;(BaseGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Base* Base25 = dynamic_cast&lt;GD0GDObjectsFactory::Base*&gt;(BaseGDGameLayer25-&gt;gdObject);;
    

                        if(BaseGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision(BaseGDGameLayer25, BombGDGameLayer))
                        
                                    {
                                    
                        if(BaseGDGameLayer25-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>) +JavaString::valueOf(" GD Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
gameLayerArray[16]= BombGDGameLayer;
    
gameLayerArray[44]= BaseGDGameLayer25;
    
result= true;
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20608"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20608"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20608"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20727"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;
</xsl:text>
</xsl:template>

<xsl:template name="part314759">
<xsl:text>
    GameTickTimeDelayHelper* gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    GD0SpecialAnimationGDResources* resources = GD0SpecialAnimationGDResources::getInstance();
    const std::string EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node20722"/><xsl:text> = "Event - nodeId=N86258 - </xsl:text><xsl:value-of select="$node20722"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable=";
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20727"/><xsl:text> = "Condition nodeId=N86263 - </xsl:text><xsl:value-of select="$node20727"/><xsl:text> type=Timer parameters=,15,UFOTimer,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;globals-&gt;UFOTimerTimeDelayHelper-&gt;delay= static_cast&lt;int32_t&gt;((1000 *15));
    

                        if(([](auto* receiver, auto&amp;&amp;... values) -&gt; decltype(receiver-&gt;isTime(values...)) { if (auto* widget = dynamic_cast&lt;NoTimeDelayHelper*&gt;(receiver)) return widget-&gt;NoTimeDelayHelper::isTime(values...); return receiver-&gt;isTime(values...); }(this-&gt;globals-&gt;UFOTimerTimeDelayHelper, this-&gt;gameTickTimeDelayHelper-&gt;startTime)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20727"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20727"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20727"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20727"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20727"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20727"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20749"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GroupLayerManagerListener* groupLayerManagerListener = GroupLayerManagerListener::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20749"/><xsl:text> = "Condition nodeId=N86285 - </xsl:text><xsl:value-of select="$node20749"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = this-&gt;processC();;
    
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20749"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processC(){

    int32_t size = this-&gt;groupLayerManagerListener-&gt;getGroupSize(this-&gt;globals-&gt;UFOGroupInterface);;
    

                        if(size &lt; 1)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20749"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20749"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20749"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20749"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20749"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20833"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20833"/><xsl:text> = "Condition nodeId=N86369 - </xsl:text><xsl:value-of select="$node20833"/><xsl:text> type=SoundStopped parameters=,5,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20833"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){
</xsl:text>
</xsl:template>

<xsl:template name="part326841">
<xsl:text>


                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20833"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20833"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20833"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20833"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20833"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node20882"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20882"/><xsl:text> = "Condition nodeId=N86418 - </xsl:text><xsl:value-of select="$node20882"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;UFOGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

    int32_t index2 = 0;;
    

        while(index2 &lt; gdGameLayerList2-&gt;size())
        {

    int32_t initialSize2 = gdGameLayerList2-&gt;size();;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index2));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[15]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[34]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}


                        if(initialSize2 &gt; gdGameLayerList2-&gt;size())
                        
                                    {
                                    index2--;
    

                                    }
                                
index2++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;UFOGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index3));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[15]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[34]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt;&amp; gameLayerArray){

    bool result = false;;
    

        try {
            
    BasicArrayList* BulletGDGameLayerList = this-&gt;globals-&gt;BulletGDGameLayerList;;
    

                        if(BulletGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BulletGDGameLayer25 = dynamic_cast&lt;GDGameLayer*&gt;(BulletGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Bullet* Bullet25 = dynamic_cast&lt;GD0GDObjectsFactory::Bullet*&gt;(BulletGDGameLayer25-&gt;gdObject);;
    

    BasicArrayList* UFOGDGameLayerList = this-&gt;globals-&gt;UFOGDGameLayerList;;
    

                        if(UFOGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* UFOGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(UFOGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::UFO* UFO = dynamic_cast&lt;GD0GDObjectsFactory::UFO*&gt;(UFOGDGameLayer-&gt;gdObject);;
    

                        if(BulletGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision(BulletGDGameLayer25, UFOGDGameLayer))
                        
                                    {
                                    
                        if(BulletGDGameLayer25-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>) +JavaString::valueOf(" GD Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
gameLayerArray[15]= UFOGDGameLayer;
    
gameLayerArray[34]= BulletGDGameLayer25;
    
result= true;
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node20882"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node20882"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node20882"/><xsl:text>;
</xsl:text>
</xsl:template>

<xsl:template name="part338927">
<xsl:text>    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node21019"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GroupLayerManagerListener* groupLayerManagerListener = GroupLayerManagerListener::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21019"/><xsl:text> = "Condition nodeId=N86555 - </xsl:text><xsl:value-of select="$node21019"/><xsl:text> type=NbObjet parameters=Enemy,=,0,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = this-&gt;processC();;
    
SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21019"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processC(){

    int32_t size = this-&gt;groupLayerManagerListener-&gt;getGroupSize(this-&gt;globals-&gt;EnemyGroupInterface);;
    

                        if(size == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node21019"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21019"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21019"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21019"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node21019"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node21177"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21177"/><xsl:text> = "Condition nodeId=N86713 - </xsl:text><xsl:value-of select="$node21177"/><xsl:text> type=BuiltinCommonInstructions::Or parameters=";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>]-&gt;process())
                        
                                    {
                                    result= true;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processSub();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>]-&gt;process())
                        
                                    {
                                    result= true;
    

                                    }
                                

                        if(result)
                        
                                    {
                                    this-&gt;processSub();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;processMotionSub(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput))
                        
                                    {
                                    this-&gt;processMotionSub(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;processArraySub(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>]-&gt;processGD(gameLayerArray))
                        
                                    {
                                    this-&gt;processArraySub(gameLayerArray);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: void processSub(){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21224"/><xsl:text>]-&gt;process();
    
}

                //@Throws(Exception.constructor)
            
    public: void processMotionSub(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21224"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    
}

                //@Throws(Exception.constructor)
            
    public: void processArraySub(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21224"/><xsl:text>]-&gt;processGD(gameLayerArray);
    
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){
</xsl:text>
</xsl:template>

<xsl:template name="part351031">
<xsl:text>


                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node21177"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21177"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21177"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21177"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node21177"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node21179"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21179"/><xsl:text> = "Condition nodeId=N86715 - </xsl:text><xsl:value-of select="$node21179"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;ShipGDGameLayerList;;
    

    int32_t EnemySize3 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t EnemyIndex3 = 0;EnemyIndex3 &lt; EnemySize3; EnemyIndex3++)
        {

    BasicArrayList* gdGameLayerList = (dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(EnemyIndex3)));;
    

    int32_t index2 = 0;;
    

        while(index2 &lt; gdGameLayerList2-&gt;size())
        {

    int32_t initialSize2 = gdGameLayerList2-&gt;size();;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index2));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[7]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[25]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}


                        if(initialSize2 &gt; gdGameLayerList2-&gt;size())
                        
                                    {
                                    index2--;
    

                                    }
                                
index2++;
    
}

}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;ShipGDGameLayerList;;
    

    int32_t EnemySize3 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t EnemyIndex3 = 0;EnemyIndex3 &lt; EnemySize3; EnemyIndex3++)
        {

    BasicArrayList* gdGameLayerList = (dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(EnemyIndex3)));;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index3));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[7]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[25]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt;&amp; gameLayerArray){

    bool result = false;;
    

        try {
            
    BasicArrayList* ShipGDGameLayerList = this-&gt;globals-&gt;ShipGDGameLayerList;;
    

                        if(ShipGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* ShipGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(ShipGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Ship* Ship = dynamic_cast&lt;GD0GDObjectsFactory::Ship*&gt;(ShipGDGameLayer-&gt;gdObject);;
    

    int32_t sizeG25 = this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;size();;
    



        
                        for (
    int32_t indexG25 = 0;indexG25 &lt; sizeG25; indexG25++)
        {

    BasicArrayList* EnemyGDGameLayerList25 = dynamic_cast&lt;BasicArrayList*&gt;(this-&gt;globals-&gt;EnemyGDGameLayerListOfList-&gt;get(indexG25));;
    

                        if(EnemyGDGameLayerList25-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* EnemyGDGameLayer25 = dynamic_cast&lt;GDGameLayer*&gt;(EnemyGDGameLayerList25-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Enemy* Enemy25 = dynamic_cast&lt;GD0GDObjectsFactory::Enemy*&gt;(EnemyGDGameLayer25-&gt;gdObject);;
    

                        if(EnemyGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision(EnemyGDGameLayer25, ShipGDGameLayer))
                        
                                    {
                                    
                        if(EnemyGDGameLayer25-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>) +JavaString::valueOf(" GD Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
gameLayerArray[7]= ShipGDGameLayer;
    
gameLayerArray[25]= EnemyGDGameLayer25;
    
result= true;
    

                                    }
                                
}


                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
</xsl:text>
</xsl:template>

<xsl:template name="part363120">
<xsl:text>}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node21179"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21179"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node21179"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node21198"/><xsl:text> = [&amp;]() {
    static thread_local GD0SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD0SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD0SpecialAnimationGlobals* globals = GD0SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21198"/><xsl:text> = "Condition nodeId=N86734 - </xsl:text><xsl:value-of select="$node21198"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;ShipGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BombGDGameLayerList;;
    

    int32_t index2 = 0;;
    

        while(index2 &lt; gdGameLayerList2-&gt;size())
        {

    int32_t initialSize2 = gdGameLayerList2-&gt;size();;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index2));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[7]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[41]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}


                        if(initialSize2 &gt; gdGameLayerList2-&gt;size())
                        
                                    {
                                    index2--;
    

                                    }
                                
index2++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processIndex(int32_t index3){
SpecialAnimation::processStats();
    

    bool result = false;;
    

    BasicArrayList* gdGameLayerList2 = this-&gt;globals-&gt;ShipGDGameLayerList;;
    

    BasicArrayList* gdGameLayerList = this-&gt;globals-&gt;BombGDGameLayerList;;
    

    GDGameLayer* gameLayer2 = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList2-&gt;get(index3));;
    

    int32_t index = 0;;
    

        while(index &lt; gdGameLayerList-&gt;size())
        {

    int32_t initialSize = gdGameLayerList-&gt;size();;
    

    GDGameLayer* gameLayer = dynamic_cast&lt;GDGameLayer*&gt;(gdGameLayerList-&gt;get(index));;
    

                        if(gameLayer2-&gt;getCollidableInferface()-&gt;isCollision(gameLayer2, gameLayer))
                        
                                    {
                                    
                        if(gameLayer2-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>) +JavaString::valueOf(" Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
this-&gt;gameGlobals-&gt;tempGameLayerArray[0]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[1]= gameLayer;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[7]= gameLayer2;
    
this-&gt;gameGlobals-&gt;tempGameLayerArray[41]= gameLayer;
    
result= true;
    

                                    }
                                

                        if(initialSize &gt; gdGameLayerList-&gt;size())
                        
                                    {
                                    index--;
    

                                    }
                                
index++;
    
}

SpecialAnimation::processStatsE();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt;&amp; gameLayerArray){

    bool result = false;;
    

        try {
            
    BasicArrayList* ShipGDGameLayerList = this-&gt;globals-&gt;ShipGDGameLayerList;;
    

                        if(ShipGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* ShipGDGameLayer = dynamic_cast&lt;GDGameLayer*&gt;(ShipGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Ship* Ship = dynamic_cast&lt;GD0GDObjectsFactory::Ship*&gt;(ShipGDGameLayer-&gt;gdObject);;
    

    BasicArrayList* BombGDGameLayerList = this-&gt;globals-&gt;BombGDGameLayerList;;
    

                        if(BombGDGameLayerList-&gt;size() == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    GDGameLayer* BombGDGameLayer25 = dynamic_cast&lt;GDGameLayer*&gt;(BombGDGameLayerList-&gt;get(int32_t(0)));;
    

    GD0GDObjectsFactory::Bomb* Bomb25 = dynamic_cast&lt;GD0GDObjectsFactory::Bomb*&gt;(BombGDGameLayer25-&gt;gdObject);;
    

                        if(BombGDGameLayer25-&gt;getCollidableInferface()-&gt;isCollision(BombGDGameLayer25, ShipGDGameLayer))
                        
                                    {
                                    
                        if(BombGDGameLayer25-&gt;isDestroyed())
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(JavaString::valueOf(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>) +JavaString::valueOf(" GD Collision not allowed is already destroyed"), this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;

                                    }
                                
gameLayerArray[7]= ShipGDGameLayer;
    
gameLayerArray[41]= BombGDGameLayer25;
    
result= true;
    

                                    }
                                

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return result;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node21198"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node21198"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node21198"/><xsl:text>;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
</xsl:text>
</xsl:template>

<xsl:template name="part375217">
<xsl:text>    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD0SPECIALANIMATIONCONDITIONGDNODES_CPP</xsl:text>
</xsl:template>

<xsl:template name="part375571">
<xsl:text>/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONCONDITIONGDNODES_H
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONCONDITIONGDNODES_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include &lt;vector&gt;
        
            #include &lt;cstdint&gt;
            #include &lt;memory&gt;
            #include &lt;string&gt;
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        






class GDConfig;
class GameGlobalsFactory;

class AnimationBehavior;
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
class GDExtensionGDNodes;


class GDRGameInputProcessor;





class GDGameLayer;


class GDNode;
class GDNodes;
class GDNodeUtil;

class BaseGDNodeStats;
class GDNodeStatsFactory;
class GDObject;


class GroupLayerManagerListener;
class GDObjectStrings;



class GameTickDisplayInfoSingleton;

class MotionGestureInput;
class TouchMotionGestureFactory;
class MotionGestureEvent;
class AllBinaryLayerManager;



class StringUtil;

class TouchScreenFactory;

class RectangleCollisionUtil;

class GameTickTimeDelayHelper;
class GameTickTimeDelayHelperFactory;




class NullUtil;
class ArrayUtil;
class GDBehaviorUtil;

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
#if !__has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h") &amp;&amp; __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#else
class GD1SpecialAnimationGDResources;
#endif
#if !__has_include("org/allbinary/game/canvas/GD1LayoutUtil.h") &amp;&amp; __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#else
class GD1LayoutUtil;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        //LayoutCondition name=Title
class GD1SpecialAnimationConditionGDNodes: public SpecialAnimation {

    private: static Object* instance;

    public: static GD1SpecialAnimationConditionGDNodes* getInstance();

    private: NullUtil* nullUtil;

    private: ArrayUtil* arrayUtil;

    private: StringUtil* stringUtil;

    private: const std::string EMPTY_STRING;

    private: TouchScreenFactory* touchScreenFactory;

    private: TouchMotionGestureFactory* touchMotionGestureFactory;

    private: RectangleCollisionUtil* rectangleCollisionUtil;

    private: SmallIntegerSingletonFactory* smallIntegerSingletonFactory;

    private: GroupLayerManagerListener* groupLayerManagerListener;

    private: GameGlobalsFactory* gameGlobalsFactory;

    private: GDNodes* gdNodes;

    private: GDObjectStrings* objectStrings;

    private: BaseGDNodeStats* gdNodeStatsFactory;

    private: GameTickTimeDelayHelper* gameTickTimeDelayHelper;

    private: GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;

    private: GDBehaviorUtil* gdBehaviorUtil;

    private: GDUtil* gdUtil;

    private: GDGameGlobals* gameGlobals;

    private: GDExtensionGDNodes* gdExtensionGDNodes;

    private: GD1SpecialAnimationGlobals* globals;

    private: GD1GDObjectsFactory* gdObjectsFactory;

    private: GD1SpecialAnimationImageResources* imageResources;

    private: GD1SpecialAnimationGDResources* resources;

private: GD1SpecialAnimationConditionGDNodes();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONCONDITIONGDNODES_H

        
        #if defined(JAVA_COMPLETE_TYPES) &amp;&amp; !defined(ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONCONDITIONGDNODES_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONCONDITIONGDNODES_H_COMPLETE
        





#if __has_include(&lt;org/allbinary/game/layout/GDConfig.h&gt;)
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;
#endif
#if __has_include(&lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;)
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/animation/AnimationBehavior.h&gt;)
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;
#endif
#if __has_include(&lt;org/allbinary/animation/special/SpecialAnimation.h&gt;)
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;)
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/input/GDRGameInputProcessor.h&gt;)
#include &lt;org/allbinary/game/input/GDRGameInputProcessor.h&gt;
#endif





#if __has_include(&lt;org/allbinary/game/layer/GDGameLayer.h&gt;)
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layout/GDNode.h&gt;)
#include &lt;org/allbinary/game/layout/GDNode.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodes.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeUtil.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;)
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;)
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObject.h&gt;)
#include &lt;org/allbinary/game/layout/GDObject.h&gt;
#endif


#if __has_include(&lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;)
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layout/GDObjectStrings.h&gt;)
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;
#endif



#if __has_include(&lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;)
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;
#endif
#if __has_include(&lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;)
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;
#endif
#if __has_include(&lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;)
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;
#endif



#if __has_include(&lt;org/allbinary/logic/string/StringUtil.h&gt;)
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;)
#include &lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;
#endif

#if __has_include(&lt;org/allbinary/math/RectangleCollisionUtil.h&gt;)
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;
#endif

#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;
#endif
#if __has_include(&lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;)
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;
#endif




#if __has_include(&lt;org/allbinary/logic/NullUtil.h&gt;)
#include &lt;org/allbinary/logic/NullUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/util/ArrayUtil.h&gt;)
#include &lt;org/allbinary/util/ArrayUtil.h&gt;
#endif
#if __has_include(&lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;)
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;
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
#if __has_include("org/allbinary/game/canvas/GD1GDObjectsFactory.h")
#include "org/allbinary/game/canvas/GD1GDObjectsFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationImageResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#endif

        #endif
//@@ABSOURCE@@
/*objectsGroupsAsString=,
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONCONDITIONGDNODES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONCONDITIONGDNODES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GD1SpecialAnimationConditionGDNodes.h"
        
#include &lt;org/allbinary/game/canvas/GD0SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/canvas/GD1SpecialAnimation.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/DemoCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartCanvas.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/BufferedGameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/GameCanvasPaintHelper.h&gt;
#include &lt;org/allbinary/input/motion/button/TouchButtonsPaintableComposite.h&gt;
#include &lt;org/allbinary/android/input/motion/AllAnalogControllerVisitor.h&gt;
#include &lt;org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h&gt;
#include &lt;org/allbinary/android/input/motion/SingleAnalogControllerVisitor.h&gt;
#include &lt;org/allbinary/canvas/RunnableCanvasRefreshHelper.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/NextUnremoveableProcessor.h&gt;
#include &lt;org/allbinary/game/ag/layer/hud/basic/SetAndRemoveProcessor.h&gt;
#include &lt;org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h&gt;
#include &lt;org/allbinary/game/configuration/event/GameFeatureEventHandler.h&gt;
#include &lt;org/allbinary/game/configuration/event/GameInitializedEventHandler.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/EndLevelIntermissionProcessor.h&gt;
</xsl:text>
</xsl:template>

<xsl:template name="part387645">
<xsl:text>#include &lt;org/allbinary/game/displayable/canvas/GameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/InitGameProcessor.h&gt;
#include &lt;org/allbinary/game/displayable/canvas/StartIntermissionProcessor.h&gt;
#include &lt;org/allbinary/game/init/GDGameStaticInitializerFactory.h&gt;
#include &lt;org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/event/PressGameKeyEventHandler.h&gt;
#include &lt;org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h&gt;
#include &lt;org/allbinary/game/input/mapping/event/InputMappingEventHandler.h&gt;
#include &lt;org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h&gt;
#include &lt;org/allbinary/game/layer/ScalableProcessor.h&gt;
#include &lt;org/allbinary/game/midlet/DemoGameMidletEventHandler.h&gt;
#include &lt;org/allbinary/game/midlet/GameMidletEventHandler.h&gt;
#include &lt;org/allbinary/game/terrain/TerrainEventHandler.h&gt;
#include &lt;org/allbinary/game/tracking/TrackingEventHandler.h&gt;
#include &lt;org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h&gt;
#include &lt;org/allbinary/graphics/displayable/event/LastDisplayChangeEventHandler.h&gt;
#include &lt;org/allbinary/graphics/displayable/screen/ScreenRepaintProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/FormPlayerGameInputProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/HorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/TempHorizontalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/form/VerticalFormProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformCameraPositionOpenGLProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformLightColorOpenGLProcessor.h&gt;
#include &lt;org/allbinary/graphics/opengles/shader/UniformLightPositionOpenGLProcessor.h&gt;
#include &lt;org/allbinary/input/DirectionalAnalogLocationInputProcessor.h&gt;
#include &lt;org/allbinary/input/event/VirtualKeyboardEventHandler.h&gt;
#include &lt;org/allbinary/input/gyro/GyroSensorUpdateProcessor.h&gt;
#include &lt;org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h&gt;
#include &lt;org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler.h&gt;
#include &lt;org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler.h&gt;
#include &lt;org/allbinary/layer/event/LayerManagerEventHandler.h&gt;
#include &lt;org/allbinary/layer/event/ScrollMapEventHandler.h&gt;
#include &lt;org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h&gt;
#include &lt;org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h&gt;
#include &lt;org/allbinary/midlet/MidletExitProcessor.h&gt;
#include &lt;org/allbinary/view/event/ViewPositionEventHandler.h&gt;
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

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
#include &lt;javax/microedition/lcdui/Canvas.h&gt;

      
#include &lt;javax/microedition/lcdui/Graphics.h&gt;

      
#include &lt;org/json/me/JSONArray.h&gt;

      
#include &lt;org/json/me/JSONObject.h&gt;

      
#include &lt;org/allbinary/AndroidUtil.h&gt;

      
#include &lt;org/allbinary/J2MEUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/GDConfig.h&gt;

      
#include &lt;org/allbinary/canvas/GameGlobalsFactory.h&gt;

      
#include &lt;org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.h&gt;

      
#include &lt;org/allbinary/animation/AnimationBehavior.h&gt;

      
#include &lt;org/allbinary/animation/special/SpecialAnimation.h&gt;

      
#include &lt;org/allbinary/game/canvas/GDExtensionGDNodes.h&gt;

      
#include &lt;org/allbinary/game/configuration/feature/Features.h&gt;

      
#include &lt;org/allbinary/game/configuration/persistance/JSONPersistance.h&gt;

      
#include &lt;org/allbinary/game/input/GDRGameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/score/HighScore.h&gt;

      
#include &lt;org/allbinary/game/score/HighScores.h&gt;

      
#include &lt;org/allbinary/game/input/GameInputProcessor.h&gt;

      
#include &lt;org/allbinary/game/input/InputFactory.h&gt;

      
#include &lt;org/allbinary/game/input/event/GameKeyEvent.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDCustomGameLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/GDGameLayerFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNode.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodes.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/special/TempGameLayerUtil.h&gt;

      
#include &lt;org/allbinary/game/layout/BaseGDNodeStats.h&gt;

      
#include &lt;org/allbinary/game/layout/GDNodeStatsFactory.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObject.h&gt;

      
#include &lt;org/allbinary/game/layer/AllBinaryGameLayerManager.h&gt;

      
#include &lt;org/allbinary/game/layer/CollidableCompositeLayer.h&gt;

      
#include &lt;org/allbinary/game/layer/identification/GroupLayerManagerListener.h&gt;

      
#include &lt;org/allbinary/game/layout/GDObjectStrings.h&gt;

      
#include &lt;org/allbinary/game/rand/MyRandomFactory.h&gt;

      
#include &lt;org/allbinary/graphics/GPoint.h&gt;

      
#include &lt;org/allbinary/graphics/Rectangle.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h&gt;

      
#include &lt;org/allbinary/graphics/displayable/screen/DisplayPointScalar.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/MotionGestureInput.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/TouchMotionGestureFactory.h&gt;

      
#include &lt;org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h&gt;

      
#include &lt;org/allbinary/layer/AllBinaryLayerManager.h&gt;

      
#include &lt;org/allbinary/string/CommonStrings.h&gt;

      
#include &lt;org/allbinary/string/CommonSeps.h&gt;

      
#include &lt;org/allbinary/logic/string/StringMaker.h&gt;

      
#include &lt;org/allbinary/logic/string/StringUtil.h&gt;

      
#include &lt;org/allbinary/logic/communication/log/LogUtil.h&gt;

      
#include &lt;org/allbinary/input/motion/button/TouchScreenFactory.h&gt;

      
#include &lt;org/allbinary/math/LayerDistanceUtil.h&gt;

      
#include &lt;org/allbinary/math/RectangleCollisionUtil.h&gt;

      
#include &lt;org/allbinary/thread/NullRunnable.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/time/GameTickTimeDelayHelperFactory.h&gt;

      
#include &lt;org/allbinary/time/TimeDelayHelper.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayList.h&gt;

      
#include &lt;org/allbinary/util/BasicArrayListD.h&gt;

      
#include &lt;org/allbinary/TsUtil.h&gt;

      
#include &lt;org/allbinary/logic/NullUtil.h&gt;

      
#include &lt;org/allbinary/util/ArrayUtil.h&gt;

      
#include &lt;org/allbinary/game/layer/behavior/GDBehaviorUtil.h&gt;

      
#include &lt;org/allbinary/game/physics/velocity/VelocityProperties.h&gt;

      
#include &lt;org/allbinary/logic/math/SmallIntegerSingletonFactory.h&gt;

      
#include &lt;org/allbinary/logic/system/os/GenericOperatingSystem.h&gt;

      
#include &lt;org/allbinary/logic/system/os/OperatingSystemFactory.h&gt;

      
#include &lt;org/allbinary/thread/ABRunnable.h&gt;

      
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
#if __has_include("org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h")
#include "org/allbinary/game/canvas/GD1SpecialAnimationGDResources.h"
#elif __has_include("GD1SpecialAnimationGDResources.h")
#include "GD1SpecialAnimationGDResources.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD1LayoutUtil.h")
#include "org/allbinary/game/canvas/GD1LayoutUtil.h"
#elif __has_include("GD1LayoutUtil.h")
#include "GD1LayoutUtil.h"
#endif
//LayoutCondition name=Title
decltype(GD1SpecialAnimationConditionGDNodes::instance) GD1SpecialAnimationConditionGDNodes::instance = NullUtil::getInstance()-&gt;NULL_OBJECT;

    auto GD1SpecialAnimationConditionGDNodes::getInstance() -&gt; GD1SpecialAnimationConditionGDNodes* { static std::unique_ptr&lt;GD1SpecialAnimationConditionGDNodes&gt; value(new GD1SpecialAnimationConditionGDNodes()); return value.get(); }


GD1SpecialAnimationConditionGDNodes::GD1SpecialAnimationConditionGDNodes() : SpecialAnimation(AnimationBehavior::getInstance()), nullUtil(NullUtil::getInstance()), arrayUtil(ArrayUtil::getInstance()), stringUtil(StringUtil::getInstance()), EMPTY_STRING(this-&gt;stringUtil-&gt;EMPTY_STRING), touchScreenFactory(TouchScreenFactory::getInstance()), touchMotionGestureFactory(TouchMotionGestureFactory::getInstance()), rectangleCollisionUtil(RectangleCollisionUtil::getInstance()), smallIntegerSingletonFactory(SmallIntegerSingletonFactory::getInstance()), groupLayerManagerListener(GroupLayerManagerListener::getInstance()), gameGlobalsFactory(GameGlobalsFactory::getInstance()), gdNodes(GDNodeUtil::getInstance()-&gt;getOrCreateInstance(1)), objectStrings(GDObjectStrings::getInstance()), gdNodeStatsFactory(GDNodeStatsFactory::getInstance()), gameTickTimeDelayHelper(GameTickTimeDelayHelperFactory::getInstance()), gameTickDisplayInfoSingleton(GameTickDisplayInfoSingleton::getInstance()), gdBehaviorUtil(GDBehaviorUtil::getInstance()), gdUtil(GDUtil::getInstance()), gameGlobals(GDGameGlobals::getInstance()), gdExtensionGDNodes(GDExtensionGDNodes::getInstance()), globals(GD1SpecialAnimationGlobals::getInstance()), gdObjectsFactory(GD1GDObjectsFactory::getInstance()), imageResources(GD1SpecialAnimationImageResources::getInstance()), resources(GD1SpecialAnimationGDResources::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    

        try {
            this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;START, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
</xsl:text>
</xsl:template>

<xsl:template name="part399825">
<xsl:text>    

    float scale = GD1LayoutUtil::getInstance()-&gt;scale;;
    

    int32_t scaleLayout = 1;;
    

    float scaleTouchButtons = GDConfig::getInstance()-&gt;getGameScale(1.0, 1.0, 1.0);;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node22255"/><xsl:text> = [&amp;]() {
    static thread_local GD1SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD1SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GameGlobalsFactory* gameGlobalsFactory = GameGlobalsFactory::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node22255"/><xsl:text> = "Condition nodeId=N87791 - </xsl:text><xsl:value-of select="$node22255"/><xsl:text> type=DepartScene parameters=,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    

                        if(this-&gt;gameGlobalsFactory-&gt;newCanvas)
                        
                                    {
                                    this-&gt;logUtil-&gt;putF(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node22255"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22255"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node22255"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node22392"/><xsl:text> = [&amp;]() {
    static thread_local GD1SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD1SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    TouchMotionGestureFactory* touchMotionGestureFactory = TouchMotionGestureFactory::getInstance();
    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD1SpecialAnimationGlobals* globals = GD1SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node22392"/><xsl:text> = "Condition nodeId=N87928 - </xsl:text><xsl:value-of select="$node22392"/><xsl:text> type=SourisBouton parameters=,Left,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22406"/><xsl:text>]-&gt;process();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    bool released = true;
                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    

                        if(motionGestureEvent-&gt;getMotionGesture() == this-&gt;touchMotionGestureFactory-&gt;RELEASED)
                        
                                    {
                                    this-&gt;released= true;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

                        if(motionGestureEvent-&gt;getMotionGesture() == this-&gt;touchMotionGestureFactory-&gt;PRESSED)
                        
                                    {
                                    this-&gt;released= false;
    

                                    }
                                

                        if(this-&gt;released)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22406"/><xsl:text>]-&gt;processMotion(motionGestureEvent, lastMotionGestureInput);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processReleased(){
this-&gt;processReleasedStats();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22406"/><xsl:text>]-&gt;processReleased();
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node22392"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22392"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node22392"/><xsl:text>;
    

    GDNode* NODE_</xsl:text><xsl:value-of select="$node22429"/><xsl:text> = [&amp;]() {
    static thread_local GD1SpecialAnimationConditionGDNodes* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    class Anonymous0 : public GDNode {
    public:
    using GDNode::GDNode;
    GD1SpecialAnimationConditionGDNodes* outer = anonymousOuter0;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD1SpecialAnimationGlobals* globals = GD1SpecialAnimationGlobals::getInstance();
    const std::string CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node22429"/><xsl:text> = "Condition nodeId=N87965 - </xsl:text><xsl:value-of select="$node22429"/><xsl:text> type=AnyKeyPressed parameters=,";
                //@Throws(Exception.constructor)
            
    public: bool process(){
SpecialAnimation::processStats();
    
this-&gt;logUtil-&gt;putF(this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS);
    
this-&gt;globals-&gt;anyKeyProcessorArray[0]= [&amp;]() {
    static thread_local Anonymous0* anonymousOuter1 = nullptr;
    anonymousOuter1 = this;
    class Anonymous1 : public GDRGameInputProcessor {
    public:
    using GDRGameInputProcessor::GDRGameInputProcessor;
    Anonymous0* outer = anonymousOuter1;

    GDUtil* gdUtil = GDUtil::getInstance();
    GDGameGlobals* gameGlobals = GDGameGlobals::getInstance();
    GD1SpecialAnimationGlobals* globals = GD1SpecialAnimationGlobals::getInstance();
                //@Throws(Exception.constructor)
            
    public: void process(AllBinaryLayerManager* allbinaryLayerManager, int32_t keyAsInteger){
this-&gt;releasedGameInputProcessor-&gt;process(allbinaryLayerManager, keyAsInteger);
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22440"/><xsl:text>]-&gt;process();
</xsl:text>
</xsl:template>

<xsl:template name="part411950">
<xsl:text>    
}

                //@Throws(Exception.constructor)
            
    public: void processReleased(AllBinaryLayerManager* allbinaryLayerManager, int32_t keyAsInteger){
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22440"/><xsl:text>]-&gt;processReleased();
    
this-&gt;releasedGameInputProcessor-&gt;processReleased(allbinaryLayerManager, keyAsInteger);
    
}

    };
    return new Anonymous1();
}();
    
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>]= new GDNode(</xsl:text><xsl:value-of select="$node22429"/><xsl:text>);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

                //@Throws(Exception.constructor)
            
    public: bool processMotion(MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput){
SpecialAnimation::processMotionStats(motionGestureEvent);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;
}

                //@Throws(Exception.constructor)
            
    public: bool processGD(std::vector&lt;GDGameLayer*&gt; gameLayerArray){
SpecialAnimation::processGDStats(gameLayerArray);
    

        try {
            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this-&gt;process();;

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION_LABEL +this-&gt;CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>, this, this-&gt;commonStrings-&gt;PROCESS, &amp;e);
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;
}

    public: void processGDGameLayer(GDGameLayer* gameLayer, int32_t x, int32_t y){

    GDObject* gdObject = gameLayer-&gt;gdObject;;
    
this-&gt;processGDObject(gdObject, x, y);
    
}

    public: void processGDObject(GDObject* gdObject, int32_t x, int32_t y){



                            throw RuntimeException();
                    
}

    };
    return new Anonymous0(</xsl:text><xsl:value-of select="$node22429"/><xsl:text>);
}();;
    

                        if(this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>] != 
                                    nullptr
                                )
                        
                                    {
                                    


                            throw RuntimeException("</xsl:text><xsl:value-of select="$node22429"/><xsl:text>");
                    

                                    }
                                
this-&gt;gameGlobals-&gt;nodeArray[this-&gt;gameGlobals-&gt;NODE_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>]= NODE_</xsl:text><xsl:value-of select="$node22429"/><xsl:text>;
    
this-&gt;logUtil-&gt;putF(this-&gt;commonStrings-&gt;END, this, this-&gt;commonStrings-&gt;CONSTRUCTOR);
    

                //: 
} catch(Exception&amp; e) 
            {
this-&gt;logUtil-&gt;put(this-&gt;commonStrings-&gt;EXCEPTION, this, this-&gt;commonStrings-&gt;CONSTRUCTOR, &amp;e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GD1SPECIALANIMATIONCONDITIONGDNODES_CPP</xsl:text>
</xsl:template>
</xsl:stylesheet>
