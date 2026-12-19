<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--game
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, module GDSceneGlobals) where

import GDSceneGlobals hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name0"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstanceOrCreate, getInstanceOrCreate_super, getInstanceOrCreate_impl, getInstance, getInstance_super, getInstance_impl, reset, reset_super, reset_impl, layerManagerEventListenerRemove, layerManagerEventListenerRemove_super, layerManagerEventListenerRemove_impl, instance_, logUtil, commonStrings, stringUtil, eMPTY_STRING, nullUtil, arrayUtil, groupFactory, gameTickDisplayInfoSingleton, smallIntegerSingletonFactory, pointFactory, gdNodeUtil, touchMotionGestureFactory, pROCESS_RELEASE, highscoreSubmissionComplete, landscapeBasesGDNode, portraitBasesGDNode, graphics, eNEMY_OBJECT_GROUPS_NAME, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList, </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList, iNVADER, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList, sHIP, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList, destroyOutsideBehavior, </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList, iNVADER1_OBJECT_NAME, iNVADER2_OBJECT_NAME, iNVADER3_OBJECT_NAME, sHIP_OBJECT_NAME, bACKGROUND_OBJECT_NAME, bULLET_OBJECT_NAME, lEFT_OBJECT_NAME, rIGHT_OBJECT_NAME, fIRE_OBJECT_NAME, sCORETEXT_OBJECT_NAME, sCORENUM_OBJECT_NAME, </xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME, bOMB_OBJECT_NAME, cOUNT_OBJECT_NAME, bOMBTEXTNUM_OBJECT_NAME, bASE_OBJECT_NAME, gdUtil, gameGlobals, gdExtensionGDNodes, sPRITE, tEXTOBJECT__TEXT, </xsl:text><xsl:value-of select="$name17"/><xsl:text>, </xsl:text><xsl:value-of select="$name18"/><xsl:text>, </xsl:text><xsl:value-of select="$name19"/><xsl:text>, </xsl:text><xsl:value-of select="$name20"/><xsl:text>, </xsl:text><xsl:value-of select="$name21"/><xsl:text>, </xsl:text><xsl:value-of select="$name22"/><xsl:text>, </xsl:text><xsl:value-of select="$name23"/><xsl:text>, </xsl:text><xsl:value-of select="$name24"/><xsl:text>, </xsl:text><xsl:value-of select="$name25"/><xsl:text>, </xsl:text><xsl:value-of select="$name26"/><xsl:text>, </xsl:text><xsl:value-of select="$name27"/><xsl:text>, </xsl:text><xsl:value-of select="$name28"/><xsl:text>, invaderTimerTimeDelayHelper, mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>, </xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper, eventListenerInterfaceLastPoint, lastPointGDNode, inUseMotionEventListIndex, processingMotionEventListIndex, motionEventListOfList, inUseScrollingMotionEventListIndex, processingScrollingMotionEventListIndex, scrollingMotionEventListOfList, lastMotionGestureInput, lastScrollingMotionGestureInput, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList, layerManagerEventListener)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified CustomTextAnimation -- org.allbinary.animation.text.CustomTextAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified DestroyOutsideBehavior -- org.allbinary.game.layer.behavior.DestroyOutsideBehavior
import qualified GDBehavior -- org.allbinary.game.layer.behavior.GDBehavior
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayerStrings -- org.allbinary.game.layer.GDGameLayerStrings
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified </xsl:text><xsl:value-of select="$name29"/><xsl:text>MotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name29"/><xsl:text>MotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LayerManagerEvent -- org.allbinary.layer.event.LayerManagerEvent
import qualified LayerManagerEventHandler -- org.allbinary.layer.event.LayerManagerEventHandler
import qualified LayerManagerEventListener -- org.allbinary.layer.event.LayerManagerEventListener
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDSceneGlobals

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text> :: GDSceneGlobals.GDSceneGlobals
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , eMPTY_STRING :: IORef (String)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , groupFactory :: IORef (GroupFactory.GroupFactory)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , gdNodeUtil :: IORef (GDNodeUtil.GDNodeUtil)
    , touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)
    , pROCESS_RELEASE :: IORef (String)
    , highscoreSubmissionComplete :: IORef (Bool)
    , landscapeBasesGDNode :: IORef (GDNode.GDNode)
    , portraitBasesGDNode :: IORef (GDNode.GDNode)
    , graphics :: IORef (Graphics.Graphics)
    , eNEMY_OBJECT_GROUPS_NAME :: IORef (String)
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , iNVADER :: IORef (String)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , sHIP :: IORef (String)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , destroyOutsideBehavior :: IORef (GDBehavior.GDBehavior)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , iNVADER1_OBJECT_NAME :: IORef (String)
    , iNVADER2_OBJECT_NAME :: IORef (String)
    , iNVADER3_OBJECT_NAME :: IORef (String)
    , sHIP_OBJECT_NAME :: IORef (String)
    , bACKGROUND_OBJECT_NAME :: IORef (String)
    , bULLET_OBJECT_NAME :: IORef (String)
    , lEFT_OBJECT_NAME :: IORef (String)
    , rIGHT_OBJECT_NAME :: IORef (String)
    , fIRE_OBJECT_NAME :: IORef (String)
    , sCORETEXT_OBJECT_NAME :: IORef (String)
    , sCORENUM_OBJECT_NAME :: IORef (String)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME :: IORef (String)
    , bOMB_OBJECT_NAME :: IORef (String)
    , cOUNT_OBJECT_NAME :: IORef (String)
    , bOMBTEXTNUM_OBJECT_NAME :: IORef (String)
    , bASE_OBJECT_NAME :: IORef (String)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , sPRITE :: IORef (String)
    , tEXTOBJECT__TEXT :: IORef (String)
    , </xsl:text><xsl:value-of select="$name17"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name18"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name19"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name20"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name21"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name22"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name23"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name24"/><xsl:text> :: IORef (Int64)
    , </xsl:text><xsl:value-of select="$name25"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name26"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name27"/><xsl:text> :: IORef (Int)
    , </xsl:text><xsl:value-of select="$name28"/><xsl:text> :: IORef (Int)
    , invaderTimerTimeDelayHelper :: IORef (TimeDelayHelper.TimeDelayHelper)
    , mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> :: IORef (GDNode.GDNode)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper :: IORef (TimeDelayHelper.TimeDelayHelper)
    , eventListenerInterfaceLastPoint :: IORef (GDMotionGestureEventListener.GDMotionGestureEventListener)
    , lastPointGDNode :: IORef (GDNode.GDNode)
    , inUseMotionEventListIndex :: IORef (Int)
    , processingMotionEventListIndex :: IORef (Int)
    , motionEventListOfList :: IORef (JavaArray (BasicArrayList.BasicArrayList))
    , inUseScrollingMotionEventListIndex :: IORef (Int)
    , processingScrollingMotionEventListIndex :: IORef (Int)
    , scrollingMotionEventListOfList :: IORef (JavaArray (BasicArrayList.BasicArrayList))
    , lastMotionGestureInput :: IORef (MotionGestureInput.MotionGestureInput)
    , lastScrollingMotionGestureInput :: IORef (MotionGestureInput.MotionGestureInput)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , layerManagerEventListener :: IORef (LayerManagerEventListener.LayerManagerEventListener)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDSceneGlobals.GDSceneGlobals) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) =&gt; JavaFieldOf.JFieldOf "commonStrings" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.commonStrings

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.stringUtil

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "eMPTY_STRING" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.eMPTY_STRING

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GroupFactory.GroupFactory)) =&gt; JavaFieldOf.JFieldOf "groupFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.groupFactory

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.pointFactory

instance (a ~ (GDNodeUtil.GDNodeUtil)) =&gt; JavaFieldOf.JFieldOf "gdNodeUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gdNodeUtil

instance (a ~ (TouchMotionGestureFactory.TouchMotionGestureFactory)) =&gt; JavaFieldOf.JFieldOf "touchMotionGestureFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.touchMotionGestureFactory

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "pROCESS_RELEASE" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.pROCESS_RELEASE

instance (a ~ (Bool)) =&gt; JavaFieldOf.JFieldOf "highscoreSubmissionComplete" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.highscoreSubmissionComplete

instance (a ~ (GDNode.GDNode)) =&gt; JavaFieldOf.JFieldOf "landscapeBasesGDNode" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.landscapeBasesGDNode

instance (a ~ (GDNode.GDNode)) =&gt; JavaFieldOf.JFieldOf "portraitBasesGDNode" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.portraitBasesGDNode

instance (a ~ (Graphics.Graphics)) =&gt; JavaFieldOf.JFieldOf "graphics" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.graphics

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "eNEMY_OBJECT_GROUPS_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.eNEMY_OBJECT_GROUPS_NAME

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.iNVADER

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sHIP" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.sHIP

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (GDBehavior.GDBehavior)) =&gt; JavaFieldOf.JFieldOf "destroyOutsideBehavior" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.destroyOutsideBehavior

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER1_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.iNVADER1_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER2_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.iNVADER2_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER3_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.iNVADER3_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sHIP_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.sHIP_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.bACKGROUND_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bULLET_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.bULLET_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "lEFT_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.lEFT_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "rIGHT_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.rIGHT_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "fIRE_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.fIRE_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORETEXT_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.sCORETEXT_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORENUM_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.sCORENUM_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMB_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.bOMB_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "cOUNT_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.cOUNT_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMBTEXTNUM_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.bOMBTEXTNUM_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bASE_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.bASE_OBJECT_NAME

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sPRITE" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.sPRITE

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "tEXTOBJECT__TEXT" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.tEXTOBJECT__TEXT

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name17"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name17"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name18"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name18"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name19"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name19"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name20"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name20"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name21"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name21"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name22"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name22"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name23"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name23"/><xsl:text>

instance (a ~ (Int64)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name24"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name24"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name25"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name25"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name26"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name26"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name27"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name27"/><xsl:text>

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name28"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name28"/><xsl:text>

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "invaderTimerTimeDelayHelper" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.invaderTimerTimeDelayHelper

instance (a ~ (GDNode.GDNode)) =&gt; JavaFieldOf.JFieldOf "mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper

instance (a ~ (GDMotionGestureEventListener.GDMotionGestureEventListener)) =&gt; JavaFieldOf.JFieldOf "eventListenerInterfaceLastPoint" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.eventListenerInterfaceLastPoint

instance (a ~ (GDNode.GDNode)) =&gt; JavaFieldOf.JFieldOf "lastPointGDNode" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.lastPointGDNode

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "inUseMotionEventListIndex" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.inUseMotionEventListIndex

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "processingMotionEventListIndex" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.processingMotionEventListIndex

instance (a ~ (JavaArray (BasicArrayList.BasicArrayList))) =&gt; JavaFieldOf.JFieldOf "motionEventListOfList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.motionEventListOfList

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "inUseScrollingMotionEventListIndex" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.inUseScrollingMotionEventListIndex

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "processingScrollingMotionEventListIndex" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.processingScrollingMotionEventListIndex

instance (a ~ (JavaArray (BasicArrayList.BasicArrayList))) =&gt; JavaFieldOf.JFieldOf "scrollingMotionEventListOfList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.scrollingMotionEventListOfList

instance (a ~ (MotionGestureInput.MotionGestureInput)) =&gt; JavaFieldOf.JFieldOf "lastMotionGestureInput" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.lastMotionGestureInput

instance (a ~ (MotionGestureInput.MotionGestureInput)) =&gt; JavaFieldOf.JFieldOf "lastScrollingMotionGestureInput" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.lastScrollingMotionGestureInput

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (LayerManagerEventListener.LayerManagerEventListener)) =&gt; JavaFieldOf.JFieldOf "layerManagerEventListener" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.layerManagerEventListener

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
newRecord_ = do
    </xsl:text><xsl:value-of select="$name0"/><xsl:text> &lt;- GDSceneGlobals.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name0"/><xsl:text>.header_
    logUtil &lt;- newIORef javaNull
    commonStrings &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    eMPTY_STRING &lt;- newIORef ""
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    groupFactory &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    gdNodeUtil &lt;- newIORef javaNull
    touchMotionGestureFactory &lt;- newIORef javaNull
    pROCESS_RELEASE &lt;- newIORef ""
    highscoreSubmissionComplete &lt;- newIORef False
    landscapeBasesGDNode &lt;- newIORef javaNull
    portraitBasesGDNode &lt;- newIORef javaNull
    graphics &lt;- newIORef javaNull
    eNEMY_OBJECT_GROUPS_NAME &lt;- newIORef ""
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList &lt;- newIORef javaNull
    iNVADER &lt;- newIORef ""
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList &lt;- newIORef javaNull
    sHIP &lt;- newIORef ""
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    destroyOutsideBehavior &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    iNVADER1_OBJECT_NAME &lt;- newIORef ""
    iNVADER2_OBJECT_NAME &lt;- newIORef ""
    iNVADER3_OBJECT_NAME &lt;- newIORef ""
    sHIP_OBJECT_NAME &lt;- newIORef ""
    bACKGROUND_OBJECT_NAME &lt;- newIORef ""
    bULLET_OBJECT_NAME &lt;- newIORef ""
    lEFT_OBJECT_NAME &lt;- newIORef ""
    rIGHT_OBJECT_NAME &lt;- newIORef ""
    fIRE_OBJECT_NAME &lt;- newIORef ""
    sCORETEXT_OBJECT_NAME &lt;- newIORef ""
    sCORENUM_OBJECT_NAME &lt;- newIORef ""
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME &lt;- newIORef ""
    bOMB_OBJECT_NAME &lt;- newIORef ""
    cOUNT_OBJECT_NAME &lt;- newIORef ""
    bOMBTEXTNUM_OBJECT_NAME &lt;- newIORef ""
    bASE_OBJECT_NAME &lt;- newIORef ""
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    sPRITE &lt;- newIORef ""
    tEXTOBJECT__TEXT &lt;- newIORef ""
    </xsl:text><xsl:value-of select="$name17"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name18"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name19"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name20"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name21"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name22"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name23"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name24"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name25"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name26"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name27"/><xsl:text> &lt;- newIORef 0
    </xsl:text><xsl:value-of select="$name28"/><xsl:text> &lt;- newIORef 0
    invaderTimerTimeDelayHelper &lt;- newIORef javaNull
    mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper &lt;- newIORef javaNull
    eventListenerInterfaceLastPoint &lt;- newIORef javaNull
    lastPointGDNode &lt;- newIORef javaNull
    inUseMotionEventListIndex &lt;- newIORef 0
    processingMotionEventListIndex &lt;- newIORef 0
    motionEventListOfList &lt;- newIORef javaNull
    inUseScrollingMotionEventListIndex &lt;- newIORef 0
    processingScrollingMotionEventListIndex &lt;- newIORef 0
    scrollingMotionEventListOfList &lt;- newIORef javaNull
    lastMotionGestureInput &lt;- newIORef javaNull
    lastScrollingMotionGestureInput &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    layerManagerEventListener &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals header_ </xsl:text><xsl:value-of select="$name0"/><xsl:text> logUtil commonStrings stringUtil eMPTY_STRING nullUtil arrayUtil groupFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory pointFactory gdNodeUtil touchMotionGestureFactory pROCESS_RELEASE highscoreSubmissionComplete landscapeBasesGDNode portraitBasesGDNode graphics eNEMY_OBJECT_GROUPS_NAME </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList iNVADER </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList sHIP </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList destroyOutsideBehavior </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList iNVADER1_OBJECT_NAME iNVADER2_OBJECT_NAME iNVADER3_OBJECT_NAME sHIP_OBJECT_NAME bACKGROUND_OBJECT_NAME bULLET_OBJECT_NAME lEFT_OBJECT_NAME rIGHT_OBJECT_NAME fIRE_OBJECT_NAME sCORETEXT_OBJECT_NAME sCORENUM_OBJECT_NAME </xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME bOMB_OBJECT_NAME cOUNT_OBJECT_NAME bOMBTEXTNUM_OBJECT_NAME bASE_OBJECT_NAME gdUtil gameGlobals gdExtensionGDNodes sPRITE tEXTOBJECT__TEXT </xsl:text><xsl:value-of select="$name17"/><xsl:text> </xsl:text><xsl:value-of select="$name18"/><xsl:text> </xsl:text><xsl:value-of select="$name19"/><xsl:text> </xsl:text><xsl:value-of select="$name20"/><xsl:text> </xsl:text><xsl:value-of select="$name21"/><xsl:text> </xsl:text><xsl:value-of select="$name22"/><xsl:text> </xsl:text><xsl:value-of select="$name23"/><xsl:text> </xsl:text><xsl:value-of select="$name24"/><xsl:text> </xsl:text><xsl:value-of select="$name25"/><xsl:text> </xsl:text><xsl:value-of select="$name26"/><xsl:text> </xsl:text><xsl:value-of select="$name27"/><xsl:text> </xsl:text><xsl:value-of select="$name28"/><xsl:text> invaderTimerTimeDelayHelper mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> </xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper eventListenerInterfaceLastPoint lastPointGDNode inUseMotionEventListIndex processingMotionEventListIndex motionEventListOfList inUseScrollingMotionEventListIndex processingScrollingMotionEventListIndex scrollingMotionEventListOfList lastMotionGestureInput lastScrollingMotionGestureInput </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList layerManagerEventListener
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "layerManagerEventListenerRemove" (\() -&gt; layerManagerEventListenerRemove_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.commonStrings =&lt;&lt; (CommonStrings.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.eMPTY_STRING ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.groupFactory =&lt;&lt; (GroupFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.gdNodeUtil =&lt;&lt; (GDNodeUtil.getInstance)
    jset this.touchMotionGestureFactory =&lt;&lt; (TouchMotionGestureFactory.getInstance)
    jset this.pROCESS_RELEASE ("processReleased")
    jset this.highscoreSubmissionComplete (False)
    jset this.landscapeBasesGDNode ((jget ((jget (this).gdNodeUtil)).nULL_GDNODE))
    jset this.portraitBasesGDNode ((jget ((jget (this).gdNodeUtil)).nULL_GDNODE))
    jset this.graphics =&lt;&lt; (Graphics.new_)
    jset this.eNEMY_OBJECT_GROUPS_NAME ("</xsl:text><xsl:value-of select="$name30"/><xsl:text>")
    jset this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface =&lt;&lt; (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).eNEMY_OBJECT_GROUPS_NAME))
    jset this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.iNVADER ("Invader")
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.sHIP ("</xsl:text><xsl:value-of select="$name31"/><xsl:text>")
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.destroyOutsideBehavior =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDBehavior.GDBehavior) (DestroyOutsideBehavior.new_))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.iNVADER1_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name32"/><xsl:text>")
    jset this.iNVADER2_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name33"/><xsl:text>")
    jset this.iNVADER3_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name34"/><xsl:text>")
    jset this.sHIP_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name31"/><xsl:text>")
    jset this.bACKGROUND_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name35"/><xsl:text>")
    jset this.bULLET_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name36"/><xsl:text>")
    jset this.lEFT_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name37"/><xsl:text>")
    jset this.rIGHT_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name38"/><xsl:text>")
    jset this.fIRE_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name39"/><xsl:text>")
    jset this.sCORETEXT_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name40"/><xsl:text>")
    jset this.sCORENUM_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name41"/><xsl:text>")
    jset this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name42"/><xsl:text>")
    jset this.bOMB_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name43"/><xsl:text>")
    jset this.cOUNT_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name44"/><xsl:text>")
    jset this.bOMBTEXTNUM_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name45"/><xsl:text>")
    jset this.bASE_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name29"/><xsl:text>")
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.sPRITE ((jget ((jget (this).gameGlobals)).sPRITE))
    jset this.tEXTOBJECT__TEXT ((jget ((jget (this).gameGlobals)).tEXTOBJECT__TEXT))
    jset this.</xsl:text><xsl:value-of select="$name17"/><xsl:text> (</xsl:text><xsl:value-of select="$name46"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name18"/><xsl:text> (</xsl:text><xsl:value-of select="$name47"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name19"/><xsl:text> (</xsl:text><xsl:value-of select="$name48"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name20"/><xsl:text> (</xsl:text><xsl:value-of select="$name49"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name21"/><xsl:text> (</xsl:text><xsl:value-of select="$name50"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name22"/><xsl:text> (</xsl:text><xsl:value-of select="$name51"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name23"/><xsl:text> (</xsl:text><xsl:value-of select="$name52"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name24"/><xsl:text> (</xsl:text><xsl:value-of select="$name53"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name25"/><xsl:text> (</xsl:text><xsl:value-of select="$name54"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name26"/><xsl:text> (</xsl:text><xsl:value-of select="$name55"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name27"/><xsl:text> (</xsl:text><xsl:value-of select="$name56"/><xsl:text>)
    jset this.</xsl:text><xsl:value-of select="$name28"/><xsl:text> (</xsl:text><xsl:value-of select="$name57"/><xsl:text>)
    jset this.invaderTimerTimeDelayHelper =&lt;&lt; (TimeDelayHelper.new_1 (Prelude.fromInteger (jnumericInteger (((1000 * (jio (GDUtil.variable_overload1 ((jget (this).gdUtil)) (jget (this).</xsl:text><xsl:value-of select="$name19"/><xsl:text>)))) `quot` (jio (GDUtil.globalVariable_overload4 ((jget (this).gdUtil)) (jget ((jget (this).gameGlobals)).defaultDenominator))))))))
    jset this.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> ((jget ((jget (this).gdNodeUtil)).nULL_GDNODE))
    jset this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper =&lt;&lt; (TimeDelayHelper.new_1 ((1000 * 15)))
    jset this.eventListenerInterfaceLastPoint (GDMotionGestureEventListener.nULL_GD_MOTION_GESTURE_EVENT_LISTENER)
    jset this.lastPointGDNode ((jget ((jget (this).gdNodeUtil)).nULL_GDNODE))
    jset this.inUseMotionEventListIndex (0)
    jset this.processingMotionEventListIndex (0)
    jset this.motionEventListOfList ((jarrayFromList [(javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList)]))
    jset this.inUseScrollingMotionEventListIndex (0)
    jset this.processingScrollingMotionEventListIndex (0)
    jset this.scrollingMotionEventListOfList ((jarrayFromList [(javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList)]))
    jset this.lastMotionGestureInput ((jget ((jget (this).touchMotionGestureFactory)).nO_MOTION))
    jset this.lastScrollingMotionGestureInput ((jget ((jget (this).touchMotionGestureFactory)).nO_MOTION))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    pure ()


getInstanceOrCreate :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
getInstanceOrCreate = do
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
getInstance = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))

reset_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO (())
reset_impl this = do
        jset (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text> (</xsl:text><xsl:value-of select="$name46"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name18"/><xsl:text> (</xsl:text><xsl:value-of select="$name47"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name19"/><xsl:text> (</xsl:text><xsl:value-of select="$name48"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name20"/><xsl:text> (</xsl:text><xsl:value-of select="$name49"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name21"/><xsl:text> (</xsl:text><xsl:value-of select="$name50"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name22"/><xsl:text> (</xsl:text><xsl:value-of select="$name51"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name23"/><xsl:text> (</xsl:text><xsl:value-of select="$name52"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name24"/><xsl:text> (</xsl:text><xsl:value-of select="$name53"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name25"/><xsl:text> (</xsl:text><xsl:value-of select="$name54"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name26"/><xsl:text> (</xsl:text><xsl:value-of select="$name55"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name27"/><xsl:text> (</xsl:text><xsl:value-of select="$name56"/><xsl:text>)
        jset (this).</xsl:text><xsl:value-of select="$name28"/><xsl:text> (</xsl:text><xsl:value-of select="$name57"/><xsl:text>)
        pure ()

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO ()
init_ this = do
        GDSceneGlobals.init_ this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>
        initFields_ this
        scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        scaleLayout &lt;- jpure (1)
        scaleTouchButtons &lt;- jpure (1.0)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).iNVADER1_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).iNVADER2_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).iNVADER3_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).sHIP_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).bACKGROUND_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).bULLET_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).lEFT_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).rIGHT_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).fIRE_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).sCORETEXT_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).sCORENUM_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).bOMB_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).cOUNT_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).bOMBTEXTNUM_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).bASE_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface (assignedValue)
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList)) (jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList)) (jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList)) (jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList)) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList)) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList)) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList)) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList)) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList)) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList))
        layerManagerEventHandler &lt;- (LayerManagerEventHandler.getInstance)
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: LayerManagerEventListener.LayerManagerEventListener) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener.new_2 this this))
        jset (this).layerManagerEventListener (assignedValue)
        Control.Monad.void (LayerManagerEventHandler.addListener layerManagerEventHandler (jget (this).layerManagerEventListener))
        pure ()


layerManagerEventListenerRemove :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
layerManagerEventListenerRemove object_ a1 = jmethod object_ "layerManagerEventListenerRemove" (\() -&gt; (layerManagerEventListenerRemove_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))) () a1

layerManagerEventListenerRemove_super :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
layerManagerEventListenerRemove_super object_ a1 = (layerManagerEventListenerRemove_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) a1

layerManagerEventListenerRemove_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
layerManagerEventListenerRemove_impl this layerInterface = do
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        pure ()

-- Java nested class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener: move it to its own module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener


-- GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--game
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener, module LayerManagerEventListener) where

import LayerManagerEventListener hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name0"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, onDeleteLayerManagerEvent, onDeleteLayerManagerEvent_super, onDeleteLayerManagerEvent_impl, jouter, gdGameGlobals)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified CustomTextAnimation -- org.allbinary.animation.text.CustomTextAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified DestroyOutsideBehavior -- org.allbinary.game.layer.behavior.DestroyOutsideBehavior
import qualified GDBehavior -- org.allbinary.game.layer.behavior.GDBehavior
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayerStrings -- org.allbinary.game.layer.GDGameLayerStrings
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified </xsl:text><xsl:value-of select="$name29"/><xsl:text>MotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name29"/><xsl:text>MotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LayerManagerEvent -- org.allbinary.layer.event.LayerManagerEvent
import qualified LayerManagerEventHandler -- org.allbinary.layer.event.LayerManagerEventHandler
import qualified LayerManagerEventListener -- org.allbinary.layer.event.LayerManagerEventListener
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text> :: LayerManagerEventListener.LayerManagerEventListener
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , gdGameGlobals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener where
    javaNull = javaNullRecord "LayoutSceneLayerManagerEventListener"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (LayerManagerEventListener.LayerManagerEventListener) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "jouter" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "gdGameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener a where
    jfieldOf object = object.gdGameGlobals

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener
newRecord_ = do
    </xsl:text><xsl:value-of select="$name0"/><xsl:text> &lt;- LayerManagerEventListener.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name0"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    gdGameGlobals &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener header_ </xsl:text><xsl:value-of select="$name0"/><xsl:text> jouter gdGameGlobals
    jregisterLevel header_ this
    jregisterMethod header_ "onDeleteLayerManagerEvent" (\() -&gt; onDeleteLayerManagerEvent_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener -&gt; IO ()
initFields_ this = do
    pure ()

new_2 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener
new_2 jouter gdGameGlobals = do
    this &lt;- newRecord_
    init_2 this jouter gdGameGlobals
    pure this

init_2 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO ()
init_2 this jouter gdGameGlobals = do
        LayerManagerEventListener.init_ this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).gdGameGlobals (gdGameGlobals)
        pure ()


-- throws Exception
onDeleteLayerManagerEvent :: (JavaObjectClass this_) =&gt; this_ -&gt; LayerManagerEvent.LayerManagerEvent -&gt; IO (())
onDeleteLayerManagerEvent object_ a1 = jmethod object_ "onDeleteLayerManagerEvent" (\() -&gt; (onDeleteLayerManagerEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener))) () a1

onDeleteLayerManagerEvent_super :: (JavaObjectClass this_) =&gt; this_ -&gt; LayerManagerEvent.LayerManagerEvent -&gt; IO (())
onDeleteLayerManagerEvent_super object_ a1 = (onDeleteLayerManagerEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener)) a1

onDeleteLayerManagerEvent_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener -&gt; LayerManagerEvent.LayerManagerEvent -&gt; IO (())
onDeleteLayerManagerEvent_impl this layerManagerEvent = do
        layerInterface &lt;- (LayerManagerEvent.getLayerInterface layerManagerEvent)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.layerManagerEventListenerRemove ((jget (this).gdGameGlobals)) layerInterface)
        pure ()


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--game
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, module GDSceneGlobals) where

import GDSceneGlobals hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstanceOrCreate, getInstanceOrCreate_super, getInstanceOrCreate_impl, getInstance, getInstance_super, getInstance_impl, reset, reset_super, reset_impl, layerManagerEventListenerRemove, layerManagerEventListenerRemove_super, layerManagerEventListenerRemove_impl, instance_, logUtil, commonStrings, stringUtil, eMPTY_STRING, nullUtil, arrayUtil, groupFactory, gameTickDisplayInfoSingleton, smallIntegerSingletonFactory, pointFactory, gdNodeUtil, touchMotionGestureFactory, pROCESS_RELEASE, highscoreSubmissionComplete, graphics, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList, </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList, bACKGROUND_OBJECT_NAME, tITLE_OBJECT_NAME, iNSTRUCTION1_OBJECT_NAME, iNSTRUCTION2_OBJECT_NAME, iNSTRUCTION1B_OBJECT_NAME, gdUtil, gameGlobals, gdExtensionGDNodes, sPRITE, tEXTOBJECT__TEXT, mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>, eventListenerInterfaceLastPoint, lastPointGDNode, inUseMotionEventListIndex, processingMotionEventListIndex, motionEventListOfList, inUseScrollingMotionEventListIndex, processingScrollingMotionEventListIndex, scrollingMotionEventListOfList, lastMotionGestureInput, lastScrollingMotionGestureInput, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList, layerManagerEventListener)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified CustomTextAnimation -- org.allbinary.animation.text.CustomTextAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified DestroyOutsideBehavior -- org.allbinary.game.layer.behavior.DestroyOutsideBehavior
import qualified GDBehavior -- org.allbinary.game.layer.behavior.GDBehavior
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayerStrings -- org.allbinary.game.layer.GDGameLayerStrings
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified BaseMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LayerManagerEvent -- org.allbinary.layer.event.LayerManagerEvent
import qualified LayerManagerEventHandler -- org.allbinary.layer.event.LayerManagerEventHandler
import qualified LayerManagerEventListener -- org.allbinary.layer.event.LayerManagerEventListener
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDSceneGlobals

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    { header_ :: JavaHeader
    , base :: GDSceneGlobals.GDSceneGlobals
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , eMPTY_STRING :: IORef (String)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , groupFactory :: IORef (GroupFactory.GroupFactory)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , gdNodeUtil :: IORef (GDNodeUtil.GDNodeUtil)
    , touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)
    , pROCESS_RELEASE :: IORef (String)
    , highscoreSubmissionComplete :: IORef (Bool)
    , graphics :: IORef (Graphics.Graphics)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList :: IORef (BasicArrayList.BasicArrayList)
    , bACKGROUND_OBJECT_NAME :: IORef (String)
    , tITLE_OBJECT_NAME :: IORef (String)
    , iNSTRUCTION1_OBJECT_NAME :: IORef (String)
    , iNSTRUCTION2_OBJECT_NAME :: IORef (String)
    , iNSTRUCTION1B_OBJECT_NAME :: IORef (String)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , sPRITE :: IORef (String)
    , tEXTOBJECT__TEXT :: IORef (String)
    , mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> :: IORef (GDNode.GDNode)
    , eventListenerInterfaceLastPoint :: IORef (GDMotionGestureEventListener.GDMotionGestureEventListener)
    , lastPointGDNode :: IORef (GDNode.GDNode)
    , inUseMotionEventListIndex :: IORef (Int)
    , processingMotionEventListIndex :: IORef (Int)
    , motionEventListOfList :: IORef (JavaArray (BasicArrayList.BasicArrayList))
    , inUseScrollingMotionEventListIndex :: IORef (Int)
    , processingScrollingMotionEventListIndex :: IORef (Int)
    , scrollingMotionEventListOfList :: IORef (JavaArray (BasicArrayList.BasicArrayList))
    , lastMotionGestureInput :: IORef (MotionGestureInput.MotionGestureInput)
    , lastScrollingMotionGestureInput :: IORef (MotionGestureInput.MotionGestureInput)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface :: IORef (Group.Group)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList :: IORef (BasicArrayList.BasicArrayList)
    , layerManagerEventListener :: IORef (LayerManagerEventListener.LayerManagerEventListener)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDSceneGlobals.GDSceneGlobals) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) =&gt; JavaFieldOf.JFieldOf "commonStrings" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.commonStrings

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.stringUtil

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "eMPTY_STRING" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.eMPTY_STRING

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GroupFactory.GroupFactory)) =&gt; JavaFieldOf.JFieldOf "groupFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.groupFactory

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.pointFactory

instance (a ~ (GDNodeUtil.GDNodeUtil)) =&gt; JavaFieldOf.JFieldOf "gdNodeUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gdNodeUtil

instance (a ~ (TouchMotionGestureFactory.TouchMotionGestureFactory)) =&gt; JavaFieldOf.JFieldOf "touchMotionGestureFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.touchMotionGestureFactory

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "pROCESS_RELEASE" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.pROCESS_RELEASE

instance (a ~ (Bool)) =&gt; JavaFieldOf.JFieldOf "highscoreSubmissionComplete" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.highscoreSubmissionComplete

instance (a ~ (Graphics.Graphics)) =&gt; JavaFieldOf.JFieldOf "graphics" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.graphics

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.bACKGROUND_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "tITLE_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.tITLE_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.iNSTRUCTION1_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION2_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.iNSTRUCTION2_OBJECT_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1B_OBJECT_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.iNSTRUCTION1B_OBJECT_NAME

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sPRITE" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.sPRITE

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "tEXTOBJECT__TEXT" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.tEXTOBJECT__TEXT

instance (a ~ (GDNode.GDNode)) =&gt; JavaFieldOf.JFieldOf "mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>

instance (a ~ (GDMotionGestureEventListener.GDMotionGestureEventListener)) =&gt; JavaFieldOf.JFieldOf "eventListenerInterfaceLastPoint" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.eventListenerInterfaceLastPoint

instance (a ~ (GDNode.GDNode)) =&gt; JavaFieldOf.JFieldOf "lastPointGDNode" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.lastPointGDNode

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "inUseMotionEventListIndex" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.inUseMotionEventListIndex

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "processingMotionEventListIndex" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.processingMotionEventListIndex

instance (a ~ (JavaArray (BasicArrayList.BasicArrayList))) =&gt; JavaFieldOf.JFieldOf "motionEventListOfList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.motionEventListOfList

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "inUseScrollingMotionEventListIndex" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.inUseScrollingMotionEventListIndex

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "processingScrollingMotionEventListIndex" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.processingScrollingMotionEventListIndex

instance (a ~ (JavaArray (BasicArrayList.BasicArrayList))) =&gt; JavaFieldOf.JFieldOf "scrollingMotionEventListOfList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.scrollingMotionEventListOfList

instance (a ~ (MotionGestureInput.MotionGestureInput)) =&gt; JavaFieldOf.JFieldOf "lastMotionGestureInput" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.lastMotionGestureInput

instance (a ~ (MotionGestureInput.MotionGestureInput)) =&gt; JavaFieldOf.JFieldOf "lastScrollingMotionGestureInput" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.lastScrollingMotionGestureInput

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface

instance (a ~ (Group.Group)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList

instance (a ~ (LayerManagerEventListener.LayerManagerEventListener)) =&gt; JavaFieldOf.JFieldOf "layerManagerEventListener" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals a where
    jfieldOf object = object.layerManagerEventListener

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
newRecord_ = do
    base &lt;- GDSceneGlobals.newRecord_
    let header_ = base.header_
    logUtil &lt;- newIORef javaNull
    commonStrings &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    eMPTY_STRING &lt;- newIORef ""
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    groupFactory &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    gdNodeUtil &lt;- newIORef javaNull
    touchMotionGestureFactory &lt;- newIORef javaNull
    pROCESS_RELEASE &lt;- newIORef ""
    highscoreSubmissionComplete &lt;- newIORef False
    graphics &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList &lt;- newIORef javaNull
    bACKGROUND_OBJECT_NAME &lt;- newIORef ""
    tITLE_OBJECT_NAME &lt;- newIORef ""
    iNSTRUCTION1_OBJECT_NAME &lt;- newIORef ""
    iNSTRUCTION2_OBJECT_NAME &lt;- newIORef ""
    iNSTRUCTION1B_OBJECT_NAME &lt;- newIORef ""
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    sPRITE &lt;- newIORef ""
    tEXTOBJECT__TEXT &lt;- newIORef ""
    mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> &lt;- newIORef javaNull
    eventListenerInterfaceLastPoint &lt;- newIORef javaNull
    lastPointGDNode &lt;- newIORef javaNull
    inUseMotionEventListIndex &lt;- newIORef 0
    processingMotionEventListIndex &lt;- newIORef 0
    motionEventListOfList &lt;- newIORef javaNull
    inUseScrollingMotionEventListIndex &lt;- newIORef 0
    processingScrollingMotionEventListIndex &lt;- newIORef 0
    scrollingMotionEventListOfList &lt;- newIORef javaNull
    lastMotionGestureInput &lt;- newIORef javaNull
    lastScrollingMotionGestureInput &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList &lt;- newIORef javaNull
    layerManagerEventListener &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals header_ base logUtil commonStrings stringUtil eMPTY_STRING nullUtil arrayUtil groupFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory pointFactory gdNodeUtil touchMotionGestureFactory pROCESS_RELEASE highscoreSubmissionComplete graphics </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList bACKGROUND_OBJECT_NAME tITLE_OBJECT_NAME iNSTRUCTION1_OBJECT_NAME iNSTRUCTION2_OBJECT_NAME iNSTRUCTION1B_OBJECT_NAME gdUtil gameGlobals gdExtensionGDNodes sPRITE tEXTOBJECT__TEXT mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> eventListenerInterfaceLastPoint lastPointGDNode inUseMotionEventListIndex processingMotionEventListIndex motionEventListOfList inUseScrollingMotionEventListIndex processingScrollingMotionEventListIndex scrollingMotionEventListOfList lastMotionGestureInput lastScrollingMotionGestureInput </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList layerManagerEventListener
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "layerManagerEventListenerRemove" (\() -&gt; layerManagerEventListenerRemove_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.commonStrings =&lt;&lt; (CommonStrings.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.eMPTY_STRING ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.groupFactory =&lt;&lt; (GroupFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.gdNodeUtil =&lt;&lt; (GDNodeUtil.getInstance)
    jset this.touchMotionGestureFactory =&lt;&lt; (TouchMotionGestureFactory.getInstance)
    jset this.pROCESS_RELEASE ("processReleased")
    jset this.highscoreSubmissionComplete (False)
    jset this.graphics =&lt;&lt; (Graphics.new_)
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.bACKGROUND_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name32"/><xsl:text>")
    jset this.tITLE_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name33"/><xsl:text>")
    jset this.iNSTRUCTION1_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name34"/><xsl:text>")
    jset this.iNSTRUCTION2_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name31"/><xsl:text>")
    jset this.iNSTRUCTION1B_OBJECT_NAME ("</xsl:text><xsl:value-of select="$name35"/><xsl:text>")
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.sPRITE ((jget ((jget (this).gameGlobals)).sPRITE))
    jset this.tEXTOBJECT__TEXT ((jget ((jget (this).gameGlobals)).tEXTOBJECT__TEXT))
    jset this.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> ((jget ((jget (this).gdNodeUtil)).nULL_GDNODE))
    jset this.eventListenerInterfaceLastPoint (GDMotionGestureEventListener.nULL_GD_MOTION_GESTURE_EVENT_LISTENER)
    jset this.lastPointGDNode ((jget ((jget (this).gdNodeUtil)).nULL_GDNODE))
    jset this.inUseMotionEventListIndex (0)
    jset this.processingMotionEventListIndex (0)
    jset this.motionEventListOfList ((jarrayFromList [(javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList)]))
    jset this.inUseScrollingMotionEventListIndex (0)
    jset this.processingScrollingMotionEventListIndex (0)
    jset this.scrollingMotionEventListOfList ((jarrayFromList [(javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList), (javaCast (jio (BasicArrayListD.new_)) :: BasicArrayList.BasicArrayList)]))
    jset this.lastMotionGestureInput ((jget ((jget (this).touchMotionGestureFactory)).nO_MOTION))
    jset this.lastScrollingMotionGestureInput ((jget ((jget (this).touchMotionGestureFactory)).nO_MOTION))
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList =&lt;&lt; (BasicArrayList.new_1 (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY))
    pure ()


getInstanceOrCreate :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
getInstanceOrCreate = do
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
getInstance = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))

reset_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO (())
reset_impl this = do
        pure ()

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO ()
init_ this = do
        GDSceneGlobals.init_ this.base
        initFields_ this
        scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        scaleLayout &lt;- jpure (1)
        scaleTouchButtons &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).bACKGROUND_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).tITLE_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).iNSTRUCTION1_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).iNSTRUCTION2_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface (assignedValue)
        assignedValue &lt;- (GroupFactory.getNextGroupByName ((jget (this).groupFactory)) (jget (this).iNSTRUCTION1B_OBJECT_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface (assignedValue)
        layerManagerEventHandler &lt;- (LayerManagerEventHandler.getInstance)
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: LayerManagerEventListener.LayerManagerEventListener) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener.new_2 this this))
        jset (this).layerManagerEventListener (assignedValue)
        Control.Monad.void (LayerManagerEventHandler.addListener layerManagerEventHandler (jget (this).layerManagerEventListener))
        pure ()


layerManagerEventListenerRemove :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
layerManagerEventListenerRemove object_ a1 = jmethod object_ "layerManagerEventListenerRemove" (\() -&gt; (layerManagerEventListenerRemove_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals))) () a1

layerManagerEventListenerRemove_super :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
layerManagerEventListenerRemove_super object_ a1 = (layerManagerEventListenerRemove_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) a1

layerManagerEventListenerRemove_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
layerManagerEventListenerRemove_impl this layerInterface = do
        (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            Control.Monad.void (BasicArrayList.remove ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList)) layerInterface)
            (BasicArrayList.contains ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList)) layerInterface) &gt;&gt;= \javaGuardValue_ -&gt; if (Prelude.not javaGuardValue_) then do
                Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList)) layerInterface)
            else do
                pure ()
        pure ()

-- Java nested class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener: move it to its own module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener


-- GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--game
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener, module LayerManagerEventListener) where

import LayerManagerEventListener hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, onDeleteLayerManagerEvent, onDeleteLayerManagerEvent_super, onDeleteLayerManagerEvent_impl, jouter, gdGameGlobals)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified CustomTextAnimation -- org.allbinary.animation.text.CustomTextAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified DestroyOutsideBehavior -- org.allbinary.game.layer.behavior.DestroyOutsideBehavior
import qualified GDBehavior -- org.allbinary.game.layer.behavior.GDBehavior
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayerStrings -- org.allbinary.game.layer.GDGameLayerStrings
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified BaseMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LayerManagerEvent -- org.allbinary.layer.event.LayerManagerEvent
import qualified LayerManagerEventHandler -- org.allbinary.layer.event.LayerManagerEventHandler
import qualified LayerManagerEventListener -- org.allbinary.layer.event.LayerManagerEventListener
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener
    { header_ :: JavaHeader
    , base :: LayerManagerEventListener.LayerManagerEventListener
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , gdGameGlobals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener where
    javaNull = javaNullRecord "LayoutSceneLayerManagerEventListener"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.LayoutSceneLayerManagerEventListener"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (LayerManagerEventListener.LayerManagerEventListener) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "jouter" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "gdGameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener a where
    jfieldOf object = object.gdGameGlobals

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener
newRecord_ = do
    base &lt;- LayerManagerEventListener.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    gdGameGlobals &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener header_ base jouter gdGameGlobals
    jregisterLevel header_ this
    jregisterMethod header_ "onDeleteLayerManagerEvent" (\() -&gt; onDeleteLayerManagerEvent_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener -&gt; IO ()
initFields_ this = do
    pure ()

new_2 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener
new_2 jouter gdGameGlobals = do
    this &lt;- newRecord_
    init_2 this jouter gdGameGlobals
    pure this

init_2 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -&gt; IO ()
init_2 this jouter gdGameGlobals = do
        LayerManagerEventListener.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).gdGameGlobals (gdGameGlobals)
        pure ()


-- throws Exception
onDeleteLayerManagerEvent :: (JavaObjectClass this_) =&gt; this_ -&gt; LayerManagerEvent.LayerManagerEvent -&gt; IO (())
onDeleteLayerManagerEvent object_ a1 = jmethod object_ "onDeleteLayerManagerEvent" (\() -&gt; (onDeleteLayerManagerEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener))) () a1

onDeleteLayerManagerEvent_super :: (JavaObjectClass this_) =&gt; this_ -&gt; LayerManagerEvent.LayerManagerEvent -&gt; IO (())
onDeleteLayerManagerEvent_super object_ a1 = (onDeleteLayerManagerEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener)) a1

onDeleteLayerManagerEvent_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutSceneLayerManagerEventListener -&gt; LayerManagerEvent.LayerManagerEvent -&gt; IO (())
onDeleteLayerManagerEvent_impl this layerManagerEvent = do
        layerInterface &lt;- (LayerManagerEvent.getLayerInterface layerManagerEvent)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.layerManagerEventListenerRemove ((jget (this).gdGameGlobals)) layerInterface)
        pure ()


</xsl:text></xsl:template>
<xsl:variable name="name0" select="concat(translate(substring($scene/objects[16]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[16]/name,2))"/>
<xsl:variable name="name1" select="concat(translate(substring($scene/objectsGroups[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objectsGroups[1]/name,2))"/>
<xsl:variable name="name2" select="concat(translate(substring($scene/objects[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[1]/name,2))"/>
<xsl:variable name="name3" select="concat(translate(substring($scene/objects[2]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[2]/name,2))"/>
<xsl:variable name="name4" select="concat(translate(substring($scene/objects[3]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[3]/name,2))"/>
<xsl:variable name="name5" select="concat(translate(substring($scene/objects[4]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[4]/name,2))"/>
<xsl:variable name="name6" select="concat(translate(substring($scene/objects[5]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[5]/name,2))"/>
<xsl:variable name="name7" select="concat(translate(substring($scene/objects[6]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[6]/name,2))"/>
<xsl:variable name="name8" select="concat(translate(substring($scene/objects[7]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[7]/name,2))"/>
<xsl:variable name="name9" select="concat(translate(substring($scene/objects[8]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[8]/name,2))"/>
<xsl:variable name="name10" select="concat(translate(substring($scene/objects[9]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[9]/name,2))"/>
<xsl:variable name="name11" select="concat(translate(substring($scene/objects[10]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[10]/name,2))"/>
<xsl:variable name="name12" select="concat(translate(substring($scene/objects[11]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[11]/name,2))"/>
<xsl:variable name="name13" select="concat(translate(substring($scene/objects[12]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[12]/name,2))"/>
<xsl:variable name="name14" select="concat(translate(substring($scene/objects[13]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[13]/name,2))"/>
<xsl:variable name="name15" select="concat(translate(substring($scene/objects[14]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[14]/name,2))"/>
<xsl:variable name="name16" select="concat(translate(substring($scene/objects[15]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[15]/name,2))"/>
<xsl:variable name="name17" select="$scene/variables[1]/name"/>
<xsl:variable name="name18" select="$scene/variables[2]/name"/>
<xsl:variable name="name19" select="$scene/variables[3]/name"/>
<xsl:variable name="name20" select="$scene/variables[4]/name"/>
<xsl:variable name="name21" select="$scene/variables[5]/name"/>
<xsl:variable name="name22" select="$scene/variables[6]/name"/>
<xsl:variable name="name23" select="$scene/variables[7]/name"/>
<xsl:variable name="name24" select="concat(translate(substring($scene/variables[8]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/variables[8]/name,2))"/>
<xsl:variable name="name25" select="$scene/variables[9]/name"/>
<xsl:variable name="name26" select="$scene/variables[10]/name"/>
<xsl:variable name="name27" select="concat(translate(substring($scene/variables[11]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/variables[11]/name,2))"/>
<xsl:variable name="name28" select="$scene/variables[12]/name"/>
<xsl:variable name="name29" select="$scene/objects[16]/name"/>
<xsl:variable name="name30" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name31" select="$scene/objects[4]/name"/>
<xsl:variable name="name32" select="$scene/objects[1]/name"/>
<xsl:variable name="name33" select="$scene/objects[2]/name"/>
<xsl:variable name="name34" select="$scene/objects[3]/name"/>
<xsl:variable name="name35" select="$scene/objects[5]/name"/>
<xsl:variable name="name36" select="$scene/objects[6]/name"/>
<xsl:variable name="name37" select="$scene/objects[7]/name"/>
<xsl:variable name="name38" select="$scene/objects[8]/name"/>
<xsl:variable name="name39" select="$scene/objects[9]/name"/>
<xsl:variable name="name40" select="$scene/objects[10]/name"/>
<xsl:variable name="name41" select="$scene/objects[11]/name"/>
<xsl:variable name="name42" select="$scene/objects[12]/name"/>
<xsl:variable name="name43" select="$scene/objects[13]/name"/>
<xsl:variable name="name44" select="$scene/objects[14]/name"/>
<xsl:variable name="name45" select="$scene/objects[15]/name"/>
<xsl:variable name="name46" select="$scene/variables[1]/value"/>
<xsl:variable name="name47" select="$scene/variables[2]/value"/>
<xsl:variable name="name48" select="$scene/variables[3]/value"/>
<xsl:variable name="name49" select="$scene/variables[4]/value"/>
<xsl:variable name="name50" select="$scene/variables[5]/value"/>
<xsl:variable name="name51" select="$scene/variables[6]/value"/>
<xsl:variable name="name52" select="$scene/variables[7]/value"/>
<xsl:variable name="name53" select="$scene/variables[8]/value"/>
<xsl:variable name="name54" select="$scene/variables[9]/value"/>
<xsl:variable name="name55" select="$scene/variables[10]/value"/>
<xsl:variable name="name56" select="$scene/variables[11]/value"/>
<xsl:variable name="name57" select="$scene/variables[12]/value"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
