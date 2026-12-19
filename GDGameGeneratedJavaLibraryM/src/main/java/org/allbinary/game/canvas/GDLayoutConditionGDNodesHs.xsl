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
<xsl:variable name="id0" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($conditions[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($conditions[4]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($conditions[5]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($conditions[6]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($conditions[7]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($conditions[8]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($conditions[9]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($conditions[10]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($conditions[11]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($conditions[12]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($conditions[13]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($conditions[14]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($conditions[15]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($conditions[16]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($conditions[17]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($conditions[18]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($conditions[19]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($conditions[20]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($conditions[21]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($conditions[22]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($conditions[23]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($conditions[24]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($conditions[25]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($conditions[26]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($conditions[28]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($conditions[29]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($conditions[30]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($conditions[31]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($conditions[33]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($conditions[34]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($conditions[35]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($conditions[36]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($conditions[37]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($conditions[38]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($conditions[39]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($conditions[41]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($conditions[42]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($conditions[43]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($conditions[44]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($conditions[45]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($conditions[46]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($conditions[47]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($conditions[48]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($conditions[49]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($conditions[50]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($actions[50]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($actions[51]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($actions[55]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($actions[56]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($actions[60]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($actions[61]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($actions[62]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($actions[81]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($actions[82]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($actions[83]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($actions[84]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($actions[85]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($actions[127]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD0SpecialAnimationConditionGDNodes (module GD0SpecialAnimationConditionGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, nullUtil, arrayUtil, stringUtil, eMPTY_STRING, touchScreenFactory, touchMotionGestureFactory, rectangleCollisionUtil, smallIntegerSingletonFactory, groupLayerManagerListener, gameGlobalsFactory, gdNodes, objectStrings, gdNodeStatsFactory, gameTickTimeDelayHelper, gameTickDisplayInfoSingleton, gdBehaviorUtil, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdObjectsFactory, imageResources, resources)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified Any -- same package or java.lang
import qualified GDGameGlobals -- same package or java.lang
import qualified GD0SpecialAnimationGlobals -- same package or java.lang
import qualified GD0GDObjectsFactory -- same package or java.lang
import qualified GD0SpecialAnimationImageResources -- same package or java.lang
import qualified GD0SpecialAnimationGDResources -- same package or java.lang
import qualified GD0LayoutUtil -- same package or java.lang
import qualified Invader1 -- same package or java.lang
import qualified Invader2 -- same package or java.lang
import qualified Invader3 -- same package or java.lang
import qualified Enemy -- same package or java.lang
import qualified Base -- same package or java.lang
import qualified Runnable -- same package or java.lang
import qualified Bullet -- same package or java.lang
import qualified Bomb -- same package or java.lang
import qualified UFO -- same package or java.lang
import qualified Ship -- same package or java.lang
import qualified CollidableBaseBehavior -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDRGameInputProcessor -- org.allbinary.game.input.GDRGameInputProcessor
import qualified HighScore -- org.allbinary.game.score.HighScore
import qualified HighScores -- org.allbinary.game.score.HighScores
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified GDLayerBounds
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDCustomGameLayer -- org.allbinary.game.layer.GDCustomGameLayer
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified DisplayPointScalar -- org.allbinary.graphics.displayable.screen.DisplayPointScalar
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified TouchScreenFactory -- org.allbinary.input.motion.button.TouchScreenFactory
import qualified LayerDistanceUtil -- org.allbinary.math.LayerDistanceUtil
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified NullRunnable -- org.allbinary.thread.NullRunnable
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified VelocityProperties -- org.allbinary.game.physics.velocity.VelocityProperties
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GenericOperatingSystem -- org.allbinary.logic.system.os.GenericOperatingSystem
import qualified OperatingSystemFactory -- org.allbinary.logic.system.os.OperatingSystemFactory
import qualified ABRunnable -- org.allbinary.thread.ABRunnable
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD0SpecialAnimationConditionGDNodes = GD0SpecialAnimationConditionGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , eMPTY_STRING :: IORef (String)
    , touchScreenFactory :: IORef (TouchScreenFactory.TouchScreenFactory)
    , touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)
    , rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gdNodes :: IORef (GDNodes.GDNodes)
    , objectStrings :: IORef (GDObjectStrings.GDObjectStrings)
    , gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD0GDObjectsFactory.GD0GDObjectsFactory)
    , imageResources :: IORef (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)
    , resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)
    }

instance JavaNull GD0SpecialAnimationConditionGDNodes where
    javaNull = javaNullRecord "GD0SpecialAnimationConditionGDNodes"

instance JavaEquals GD0SpecialAnimationConditionGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD0SpecialAnimationConditionGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD0SpecialAnimationConditionGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "eMPTY_STRING" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.eMPTY_STRING

instance (a ~ (TouchScreenFactory.TouchScreenFactory)) =&gt; JavaFieldOf.JFieldOf "touchScreenFactory" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.touchScreenFactory

instance (a ~ (TouchMotionGestureFactory.TouchMotionGestureFactory)) =&gt; JavaFieldOf.JFieldOf "touchMotionGestureFactory" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.touchMotionGestureFactory

instance (a ~ (RectangleCollisionUtil.RectangleCollisionUtil)) =&gt; JavaFieldOf.JFieldOf "rectangleCollisionUtil" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.rectangleCollisionUtil

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GroupLayerManagerListener.GroupLayerManagerListener)) =&gt; JavaFieldOf.JFieldOf "groupLayerManagerListener" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.groupLayerManagerListener

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDNodes.GDNodes)) =&gt; JavaFieldOf.JFieldOf "gdNodes" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdNodes

instance (a ~ (GDObjectStrings.GDObjectStrings)) =&gt; JavaFieldOf.JFieldOf "objectStrings" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.objectStrings

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD0GDObjectsFactory.GD0GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD0SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.resources

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD0SpecialAnimationConditionGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    eMPTY_STRING &lt;- newIORef ""
    touchScreenFactory &lt;- newIORef javaNull
    touchMotionGestureFactory &lt;- newIORef javaNull
    rectangleCollisionUtil &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    groupLayerManagerListener &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    gdNodes &lt;- newIORef javaNull
    objectStrings &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    let this = GD0SpecialAnimationConditionGDNodes header_ base nullUtil arrayUtil stringUtil eMPTY_STRING touchScreenFactory touchMotionGestureFactory rectangleCollisionUtil smallIntegerSingletonFactory groupLayerManagerListener gameGlobalsFactory gdNodes objectStrings gdNodeStatsFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
    jregisterLevel header_ this
    pure this

initFields_ :: GD0SpecialAnimationConditionGDNodes -&gt; IO ()
initFields_ this = do
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.eMPTY_STRING ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.touchScreenFactory =&lt;&lt; (TouchScreenFactory.getInstance)
    jset this.touchMotionGestureFactory =&lt;&lt; (TouchMotionGestureFactory.getInstance)
    jset this.rectangleCollisionUtil =&lt;&lt; (RectangleCollisionUtil.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.groupLayerManagerListener =&lt;&lt; (GroupLayerManagerListener.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.gdNodes =&lt;&lt; (GDNodeUtil.getOrCreateInstance ((jio (GDNodeUtil.getInstance))) 0)
    jset this.objectStrings =&lt;&lt; (GDObjectStrings.getInstance)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD0SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD0GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD0SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD0SpecialAnimationGDResources.getInstance)
    pure ()


getInstance :: IO (GD0SpecialAnimationConditionGDNodes)
getInstance = do
        readIORef GD0SpecialAnimationConditionGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD0SpecialAnimationConditionGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD0SpecialAnimationConditionGDNodes.instance_) :: GD0SpecialAnimationConditionGDNodes))

new_ :: IO GD0SpecialAnimationConditionGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD0SpecialAnimationConditionGDNodes -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
            scale &lt;- jpure ((jget ((jio (GD0LayoutUtil.getInstance))).scale))
            scaleLayout &lt;- jpure (1)
            scaleTouchButtons &lt;- jpure (1.0)
            nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id0"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes0_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id1"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes1_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id2"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes2_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id3"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes3_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id4"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes4_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id5"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes5_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id6"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes6_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id7"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes7_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id7"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id8"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes8_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id8"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id9"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes9_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id9"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id10"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes10_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id10"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id11"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes11_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id11"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id12"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes12_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id12"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id13"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes13_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id13"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id14"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes14_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id14"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id15"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes15_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id15"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id16"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes16_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id16"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id17"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes17_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id17"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id18"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes18_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id18"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id19"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes19_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id19"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id20"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes20_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id20"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id21"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes21_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id21"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id22"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes22_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id22"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id23"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes23_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id23"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id24"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes24_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id24"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id25"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes25_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id25"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).gdNodes)).runnableList)) (jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>))))
            nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id26"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes27_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id26"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id27"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes28_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id27"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).gdNodes)).runnableList)) (jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>))))
            nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id28"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes30_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id28"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id29"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes31_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id29"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).gdNodes)).runnableList)) (jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>))))
            nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id30"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes33_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id30"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id31"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes34_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id31"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id32"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes37_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id32"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id33"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes38_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id33"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id34"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes41_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id34"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id35"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes42_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id35"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id36"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes45_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id36"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id37"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes46_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id37"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id38"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes47_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id38"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id39"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes48_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id39"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id40"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes49_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id40"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id41"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes50_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id41"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id42"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes51_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id42"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id43"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes52_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id43"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id44"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes53_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id44"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id45"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes54_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id45"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id46"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes55_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id46"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id47"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes56_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id47"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id48"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes57_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id48"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id49"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes58_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id49"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id50"/><xsl:text> &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes59_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id50"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes0_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gameGlobalsFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GameGlobalsFactory.GameGlobalsFactory) (GameGlobalsFactory.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes0_process this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes0_processMotion this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes0_processGD this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes0_processGDGameLayer this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes0_processGDObject this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes0_process (this :: GD0SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget gameGlobalsFactory)).newCanvas &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                        javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes0_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes0_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes0_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes0_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes1_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes1_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes1_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes1_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes1_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes1_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes1_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).invader1Count &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 9) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes1_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes1_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        readIORef ((jget globals)).invader1Count &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 9) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes1_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes1_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes2_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=VarScene parameters=invader1Count,&lt;,9,: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes2_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes2_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes2_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes2_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes2_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes2_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).invader1Count &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 9) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes2_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes2_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        readIORef ((jget globals)).invader1Count &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 9) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes2_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes2_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes3_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gameTickTimeDelayHelper &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GameTickTimeDelayHelper.GameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[4])"/><xsl:text> - </xsl:text><xsl:value-of select="$id3"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,=,-1,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes3_process this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes3_processIndex this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes3_processMotion this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes3_processGD this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes3_processGDGameLayer this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes3_processGDObject this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes3_process (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    readIORef ((jget gameGlobals)).controlsTimeoutTime &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == (Prelude.negate 1)) then do
                        jset result (True)
                    else do
                        pure ()
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes3_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processIndexStats_super anonymous_ index)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes3_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes3_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes3_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes3_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id3"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes4_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gameTickTimeDelayHelper &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GameTickTimeDelayHelper.GameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[5])"/><xsl:text> - </xsl:text><xsl:value-of select="$id4"/><xsl:text> type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes4_process this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes4_processIndex this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes4_processMotion this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes4_processGD this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes4_processGDGameLayer this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes4_processGDObject this gameTickTimeDelayHelper gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes4_process (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    readIORef ((jget gameGlobals)).controlsTimeoutTime &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ &lt; ((jget ((jget gameTickTimeDelayHelper)).startTime) - 3000)) then do
                        jset result (True)
                    else do
                        pure ()
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes4_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processIndexStats_super anonymous_ index)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes4_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes4_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes4_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes4_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id4"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes5_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gameTickTimeDelayHelper &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GameTickTimeDelayHelper.GameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    resources &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources) (GD0SpecialAnimationGDResources.getInstance)
    eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> &lt;- newIORef ("Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id51"/><xsl:text> position=7 type=BuiltinCommonInstructions::Standard disable=")
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[6])"/><xsl:text> - </xsl:text><xsl:value-of select="$id5"/><xsl:text> type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes5_process this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes5_processMotion this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes5_processGD this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes5_processGDGameLayer this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes5_processGDObject this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes5_process (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    jset ((jget ((jget globals)).invaderTimerTimeDelayHelper)).delay ((Prelude.fromInteger (jnumericInteger (((1000 * (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).delayNominator)))) `quot` (jio (GDUtil.globalVariable_overload4 ((jget gdUtil)) (jget ((jget gameGlobals)).defaultDenominator))))))))
                    (TimeDelayHelper.isTime ((jget ((jget globals)).invaderTimerTimeDelayHelper)) (jget ((jget gameTickTimeDelayHelper)).startTime)) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
                        javaReturn (True)
                    else do
                        javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes5_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes5_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes5_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes5_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id51"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id5"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes6_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[7])"/><xsl:text> - </xsl:text><xsl:value-of select="$id6"/><xsl:text> type=BuiltinCommonInstructions::And parameters=")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes6_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes6_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes6_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processSub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes6_processSub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotionSub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes6_processMotionSub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processArraySub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes6_processArraySub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes6_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes6_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes6_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (True :: Bool)
                    (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>))))) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>))))) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processSub anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes6_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    result &lt;- newIORef =&lt;&lt; jpure (True :: Bool)
                    (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processMotionSub anonymous_ motionGestureEvent lastMotionGestureInput)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes6_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    result &lt;- newIORef =&lt;&lt; jpure (True :: Bool)
                    (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)))) gameLayerArray) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)))) gameLayerArray) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processArraySub anonymous_ gameLayerArray)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes6_processSub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                    Control.Monad.void (GDNode.processCreate ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processEnd ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes6_processMotionSub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                    Control.Monad.void (GDNode.processCreate ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processEnd ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes6_processArraySub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                    Control.Monad.void (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)))) (jget ((jget gameGlobals)).tempGameLayerArray))
                    Control.Monad.void (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)))) gameLayerArray)
                    Control.Monad.void (GDNode.processEnd ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes6_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes6_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id6"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes7_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[8])"/><xsl:text> - </xsl:text><xsl:value-of select="$id7"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes7_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes7_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes7_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes7_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes7_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes7_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).bombCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bOMB_MAX)))) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes7_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes7_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        invader1GDGameLayer &lt;- jpure ((jindex gameLayerArray (4)))
                        invader1 &lt;- jpure ((javaCast (jget (invader1GDGameLayer).gdObject) :: Invader1.Invader1))
                        readIORef ((jget globals)).bombCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bOMB_MAX)))) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes7_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes7_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id7"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes8_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[9])"/><xsl:text> - </xsl:text><xsl:value-of select="$id8"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes8_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes8_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes8_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes8_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes8_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes8_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).randomValue &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bombFrequency)))) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes8_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes8_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        invader1GDGameLayer &lt;- jpure ((jindex gameLayerArray (4)))
                        invader1 &lt;- jpure ((javaCast (jget (invader1GDGameLayer).gdObject) :: Invader1.Invader1))
                        readIORef ((jget globals)).randomValue &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bombFrequency)))) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes8_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes8_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id8"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes9_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[10])"/><xsl:text> - </xsl:text><xsl:value-of select="$id9"/><xsl:text> type=BuiltinCommonInstructions::And parameters=")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes9_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes9_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes9_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processSub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes9_processSub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotionSub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes9_processMotionSub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processArraySub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes9_processArraySub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes9_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes9_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes9_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (True :: Bool)
                    (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>))))) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>))))) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processSub anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes9_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    result &lt;- newIORef =&lt;&lt; jpure (True :: Bool)
                    (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processMotionSub anonymous_ motionGestureEvent lastMotionGestureInput)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes9_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    result &lt;- newIORef =&lt;&lt; jpure (True :: Bool)
                    (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)))) gameLayerArray) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)))) gameLayerArray) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processArraySub anonymous_ gameLayerArray)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes9_processSub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                    Control.Monad.void (GDNode.processCreate ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processEnd ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes9_processMotionSub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                    Control.Monad.void (GDNode.processCreate ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processEnd ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes9_processArraySub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                    Control.Monad.void (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)))) (jget ((jget gameGlobals)).tempGameLayerArray))
                    Control.Monad.void (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)))) gameLayerArray)
                    Control.Monad.void (GDNode.processEnd ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes9_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes9_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id9"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes10_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[11])"/><xsl:text> - </xsl:text><xsl:value-of select="$id10"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes10_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes10_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes10_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes10_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes10_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes10_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).bombCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bOMB_MAX)))) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes10_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes10_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        invader2GDGameLayer &lt;- jpure ((jindex gameLayerArray (5)))
                        invader2 &lt;- jpure ((javaCast (jget (invader2GDGameLayer).gdObject) :: Invader2.Invader2))
                        readIORef ((jget globals)).bombCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bOMB_MAX)))) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes10_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes10_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id10"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes11_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[12])"/><xsl:text> - </xsl:text><xsl:value-of select="$id11"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes11_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes11_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes11_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes11_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes11_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes11_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).randomValue &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bombFrequency)))) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes11_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes11_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        invader2GDGameLayer &lt;- jpure ((jindex gameLayerArray (5)))
                        invader2 &lt;- jpure ((javaCast (jget (invader2GDGameLayer).gdObject) :: Invader2.Invader2))
                        readIORef ((jget globals)).randomValue &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bombFrequency)))) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes11_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes11_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id11"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes12_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[13])"/><xsl:text> - </xsl:text><xsl:value-of select="$id12"/><xsl:text> type=BuiltinCommonInstructions::And parameters=")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes12_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes12_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes12_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processSub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes12_processSub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotionSub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes12_processMotionSub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processArraySub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes12_processArraySub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes12_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes12_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes12_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (True :: Bool)
                    (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>))))) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>))))) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processSub anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes12_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    result &lt;- newIORef =&lt;&lt; jpure (True :: Bool)
                    (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processMotionSub anonymous_ motionGestureEvent lastMotionGestureInput)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes12_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    result &lt;- newIORef =&lt;&lt; jpure (True :: Bool)
                    (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)))) gameLayerArray) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)))) gameLayerArray) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                        jset result (False)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processArraySub anonymous_ gameLayerArray)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes12_processSub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                    Control.Monad.void (GDNode.processCreate ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processEnd ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes12_processMotionSub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                    Control.Monad.void (GDNode.processCreate ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processEnd ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes12_processArraySub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                    Control.Monad.void (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)))) (jget ((jget gameGlobals)).tempGameLayerArray))
                    Control.Monad.void (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)))) gameLayerArray)
                    Control.Monad.void (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)))) gameLayerArray)
                    Control.Monad.void (GDNode.processEnd ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes12_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes12_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id12"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes13_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[14])"/><xsl:text> - </xsl:text><xsl:value-of select="$id13"/><xsl:text> type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes13_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes13_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes13_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes13_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes13_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes13_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).bombCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bOMB_MAX)))) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes13_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes13_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        invader3GDGameLayer &lt;- jpure ((jindex gameLayerArray (6)))
                        invader3 &lt;- jpure ((javaCast (jget (invader3GDGameLayer).gdObject) :: Invader3.Invader3))
                        readIORef ((jget globals)).bombCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bOMB_MAX)))) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes13_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes13_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id13"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes14_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[15])"/><xsl:text> - </xsl:text><xsl:value-of select="$id14"/><xsl:text> type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes14_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes14_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes14_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes14_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes14_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes14_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).randomValue &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bombFrequency)))) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes14_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes14_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        invader3GDGameLayer &lt;- jpure ((jindex gameLayerArray (6)))
                        invader3 &lt;- jpure ((javaCast (jget (invader3GDGameLayer).gdObject) :: Invader3.Invader3))
                        readIORef ((jget globals)).randomValue &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.variable_overload1 ((jget gdUtil)) (jget ((jget globals)).bombFrequency)))) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes14_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes14_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id14"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes15_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[16])"/><xsl:text> - </xsl:text><xsl:value-of select="$id15"/><xsl:text> type=PosX parameters=Enemy,&lt;,60,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes15_process this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes15_processMotion this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes15_processGD this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes15_processGDGameLayer this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes15_processGDObject this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes15_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes15_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes15_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        enemyGDGameLayer &lt;- jpure ((jindex gameLayerArray (0)))
                        enemy &lt;- jpure ((javaCast (jget (enemyGDGameLayer).gdObject) :: Enemy.Enemy))
                        (GDGameLayer.getXP enemyGDGameLayer) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 60) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes15_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes15_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id15"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes16_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[17])"/><xsl:text> - </xsl:text><xsl:value-of select="$id16"/><xsl:text> type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes16_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes16_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes16_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes16_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes16_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes16_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).delayNominator &gt;&gt;= \javaGuardValue_ -&gt; when ((Prelude.fromIntegral javaGuardValue_) &gt; 0.1) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes16_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes16_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        enemyGDGameLayer &lt;- jpure ((jindex gameLayerArray (0)))
                        enemy &lt;- jpure ((javaCast (jget (enemyGDGameLayer).gdObject) :: Enemy.Enemy))
                        readIORef ((jget globals)).delayNominator &gt;&gt;= \javaGuardValue_ -&gt; when ((Prelude.fromIntegral javaGuardValue_) &gt; 0.1) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes16_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes16_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id16"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes17_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[18])"/><xsl:text> - </xsl:text><xsl:value-of select="$id17"/><xsl:text> type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes17_process this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes17_processMotion this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes17_processGD this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes17_processGDGameLayer this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes17_processGDObject this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes17_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes17_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes17_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        enemyGDGameLayer &lt;- jpure ((jindex gameLayerArray (0)))
                        enemy &lt;- jpure ((javaCast (jget (enemyGDGameLayer).gdObject) :: Enemy.Enemy))
                        (GDGameLayer.getXP enemyGDGameLayer) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &gt; (jio (GDUtil.sceneWindowWidth ((jget gdUtil))))) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes17_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes17_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id17"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes18_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[19])"/><xsl:text> - </xsl:text><xsl:value-of select="$id18"/><xsl:text> type=CollisionNP parameters=Enemy,Base,,,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes18_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes18_processIndex this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes18_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes18_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes18_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes18_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes18_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    skipPairs &lt;- GDLayerBounds.separate (jget ((jget globals)).enemyGDGameLayerListOfList) (jget ((jget globals)).baseGDGameLayerList)
                    when skipPairs (javaReturn (False :: Bool))
                    enemySize2 &lt;- (BasicArrayList.size ((jget ((jget globals)).enemyGDGameLayerListOfList)))
                    forM_ [0 .. enemySize2 - 1] $ \enemyIndex2 -&gt; javaIteration (pure ()) $ do
                        gdGameLayerList2 &lt;- jpure (((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).enemyGDGameLayerListOfList)) enemyIndex2)) :: BasicArrayList.BasicArrayList)))
                        gdGameLayerList &lt;- jpure ((jget ((jget globals)).baseGDGameLayerList))
                        index2 &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index2 &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList2))) $ javaIteration (loop) $ do
                            initialSize2 &lt;- (BasicArrayList.size gdGameLayerList2)
                            gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 (jget index2))) :: GDGameLayer.GDGameLayer))
                            index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                            fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                                initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                                gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                                (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                        javaReturn ((jget result))
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (44) (gameLayer)
                                    jset result (True)
                                when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                    jset index ((jget index) - 1)
                                jset index ((jget index) + 1)
                            when (initialSize2 &gt; (jio (BasicArrayList.size gdGameLayerList2))) $ do
                                jset index2 ((jget index2) - 1)
                            jset index2 ((jget index2) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes18_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index3 :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    skipPairs &lt;- GDLayerBounds.separate (jget ((jget globals)).enemyGDGameLayerListOfList) (jget ((jget globals)).baseGDGameLayerList)
                    when skipPairs (javaReturn (False :: Bool))
                    enemySize2 &lt;- (BasicArrayList.size ((jget ((jget globals)).enemyGDGameLayerListOfList)))
                    forM_ [0 .. enemySize2 - 1] $ \enemyIndex2 -&gt; javaIteration (pure ()) $ do
                        gdGameLayerList2 &lt;- jpure (((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).enemyGDGameLayerListOfList)) enemyIndex2)) :: BasicArrayList.BasicArrayList)))
                        gdGameLayerList &lt;- jpure ((jget ((jget globals)).baseGDGameLayerList))
                        gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 index3)) :: GDGameLayer.GDGameLayer))
                        index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                            initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                            gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (44) (gameLayer)
                                jset result (True)
                            when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                jset index ((jget index) - 1)
                            jset index ((jget index) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes18_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes18_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        baseGDGameLayerList &lt;- jpure ((jget ((jget globals)).baseGDGameLayerList))
                        (BasicArrayList.size baseGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        baseGDGameLayer25 &lt;- jpure ((javaCast (jio (BasicArrayList.get baseGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        base25 &lt;- jpure ((javaCast (jget (baseGDGameLayer25).gdObject) :: Base.Base))
                        sizeG &lt;- (BasicArrayList.size ((jget ((jget globals)).enemyGDGameLayerListOfList)))
                        forM_ [0 .. sizeG - 1] $ \indexG -&gt; javaIteration (pure ()) $ do
                            enemyGDGameLayerList &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).enemyGDGameLayerListOfList)) indexG)) :: BasicArrayList.BasicArrayList))
                            (BasicArrayList.size enemyGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                                javaReturn (False)
                            enemyGDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get enemyGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                            enemy &lt;- jpure ((javaCast (jget (enemyGDGameLayer).gdObject) :: Enemy.Enemy))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface baseGDGameLayer25))) (javaCast baseGDGameLayer25) (javaCast enemyGDGameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed baseGDGameLayer25) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text>) ++ " GD Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex gameLayerArray (0) (enemyGDGameLayer)
                                jsetIndex gameLayerArray (44) (baseGDGameLayer25)
                                jset result (True)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes18_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes18_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id18"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes19_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[20])"/><xsl:text> - </xsl:text><xsl:value-of select="$id19"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,3,: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes19_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes19_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes19_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes19_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes19_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes19_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 3) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes19_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes19_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 3) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes19_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes19_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id19"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes20_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[21])"/><xsl:text> - </xsl:text><xsl:value-of select="$id20"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,7,: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes20_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes20_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes20_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes20_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes20_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes20_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 7) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes20_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes20_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 7) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes20_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes20_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id20"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes21_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[22])"/><xsl:text> - </xsl:text><xsl:value-of select="$id21"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,12,: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes21_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes21_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes21_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes21_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes21_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes21_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 12) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes21_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes21_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 12) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes21_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes21_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id21"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes22_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[23])"/><xsl:text> - </xsl:text><xsl:value-of select="$id22"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,18,: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes22_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes22_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes22_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes22_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes22_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes22_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 18) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes22_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes22_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 18) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes22_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes22_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id22"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes23_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[24])"/><xsl:text> - </xsl:text><xsl:value-of select="$id23"/><xsl:text> type=VarScene parameters=enemyCount,&lt;,23,: ")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes23_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes23_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes23_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes23_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes23_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes23_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 23) $ do
                        Control.Monad.void (GDNode.processStatsE_super anonymous_)
                        javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes23_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes23_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        readIORef ((jget globals)).enemyCount &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; 23) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes23_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes23_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id23"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes24_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    touchMotionGestureFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: TouchMotionGestureFactory.TouchMotionGestureFactory) (TouchMotionGestureFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[25])"/><xsl:text> - </xsl:text><xsl:value-of select="$id24"/><xsl:text> type=SourisBouton parameters=,Left,")
    released &lt;- newIORef (True)
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes24_process this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes24_processMotion this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes24_processReleased this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes24_processGD this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes24_processGDGameLayer this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes24_processGDObject this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> released anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes24_process (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)))))
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>)))))
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes24_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    (MotionGestureEvent.getMotionGesture motionGestureEvent) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget touchMotionGestureFactory)).rELEASED)) $ do
                        jset released (True)
                        javaReturn (False)
                    (MotionGestureEvent.getMotionGesture motionGestureEvent) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget touchMotionGestureFactory)).pRESSED)) $ do
                        jset released (False)
                    readIORef released &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        javaReturn (False)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes24_processReleased (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processReleasedStats_j0 anonymous_)
                    Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)))))
                    Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>)))))
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes24_processGD (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes24_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes24_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id24"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes25_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    touchMotionGestureFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: TouchMotionGestureFactory.TouchMotionGestureFactory) (TouchMotionGestureFactory.getInstance)
    rectangleCollisionUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: RectangleCollisionUtil.RectangleCollisionUtil) (RectangleCollisionUtil.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[26])"/><xsl:text> - </xsl:text><xsl:value-of select="$id25"/><xsl:text> type=SourisSurObjet parameters=Left,,yes,,")
    runnable &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: Runnable.Runnable) (ABRunnable.new_ &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes26_ this)
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes25_process this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes25_processMotion this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes25_processReleased this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes25_processGD this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes25_processGDGameLayer this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes25_processGDObject this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> runnable anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes25_process (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    jset (anonymous_).currentRunnable ((jget runnable))
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes25_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    size &lt;- (BasicArrayList.size ((jget ((jget globals)).leftGDGameLayerList)))
                    gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).leftGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
                        point &lt;- (MotionGestureEvent.getCurrentPoint motionGestureEvent)
                        (RectangleCollisionUtil.isInside ((jget rectangleCollisionUtil)) (jio (GDGameLayer.getXP ((jget gameLayer)))) ((jio (GDGameLayer.getYP ((jget gameLayer)))) - 2) (jio (GDGameLayer.getX2 ((jget gameLayer)))) ((jio (GDGameLayer.getY2 ((jget gameLayer)))) + 2) (jio (GPoint.getX point)) (jio (GPoint.getY point))) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
                            if (lastMotionGestureInput == (jget ((jget touchMotionGestureFactory)).pRESSED)) then do
                                javaReturn =&lt;&lt; (GDNode.process anonymous_)
                            else when (lastMotionGestureInput == (jget ((jget touchMotionGestureFactory)).rELEASED)) $ do
                                Control.Monad.void (GDNode.processReleased_j0 anonymous_)
                        else do
                            Control.Monad.void (GDNode.processReleased_j0 anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes25_processReleased (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processReleasedStats_j0_super anonymous_)
                    readIORef (anonymous_).currentRunnable &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= (javaCast (jio (NullRunnable.getInstance)))) then do
                        assignedValue &lt;- (NullRunnable.getInstance)
                        jset (anonymous_).currentRunnable (javaCast assignedValue)
                        Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>)))))
                    else do
                        pure ()
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes25_processGD (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes25_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes25_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id25"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new ABRunnable() {...}
anonymousGD0SpecialAnimationConditionGDNodes26_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: ABRunnable.ABRunnable) = do
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    logUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: LogUtil.LogUtil) (LogUtil.getInstance)
    commonStrings &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: CommonStrings.CommonStrings) (CommonStrings.getInstance)
    gdNodeStatsFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: BaseGDNodeStats.BaseGDNodeStats) (GDNodeStatsFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    jregisterMethod (jheaderOf anonymous_) "run" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes26_run this globals logUtil commonStrings gdNodeStatsFactory gdUtil gameGlobals anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes26_run (this :: GD0SpecialAnimationConditionGDNodes) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (logUtil :: IORef (LogUtil.LogUtil)) (commonStrings :: IORef (CommonStrings.CommonStrings)) (gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (anonymous_ :: ABRunnable.ABRunnable) = ( do
                        Control.Exception.handle (\(e :: JavaException) -&gt; do
                            Control.Monad.void (LogUtil.put ((jget logUtil)) ((jget ((jget commonStrings)).eXCEPTION_LABEL) ++ "Runnable") anonymous_ (jget ((jget commonStrings)).rUN) e)
                            ) $ do
                            Control.Monad.void (BaseGDNodeStats.push ((jget gdNodeStatsFactory)) 0 </xsl:text><xsl:value-of select="$id25"/><xsl:text>)
                            Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>)))))
                            Control.Monad.void (BaseGDNodeStats.push ((jget gdNodeStatsFactory)) 1 </xsl:text><xsl:value-of select="$id25"/><xsl:text>)
                        pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes27_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[27])"/><xsl:text> - </xsl:text><xsl:value-of select="$id26"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes27_process this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes27_processMotion this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes27_processGD this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes27_processGDGameLayer this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes27_processGDObject this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes27_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    size &lt;- (BasicArrayList.size ((jget ((jget globals)).shipGDGameLayerList)))
                    shipGDGameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    ship &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        jset shipGDGameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).shipGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
                        jset ship ((jget ((jget shipGDGameLayer)).gdObject))
                        (GDGameLayer.getXP ((jget shipGDGameLayer))) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &gt; 50) $ do
                            javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes27_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes27_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        when True $ do
                            javaThrow ((JavaException "RuntimeException" ""))
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes27_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes27_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id26"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes28_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    touchMotionGestureFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: TouchMotionGestureFactory.TouchMotionGestureFactory) (TouchMotionGestureFactory.getInstance)
    rectangleCollisionUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: RectangleCollisionUtil.RectangleCollisionUtil) (RectangleCollisionUtil.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[28])"/><xsl:text> - </xsl:text><xsl:value-of select="$id27"/><xsl:text> type=SourisSurObjet parameters=Right,,yes,,")
    runnable &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: Runnable.Runnable) (ABRunnable.new_ &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes29_ this)
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes28_process this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes28_processMotion this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes28_processReleased this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes28_processGD this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes28_processGDGameLayer this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes28_processGDObject this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> runnable anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes28_process (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    jset (anonymous_).currentRunnable ((jget runnable))
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes28_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    size &lt;- (BasicArrayList.size ((jget ((jget globals)).rightGDGameLayerList)))
                    gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).rightGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
                        point &lt;- (MotionGestureEvent.getCurrentPoint motionGestureEvent)
                        (RectangleCollisionUtil.isInside ((jget rectangleCollisionUtil)) (jio (GDGameLayer.getXP ((jget gameLayer)))) ((jio (GDGameLayer.getYP ((jget gameLayer)))) - 2) (jio (GDGameLayer.getX2 ((jget gameLayer)))) ((jio (GDGameLayer.getY2 ((jget gameLayer)))) + 2) (jio (GPoint.getX point)) (jio (GPoint.getY point))) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
                            if (lastMotionGestureInput == (jget ((jget touchMotionGestureFactory)).pRESSED)) then do
                                javaReturn =&lt;&lt; (GDNode.process anonymous_)
                            else when (lastMotionGestureInput == (jget ((jget touchMotionGestureFactory)).rELEASED)) $ do
                                Control.Monad.void (GDNode.processReleased_j0 anonymous_)
                        else do
                            Control.Monad.void (GDNode.processReleased_j0 anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes28_processReleased (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processReleasedStats_j0_super anonymous_)
                    readIORef (anonymous_).currentRunnable &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= (javaCast (jio (NullRunnable.getInstance)))) then do
                        assignedValue &lt;- (NullRunnable.getInstance)
                        jset (anonymous_).currentRunnable (javaCast assignedValue)
                        Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>)))))
                    else do
                        pure ()
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes28_processGD (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes28_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes28_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id27"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new ABRunnable() {...}
anonymousGD0SpecialAnimationConditionGDNodes29_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: ABRunnable.ABRunnable) = do
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    logUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: LogUtil.LogUtil) (LogUtil.getInstance)
    commonStrings &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: CommonStrings.CommonStrings) (CommonStrings.getInstance)
    gdNodeStatsFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: BaseGDNodeStats.BaseGDNodeStats) (GDNodeStatsFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    jregisterMethod (jheaderOf anonymous_) "run" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes29_run this globals logUtil commonStrings gdNodeStatsFactory gdUtil gameGlobals anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes29_run (this :: GD0SpecialAnimationConditionGDNodes) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (logUtil :: IORef (LogUtil.LogUtil)) (commonStrings :: IORef (CommonStrings.CommonStrings)) (gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (anonymous_ :: ABRunnable.ABRunnable) = ( do
                        Control.Exception.handle (\(e :: JavaException) -&gt; do
                            Control.Monad.void (LogUtil.put ((jget logUtil)) ((jget ((jget commonStrings)).eXCEPTION_LABEL) ++ "Runnable") anonymous_ (jget ((jget commonStrings)).rUN) e)
                            ) $ do
                            Control.Monad.void (BaseGDNodeStats.push ((jget gdNodeStatsFactory)) 0 </xsl:text><xsl:value-of select="$id27"/><xsl:text>)
                            Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>)))))
                            Control.Monad.void (BaseGDNodeStats.push ((jget gdNodeStatsFactory)) 1 </xsl:text><xsl:value-of select="$id27"/><xsl:text>)
                        pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes30_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[29])"/><xsl:text> - </xsl:text><xsl:value-of select="$id28"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes30_process this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes30_processMotion this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes30_processGD this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes30_processGDGameLayer this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes30_processGDObject this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes30_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    size &lt;- (BasicArrayList.size ((jget ((jget globals)).shipGDGameLayerList)))
                    shipGDGameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    ship &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        jset shipGDGameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).shipGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
                        jset ship ((jget ((jget shipGDGameLayer)).gdObject))
                        (GDGameLayer.getXP ((jget shipGDGameLayer))) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (GDUtil.sceneWindowWidth ((jget gdUtil))))) $ do
                            javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes30_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes30_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        when True $ do
                            javaThrow ((JavaException "RuntimeException" ""))
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes30_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes30_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id28"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes31_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    touchMotionGestureFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: TouchMotionGestureFactory.TouchMotionGestureFactory) (TouchMotionGestureFactory.getInstance)
    rectangleCollisionUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: RectangleCollisionUtil.RectangleCollisionUtil) (RectangleCollisionUtil.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[30])"/><xsl:text> - </xsl:text><xsl:value-of select="$id29"/><xsl:text> type=SourisSurObjet parameters=Fire,,yes,,")
    runnable &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: Runnable.Runnable) (ABRunnable.new_ &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes32_ this)
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes31_process this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes31_processMotion this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes31_processReleased this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes31_processGD this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes31_processGDGameLayer this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> runnable anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes31_processGDObject this touchMotionGestureFactory rectangleCollisionUtil gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> runnable anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes31_process (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    jset (anonymous_).currentRunnable ((jget runnable))
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes31_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    size &lt;- (BasicArrayList.size ((jget ((jget globals)).fireGDGameLayerList)))
                    gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).fireGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
                        point &lt;- (MotionGestureEvent.getCurrentPoint motionGestureEvent)
                        (RectangleCollisionUtil.isInside ((jget rectangleCollisionUtil)) (jio (GDGameLayer.getXP ((jget gameLayer)))) ((jio (GDGameLayer.getYP ((jget gameLayer)))) - 2) (jio (GDGameLayer.getX2 ((jget gameLayer)))) ((jio (GDGameLayer.getY2 ((jget gameLayer)))) + 2) (jio (GPoint.getX point)) (jio (GPoint.getY point))) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
                            if (lastMotionGestureInput == (jget ((jget touchMotionGestureFactory)).pRESSED)) then do
                                javaReturn =&lt;&lt; (GDNode.process anonymous_)
                            else when (lastMotionGestureInput == (jget ((jget touchMotionGestureFactory)).rELEASED)) $ do
                                Control.Monad.void (GDNode.processReleased_j0 anonymous_)
                        else do
                            Control.Monad.void (GDNode.processReleased_j0 anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes31_processReleased (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processReleasedStats_j0_super anonymous_)
                    readIORef (anonymous_).currentRunnable &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= (javaCast (jio (NullRunnable.getInstance)))) then do
                        assignedValue &lt;- (NullRunnable.getInstance)
                        jset (anonymous_).currentRunnable (javaCast assignedValue)
                        Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)))))
                    else do
                        pure ()
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes31_processGD (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes31_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes31_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id29"/><xsl:text> :: IORef (String)) (runnable :: IORef (Runnable.Runnable)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new ABRunnable() {...}
anonymousGD0SpecialAnimationConditionGDNodes32_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: ABRunnable.ABRunnable) = do
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    logUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: LogUtil.LogUtil) (LogUtil.getInstance)
    commonStrings &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: CommonStrings.CommonStrings) (CommonStrings.getInstance)
    gdNodeStatsFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: BaseGDNodeStats.BaseGDNodeStats) (GDNodeStatsFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    jregisterMethod (jheaderOf anonymous_) "run" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes32_run this globals logUtil commonStrings gdNodeStatsFactory gdUtil gameGlobals anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes32_run (this :: GD0SpecialAnimationConditionGDNodes) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (logUtil :: IORef (LogUtil.LogUtil)) (commonStrings :: IORef (CommonStrings.CommonStrings)) (gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (anonymous_ :: ABRunnable.ABRunnable) = ( do
                        Control.Exception.handle (\(e :: JavaException) -&gt; do
                            Control.Monad.void (LogUtil.put ((jget logUtil)) ((jget ((jget commonStrings)).eXCEPTION_LABEL) ++ "Runnable") anonymous_ (jget ((jget commonStrings)).rUN) e)
                            ) $ do
                            Control.Monad.void (BaseGDNodeStats.push ((jget gdNodeStatsFactory)) 0 </xsl:text><xsl:value-of select="$id29"/><xsl:text>)
                            Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)))))
                            Control.Monad.void (BaseGDNodeStats.push ((jget gdNodeStatsFactory)) 1 </xsl:text><xsl:value-of select="$id29"/><xsl:text>)
                        pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes33_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    groupLayerManagerListener &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GroupLayerManagerListener.GroupLayerManagerListener) (GroupLayerManagerListener.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[31])"/><xsl:text> - </xsl:text><xsl:value-of select="$id30"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes33_process this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes33_processMotion this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes33_processGD this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processC" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes33_processC this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes33_processGDGameLayer this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes33_processGDObject this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes33_process (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- (GDNode.processC anonymous_)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (result)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes33_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes33_processGD (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes33_processC (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    size &lt;- (GroupLayerManagerListener.getGroupSize ((jget groupLayerManagerListener)) (jget ((jget globals)).bulletGroupInterface))
                    if (size &lt; 1) then do
                        javaReturn (True)
                    else do
                        javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes33_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes33_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id30"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes34_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[32])"/><xsl:text> - </xsl:text><xsl:value-of select="$id31"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes34_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes34_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes34_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes34_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes34_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes34_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                    assignedValue &lt;- (GDRGameInputProcessor.new_ &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes35_ this)
                    jsetIndex ((jget (javaCast ((jget globals)) :: GDSceneGlobals.GDSceneGlobals).inputProcessorArray)) (Canvas.lEFT) (javaCast assignedValue)
                    size &lt;- jpure ((jget ((jio (InputFactory.getInstance))).mAX))
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        when (index /= Canvas.lEFT) $ do
                            assignedValue &lt;- (GameInputProcessor.new_ &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes36_ this)
                            jsetIndex ((jget (javaCast ((jget globals)) :: GDSceneGlobals.GDSceneGlobals).unmappedInputProcessorArray)) (index) (javaCast assignedValue)
                    assignedValue &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id31"/><xsl:text>)
                    jsetIndex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)) (assignedValue)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes34_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes34_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes34_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes34_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id31"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDRGameInputProcessor() {...}
anonymousGD0SpecialAnimationConditionGDNodes35_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    hasPressed &lt;- newIORef (False)
    jregisterMethod (jheaderOf anonymous_) "processEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes35_processEvent this gdUtil gameGlobals globals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleasedEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes35_processReleasedEvent this gdUtil gameGlobals globals hasPressed anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes35_processEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                            Control.Monad.void (GameInputProcessor.processEvent ((jget (anonymous_).releasedGameInputProcessor)) allbinaryLayerManager gameKeyEvent)
                            Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)))))
                            pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes35_processReleasedEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                            Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)))))
                            Control.Monad.void (GameInputProcessor.processReleasedEvent ((jget (anonymous_).releasedGameInputProcessor)) allbinaryLayerManager gameKeyEvent)
                            pure ()
 ) :: IO (())

-- Java anonymous class new GameInputProcessor() {...}
anonymousGD0SpecialAnimationConditionGDNodes36_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GameInputProcessor.GameInputProcessor) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    hasPressed &lt;- newIORef (False)
    jregisterMethod (jheaderOf anonymous_) "processEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes36_processEvent this gdUtil gameGlobals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleasedEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes36_processReleasedEvent this gdUtil gameGlobals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes36_process this gdUtil gameGlobals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes36_processReleased this gdUtil gameGlobals hasPressed anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes36_processEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes36_processReleasedEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes36_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (keyAsInteger :: Int) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes36_processReleased (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (keyAsInteger :: Int) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes37_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[33])"/><xsl:text> - </xsl:text><xsl:value-of select="$id32"/><xsl:text> type=PosX parameters=Ship,&amp;gt;,50,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes37_process this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes37_processMotion this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes37_processGD this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes37_processGDGameLayer this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes37_processGDObject this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes37_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    size &lt;- (BasicArrayList.size ((jget ((jget globals)).shipGDGameLayerList)))
                    shipGDGameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    ship &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        jset shipGDGameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).shipGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
                        jset ship ((jget ((jget shipGDGameLayer)).gdObject))
                        (GDGameLayer.getXP ((jget shipGDGameLayer))) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &gt; 50) $ do
                            javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes37_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes37_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        when True $ do
                            javaThrow ((JavaException "RuntimeException" ""))
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes37_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes37_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id32"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes38_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[34])"/><xsl:text> - </xsl:text><xsl:value-of select="$id33"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes38_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes38_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes38_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes38_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes38_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes38_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                    assignedValue &lt;- (GDRGameInputProcessor.new_ &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes39_ this)
                    jsetIndex ((jget (javaCast ((jget globals)) :: GDSceneGlobals.GDSceneGlobals).inputProcessorArray)) (Canvas.rIGHT) (javaCast assignedValue)
                    size &lt;- jpure ((jget ((jio (InputFactory.getInstance))).mAX))
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        when (index /= Canvas.rIGHT) $ do
                            assignedValue &lt;- (GameInputProcessor.new_ &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes40_ this)
                            jsetIndex ((jget (javaCast ((jget globals)) :: GDSceneGlobals.GDSceneGlobals).unmappedInputProcessorArray)) (index) (javaCast assignedValue)
                    assignedValue &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id33"/><xsl:text>)
                    jsetIndex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) (assignedValue)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes38_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes38_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes38_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes38_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id33"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDRGameInputProcessor() {...}
anonymousGD0SpecialAnimationConditionGDNodes39_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    hasPressed &lt;- newIORef (False)
    jregisterMethod (jheaderOf anonymous_) "processEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes39_processEvent this gdUtil gameGlobals globals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleasedEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes39_processReleasedEvent this gdUtil gameGlobals globals hasPressed anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes39_processEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                            Control.Monad.void (GameInputProcessor.processEvent ((jget (anonymous_).releasedGameInputProcessor)) allbinaryLayerManager gameKeyEvent)
                            Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)))))
                            pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes39_processReleasedEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                            Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)))))
                            Control.Monad.void (GameInputProcessor.processReleasedEvent ((jget (anonymous_).releasedGameInputProcessor)) allbinaryLayerManager gameKeyEvent)
                            pure ()
 ) :: IO (())

-- Java anonymous class new GameInputProcessor() {...}
anonymousGD0SpecialAnimationConditionGDNodes40_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GameInputProcessor.GameInputProcessor) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    hasPressed &lt;- newIORef (False)
    jregisterMethod (jheaderOf anonymous_) "processEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes40_processEvent this gdUtil gameGlobals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleasedEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes40_processReleasedEvent this gdUtil gameGlobals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes40_process this gdUtil gameGlobals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes40_processReleased this gdUtil gameGlobals hasPressed anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes40_processEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes40_processReleasedEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes40_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (keyAsInteger :: Int) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes40_processReleased (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (keyAsInteger :: Int) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes41_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[35])"/><xsl:text> - </xsl:text><xsl:value-of select="$id34"/><xsl:text> type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes41_process this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes41_processMotion this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes41_processGD this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes41_processGDGameLayer this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes41_processGDObject this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes41_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    size &lt;- (BasicArrayList.size ((jget ((jget globals)).shipGDGameLayerList)))
                    shipGDGameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    ship &lt;- newIORef =&lt;&lt; jpure (javaNull)
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        jset shipGDGameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).shipGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
                        jset ship ((jget ((jget shipGDGameLayer)).gdObject))
                        (GDGameLayer.getXP ((jget shipGDGameLayer))) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; ((jio (GDUtil.sceneWindowWidth ((jget gdUtil)))) - 50)) $ do
                            javaReturn (True)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes41_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes41_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        when True $ do
                            javaThrow ((JavaException "RuntimeException" ""))
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes41_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes41_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id34"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes42_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[36])"/><xsl:text> - </xsl:text><xsl:value-of select="$id35"/><xsl:text> type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes42_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes42_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes42_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes42_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes42_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes42_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                    assignedValue &lt;- (GDRGameInputProcessor.new_ &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes43_ this)
                    jsetIndex ((jget (javaCast ((jget globals)) :: GDSceneGlobals.GDSceneGlobals).inputProcessorArray)) (Canvas.kEY_NUM0) (javaCast assignedValue)
                    size &lt;- jpure ((jget ((jio (InputFactory.getInstance))).mAX))
                    forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                        when (index /= Canvas.kEY_NUM0) $ do
                            assignedValue &lt;- (GameInputProcessor.new_ &gt;&gt;= anonymousGD0SpecialAnimationConditionGDNodes44_ this)
                            jsetIndex ((jget (javaCast ((jget globals)) :: GDSceneGlobals.GDSceneGlobals).unmappedInputProcessorArray)) (index) (javaCast assignedValue)
                    assignedValue &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id35"/><xsl:text>)
                    jsetIndex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)) (assignedValue)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes42_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes42_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes42_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes42_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id35"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDRGameInputProcessor() {...}
anonymousGD0SpecialAnimationConditionGDNodes43_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    hasPressed &lt;- newIORef (False)
    jregisterMethod (jheaderOf anonymous_) "processEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes43_processEvent this gdUtil gameGlobals globals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleasedEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes43_processReleasedEvent this gdUtil gameGlobals globals hasPressed anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes43_processEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                            Control.Monad.void (GameInputProcessor.processEvent ((jget (anonymous_).releasedGameInputProcessor)) allbinaryLayerManager gameKeyEvent)
                            Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)))))
                            pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes43_processReleasedEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                            Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)))))
                            Control.Monad.void (GameInputProcessor.processReleasedEvent ((jget (anonymous_).releasedGameInputProcessor)) allbinaryLayerManager gameKeyEvent)
                            pure ()
 ) :: IO (())

-- Java anonymous class new GameInputProcessor() {...}
anonymousGD0SpecialAnimationConditionGDNodes44_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GameInputProcessor.GameInputProcessor) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    hasPressed &lt;- newIORef (False)
    jregisterMethod (jheaderOf anonymous_) "processEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes44_processEvent this gdUtil gameGlobals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleasedEvent" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes44_processReleasedEvent this gdUtil gameGlobals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes44_process this gdUtil gameGlobals hasPressed anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes44_processReleased this gdUtil gameGlobals hasPressed anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes44_processEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes44_processReleasedEvent (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (gameKeyEvent :: GameKeyEvent.GameKeyEvent) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes44_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (keyAsInteger :: Int) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes44_processReleased (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (hasPressed :: IORef (Bool)) (anonymous_ :: GameInputProcessor.GameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (keyAsInteger :: Int) = ( do
                                    pure ()
                                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes45_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    groupLayerManagerListener &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GroupLayerManagerListener.GroupLayerManagerListener) (GroupLayerManagerListener.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[37])"/><xsl:text> - </xsl:text><xsl:value-of select="$id36"/><xsl:text> type=NbObjet parameters=Bullet,&lt;,1,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes45_process this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes45_processMotion this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes45_processGD this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processC" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes45_processC this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes45_processGDGameLayer this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes45_processGDObject this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes45_process (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- (GDNode.processC anonymous_)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (result)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes45_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes45_processGD (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes45_processC (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    size &lt;- (GroupLayerManagerListener.getGroupSize ((jget groupLayerManagerListener)) (jget ((jget globals)).bulletGroupInterface))
                    if (size &lt; 1) then do
                        javaReturn (True)
                    else do
                        javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes45_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes45_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id36"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes46_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[38])"/><xsl:text> - </xsl:text><xsl:value-of select="$id37"/><xsl:text> type=CollisionNP parameters=Bullet,Enemy,,,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes46_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes46_processIndex this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes46_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes46_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes46_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes46_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes46_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                    enemySize3 &lt;- (BasicArrayList.size ((jget ((jget globals)).enemyGDGameLayerListOfList)))
                    forM_ [0 .. enemySize3 - 1] $ \enemyIndex3 -&gt; javaIteration (pure ()) $ do
                        gdGameLayerList &lt;- jpure (((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).enemyGDGameLayerListOfList)) enemyIndex3)) :: BasicArrayList.BasicArrayList)))
                        index2 &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index2 &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList2))) $ javaIteration (loop) $ do
                            initialSize2 &lt;- (BasicArrayList.size gdGameLayerList2)
                            gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 (jget index2))) :: GDGameLayer.GDGameLayer))
                            index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                            fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                                initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                                gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                                (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                        javaReturn ((jget result))
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (9) (gameLayer2)
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (25) (gameLayer)
                                    jset result (True)
                                when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                    jset index ((jget index) - 1)
                                jset index ((jget index) + 1)
                            when (initialSize2 &gt; (jio (BasicArrayList.size gdGameLayerList2))) $ do
                                jset index2 ((jget index2) - 1)
                            jset index2 ((jget index2) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes46_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index3 :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                    enemySize3 &lt;- (BasicArrayList.size ((jget ((jget globals)).enemyGDGameLayerListOfList)))
                    forM_ [0 .. enemySize3 - 1] $ \enemyIndex3 -&gt; javaIteration (pure ()) $ do
                        gdGameLayerList &lt;- jpure (((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).enemyGDGameLayerListOfList)) enemyIndex3)) :: BasicArrayList.BasicArrayList)))
                        gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 index3)) :: GDGameLayer.GDGameLayer))
                        index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                            initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                            gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (9) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (25) (gameLayer)
                                jset result (True)
                            when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                jset index ((jget index) - 1)
                            jset index ((jget index) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes46_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes46_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        bulletGDGameLayerList &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                        (BasicArrayList.size bulletGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        bulletGDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get bulletGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        bullet &lt;- jpure ((javaCast (jget (bulletGDGameLayer).gdObject) :: Bullet.Bullet))
                        sizeG25 &lt;- (BasicArrayList.size ((jget ((jget globals)).enemyGDGameLayerListOfList)))
                        forM_ [0 .. sizeG25 - 1] $ \indexG25 -&gt; javaIteration (pure ()) $ do
                            enemyGDGameLayerList25 &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).enemyGDGameLayerListOfList)) indexG25)) :: BasicArrayList.BasicArrayList))
                            (BasicArrayList.size enemyGDGameLayerList25) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                                javaReturn (False)
                            enemyGDGameLayer25 &lt;- jpure ((javaCast (jio (BasicArrayList.get enemyGDGameLayerList25 0)) :: GDGameLayer.GDGameLayer))
                            enemy25 &lt;- jpure ((javaCast (jget (enemyGDGameLayer25).gdObject) :: Enemy.Enemy))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface enemyGDGameLayer25))) (javaCast enemyGDGameLayer25) (javaCast bulletGDGameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed enemyGDGameLayer25) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text>) ++ " GD Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex gameLayerArray (9) (bulletGDGameLayer)
                                jsetIndex gameLayerArray (25) (enemyGDGameLayer25)
                                jset result (True)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes46_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes46_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id37"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes47_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[39])"/><xsl:text> - </xsl:text><xsl:value-of select="$id38"/><xsl:text> type=CollisionNP parameters=Bullet,Bomb,,,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes47_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes47_processIndex this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes47_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes47_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes47_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes47_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes47_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).bombGDGameLayerList))
                    index2 &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index2 &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList2))) $ javaIteration (loop) $ do
                        initialSize2 &lt;- (BasicArrayList.size gdGameLayerList2)
                        gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 (jget index2))) :: GDGameLayer.GDGameLayer))
                        index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                            initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                            gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (9) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (41) (gameLayer)
                                jset result (True)
                            when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                jset index ((jget index) - 1)
                            jset index ((jget index) + 1)
                        when (initialSize2 &gt; (jio (BasicArrayList.size gdGameLayerList2))) $ do
                            jset index2 ((jget index2) - 1)
                        jset index2 ((jget index2) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes47_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index3 :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).bombGDGameLayerList))
                    gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 index3)) :: GDGameLayer.GDGameLayer))
                    index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                        initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                        gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (9) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (41) (gameLayer)
                            jset result (True)
                        when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                            jset index ((jget index) - 1)
                        jset index ((jget index) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes47_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes47_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        bulletGDGameLayerList &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                        (BasicArrayList.size bulletGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        bulletGDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get bulletGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        bullet &lt;- jpure ((javaCast (jget (bulletGDGameLayer).gdObject) :: Bullet.Bullet))
                        bombGDGameLayerList &lt;- jpure ((jget ((jget globals)).bombGDGameLayerList))
                        (BasicArrayList.size bombGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        bombGDGameLayer25 &lt;- jpure ((javaCast (jio (BasicArrayList.get bombGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        bomb25 &lt;- jpure ((javaCast (jget (bombGDGameLayer25).gdObject) :: Bomb.Bomb))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface bombGDGameLayer25))) (javaCast bombGDGameLayer25) (javaCast bulletGDGameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed bombGDGameLayer25) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text>) ++ " GD Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex gameLayerArray (9) (bulletGDGameLayer)
                            jsetIndex gameLayerArray (41) (bombGDGameLayer25)
                            jset result (True)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes47_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes47_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id38"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes48_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[40])"/><xsl:text> - </xsl:text><xsl:value-of select="$id39"/><xsl:text> type=CollisionNP parameters=Bullet,Base,,,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes48_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes48_processIndex this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes48_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes48_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes48_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes48_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes48_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).baseGDGameLayerList))
                    disjoint &lt;- GDLayerBounds.separateLists gdGameLayerList2 gdGameLayerList
                    when disjoint (javaReturn (False :: Bool))
                    index2 &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index2 &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList2))) $ javaIteration (loop) $ do
                        initialSize2 &lt;- (BasicArrayList.size gdGameLayerList2)
                        gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 (jget index2))) :: GDGameLayer.GDGameLayer))
                        index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                            initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                            gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (9) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (44) (gameLayer)
                                jset result (True)
                            when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                jset index ((jget index) - 1)
                            jset index ((jget index) + 1)
                        when (initialSize2 &gt; (jio (BasicArrayList.size gdGameLayerList2))) $ do
                            jset index2 ((jget index2) - 1)
                        jset index2 ((jget index2) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes48_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index3 :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).baseGDGameLayerList))
                    disjoint &lt;- GDLayerBounds.separateLists gdGameLayerList2 gdGameLayerList
                    when disjoint (javaReturn (False :: Bool))
                    gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 index3)) :: GDGameLayer.GDGameLayer))
                    index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                        initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                        gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (9) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (44) (gameLayer)
                            jset result (True)
                        when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                            jset index ((jget index) - 1)
                        jset index ((jget index) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes48_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes48_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        bulletGDGameLayerList &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                        (BasicArrayList.size bulletGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        bulletGDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get bulletGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        bullet &lt;- jpure ((javaCast (jget (bulletGDGameLayer).gdObject) :: Bullet.Bullet))
                        baseGDGameLayerList &lt;- jpure ((jget ((jget globals)).baseGDGameLayerList))
                        (BasicArrayList.size baseGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        baseGDGameLayer25 &lt;- jpure ((javaCast (jio (BasicArrayList.get baseGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        base25 &lt;- jpure ((javaCast (jget (baseGDGameLayer25).gdObject) :: Base.Base))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface baseGDGameLayer25))) (javaCast baseGDGameLayer25) (javaCast bulletGDGameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed baseGDGameLayer25) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text>) ++ " GD Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex gameLayerArray (9) (bulletGDGameLayer)
                            jsetIndex gameLayerArray (44) (baseGDGameLayer25)
                            jset result (True)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes48_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes48_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id39"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes49_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[41])"/><xsl:text> - </xsl:text><xsl:value-of select="$id40"/><xsl:text> type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes49_process this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes49_processMotion this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes49_processGD this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes49_processGDGameLayer this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes49_processGDObject this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes49_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes49_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes49_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        bulletGDGameLayer &lt;- jpure ((jindex gameLayerArray (9)))
                        bullet &lt;- jpure ((javaCast (jget (bulletGDGameLayer).gdObject) :: Bullet.Bullet))
                        (GDGameLayer.getYP bulletGDGameLayer) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (Prelude.negate (jio (Bullet.height_Method bullet javaNull)))) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes49_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes49_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id40"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes50_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    gdExtensionGDNodes &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDExtensionGDNodes.GDExtensionGDNodes) (GDExtensionGDNodes.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[42])"/><xsl:text> - </xsl:text><xsl:value-of select="$id41"/><xsl:text> type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes50_process this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes50_processMotion this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes50_processGD this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes50_processGDGameLayer this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes50_processGDObject this gdUtil gameGlobals gdExtensionGDNodes globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes50_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes50_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes50_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        bombGDGameLayer &lt;- jpure ((jindex gameLayerArray (16)))
                        bomb &lt;- jpure ((javaCast (jget (bombGDGameLayer).gdObject) :: Bomb.Bomb))
                        (GDGameLayer.getYP bombGDGameLayer) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &gt; (jio (GDUtil.sceneWindowHeight ((jget gdUtil))))) $ do
                            javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes50_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes50_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id41"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes51_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[43])"/><xsl:text> - </xsl:text><xsl:value-of select="$id42"/><xsl:text> type=CollisionNP parameters=Bomb,Base,,,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes51_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes51_processIndex this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes51_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes51_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes51_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes51_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes51_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).bombGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).baseGDGameLayerList))
                    disjoint &lt;- GDLayerBounds.separateLists gdGameLayerList2 gdGameLayerList
                    when disjoint (javaReturn (False :: Bool))
                    index2 &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index2 &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList2))) $ javaIteration (loop) $ do
                        initialSize2 &lt;- (BasicArrayList.size gdGameLayerList2)
                        gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 (jget index2))) :: GDGameLayer.GDGameLayer))
                        index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                            initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                            gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (16) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (44) (gameLayer)
                                jset result (True)
                            when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                jset index ((jget index) - 1)
                            jset index ((jget index) + 1)
                        when (initialSize2 &gt; (jio (BasicArrayList.size gdGameLayerList2))) $ do
                            jset index2 ((jget index2) - 1)
                        jset index2 ((jget index2) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes51_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index3 :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).bombGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).baseGDGameLayerList))
                    disjoint &lt;- GDLayerBounds.separateLists gdGameLayerList2 gdGameLayerList
                    when disjoint (javaReturn (False :: Bool))
                    gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 index3)) :: GDGameLayer.GDGameLayer))
                    index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                        initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                        gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (16) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (44) (gameLayer)
                            jset result (True)
                        when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                            jset index ((jget index) - 1)
                        jset index ((jget index) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes51_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes51_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        bombGDGameLayerList &lt;- jpure ((jget ((jget globals)).bombGDGameLayerList))
                        (BasicArrayList.size bombGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        bombGDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get bombGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        bomb &lt;- jpure ((javaCast (jget (bombGDGameLayer).gdObject) :: Bomb.Bomb))
                        baseGDGameLayerList &lt;- jpure ((jget ((jget globals)).baseGDGameLayerList))
                        (BasicArrayList.size baseGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        baseGDGameLayer25 &lt;- jpure ((javaCast (jio (BasicArrayList.get baseGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        base25 &lt;- jpure ((javaCast (jget (baseGDGameLayer25).gdObject) :: Base.Base))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface baseGDGameLayer25))) (javaCast baseGDGameLayer25) (javaCast bombGDGameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed baseGDGameLayer25) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text>) ++ " GD Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex gameLayerArray (16) (bombGDGameLayer)
                            jsetIndex gameLayerArray (44) (baseGDGameLayer25)
                            jset result (True)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes51_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes51_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id42"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes52_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gameTickTimeDelayHelper &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GameTickTimeDelayHelper.GameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    resources &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources) (GD0SpecialAnimationGDResources.getInstance)
    eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> &lt;- newIORef ("Event - nodeId=</xsl:text><xsl:value-of select="generate-id($events[74])"/><xsl:text> - </xsl:text><xsl:value-of select="$id73"/><xsl:text> position=29 type=BuiltinCommonInstructions::Standard disable=")
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[44])"/><xsl:text> - </xsl:text><xsl:value-of select="$id43"/><xsl:text> type=Timer parameters=,15,UFOTimer,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes52_process this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes52_processMotion this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes52_processGD this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes52_processGDGameLayer this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes52_processGDObject this gameTickTimeDelayHelper gdUtil gameGlobals globals resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes52_process (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    jset ((jget ((jget globals)).uFOTimerTimeDelayHelper)).delay (((1000 * 15)))
                    (TimeDelayHelper.isTime ((jget ((jget globals)).uFOTimerTimeDelayHelper)) (jget ((jget gameTickTimeDelayHelper)).startTime)) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
                        javaReturn (True)
                    else do
                        javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes52_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes52_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes52_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes52_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="$id73"/><xsl:text> :: IORef (String)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id43"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes53_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    groupLayerManagerListener &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GroupLayerManagerListener.GroupLayerManagerListener) (GroupLayerManagerListener.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[45])"/><xsl:text> - </xsl:text><xsl:value-of select="$id44"/><xsl:text> type=NbObjet parameters=UFO,&lt;,1,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes53_process this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes53_processMotion this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes53_processGD this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processC" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes53_processC this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes53_processGDGameLayer this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes53_processGDObject this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes53_process (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- (GDNode.processC anonymous_)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (result)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes53_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes53_processGD (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes53_processC (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    size &lt;- (GroupLayerManagerListener.getGroupSize ((jget groupLayerManagerListener)) (jget ((jget globals)).uFOGroupInterface))
                    if (size &lt; 1) then do
                        javaReturn (True)
                    else do
                        javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes53_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes53_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id44"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes54_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[46])"/><xsl:text> - </xsl:text><xsl:value-of select="$id45"/><xsl:text> type=SoundStopped parameters=,5,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes54_process this cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes54_processMotion this cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes54_processGD this cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes54_processGDGameLayer this cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes54_processGDObject this cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes54_process (this :: GD0SpecialAnimationConditionGDNodes) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes54_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes54_processGD (this :: GD0SpecialAnimationConditionGDNodes) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes54_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes54_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id45"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes55_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[47])"/><xsl:text> - </xsl:text><xsl:value-of select="$id46"/><xsl:text> type=CollisionNP parameters=UFO,Bullet,,,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes55_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes55_processIndex this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes55_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes55_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes55_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes55_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes55_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).uFOGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                    index2 &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index2 &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList2))) $ javaIteration (loop) $ do
                        initialSize2 &lt;- (BasicArrayList.size gdGameLayerList2)
                        gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 (jget index2))) :: GDGameLayer.GDGameLayer))
                        index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                            initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                            gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (15) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (34) (gameLayer)
                                jset result (True)
                            when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                jset index ((jget index) - 1)
                            jset index ((jget index) + 1)
                        when (initialSize2 &gt; (jio (BasicArrayList.size gdGameLayerList2))) $ do
                            jset index2 ((jget index2) - 1)
                        jset index2 ((jget index2) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes55_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index3 :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).uFOGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                    gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 index3)) :: GDGameLayer.GDGameLayer))
                    index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                        initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                        gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (15) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (34) (gameLayer)
                            jset result (True)
                        when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                            jset index ((jget index) - 1)
                        jset index ((jget index) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes55_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes55_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        bulletGDGameLayerList &lt;- jpure ((jget ((jget globals)).bulletGDGameLayerList))
                        (BasicArrayList.size bulletGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        bulletGDGameLayer25 &lt;- jpure ((javaCast (jio (BasicArrayList.get bulletGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        bullet25 &lt;- jpure ((javaCast (jget (bulletGDGameLayer25).gdObject) :: Bullet.Bullet))
                        uFOGDGameLayerList &lt;- jpure ((jget ((jget globals)).uFOGDGameLayerList))
                        (BasicArrayList.size uFOGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        uFOGDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get uFOGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        uFO &lt;- jpure ((javaCast (jget (uFOGDGameLayer).gdObject) :: UFO.UFO))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface bulletGDGameLayer25))) (javaCast bulletGDGameLayer25) (javaCast uFOGDGameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed bulletGDGameLayer25) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text>) ++ " GD Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex gameLayerArray (15) (uFOGDGameLayer)
                            jsetIndex gameLayerArray (34) (bulletGDGameLayer25)
                            jset result (True)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes55_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes55_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id46"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes56_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    groupLayerManagerListener &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GroupLayerManagerListener.GroupLayerManagerListener) (GroupLayerManagerListener.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[48])"/><xsl:text> - </xsl:text><xsl:value-of select="$id47"/><xsl:text> type=NbObjet parameters=Enemy,=,0,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes56_process this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes56_processMotion this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes56_processGD this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processC" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes56_processC this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes56_processGDGameLayer this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes56_processGDObject this groupLayerManagerListener gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes56_process (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- (GDNode.processC anonymous_)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn (result)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes56_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes56_processGD (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes56_processC (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    size &lt;- (GroupLayerManagerListener.getGroupSize ((jget groupLayerManagerListener)) (jget ((jget globals)).enemyGroupInterface))
                    if (size == 0) then do
                        javaReturn (True)
                    else do
                        javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes56_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes56_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id47"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes57_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[49])"/><xsl:text> - </xsl:text><xsl:value-of select="$id48"/><xsl:text> type=BuiltinCommonInstructions::Or parameters=")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes57_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes57_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes57_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processSub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes57_processSub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotionSub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes57_processMotionSub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processArraySub" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes57_processArraySub this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes57_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes57_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes57_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>))))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        jset result (True)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processSub anonymous_)
                        javaReturn ((jget result))
                    (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>))))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        jset result (True)
                    readIORef result &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processSub anonymous_)
                        javaReturn ((jget result))
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes57_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processMotionSub anonymous_ motionGestureEvent lastMotionGestureInput)
                        javaReturn (True)
                    (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processMotionSub anonymous_ motionGestureEvent lastMotionGestureInput)
                        javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes57_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)))) gameLayerArray) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processArraySub anonymous_ gameLayerArray)
                        javaReturn (True)
                    (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)))) gameLayerArray) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (GDNode.processArraySub anonymous_ gameLayerArray)
                        javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes57_processSub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)))))
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes57_processMotionSub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes57_processArraySub (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                    Control.Monad.void (GDNode.processGD ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)))) gameLayerArray)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes57_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes57_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id48"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes58_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[50])"/><xsl:text> - </xsl:text><xsl:value-of select="$id49"/><xsl:text> type=CollisionNP parameters=Ship,Enemy,,,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes58_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes58_processIndex this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes58_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes58_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes58_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes58_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes58_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).shipGDGameLayerList))
                    enemySize3 &lt;- (BasicArrayList.size ((jget ((jget globals)).enemyGDGameLayerListOfList)))
                    forM_ [0 .. enemySize3 - 1] $ \enemyIndex3 -&gt; javaIteration (pure ()) $ do
                        gdGameLayerList &lt;- jpure (((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).enemyGDGameLayerListOfList)) enemyIndex3)) :: BasicArrayList.BasicArrayList)))
                        index2 &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index2 &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList2))) $ javaIteration (loop) $ do
                            initialSize2 &lt;- (BasicArrayList.size gdGameLayerList2)
                            gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 (jget index2))) :: GDGameLayer.GDGameLayer))
                            index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                            fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                                initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                                gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                                (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                        javaReturn ((jget result))
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (7) (gameLayer2)
                                    jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (25) (gameLayer)
                                    jset result (True)
                                when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                    jset index ((jget index) - 1)
                                jset index ((jget index) + 1)
                            when (initialSize2 &gt; (jio (BasicArrayList.size gdGameLayerList2))) $ do
                                jset index2 ((jget index2) - 1)
                            jset index2 ((jget index2) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes58_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index3 :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).shipGDGameLayerList))
                    enemySize3 &lt;- (BasicArrayList.size ((jget ((jget globals)).enemyGDGameLayerListOfList)))
                    forM_ [0 .. enemySize3 - 1] $ \enemyIndex3 -&gt; javaIteration (pure ()) $ do
                        gdGameLayerList &lt;- jpure (((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).enemyGDGameLayerListOfList)) enemyIndex3)) :: BasicArrayList.BasicArrayList)))
                        gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 index3)) :: GDGameLayer.GDGameLayer))
                        index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                            initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                            gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (7) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (25) (gameLayer)
                                jset result (True)
                            when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                jset index ((jget index) - 1)
                            jset index ((jget index) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes58_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes58_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        shipGDGameLayerList &lt;- jpure ((jget ((jget globals)).shipGDGameLayerList))
                        (BasicArrayList.size shipGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        shipGDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get shipGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        ship &lt;- jpure ((javaCast (jget (shipGDGameLayer).gdObject) :: Ship.Ship))
                        sizeG25 &lt;- (BasicArrayList.size ((jget ((jget globals)).enemyGDGameLayerListOfList)))
                        forM_ [0 .. sizeG25 - 1] $ \indexG25 -&gt; javaIteration (pure ()) $ do
                            enemyGDGameLayerList25 &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget globals)).enemyGDGameLayerListOfList)) indexG25)) :: BasicArrayList.BasicArrayList))
                            (BasicArrayList.size enemyGDGameLayerList25) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                                javaReturn (False)
                            enemyGDGameLayer25 &lt;- jpure ((javaCast (jio (BasicArrayList.get enemyGDGameLayerList25 0)) :: GDGameLayer.GDGameLayer))
                            enemy25 &lt;- jpure ((javaCast (jget (enemyGDGameLayer25).gdObject) :: Enemy.Enemy))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface enemyGDGameLayer25))) (javaCast enemyGDGameLayer25) (javaCast shipGDGameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed enemyGDGameLayer25) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text>) ++ " GD Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex gameLayerArray (7) (shipGDGameLayer)
                                jsetIndex gameLayerArray (25) (enemyGDGameLayer25)
                                jset result (True)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes58_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes58_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id49"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD0SpecialAnimationConditionGDNodes59_ (this :: GD0SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals) (GD0SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[51])"/><xsl:text> - </xsl:text><xsl:value-of select="$id50"/><xsl:text> type=CollisionNP parameters=Ship,Bomb,,,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes59_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processIndex" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes59_processIndex this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes59_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes59_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes59_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD0SpecialAnimationConditionGDNodes59_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD0SpecialAnimationConditionGDNodes59_process (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).shipGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).bombGDGameLayerList))
                    index2 &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index2 &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList2))) $ javaIteration (loop) $ do
                        initialSize2 &lt;- (BasicArrayList.size gdGameLayerList2)
                        gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 (jget index2))) :: GDGameLayer.GDGameLayer))
                        index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                        fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                            initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                            gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                            (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                    javaReturn ((jget result))
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (7) (gameLayer2)
                                jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (41) (gameLayer)
                                jset result (True)
                            when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                                jset index ((jget index) - 1)
                            jset index ((jget index) + 1)
                        when (initialSize2 &gt; (jio (BasicArrayList.size gdGameLayerList2))) $ do
                            jset index2 ((jget index2) - 1)
                        jset index2 ((jget index2) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes59_processIndex (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (index3 :: Int) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    gdGameLayerList2 &lt;- jpure ((jget ((jget globals)).shipGDGameLayerList))
                    gdGameLayerList &lt;- jpure ((jget ((jget globals)).bombGDGameLayerList))
                    gameLayer2 &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList2 index3)) :: GDGameLayer.GDGameLayer))
                    index &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
                    fix $ \loop -&gt; pure () &gt;&gt;= \() -&gt; readIORef index &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &lt; (jio (BasicArrayList.size gdGameLayerList))) $ javaIteration (loop) $ do
                        initialSize &lt;- (BasicArrayList.size gdGameLayerList)
                        gameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get gdGameLayerList (jget index))) :: GDGameLayer.GDGameLayer))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface gameLayer2))) (javaCast gameLayer2) (javaCast gameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed gameLayer2) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) ++ " Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (0) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (1) (gameLayer)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (7) (gameLayer2)
                            jsetIndex ((jget ((jget gameGlobals)).tempGameLayerArray)) (41) (gameLayer)
                            jset result (True)
                        when (initialSize &gt; (jio (BasicArrayList.size gdGameLayerList))) $ do
                            jset index ((jget index) - 1)
                        jset index ((jget index) + 1)
                    Control.Monad.void (GDNode.processStatsE_super anonymous_)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes59_processMotion (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes59_processGD (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    result &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        shipGDGameLayerList &lt;- jpure ((jget ((jget globals)).shipGDGameLayerList))
                        (BasicArrayList.size shipGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        shipGDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get shipGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        ship &lt;- jpure ((javaCast (jget (shipGDGameLayer).gdObject) :: Ship.Ship))
                        bombGDGameLayerList &lt;- jpure ((jget ((jget globals)).bombGDGameLayerList))
                        (BasicArrayList.size bombGDGameLayerList) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                            javaReturn (False)
                        bombGDGameLayer25 &lt;- jpure ((javaCast (jio (BasicArrayList.get bombGDGameLayerList 0)) :: GDGameLayer.GDGameLayer))
                        bomb25 &lt;- jpure ((javaCast (jget (bombGDGameLayer25).gdObject) :: Bomb.Bomb))
                        (CollidableBaseBehavior.isCollision ((jio (GDGameLayer.getCollidableInferface bombGDGameLayer25))) (javaCast bombGDGameLayer25) (javaCast shipGDGameLayer)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                            (GDGameLayer.isDestroyed bombGDGameLayer25) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text>) ++ " GD Collision not allowed is already destroyed") anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                                javaReturn ((jget result))
                            jsetIndex gameLayerArray (7) (shipGDGameLayer)
                            jsetIndex gameLayerArray (41) (bombGDGameLayer25)
                            jset result (True)
                    javaReturn ((jget result))
 ) :: IO (Bool)

anonymousGD0SpecialAnimationConditionGDNodes59_processGDGameLayer (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD0SpecialAnimationConditionGDNodes59_processGDObject (this :: GD0SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id50"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD1SpecialAnimationConditionGDNodes (module GD1SpecialAnimationConditionGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, nullUtil, arrayUtil, stringUtil, eMPTY_STRING, touchScreenFactory, touchMotionGestureFactory, rectangleCollisionUtil, smallIntegerSingletonFactory, groupLayerManagerListener, gameGlobalsFactory, gdNodes, objectStrings, gdNodeStatsFactory, gameTickTimeDelayHelper, gameTickDisplayInfoSingleton, gdBehaviorUtil, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdObjectsFactory, imageResources, resources)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified Any -- same package or java.lang
import qualified GDGameGlobals -- same package or java.lang
import qualified GD1SpecialAnimationGlobals -- same package or java.lang
import qualified GD1GDObjectsFactory -- same package or java.lang
import qualified GD1SpecialAnimationImageResources -- same package or java.lang
import qualified GD1SpecialAnimationGDResources -- same package or java.lang
import qualified GD1LayoutUtil -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDRGameInputProcessor -- org.allbinary.game.input.GDRGameInputProcessor
import qualified HighScore -- org.allbinary.game.score.HighScore
import qualified HighScores -- org.allbinary.game.score.HighScores
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDCustomGameLayer -- org.allbinary.game.layer.GDCustomGameLayer
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified DisplayPointScalar -- org.allbinary.graphics.displayable.screen.DisplayPointScalar
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified TouchScreenFactory -- org.allbinary.input.motion.button.TouchScreenFactory
import qualified LayerDistanceUtil -- org.allbinary.math.LayerDistanceUtil
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified NullRunnable -- org.allbinary.thread.NullRunnable
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified VelocityProperties -- org.allbinary.game.physics.velocity.VelocityProperties
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GenericOperatingSystem -- org.allbinary.logic.system.os.GenericOperatingSystem
import qualified OperatingSystemFactory -- org.allbinary.logic.system.os.OperatingSystemFactory
import qualified ABRunnable -- org.allbinary.thread.ABRunnable
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD1SpecialAnimationConditionGDNodes = GD1SpecialAnimationConditionGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , eMPTY_STRING :: IORef (String)
    , touchScreenFactory :: IORef (TouchScreenFactory.TouchScreenFactory)
    , touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)
    , rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gdNodes :: IORef (GDNodes.GDNodes)
    , objectStrings :: IORef (GDObjectStrings.GDObjectStrings)
    , gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD1GDObjectsFactory.GD1GDObjectsFactory)
    , imageResources :: IORef (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)
    , resources :: IORef (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)
    }

instance JavaNull GD1SpecialAnimationConditionGDNodes where
    javaNull = javaNullRecord "GD1SpecialAnimationConditionGDNodes"

instance JavaEquals GD1SpecialAnimationConditionGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD1SpecialAnimationConditionGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD1SpecialAnimationConditionGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "eMPTY_STRING" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.eMPTY_STRING

instance (a ~ (TouchScreenFactory.TouchScreenFactory)) =&gt; JavaFieldOf.JFieldOf "touchScreenFactory" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.touchScreenFactory

instance (a ~ (TouchMotionGestureFactory.TouchMotionGestureFactory)) =&gt; JavaFieldOf.JFieldOf "touchMotionGestureFactory" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.touchMotionGestureFactory

instance (a ~ (RectangleCollisionUtil.RectangleCollisionUtil)) =&gt; JavaFieldOf.JFieldOf "rectangleCollisionUtil" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.rectangleCollisionUtil

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GroupLayerManagerListener.GroupLayerManagerListener)) =&gt; JavaFieldOf.JFieldOf "groupLayerManagerListener" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.groupLayerManagerListener

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDNodes.GDNodes)) =&gt; JavaFieldOf.JFieldOf "gdNodes" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdNodes

instance (a ~ (GDObjectStrings.GDObjectStrings)) =&gt; JavaFieldOf.JFieldOf "objectStrings" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.objectStrings

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD1GDObjectsFactory.GD1GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD1SpecialAnimationConditionGDNodes a where
    jfieldOf object = object.resources

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD1SpecialAnimationConditionGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    eMPTY_STRING &lt;- newIORef ""
    touchScreenFactory &lt;- newIORef javaNull
    touchMotionGestureFactory &lt;- newIORef javaNull
    rectangleCollisionUtil &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    groupLayerManagerListener &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    gdNodes &lt;- newIORef javaNull
    objectStrings &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    let this = GD1SpecialAnimationConditionGDNodes header_ base nullUtil arrayUtil stringUtil eMPTY_STRING touchScreenFactory touchMotionGestureFactory rectangleCollisionUtil smallIntegerSingletonFactory groupLayerManagerListener gameGlobalsFactory gdNodes objectStrings gdNodeStatsFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
    jregisterLevel header_ this
    pure this

initFields_ :: GD1SpecialAnimationConditionGDNodes -&gt; IO ()
initFields_ this = do
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.eMPTY_STRING ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.touchScreenFactory =&lt;&lt; (TouchScreenFactory.getInstance)
    jset this.touchMotionGestureFactory =&lt;&lt; (TouchMotionGestureFactory.getInstance)
    jset this.rectangleCollisionUtil =&lt;&lt; (RectangleCollisionUtil.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.groupLayerManagerListener =&lt;&lt; (GroupLayerManagerListener.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.gdNodes =&lt;&lt; (GDNodeUtil.getOrCreateInstance ((jio (GDNodeUtil.getInstance))) 1)
    jset this.objectStrings =&lt;&lt; (GDObjectStrings.getInstance)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD1SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD1GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD1SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD1SpecialAnimationGDResources.getInstance)
    pure ()


getInstance :: IO (GD1SpecialAnimationConditionGDNodes)
getInstance = do
        readIORef GD1SpecialAnimationConditionGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD1SpecialAnimationConditionGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD1SpecialAnimationConditionGDNodes.instance_) :: GD1SpecialAnimationConditionGDNodes))

new_ :: IO GD1SpecialAnimationConditionGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD1SpecialAnimationConditionGDNodes -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
            scale &lt;- jpure ((jget ((jio (GD1LayoutUtil.getInstance))).scale))
            scaleLayout &lt;- jpure (1)
            scaleTouchButtons &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
            nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id0"/><xsl:text> &gt;&gt;= anonymousGD1SpecialAnimationConditionGDNodes0_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id1"/><xsl:text> &gt;&gt;= anonymousGD1SpecialAnimationConditionGDNodes1_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)
            nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id2"/><xsl:text> &gt;&gt;= anonymousGD1SpecialAnimationConditionGDNodes2_ this)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


-- Java anonymous class new GDNode() {...}
anonymousGD1SpecialAnimationConditionGDNodes0_ (this :: GD1SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gameGlobalsFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GameGlobalsFactory.GameGlobalsFactory) (GameGlobalsFactory.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[1])"/><xsl:text> - </xsl:text><xsl:value-of select="$id0"/><xsl:text> type=DepartScene parameters=,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes0_process this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes0_processMotion this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes0_processGD this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes0_processGDGameLayer this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes0_processGDObject this gameGlobalsFactory cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD1SpecialAnimationConditionGDNodes0_process (this :: GD1SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    readIORef ((jget gameGlobalsFactory)).newCanvas &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                        javaReturn (True)
                    javaReturn (False)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes0_processMotion (this :: GD1SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes0_processGD (this :: GD1SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes0_processGDGameLayer (this :: GD1SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD1SpecialAnimationConditionGDNodes0_processGDObject (this :: GD1SpecialAnimationConditionGDNodes) (gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id0"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD1SpecialAnimationConditionGDNodes1_ (this :: GD1SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    touchMotionGestureFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: TouchMotionGestureFactory.TouchMotionGestureFactory) (TouchMotionGestureFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals) (GD1SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[2])"/><xsl:text> - </xsl:text><xsl:value-of select="$id1"/><xsl:text> type=SourisBouton parameters=,Left,")
    released &lt;- newIORef (True)
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes1_process this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes1_processMotion this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes1_processReleased this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes1_processGD this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes1_processGDGameLayer this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> released anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes1_processGDObject this touchMotionGestureFactory gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> released anonymous_)
    pure anonymous_

anonymousGD1SpecialAnimationConditionGDNodes1_process (this :: GD1SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)))))
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes1_processMotion (this :: GD1SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    (MotionGestureEvent.getMotionGesture motionGestureEvent) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget touchMotionGestureFactory)).rELEASED)) $ do
                        jset released (True)
                        javaReturn (False)
                    (MotionGestureEvent.getMotionGesture motionGestureEvent) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget touchMotionGestureFactory)).pRESSED)) $ do
                        jset released (False)
                    readIORef released &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        javaReturn (False)
                    Control.Monad.void (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes1_processReleased (this :: GD1SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processReleasedStats_j0 anonymous_)
                    Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)))))
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes1_processGD (this :: GD1SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes1_processGDGameLayer (this :: GD1SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD1SpecialAnimationConditionGDNodes1_processGDObject (this :: GD1SpecialAnimationConditionGDNodes) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id1"/><xsl:text> :: IORef (String)) (released :: IORef (Bool)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDNode() {...}
anonymousGD1SpecialAnimationConditionGDNodes2_ (this :: GD1SpecialAnimationConditionGDNodes) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals) (GD1SpecialAnimationGlobals.getInstance)
    cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> &lt;- newIORef ("Condition nodeId=</xsl:text><xsl:value-of select="generate-id($conditions[3])"/><xsl:text> - </xsl:text><xsl:value-of select="$id2"/><xsl:text> type=AnyKeyPressed parameters=,")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes2_process this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes2_processMotion this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGD" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes2_processGD this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDGameLayer" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes2_processGDGameLayer this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processGDObject" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes2_processGDObject this gdUtil gameGlobals globals cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD1SpecialAnimationConditionGDNodes2_process (this :: GD1SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processStats_super anonymous_)
                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS))
                    assignedValue &lt;- (GDRGameInputProcessor.new_ &gt;&gt;= anonymousGD1SpecialAnimationConditionGDNodes3_ this)
                    jsetIndex ((jget (javaCast ((jget globals)) :: GDSceneGlobals.GDSceneGlobals).anyKeyProcessorArray)) (0) (javaCast assignedValue)
                    assignedValue &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="$id2"/><xsl:text>)
                    jsetIndex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) (assignedValue)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes2_processMotion (this :: GD1SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processMotionStats_super anonymous_ motionGestureEvent)
                    javaReturn =&lt;&lt; (GDNode.process anonymous_)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes2_processGD (this :: GD1SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayerArray :: JavaArray (GDGameLayer.GDGameLayer)) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (GDNode.processGDStats_super anonymous_ gameLayerArray)
                    Control.Exception.handle (\(e :: JavaException) -&gt; do
                        Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (anonymous_)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).eXCEPTION_LABEL) ++ (jget cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) anonymous_ (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (anonymous_)))).pROCESS) e)
                        ) $ do
                        javaReturn =&lt;&lt; (GDNode.process anonymous_)
                    javaReturn (True)
 ) :: IO (Bool)

anonymousGD1SpecialAnimationConditionGDNodes2_processGDGameLayer (this :: GD1SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gameLayer :: GDGameLayer.GDGameLayer) (x :: Int) (y :: Int) = ( do
                    gdObject &lt;- jpure ((jget (gameLayer).gdObject))
                    Control.Monad.void (GDNode.processGDObject anonymous_ gdObject x y)
                    pure ()
 ) :: IO (())

anonymousGD1SpecialAnimationConditionGDNodes2_processGDObject (this :: GD1SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (cONDITION_AS_STRING_</xsl:text><xsl:value-of select="$id2"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) (gdObject :: GDObject.GDObject) (x :: Int) (y :: Int) = ( do
                    javaThrow ((JavaException "RuntimeException" ""))
                    pure ()
 ) :: IO (())

-- Java anonymous class new GDRGameInputProcessor() {...}
anonymousGD1SpecialAnimationConditionGDNodes3_ (this :: GD1SpecialAnimationConditionGDNodes) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    globals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals) (GD1SpecialAnimationGlobals.getInstance)
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes3_process this gdUtil gameGlobals globals anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD1SpecialAnimationConditionGDNodes3_processReleased this gdUtil gameGlobals globals anonymous_)
    pure anonymous_

anonymousGD1SpecialAnimationConditionGDNodes3_process (this :: GD1SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (keyAsInteger :: Int) = ( do
                            Control.Monad.void (GameInputProcessor.process ((jget (anonymous_).releasedGameInputProcessor)) allbinaryLayerManager keyAsInteger)
                            Control.Monad.void (GDNode.process ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)))))
                            pure ()
 ) :: IO (())

anonymousGD1SpecialAnimationConditionGDNodes3_processReleased (this :: GD1SpecialAnimationConditionGDNodes) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) (anonymous_ :: GDRGameInputProcessor.GDRGameInputProcessor) (allbinaryLayerManager :: AllBinaryLayerManager.AllBinaryLayerManager) (keyAsInteger :: Int) = ( do
                            Control.Monad.void (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)))))
                            Control.Monad.void (GameInputProcessor.processReleased ((jget (anonymous_).releasedGameInputProcessor)) allbinaryLayerManager keyAsInteger)
                            pure ()
 ) :: IO (())

</xsl:text>
</xsl:template>
</xsl:stylesheet>
