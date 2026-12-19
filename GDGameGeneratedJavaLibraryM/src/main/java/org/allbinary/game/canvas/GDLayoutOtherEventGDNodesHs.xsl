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
<xsl:variable name="id0" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($events[4]),2)) - 65536"/>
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
module GD0SpecialAnimationOtherEventGDNodes (module GD0SpecialAnimationOtherEventGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, stringUtil, nullUtil, arrayUtil, gameTickDisplayInfoSingleton, smallIntegerSingletonFactory, objectStrings, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdObjectsFactory, imageResources, resources)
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
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
import qualified GD0BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

default (Int, Int64, Double)

data GD0SpecialAnimationOtherEventGDNodes = GD0SpecialAnimationOtherEventGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , stringUtil :: IORef (StringUtil.StringUtil)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , objectStrings :: IORef (GDObjectStrings.GDObjectStrings)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD0GDObjectsFactory.GD0GDObjectsFactory)
    , imageResources :: IORef (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)
    , resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)
    }

instance JavaNull GD0SpecialAnimationOtherEventGDNodes where
    javaNull = javaNullRecord "GD0SpecialAnimationOtherEventGDNodes"

instance JavaEquals GD0SpecialAnimationOtherEventGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD0SpecialAnimationOtherEventGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD0SpecialAnimationOtherEventGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GDObjectStrings.GDObjectStrings)) =&gt; JavaFieldOf.JFieldOf "objectStrings" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.objectStrings

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD0GDObjectsFactory.GD0GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD0SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.resources

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD0SpecialAnimationOtherEventGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    objectStrings &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    let this = GD0SpecialAnimationOtherEventGDNodes header_ base stringUtil nullUtil arrayUtil gameTickDisplayInfoSingleton smallIntegerSingletonFactory objectStrings gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
    jregisterLevel header_ this
    pure this

initFields_ :: GD0SpecialAnimationOtherEventGDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.objectStrings =&lt;&lt; (GDObjectStrings.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD0SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD0GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD0SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD0SpecialAnimationGDResources.getInstance)
    pure ()


getInstance :: IO (GD0SpecialAnimationOtherEventGDNodes)
getInstance = do
        readIORef GD0SpecialAnimationOtherEventGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD0SpecialAnimationOtherEventGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD0SpecialAnimationOtherEventGDNodes.instance_) :: GD0SpecialAnimationOtherEventGDNodes))

new_ :: IO GD0SpecialAnimationOtherEventGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD0SpecialAnimationOtherEventGDNodes -&gt; IO ()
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
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id7"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id8"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id9"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id10"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id11"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id12"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id13"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id14"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id15"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id16"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id17"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id18"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id19"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id20"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id21"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id22"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id23"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id24"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id25"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id26"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id27"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id28"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id29"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id30"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id31"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id32"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id33"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id34"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id35"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id36"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id37"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id38"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id39"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id40"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id41"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id42"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id43"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id44"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id45"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id46"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id47"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id48"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id49"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id50"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id51"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id52"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id53"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id54"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id55"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id56"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id57"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id58"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id59"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id60"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id61"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id62"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id63"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id64"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id65"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id66"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id67"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id68"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id69"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id70"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id71"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id72"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id73"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id74"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id75"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id76"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)) (javaCast ((jget ((jio (GD0BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)))
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD1SpecialAnimationOtherEventGDNodes (module GD1SpecialAnimationOtherEventGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, stringUtil, nullUtil, arrayUtil, gameTickDisplayInfoSingleton, smallIntegerSingletonFactory, objectStrings, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdObjectsFactory, imageResources, resources)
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
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GD1BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes
import qualified GD1BuiltIn1GDNodes -- org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes
import qualified GD1BuiltIn0GDNodes -- org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes

default (Int, Int64, Double)

data GD1SpecialAnimationOtherEventGDNodes = GD1SpecialAnimationOtherEventGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , stringUtil :: IORef (StringUtil.StringUtil)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , objectStrings :: IORef (GDObjectStrings.GDObjectStrings)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD1GDObjectsFactory.GD1GDObjectsFactory)
    , imageResources :: IORef (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)
    , resources :: IORef (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)
    }

instance JavaNull GD1SpecialAnimationOtherEventGDNodes where
    javaNull = javaNullRecord "GD1SpecialAnimationOtherEventGDNodes"

instance JavaEquals GD1SpecialAnimationOtherEventGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD1SpecialAnimationOtherEventGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD1SpecialAnimationOtherEventGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GDObjectStrings.GDObjectStrings)) =&gt; JavaFieldOf.JFieldOf "objectStrings" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.objectStrings

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD1GDObjectsFactory.GD1GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD1SpecialAnimationOtherEventGDNodes a where
    jfieldOf object = object.resources

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD1SpecialAnimationOtherEventGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    objectStrings &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    let this = GD1SpecialAnimationOtherEventGDNodes header_ base stringUtil nullUtil arrayUtil gameTickDisplayInfoSingleton smallIntegerSingletonFactory objectStrings gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
    jregisterLevel header_ this
    pure this

initFields_ :: GD1SpecialAnimationOtherEventGDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.objectStrings =&lt;&lt; (GDObjectStrings.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD1SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD1GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD1SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD1SpecialAnimationGDResources.getInstance)
    pure ()


getInstance :: IO (GD1SpecialAnimationOtherEventGDNodes)
getInstance = do
        readIORef GD1SpecialAnimationOtherEventGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD1SpecialAnimationOtherEventGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD1SpecialAnimationOtherEventGDNodes.instance_) :: GD1SpecialAnimationOtherEventGDNodes))

new_ :: IO GD1SpecialAnimationOtherEventGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD1SpecialAnimationOtherEventGDNodes -&gt; IO ()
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
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) (javaCast ((jget ((jio (GD1BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id77"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>)) (javaCast ((jget ((jio (GD1BuiltIn1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id78"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>)) (javaCast ((jget ((jio (GD1BuiltIn0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>)))
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


</xsl:text>
</xsl:template>
</xsl:stylesheet>
