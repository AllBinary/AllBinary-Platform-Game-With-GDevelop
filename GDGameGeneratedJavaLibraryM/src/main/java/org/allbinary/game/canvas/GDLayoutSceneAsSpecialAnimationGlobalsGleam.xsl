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
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GD0SpecialAnimationGlobals

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "EMPTY_STRING", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "groupFactory", jr.call_static("GroupFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "gdNodeUtil", jr.call_static("GDNodeUtil", "getInstance_0", []))
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "PROCESS_RELEASE", jr.JStr("processReleased"))
    jr.set_field(this, "highscoreSubmissionComplete", jr.JBool(False))
    jr.set_field(this, "LandscapeBasesGDNode", jr.get_field(jr.get_field(this, "gdNodeUtil"), "NULL_GDNODE"))
    jr.set_field(this, "PortraitBasesGDNode", jr.get_field(jr.get_field(this, "gdNodeUtil"), "NULL_GDNODE"))
    jr.set_field(this, "graphics", jr.new("Graphics", []))
    jr.set_field(this, "ENEMY_OBJECT_GROUPS_NAME", jr.JStr("Enemy"))
    jr.set_field(this, "EnemyGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "ENEMY_OBJECT_GROUPS_NAME")]))
    jr.set_field(this, "EnemyGDGameLayerListOfList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "EnemyGDGameLayerRemoveListOfList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "EnemyCacheGDGameLayerListOfList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "EnemyGDConditionWithGroupActionsList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Invader1GDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Invader1RemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Invader1RectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "INVADER", jr.JStr("Invader"))
    jr.set_field(this, "Invader2GDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Invader2RemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Invader2RectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Invader3GDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Invader3RemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Invader3RectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ShipGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ShipRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ShipRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "SHIP", jr.JStr("Ship"))
    jr.set_field(this, "BackgroundGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BackgroundRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BackgroundRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BulletGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BulletRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BulletRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "LeftGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "LeftRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "LeftRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "RightGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "RightRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "RightRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "FireGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "FireRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "FireRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ScoreTEXTGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ScoreTEXTRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ScoreTEXTRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ScoreNUMGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ScoreNUMRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ScoreNUMRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "UFOGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "UFORemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "UFORectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BombGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BombRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BombRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "CountGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "CountRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "CountRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BombTextNUMGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BombTextNUMRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BombTextNUMRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BaseGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BaseRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BaseRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "ShipGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BackgroundGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "LeftGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "RightGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "FireGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "ScoreTEXTGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "ScoreNUMGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "CountGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BombTextNUMGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BaseGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "destroyOutsideBehavior", jr.new("DestroyOutsideBehavior", []))
    jr.set_field(this, "Invader1CacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Invader2CacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Invader3CacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "ShipCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BackgroundCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BulletCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "LeftCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "RightCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "FireCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "ScoreTEXTCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "ScoreNUMCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "UFOCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BombCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "CountCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BombTextNUMCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BaseCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "INVADER1_OBJECT_NAME", jr.JStr("Invader1"))
    jr.set_field(this, "INVADER2_OBJECT_NAME", jr.JStr("Invader2"))
    jr.set_field(this, "INVADER3_OBJECT_NAME", jr.JStr("Invader3"))
    jr.set_field(this, "SHIP_OBJECT_NAME", jr.JStr("Ship"))
    jr.set_field(this, "BACKGROUND_OBJECT_NAME", jr.JStr("Background"))
    jr.set_field(this, "BULLET_OBJECT_NAME", jr.JStr("Bullet"))
    jr.set_field(this, "LEFT_OBJECT_NAME", jr.JStr("Left"))
    jr.set_field(this, "RIGHT_OBJECT_NAME", jr.JStr("Right"))
    jr.set_field(this, "FIRE_OBJECT_NAME", jr.JStr("Fire"))
    jr.set_field(this, "SCORETEXT_OBJECT_NAME", jr.JStr("ScoreTEXT"))
    jr.set_field(this, "SCORENUM_OBJECT_NAME", jr.JStr("ScoreNUM"))
    jr.set_field(this, "UFO_OBJECT_NAME", jr.JStr("UFO"))
    jr.set_field(this, "BOMB_OBJECT_NAME", jr.JStr("Bomb"))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    jr.set_field(this, "COUNT_OBJECT_NAME", jr.JStr("Count"))
    jr.set_field(this, "BOMBTEXTNUM_OBJECT_NAME", jr.JStr("BombTextNUM"))
    jr.set_field(this, "BASE_OBJECT_NAME", jr.JStr("Base"))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "SPRITE", jr.get_field(jr.get_field(this, "gameGlobals"), "SPRITE"))
    jr.set_field(this, "TEXTOBJECT__TEXT", jr.get_field(jr.get_field(this, "gameGlobals"), "TEXTOBJECT__TEXT"))
    jr.set_field(this, "enemyDirection", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "enemyCount", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "delayNominator", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "enemyRow", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "invader1Count", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "invader2Count", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "invader3Count", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "UFOTime", jr.as_j(jr.JLong(0)))
    jr.set_field(this, "bombCount", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "randomValue", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "BOMB_MAX", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "bombFrequency", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "InvaderTimerTimeDelayHelper", jr.new("TimeDelayHelper", [jr.to_i(jr.div(jr.mul(jr.JInt(1000), jr.call(jr.get_field(this, "gdUtil"), "Variable_1", [jr.get_field(this, "delayNominator")])), jr.call(jr.get_field(this, "gdUtil"), "GlobalVariable_1", [jr.get_field(jr.get_field(this, "gameGlobals"), "defaultDenominator")])))]))
    jr.set_field(this, "mouseButtonGDNode_19564", jr.get_field(jr.get_field(this, "gdNodeUtil"), "NULL_GDNODE"))
    jr.set_field(this, "UFOTimerTimeDelayHelper", jr.new("TimeDelayHelper", [jr.mul(jr.JInt(1000), jr.JInt(15))]))
    jr.set_field(this, "eventListenerInterfaceLastPoint", jr.get_static("GDMotionGestureEventListener", "NULL_GD_MOTION_GESTURE_EVENT_LISTENER"))
    jr.set_field(this, "lastPointGDNode", jr.get_field(jr.get_field(this, "gdNodeUtil"), "NULL_GDNODE"))
    jr.set_field(this, "inUseMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "processingMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "motionEventListOfList", jr.array_of("L", [jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", [])]))
    jr.set_field(this, "inUseScrollingMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "processingScrollingMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "scrollingMotionEventListOfList", jr.array_of("L", [jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", [])]))
    jr.set_field(this, "lastMotionGestureInput", jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "NO_MOTION"))
    jr.set_field(this, "lastScrollingMotionGestureInput", jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "NO_MOTION"))
    jr.set_field(this, "Invader1GDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Invader2GDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Invader3GDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "ShipGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BackgroundGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BulletGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "LeftGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "RightGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "FireGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "ScoreTEXTGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "ScoreNUMGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "UFOGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BombGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "CountGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BombTextNUMGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BaseGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0SpecialAnimationGlobals", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0SpecialAnimationGlobals", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0SpecialAnimationGlobals", "instance", jr.new("GD0SpecialAnimationGlobals", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0SpecialAnimationGlobals", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD0SpecialAnimationGlobals", "instance")
}

fn c1_m137__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.set_field(this, "enemyDirection", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "enemyCount", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "delayNominator", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "enemyRow", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "invader1Count", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "invader2Count", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "invader3Count", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "UFOTime", jr.as_j(jr.JLong(0)))
        jr.set_field(this, "bombCount", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "randomValue", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "BOMB_MAX", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "bombFrequency", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_m185__layermanagereventlistenerremove(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_interface] = jargs
        case jr.truth(jr.call(jr.get_field(this, "Invader1GDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "Invader1GDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "Invader1CacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "Invader1CacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "Invader2GDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "Invader2GDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "Invader2CacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "Invader2CacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "Invader3GDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "Invader3GDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "Invader3CacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "Invader3CacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "ShipGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "ShipGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "ShipCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "ShipCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "BackgroundGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "BackgroundGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "BackgroundCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "BackgroundCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "BulletGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "BulletGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            case jr.truth(jr.not(jr.call(jr.get_field(this, "BulletCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "BulletCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "LeftGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "LeftGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "LeftCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "LeftCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "RightGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "RightGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "RightCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "RightCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "FireGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "FireGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "FireCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "FireCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "UFOGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "UFOGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "UFOCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "UFOCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "BombGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "BombGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "BombCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "BombCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
        case jr.truth(jr.call(jr.get_field(this, "BaseGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "BaseGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "BaseCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "BaseCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
    jr.JNull
}

fn c1_jinit184(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDSceneGlobals", this, [])
    c1_jfields(this)
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.JFloat(1.0))
        jr.set_field(this, "Invader1GroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "INVADER1_OBJECT_NAME")]))
        jr.set_field(this, "Invader2GroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "INVADER2_OBJECT_NAME")]))
        jr.set_field(this, "Invader3GroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "INVADER3_OBJECT_NAME")]))
        jr.set_field(this, "ShipGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "SHIP_OBJECT_NAME")]))
        jr.set_field(this, "BackgroundGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "BACKGROUND_OBJECT_NAME")]))
        jr.set_field(this, "BulletGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "BULLET_OBJECT_NAME")]))
        jr.set_field(this, "LeftGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "LEFT_OBJECT_NAME")]))
        jr.set_field(this, "RightGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "RIGHT_OBJECT_NAME")]))
        jr.set_field(this, "FireGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "FIRE_OBJECT_NAME")]))
        jr.set_field(this, "ScoreTEXTGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "SCORETEXT_OBJECT_NAME")]))
        jr.set_field(this, "ScoreNUMGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "SCORENUM_OBJECT_NAME")]))
        jr.set_field(this, "UFOGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "UFO_OBJECT_NAME")]))
        jr.set_field(this, "BombGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "BOMB_OBJECT_NAME")]))
        jr.set_field(this, "CountGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "COUNT_OBJECT_NAME")]))
        jr.set_field(this, "BombTextNUMGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "BOMBTEXTNUM_OBJECT_NAME")]))
        jr.set_field(this, "BaseGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "BASE_OBJECT_NAME")]))
        jr.call(jr.get_field(this, "EnemyGDGameLayerListOfList"), "add_1", [jr.get_field(this, "Invader1GDGameLayerList")])
        jr.call(jr.get_field(this, "EnemyGDGameLayerRemoveListOfList"), "add_1", [jr.get_field(this, "Invader1RemoveList")])
        jr.call(jr.get_field(this, "EnemyCacheGDGameLayerListOfList"), "add_1", [jr.get_field(this, "Invader1CacheGDGameLayerList")])
        jr.call(jr.get_field(this, "EnemyGDGameLayerListOfList"), "add_1", [jr.get_field(this, "Invader2GDGameLayerList")])
        jr.call(jr.get_field(this, "EnemyGDGameLayerRemoveListOfList"), "add_1", [jr.get_field(this, "Invader2RemoveList")])
        jr.call(jr.get_field(this, "EnemyCacheGDGameLayerListOfList"), "add_1", [jr.get_field(this, "Invader2CacheGDGameLayerList")])
        jr.call(jr.get_field(this, "EnemyGDGameLayerListOfList"), "add_1", [jr.get_field(this, "Invader3GDGameLayerList")])
        jr.call(jr.get_field(this, "EnemyGDGameLayerRemoveListOfList"), "add_1", [jr.get_field(this, "Invader3RemoveList")])
        jr.call(jr.get_field(this, "EnemyCacheGDGameLayerListOfList"), "add_1", [jr.get_field(this, "Invader3CacheGDGameLayerList")])
        let l_layer_manager_event_handler = jr.call_static("LayerManagerEventHandler", "getInstance_0", [])
        Nil
        jr.set_field(this, "layerManagerEventListener", jr.new_with("GD0SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener", this, [], [this]))
        jr.call(l_layer_manager_event_handler, "addListener_1", [jr.get_field(this, "layerManagerEventListener")])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationGlobals",
        "org.allbinary.game.canvas.GD0SpecialAnimationGlobals",
        "GDSceneGlobals",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("EMPTY_STRING", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("groupFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("pointFactory", jr.JNull), #("gdNodeUtil", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("PROCESS_RELEASE", jr.JNull), #("highscoreSubmissionComplete", jr.JBool(False)), #("LandscapeBasesGDNode", jr.JNull), #("PortraitBasesGDNode", jr.JNull), #("graphics", jr.JNull), #("ENEMY_OBJECT_GROUPS_NAME", jr.JNull), #("EnemyGroupInterface", jr.JNull), #("EnemyGDGameLayerListOfList", jr.JNull), #("EnemyGDGameLayerRemoveListOfList", jr.JNull), #("EnemyCacheGDGameLayerListOfList", jr.JNull), #("EnemyGDConditionWithGroupActionsList", jr.JNull), #("Invader1GDGameLayerList", jr.JNull), #("Invader1RemoveList", jr.JNull), #("Invader1RectangleList", jr.JNull), #("INVADER", jr.JNull), #("Invader2GDGameLayerList", jr.JNull), #("Invader2RemoveList", jr.JNull), #("Invader2RectangleList", jr.JNull), #("Invader3GDGameLayerList", jr.JNull), #("Invader3RemoveList", jr.JNull), #("Invader3RectangleList", jr.JNull), #("ShipGDGameLayerList", jr.JNull), #("ShipRemoveList", jr.JNull), #("ShipRectangleList", jr.JNull), #("SHIP", jr.JNull), #("BackgroundGDGameLayerList", jr.JNull), #("BackgroundRemoveList", jr.JNull), #("BackgroundRectangleList", jr.JNull), #("BulletGDGameLayerList", jr.JNull), #("BulletRemoveList", jr.JNull), #("BulletRectangleList", jr.JNull), #("LeftGDGameLayerList", jr.JNull), #("LeftRemoveList", jr.JNull), #("LeftRectangleList", jr.JNull), #("RightGDGameLayerList", jr.JNull), #("RightRemoveList", jr.JNull), #("RightRectangleList", jr.JNull), #("FireGDGameLayerList", jr.JNull), #("FireRemoveList", jr.JNull), #("FireRectangleList", jr.JNull), #("ScoreTEXTGDGameLayerList", jr.JNull), #("ScoreTEXTRemoveList", jr.JNull), #("ScoreTEXTRectangleList", jr.JNull), #("ScoreNUMGDGameLayerList", jr.JNull), #("ScoreNUMRemoveList", jr.JNull), #("ScoreNUMRectangleList", jr.JNull), #("UFOGDGameLayerList", jr.JNull), #("UFORemoveList", jr.JNull), #("UFORectangleList", jr.JNull), #("BombGDGameLayerList", jr.JNull), #("BombRemoveList", jr.JNull), #("BombRectangleList", jr.JNull), #("CountGDGameLayerList", jr.JNull), #("CountRemoveList", jr.JNull), #("CountRectangleList", jr.JNull), #("BombTextNUMGDGameLayerList", jr.JNull), #("BombTextNUMRemoveList", jr.JNull), #("BombTextNUMRectangleList", jr.JNull), #("BaseGDGameLayerList", jr.JNull), #("BaseRemoveList", jr.JNull), #("BaseRectangleList", jr.JNull), #("ShipGDInstanceGDGameLayerList", jr.JNull), #("BackgroundGDInstanceGDGameLayerList", jr.JNull), #("LeftGDInstanceGDGameLayerList", jr.JNull), #("RightGDInstanceGDGameLayerList", jr.JNull), #("FireGDInstanceGDGameLayerList", jr.JNull), #("ScoreTEXTGDInstanceGDGameLayerList", jr.JNull), #("ScoreNUMGDInstanceGDGameLayerList", jr.JNull), #("CountGDInstanceGDGameLayerList", jr.JNull), #("BombTextNUMGDInstanceGDGameLayerList", jr.JNull), #("BaseGDInstanceGDGameLayerList", jr.JNull), #("destroyOutsideBehavior", jr.JNull), #("Invader1CacheGDGameLayerList", jr.JNull), #("Invader2CacheGDGameLayerList", jr.JNull), #("Invader3CacheGDGameLayerList", jr.JNull), #("ShipCacheGDGameLayerList", jr.JNull), #("BackgroundCacheGDGameLayerList", jr.JNull), #("BulletCacheGDGameLayerList", jr.JNull), #("LeftCacheGDGameLayerList", jr.JNull), #("RightCacheGDGameLayerList", jr.JNull), #("FireCacheGDGameLayerList", jr.JNull), #("ScoreTEXTCacheGDGameLayerList", jr.JNull), #("ScoreNUMCacheGDGameLayerList", jr.JNull), #("UFOCacheGDGameLayerList", jr.JNull), #("BombCacheGDGameLayerList", jr.JNull), #("CountCacheGDGameLayerList", jr.JNull), #("BombTextNUMCacheGDGameLayerList", jr.JNull), #("BaseCacheGDGameLayerList", jr.JNull), #("INVADER1_OBJECT_NAME", jr.JNull), #("INVADER2_OBJECT_NAME", jr.JNull), #("INVADER3_OBJECT_NAME", jr.JNull), #("SHIP_OBJECT_NAME", jr.JNull), #("BACKGROUND_OBJECT_NAME", jr.JNull), #("BULLET_OBJECT_NAME", jr.JNull), #("LEFT_OBJECT_NAME", jr.JNull), #("RIGHT_OBJECT_NAME", jr.JNull), #("FIRE_OBJECT_NAME", jr.JNull), #("SCORETEXT_OBJECT_NAME", jr.JNull), #("SCORENUM_OBJECT_NAME", jr.JNull), #("UFO_OBJECT_NAME", jr.JNull), #("BOMB_OBJECT_NAME", jr.JNull), #("COUNT_OBJECT_NAME", jr.JNull), #("BOMBTEXTNUM_OBJECT_NAME", jr.JNull), #("BASE_OBJECT_NAME", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("SPRITE", jr.JNull), #("TEXTOBJECT__TEXT", jr.JNull), #("enemyDirection", jr.JInt(0)), #("enemyCount", jr.JInt(0)), #("delayNominator", jr.JInt(0)), #("enemyRow", jr.JInt(0)), #("invader1Count", jr.JInt(0)), #("invader2Count", jr.JInt(0)), #("invader3Count", jr.JInt(0)), #("UFOTime", jr.JLong(0)), #("bombCount", jr.JInt(0)), #("randomValue", jr.JInt(0)), #("BOMB_MAX", jr.JInt(0)), #("bombFrequency", jr.JInt(0)), #("InvaderTimerTimeDelayHelper", jr.JNull), #("mouseButtonGDNode_19564", jr.JNull), #("UFOTimerTimeDelayHelper", jr.JNull), #("eventListenerInterfaceLastPoint", jr.JNull), #("lastPointGDNode", jr.JNull), #("inUseMotionEventListIndex", jr.JInt(0)), #("processingMotionEventListIndex", jr.JInt(0)), #("motionEventListOfList", jr.JNull), #("inUseScrollingMotionEventListIndex", jr.JInt(0)), #("processingScrollingMotionEventListIndex", jr.JInt(0)), #("scrollingMotionEventListOfList", jr.JNull), #("lastMotionGestureInput", jr.JNull), #("lastScrollingMotionGestureInput", jr.JNull), #("Invader1GroupInterface", jr.JNull), #("Invader2GroupInterface", jr.JNull), #("Invader3GroupInterface", jr.JNull), #("ShipGroupInterface", jr.JNull), #("BackgroundGroupInterface", jr.JNull), #("BulletGroupInterface", jr.JNull), #("LeftGroupInterface", jr.JNull), #("RightGroupInterface", jr.JNull), #("FireGroupInterface", jr.JNull), #("ScoreTEXTGroupInterface", jr.JNull), #("ScoreNUMGroupInterface", jr.JNull), #("UFOGroupInterface", jr.JNull), #("BombGroupInterface", jr.JNull), #("CountGroupInterface", jr.JNull), #("BombTextNUMGroupInterface", jr.JNull), #("BaseGroupInterface", jr.JNull), #("Invader1GDGameLayerDestroyedList", jr.JNull), #("Invader2GDGameLayerDestroyedList", jr.JNull), #("Invader3GDGameLayerDestroyedList", jr.JNull), #("ShipGDGameLayerDestroyedList", jr.JNull), #("BackgroundGDGameLayerDestroyedList", jr.JNull), #("BulletGDGameLayerDestroyedList", jr.JNull), #("LeftGDGameLayerDestroyedList", jr.JNull), #("RightGDGameLayerDestroyedList", jr.JNull), #("FireGDGameLayerDestroyedList", jr.JNull), #("ScoreTEXTGDGameLayerDestroyedList", jr.JNull), #("ScoreNUMGDGameLayerDestroyedList", jr.JNull), #("UFOGDGameLayerDestroyedList", jr.JNull), #("BombGDGameLayerDestroyedList", jr.JNull), #("CountGDGameLayerDestroyedList", jr.JNull), #("BombTextNUMGDGameLayerDestroyedList", jr.JNull), #("BaseGDGameLayerDestroyedList", jr.JNull), #("layerManagerEventListener", jr.JNull)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("reset_0", [], False, c1_m137__reset), 
            jr.Method("layerManagerEventListenerRemove_1", ["AllBinaryLayer"], False, c1_m185__layermanagereventlistenerremove), 
            jr.Method("jinit_0", [], False, c1_jinit184)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m3__ondeletelayermanagerevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_manager_event] = jargs
                let l_layer_interface = jr.call(l_layer_manager_event, "getLayerInterface_0", [])
                jr.call(jr.get_field(this, "gdGameGlobals"), "layerManagerEventListenerRemove_1", [l_layer_interface])
    jr.JNull
}

fn c2_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_globals] = jargs
    jr.super_init("LayerManagerEventListener", this, [])
    c2_jfields(this)
                jr.set_field(this, "gdGameGlobals", l_gd_game_globals)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener",
        "org.allbinary.game.canvas.GD0SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener",
        "LayerManagerEventListener",
        [],
        False,
        [#("jouter", jr.JNull), #("gdGameGlobals", jr.JNull)],
        [],
        [
            jr.Method("onDeleteLayerManagerEvent_1", ["LayerManagerEvent"], False, c2_m3__ondeletelayermanagerevent), 
            jr.Method("jinit_1", ["GD0SpecialAnimationGlobals"], False, c2_jinit2)],
        c2_jfields,
        c2_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GD1SpecialAnimationGlobals

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "EMPTY_STRING", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "groupFactory", jr.call_static("GroupFactory", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "gdNodeUtil", jr.call_static("GDNodeUtil", "getInstance_0", []))
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.set_field(this, "PROCESS_RELEASE", jr.JStr("processReleased"))
    jr.set_field(this, "highscoreSubmissionComplete", jr.JBool(False))
    jr.set_field(this, "graphics", jr.new("Graphics", []))
    jr.set_field(this, "BackgroundGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BackgroundRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BackgroundRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "TitleGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "TitleRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "TitleRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1GDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1RemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1RectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction2GDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction2RemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction2RectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1bGDGameLayerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1bRemoveList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Instruction1bRectangleList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "BackgroundGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "TitleGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1GDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction2GDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1bGDInstanceGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BackgroundCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "TitleCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1CacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction2CacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1bCacheGDGameLayerList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "BACKGROUND_OBJECT_NAME", jr.JStr("Background"))
    jr.set_field(this, "TITLE_OBJECT_NAME", jr.JStr("Title"))
    jr.set_field(this, "INSTRUCTION1_OBJECT_NAME", jr.JStr("Instruction1"))
    jr.set_field(this, "INSTRUCTION2_OBJECT_NAME", jr.JStr("Instruction2"))
    jr.set_field(this, "INSTRUCTION1B_OBJECT_NAME", jr.JStr("Instruction1b"))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "SPRITE", jr.get_field(jr.get_field(this, "gameGlobals"), "SPRITE"))
    jr.set_field(this, "TEXTOBJECT__TEXT", jr.get_field(jr.get_field(this, "gameGlobals"), "TEXTOBJECT__TEXT"))
    jr.set_field(this, "mouseButtonGDNode_22392", jr.get_field(jr.get_field(this, "gdNodeUtil"), "NULL_GDNODE"))
    jr.set_field(this, "eventListenerInterfaceLastPoint", jr.get_static("GDMotionGestureEventListener", "NULL_GD_MOTION_GESTURE_EVENT_LISTENER"))
    jr.set_field(this, "lastPointGDNode", jr.get_field(jr.get_field(this, "gdNodeUtil"), "NULL_GDNODE"))
    jr.set_field(this, "inUseMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "processingMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "motionEventListOfList", jr.array_of("L", [jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", [])]))
    jr.set_field(this, "inUseScrollingMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "processingScrollingMotionEventListIndex", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "scrollingMotionEventListOfList", jr.array_of("L", [jr.new("BasicArrayListD", []), jr.new("BasicArrayListD", [])]))
    jr.set_field(this, "lastMotionGestureInput", jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "NO_MOTION"))
    jr.set_field(this, "lastScrollingMotionGestureInput", jr.get_field(jr.get_field(this, "touchMotionGestureFactory"), "NO_MOTION"))
    jr.set_field(this, "BackgroundGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "TitleGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1GDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction2GDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.set_field(this, "Instruction1bGDGameLayerDestroyedList", jr.new("BasicArrayList", [jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1SpecialAnimationGlobals", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationGlobals", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1SpecialAnimationGlobals", "instance", jr.new("GD1SpecialAnimationGlobals", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1SpecialAnimationGlobals", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD1SpecialAnimationGlobals", "instance")
}

fn c1_m54__reset(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.JNull
}

fn c1_m78__layermanagereventlistenerremove(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_interface] = jargs
        case jr.truth(jr.call(jr.get_field(this, "BackgroundGDGameLayerDestroyedList"), "contains_1", [l_layer_interface])) {
            True -&gt; {
            jr.call(jr.get_field(this, "BackgroundGDGameLayerDestroyedList"), "remove_1", [l_layer_interface])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "BackgroundCacheGDGameLayerList"), "contains_1", [l_layer_interface]))) {
                True -&gt; {
                jr.call(jr.get_field(this, "BackgroundCacheGDGameLayerList"), "add_1", [l_layer_interface])
                Nil
            }
                False -&gt; {
                Nil
            }
            }
            Nil
        }
            False -&gt; Nil
        }
    jr.JNull
}

fn c1_jinit77(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDSceneGlobals", this, [])
    c1_jfields(this)
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
        jr.set_field(this, "BackgroundGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "BACKGROUND_OBJECT_NAME")]))
        jr.set_field(this, "TitleGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "TITLE_OBJECT_NAME")]))
        jr.set_field(this, "Instruction1GroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "INSTRUCTION1_OBJECT_NAME")]))
        jr.set_field(this, "Instruction2GroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "INSTRUCTION2_OBJECT_NAME")]))
        jr.set_field(this, "Instruction1bGroupInterface", jr.call(jr.get_field(this, "groupFactory"), "getNextGroupByName_1", [jr.get_field(this, "INSTRUCTION1B_OBJECT_NAME")]))
        let l_layer_manager_event_handler = jr.call_static("LayerManagerEventHandler", "getInstance_0", [])
        Nil
        jr.set_field(this, "layerManagerEventListener", jr.new_with("GD1SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener", this, [], [this]))
        jr.call(l_layer_manager_event_handler, "addListener_1", [jr.get_field(this, "layerManagerEventListener")])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationGlobals",
        "org.allbinary.game.canvas.GD1SpecialAnimationGlobals",
        "GDSceneGlobals",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("EMPTY_STRING", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("groupFactory", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("pointFactory", jr.JNull), #("gdNodeUtil", jr.JNull), #("touchMotionGestureFactory", jr.JNull), #("PROCESS_RELEASE", jr.JNull), #("highscoreSubmissionComplete", jr.JBool(False)), #("graphics", jr.JNull), #("BackgroundGDGameLayerList", jr.JNull), #("BackgroundRemoveList", jr.JNull), #("BackgroundRectangleList", jr.JNull), #("TitleGDGameLayerList", jr.JNull), #("TitleRemoveList", jr.JNull), #("TitleRectangleList", jr.JNull), #("Instruction1GDGameLayerList", jr.JNull), #("Instruction1RemoveList", jr.JNull), #("Instruction1RectangleList", jr.JNull), #("Instruction2GDGameLayerList", jr.JNull), #("Instruction2RemoveList", jr.JNull), #("Instruction2RectangleList", jr.JNull), #("Instruction1bGDGameLayerList", jr.JNull), #("Instruction1bRemoveList", jr.JNull), #("Instruction1bRectangleList", jr.JNull), #("BackgroundGDInstanceGDGameLayerList", jr.JNull), #("TitleGDInstanceGDGameLayerList", jr.JNull), #("Instruction1GDInstanceGDGameLayerList", jr.JNull), #("Instruction2GDInstanceGDGameLayerList", jr.JNull), #("Instruction1bGDInstanceGDGameLayerList", jr.JNull), #("BackgroundCacheGDGameLayerList", jr.JNull), #("TitleCacheGDGameLayerList", jr.JNull), #("Instruction1CacheGDGameLayerList", jr.JNull), #("Instruction2CacheGDGameLayerList", jr.JNull), #("Instruction1bCacheGDGameLayerList", jr.JNull), #("BACKGROUND_OBJECT_NAME", jr.JNull), #("TITLE_OBJECT_NAME", jr.JNull), #("INSTRUCTION1_OBJECT_NAME", jr.JNull), #("INSTRUCTION2_OBJECT_NAME", jr.JNull), #("INSTRUCTION1B_OBJECT_NAME", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("SPRITE", jr.JNull), #("TEXTOBJECT__TEXT", jr.JNull), #("mouseButtonGDNode_22392", jr.JNull), #("eventListenerInterfaceLastPoint", jr.JNull), #("lastPointGDNode", jr.JNull), #("inUseMotionEventListIndex", jr.JInt(0)), #("processingMotionEventListIndex", jr.JInt(0)), #("motionEventListOfList", jr.JNull), #("inUseScrollingMotionEventListIndex", jr.JInt(0)), #("processingScrollingMotionEventListIndex", jr.JInt(0)), #("scrollingMotionEventListOfList", jr.JNull), #("lastMotionGestureInput", jr.JNull), #("lastScrollingMotionGestureInput", jr.JNull), #("BackgroundGroupInterface", jr.JNull), #("TitleGroupInterface", jr.JNull), #("Instruction1GroupInterface", jr.JNull), #("Instruction2GroupInterface", jr.JNull), #("Instruction1bGroupInterface", jr.JNull), #("BackgroundGDGameLayerDestroyedList", jr.JNull), #("TitleGDGameLayerDestroyedList", jr.JNull), #("Instruction1GDGameLayerDestroyedList", jr.JNull), #("Instruction2GDGameLayerDestroyedList", jr.JNull), #("Instruction1bGDGameLayerDestroyedList", jr.JNull), #("layerManagerEventListener", jr.JNull)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("reset_0", [], False, c1_m54__reset), 
            jr.Method("layerManagerEventListenerRemove_1", ["AllBinaryLayer"], False, c1_m78__layermanagereventlistenerremove), 
            jr.Method("jinit_0", [], False, c1_jinit77)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m3__ondeletelayermanagerevent(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_layer_manager_event] = jargs
                let l_layer_interface = jr.call(l_layer_manager_event, "getLayerInterface_0", [])
                jr.call(jr.get_field(this, "gdGameGlobals"), "layerManagerEventListenerRemove_1", [l_layer_interface])
    jr.JNull
}

fn c2_jinit2(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_game_globals] = jargs
    jr.super_init("LayerManagerEventListener", this, [])
    c2_jfields(this)
                jr.set_field(this, "gdGameGlobals", l_gd_game_globals)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener",
        "org.allbinary.game.canvas.GD1SpecialAnimationGlobals$1LayoutSceneLayerManagerEventListener",
        "LayerManagerEventListener",
        [],
        False,
        [#("jouter", jr.JNull), #("gdGameGlobals", jr.JNull)],
        [],
        [
            jr.Method("onDeleteLayerManagerEvent_1", ["LayerManagerEvent"], False, c2_m3__ondeletelayermanagerevent), 
            jr.Method("jinit_1", ["GD1SpecialAnimationGlobals"], False, c2_jinit2)],
        c2_jfields,
        c2_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
