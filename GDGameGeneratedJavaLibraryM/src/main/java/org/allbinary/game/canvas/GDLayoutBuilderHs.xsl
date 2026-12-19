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
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name1"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, createSpecialAnimationImageResources, createSpecialAnimationImageResources_super, createSpecialAnimationImageResources_impl, createSpecialAnimationTouchImageResources, createSpecialAnimationTouchImageResources_super, createSpecialAnimationTouchImageResources_impl, createSpecialAnimationGDResources, createSpecialAnimationGDResources_super, createSpecialAnimationGDResources_impl, createGlobalSpecialAnimationImageResources, createGlobalSpecialAnimationImageResources_super, createGlobalSpecialAnimationImageResources_impl, createGlobalsSpecialAnimationGDResources, createGlobalsSpecialAnimationGDResources_super, createGlobalsSpecialAnimationGDResources_impl, build, build_super, build_impl, nullUtil, arrayUtil, pointFactory, basicColorUtil, smallBasicColorCacheFactory, gameTickDisplayInfoSingleton, smallIntegerSingletonFactory, gameGlobalsFactory, objectStrings, gdNodeStatsFactory, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdGlobalsObjectsFactory, gdObjectsFactory)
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
import qualified GDGameGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDGlobalsGDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources -- same package or java.lang
import qualified GDGlobalSpecialAnimationImageResources -- same package or java.lang
import qualified GDGlobalsGDResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GameInputProcessorUtil -- org.allbinary.game.input.GameInputProcessorUtil
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified DisplayChangeEvent -- org.allbinary.graphics.displayable.event.DisplayChangeEvent
import qualified DisplayChangeEventHandler -- org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
import qualified DisplayChangeEventListener -- org.allbinary.graphics.displayable.event.DisplayChangeEventListener
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDNodeStats -- org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDNodeStats
import qualified GDInitialVariables -- org.allbinary.game.layout.GDInitialVariables
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified MyCanvas -- org.allbinary.graphics.displayable.MyCanvas
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text>MotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name2"/><xsl:text>MotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified NullRunnable -- org.allbinary.thread.NullRunnable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text> :: SpecialAnimation.SpecialAnimation
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , objectStrings :: IORef (GDObjectStrings.GDObjectStrings)
    , gdNodeStatsFactory :: IORef (</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDNodeStats.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDNodeStats)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , gdGlobalsObjectsFactory :: IORef (GDGlobalsGDObjectsFactory.GDGlobalsGDObjectsFactory)
    , gdObjectsFactory :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.arrayUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.pointFactory

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDObjectStrings.GDObjectStrings)) =&gt; JavaFieldOf.JFieldOf "objectStrings" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.objectStrings

instance (a ~ (</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDNodeStats.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.globals

instance (a ~ (GDGlobalsGDObjectsFactory.GDGlobalsGDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdGlobalsObjectsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdGlobalsObjectsFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdObjectsFactory

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
newRecord_ = do
    </xsl:text><xsl:value-of select="$name1"/><xsl:text> &lt;- SpecialAnimation.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name1"/><xsl:text>.header_
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    objectStrings &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdGlobalsObjectsFactory &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder header_ </xsl:text><xsl:value-of select="$name1"/><xsl:text> nullUtil arrayUtil pointFactory basicColorUtil smallBasicColorCacheFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory objectStrings gdNodeStatsFactory gdUtil gameGlobals gdExtensionGDNodes globals gdGlobalsObjectsFactory gdObjectsFactory
    jregisterLevel header_ this
    jregisterMethod header_ "createSpecialAnimationImageResources" (\() -&gt; createSpecialAnimationImageResources_impl this)
    jregisterMethod header_ "createSpecialAnimationTouchImageResources" (\() -&gt; createSpecialAnimationTouchImageResources_impl this)
    jregisterMethod header_ "createSpecialAnimationGDResources" (\() -&gt; createSpecialAnimationGDResources_impl this)
    jregisterMethod header_ "createGlobalSpecialAnimationImageResources" (\() -&gt; createGlobalSpecialAnimationImageResources_impl this)
    jregisterMethod header_ "createGlobalsSpecialAnimationGDResources" (\() -&gt; createGlobalsSpecialAnimationGDResources_impl this)
    jregisterMethod header_ "build" (\() -&gt; build_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO ()
initFields_ this = do
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.objectStrings =&lt;&lt; (GDObjectStrings.getInstance)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.gdGlobalsObjectsFactory =&lt;&lt; (GDGlobalsGDObjectsFactory.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance)
    pure ()


createSpecialAnimationImageResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
createSpecialAnimationImageResources object_ = jmethod object_ "createSpecialAnimationImageResources" (\() -&gt; (createSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createSpecialAnimationImageResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
createSpecialAnimationImageResources_super object_ = (createSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createSpecialAnimationImageResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
createSpecialAnimationImageResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION_LABEL) ++ "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources") this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate)
        jpure (javaNull)


createSpecialAnimationTouchImageResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
createSpecialAnimationTouchImageResources object_ = jmethod object_ "createSpecialAnimationTouchImageResources" (\() -&gt; (createSpecialAnimationTouchImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createSpecialAnimationTouchImageResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
createSpecialAnimationTouchImageResources_super object_ = (createSpecialAnimationTouchImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createSpecialAnimationTouchImageResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
createSpecialAnimationTouchImageResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION_LABEL) ++ "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources") this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate)
        jpure (javaNull)


createSpecialAnimationGDResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
createSpecialAnimationGDResources object_ = jmethod object_ "createSpecialAnimationGDResources" (\() -&gt; (createSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createSpecialAnimationGDResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
createSpecialAnimationGDResources_super object_ = (createSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createSpecialAnimationGDResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
createSpecialAnimationGDResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate)
        jpure (javaNull)


createGlobalSpecialAnimationImageResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDGlobalSpecialAnimationImageResources.GDGlobalSpecialAnimationImageResources)
createGlobalSpecialAnimationImageResources object_ = jmethod object_ "createGlobalSpecialAnimationImageResources" (\() -&gt; (createGlobalSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createGlobalSpecialAnimationImageResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDGlobalSpecialAnimationImageResources.GDGlobalSpecialAnimationImageResources)
createGlobalSpecialAnimationImageResources_super object_ = (createGlobalSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createGlobalSpecialAnimationImageResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GDGlobalSpecialAnimationImageResources.GDGlobalSpecialAnimationImageResources)
createGlobalSpecialAnimationImageResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION_LABEL) ++ "GDGlobalSpecialAnimationImageResources") this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GDGlobalSpecialAnimationImageResources.getInstanceOrCreate)
        jpure (javaNull)


createGlobalsSpecialAnimationGDResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDGlobalsGDResources.GDGlobalsGDResources)
createGlobalsSpecialAnimationGDResources object_ = jmethod object_ "createGlobalsSpecialAnimationGDResources" (\() -&gt; (createGlobalsSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createGlobalsSpecialAnimationGDResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDGlobalsGDResources.GDGlobalsGDResources)
createGlobalsSpecialAnimationGDResources_super object_ = (createGlobalsSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createGlobalsSpecialAnimationGDResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GDGlobalsGDResources.GDGlobalsGDResources)
createGlobalsSpecialAnimationGDResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GDGlobalsGDResources.getInstanceOrCreate)
        jpure (javaNull)

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.</xsl:text><xsl:value-of select="$name1"/><xsl:text> (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        scaleLayout &lt;- jpure (1)
        scaleTouchButtons &lt;- jpure (1.0)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.appendfloat ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART)))) ":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: "))) scale))))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        assignedValue &lt;- (fmap javaCast (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener.new_1 this))
        jset ((jget (this).globals)).eventListenerInterfaceLastPoint (assignedValue)
        assignedValue &lt;- (GDNode.new_1 (Prelude.negate 14489) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder0_ this)
        jset ((jget (this).globals)).lastPointGDNode (assignedValue)
        assignedValue &lt;- (GDNode.new_1 (Prelude.negate 19564) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_ this)
        jset ((jget (this).globals)).mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> (assignedValue)
        externalEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalLayoutNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalActionNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalConditionNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalOtherEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalObjectEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        actionNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        conditionNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        otherEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        objectEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        nodeArray &lt;- jpure ((jget ((jget (this).gameGlobals)).nodeArray))
        size &lt;- jpure ((jlength nodeArray))
        globalImageResources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createGlobalSpecialAnimationImageResources this)
        imageResources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createSpecialAnimationImageResources this)
        touchImageResources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createSpecialAnimationTouchImageResources this)
        globalResources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createGlobalsSpecialAnimationGDResources this)
        resources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createSpecialAnimationGDResources this)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance)
        jset externalEventNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance)
        jset externalLayoutNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance)
        jset externalActionNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance)
        jset externalConditionNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance)
        jset externalOtherEventNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance)
        jset externalObjectEventNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance)
        jset actionNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance)
        jset conditionNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance)
        jset otherEventNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance)
        jset objectEventNodes (assignedValue)
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game5CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game6CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game7CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game8CreateInstance.getInstance))) imageResources resources)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.build this)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


build :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
build object_ = jmethod object_ "build" (\() -&gt; (build_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

build_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
build_super object_ = (build_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

build_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (())
build_impl this = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
            scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
            scaleLayout &lt;- jpure (1)
            scaleTouchButtons &lt;- jpure (1.0)
            tempGameLayerUtil &lt;- (TempGameLayerUtil.getInstance)
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>)))))
            nodeList19171 &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            nodeList20149 &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            nodeList20263 &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            nodeList20359 &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            nodeList20608 &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            nodeList20882 &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[465]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[473]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[481]),2)) - 65536"/><xsl:text>)))))
            when ((jindex ((jget (javaCast ((jget (this).globals)) :: GDSceneGlobals.GDSceneGlobals).anyKeyProcessorArray)) (0)) == javaNull) $ do
                assignedValue &lt;- (GameInputProcessor.getInstance)
                jsetIndex ((jget (javaCast ((jget (this).globals)) :: GDSceneGlobals.GDSceneGlobals).anyKeyProcessorArray)) (0) (assignedValue)
            Control.Monad.void (GameInputProcessorUtil.init (jget (javaCast ((jget (this).globals)) :: GDSceneGlobals.GDSceneGlobals).inputProcessorArray))
            Control.Monad.void (GameInputProcessorUtil.init (jget (javaCast ((jget (this).globals)) :: GDSceneGlobals.GDSceneGlobals).unmappedInputProcessorArray))
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "DepartScene - completed newCanvas is now false" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
            jset ((jget (this).gameGlobalsFactory)).newCanvas (False)
            jset ((jget ((jget (this).globals)).eventListenerInterfaceLastPoint)).initialized (True)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
        pure ()


-- Java anonymous class new GDNode() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder0_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (anonymous_ :: GDNode.GDNode) = do
    touchMotionGestureFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: TouchMotionGestureFactory.TouchMotionGestureFactory) (TouchMotionGestureFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder0_processMotion this touchMotionGestureFactory gdUtil gameGlobals anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder0_processMotion (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                jpure (True)
 ) :: IO (Bool)

-- Java anonymous class new GDNode() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_processMotion this gdUtil gameGlobals anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_processReleased this gdUtil gameGlobals anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_processMotion (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
 ) :: IO (Bool)

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_processReleased (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (anonymous_ :: GDNode.GDNode) = ( do
                (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>)))))
 ) :: IO (Bool)
-- Java nested class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener: move it to its own module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener


-- GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener, module GDMotionGestureEventListener) where

import GDMotionGestureEventListener hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name1"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, onMotionGestureEvent, onMotionGestureEvent_super, onMotionGestureEvent_impl, onScrolledMotionGestureEvent, onScrolledMotionGestureEvent_super, onScrolledMotionGestureEvent_impl, jouter, gameGlobalsFactory, globals)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GameInputProcessorUtil -- org.allbinary.game.input.GameInputProcessorUtil
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified DisplayChangeEvent -- org.allbinary.graphics.displayable.event.DisplayChangeEvent
import qualified DisplayChangeEventHandler -- org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
import qualified DisplayChangeEventListener -- org.allbinary.graphics.displayable.event.DisplayChangeEventListener
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDNodeStats -- org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDNodeStats
import qualified GDInitialVariables -- org.allbinary.game.layout.GDInitialVariables
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified MyCanvas -- org.allbinary.graphics.displayable.MyCanvas
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text>MotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name2"/><xsl:text>MotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified NullRunnable -- org.allbinary.thread.NullRunnable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text> :: GDMotionGestureEventListener.GDMotionGestureEventListener
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener where
    javaNull = javaNullRecord "MouseBaseMotionGestureEventListener"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDMotionGestureEventListener.GDMotionGestureEventListener) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)) =&gt; JavaFieldOf.JFieldOf "jouter" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener a where
    jfieldOf object = object.jouter

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener a where
    jfieldOf object = object.globals

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
newRecord_ = do
    </xsl:text><xsl:value-of select="$name1"/><xsl:text> &lt;- GDMotionGestureEventListener.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name1"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener header_ </xsl:text><xsl:value-of select="$name1"/><xsl:text> jouter gameGlobalsFactory globals
    jregisterLevel header_ this
    jregisterMethod header_ "onMotionGestureEvent" (\() -&gt; onMotionGestureEvent_impl this)
    jregisterMethod header_ "onScrolledMotionGestureEvent" (\() -&gt; onScrolledMotionGestureEvent_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -&gt; IO ()
initFields_ this = do
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    pure ()


onMotionGestureEvent :: (JavaObjectClass this_) =&gt; this_ -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onMotionGestureEvent object_ a1 = jmethod object_ "onMotionGestureEvent" (\() -&gt; (onMotionGestureEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener))) () a1

onMotionGestureEvent_super :: (JavaObjectClass this_) =&gt; this_ -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onMotionGestureEvent_super object_ a1 = (onMotionGestureEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener)) a1

onMotionGestureEvent_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onMotionGestureEvent_impl this motionGestureEvent = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            logUtil &lt;- (LogUtil.getInstance)
            commonStrings &lt;- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) this (jget (commonStrings).pROCESS) e)
            ) $ do
            readIORef (JavaFieldOf.jfieldOf @"initialized" (this)) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                javaReturn (())
            assignedValue &lt;- (MotionGestureEvent.getCurrentPoint motionGestureEvent)
            jset ((jget (this).gameGlobalsFactory)).point (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jindex ((jget ((jget (this).globals)).motionEventListOfList)) ((jget ((jget (this).globals)).inUseMotionEventListIndex)))) motionGestureEvent)
    pure ()


onScrolledMotionGestureEvent :: (JavaObjectClass this_) =&gt; this_ -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onScrolledMotionGestureEvent object_ a1 = jmethod object_ "onScrolledMotionGestureEvent" (\() -&gt; (onScrolledMotionGestureEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener))) () a1

onScrolledMotionGestureEvent_super :: (JavaObjectClass this_) =&gt; this_ -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onScrolledMotionGestureEvent_super object_ a1 = (onScrolledMotionGestureEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener)) a1

onScrolledMotionGestureEvent_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onScrolledMotionGestureEvent_impl this motionGestureEvent = do
        Control.Monad.void (BasicArrayList.add ((jindex ((jget ((jget (this).globals)).scrollingMotionEventListOfList)) ((jget ((jget (this).globals)).inUseScrollingMotionEventListIndex)))) motionGestureEvent)
        pure ()

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO ()
init_1 this jouter = do
        GDMotionGestureEventListener.init_ this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, createSpecialAnimationImageResources, createSpecialAnimationImageResources_super, createSpecialAnimationImageResources_impl, createSpecialAnimationTouchImageResources, createSpecialAnimationTouchImageResources_super, createSpecialAnimationTouchImageResources_impl, createSpecialAnimationGDResources, createSpecialAnimationGDResources_super, createSpecialAnimationGDResources_impl, createGlobalSpecialAnimationImageResources, createGlobalSpecialAnimationImageResources_super, createGlobalSpecialAnimationImageResources_impl, createGlobalsSpecialAnimationGDResources, createGlobalsSpecialAnimationGDResources_super, createGlobalsSpecialAnimationGDResources_impl, build, build_super, build_impl, nullUtil, arrayUtil, pointFactory, basicColorUtil, smallBasicColorCacheFactory, gameTickDisplayInfoSingleton, smallIntegerSingletonFactory, gameGlobalsFactory, objectStrings, gdNodeStatsFactory, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdGlobalsObjectsFactory, gdObjectsFactory)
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
import qualified GDGameGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDGlobalsGDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources -- same package or java.lang
import qualified GDGlobalSpecialAnimationImageResources -- same package or java.lang
import qualified GDGlobalsGDResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GameInputProcessorUtil -- org.allbinary.game.input.GameInputProcessorUtil
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified DisplayChangeEvent -- org.allbinary.graphics.displayable.event.DisplayChangeEvent
import qualified DisplayChangeEventHandler -- org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
import qualified DisplayChangeEventListener -- org.allbinary.graphics.displayable.event.DisplayChangeEventListener
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDInitialVariables -- org.allbinary.game.layout.GDInitialVariables
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified MyCanvas -- org.allbinary.graphics.displayable.MyCanvas
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified BaseMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified NullRunnable -- org.allbinary.thread.NullRunnable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , objectStrings :: IORef (GDObjectStrings.GDObjectStrings)
    , gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , gdGlobalsObjectsFactory :: IORef (GDGlobalsGDObjectsFactory.GDGlobalsGDObjectsFactory)
    , gdObjectsFactory :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.arrayUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.pointFactory

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDObjectStrings.GDObjectStrings)) =&gt; JavaFieldOf.JFieldOf "objectStrings" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.objectStrings

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.globals

instance (a ~ (GDGlobalsGDObjectsFactory.GDGlobalsGDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdGlobalsObjectsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdGlobalsObjectsFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder a where
    jfieldOf object = object.gdObjectsFactory

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    objectStrings &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdGlobalsObjectsFactory &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder header_ base nullUtil arrayUtil pointFactory basicColorUtil smallBasicColorCacheFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory objectStrings gdNodeStatsFactory gdUtil gameGlobals gdExtensionGDNodes globals gdGlobalsObjectsFactory gdObjectsFactory
    jregisterLevel header_ this
    jregisterMethod header_ "createSpecialAnimationImageResources" (\() -&gt; createSpecialAnimationImageResources_impl this)
    jregisterMethod header_ "createSpecialAnimationTouchImageResources" (\() -&gt; createSpecialAnimationTouchImageResources_impl this)
    jregisterMethod header_ "createSpecialAnimationGDResources" (\() -&gt; createSpecialAnimationGDResources_impl this)
    jregisterMethod header_ "createGlobalSpecialAnimationImageResources" (\() -&gt; createGlobalSpecialAnimationImageResources_impl this)
    jregisterMethod header_ "createGlobalsSpecialAnimationGDResources" (\() -&gt; createGlobalsSpecialAnimationGDResources_impl this)
    jregisterMethod header_ "build" (\() -&gt; build_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO ()
initFields_ this = do
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.objectStrings =&lt;&lt; (GDObjectStrings.getInstance)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.gdGlobalsObjectsFactory =&lt;&lt; (GDGlobalsGDObjectsFactory.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstance)
    pure ()


createSpecialAnimationImageResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
createSpecialAnimationImageResources object_ = jmethod object_ "createSpecialAnimationImageResources" (\() -&gt; (createSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createSpecialAnimationImageResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
createSpecialAnimationImageResources_super object_ = (createSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createSpecialAnimationImageResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
createSpecialAnimationImageResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION_LABEL) ++ "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources") this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate)
        jpure (javaNull)


createSpecialAnimationTouchImageResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
createSpecialAnimationTouchImageResources object_ = jmethod object_ "createSpecialAnimationTouchImageResources" (\() -&gt; (createSpecialAnimationTouchImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createSpecialAnimationTouchImageResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
createSpecialAnimationTouchImageResources_super object_ = (createSpecialAnimationTouchImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createSpecialAnimationTouchImageResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources)
createSpecialAnimationTouchImageResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION_LABEL) ++ "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources") this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate)
        jpure (javaNull)


createSpecialAnimationGDResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
createSpecialAnimationGDResources object_ = jmethod object_ "createSpecialAnimationGDResources" (\() -&gt; (createSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createSpecialAnimationGDResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
createSpecialAnimationGDResources_super object_ = (createSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createSpecialAnimationGDResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
createSpecialAnimationGDResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate)
        jpure (javaNull)


createGlobalSpecialAnimationImageResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDGlobalSpecialAnimationImageResources.GDGlobalSpecialAnimationImageResources)
createGlobalSpecialAnimationImageResources object_ = jmethod object_ "createGlobalSpecialAnimationImageResources" (\() -&gt; (createGlobalSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createGlobalSpecialAnimationImageResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDGlobalSpecialAnimationImageResources.GDGlobalSpecialAnimationImageResources)
createGlobalSpecialAnimationImageResources_super object_ = (createGlobalSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createGlobalSpecialAnimationImageResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GDGlobalSpecialAnimationImageResources.GDGlobalSpecialAnimationImageResources)
createGlobalSpecialAnimationImageResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION_LABEL) ++ "GDGlobalSpecialAnimationImageResources") this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GDGlobalSpecialAnimationImageResources.getInstanceOrCreate)
        jpure (javaNull)


createGlobalsSpecialAnimationGDResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDGlobalsGDResources.GDGlobalsGDResources)
createGlobalsSpecialAnimationGDResources object_ = jmethod object_ "createGlobalsSpecialAnimationGDResources" (\() -&gt; (createGlobalsSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

createGlobalsSpecialAnimationGDResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDGlobalsGDResources.GDGlobalsGDResources)
createGlobalsSpecialAnimationGDResources_super object_ = (createGlobalsSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

createGlobalsSpecialAnimationGDResources_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (GDGlobalsGDResources.GDGlobalsGDResources)
createGlobalsSpecialAnimationGDResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GDGlobalsGDResources.getInstanceOrCreate)
        jpure (javaNull)

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        scaleLayout &lt;- jpure (1)
        scaleTouchButtons &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.appendfloat ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART)))) ":GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder scale: "))) scale))))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        assignedValue &lt;- (fmap javaCast (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener.new_1 this))
        jset ((jget (this).globals)).eventListenerInterfaceLastPoint (assignedValue)
        assignedValue &lt;- (GDNode.new_1 (Prelude.negate 21310) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder0_ this)
        jset ((jget (this).globals)).lastPointGDNode (assignedValue)
        assignedValue &lt;- (GDNode.new_1 (Prelude.negate 22392) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_ this)
        jset ((jget (this).globals)).mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> (assignedValue)
        externalEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalLayoutNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalActionNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalConditionNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalOtherEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        externalObjectEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        actionNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        conditionNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        otherEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        objectEventNodes &lt;- newIORef =&lt;&lt; jpure (javaNull)
        nodeArray &lt;- jpure ((jget ((jget (this).gameGlobals)).nodeArray))
        size &lt;- jpure ((jlength nodeArray))
        globalImageResources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createGlobalSpecialAnimationImageResources this)
        imageResources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createSpecialAnimationImageResources this)
        touchImageResources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createSpecialAnimationTouchImageResources this)
        globalResources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createGlobalsSpecialAnimationGDResources this)
        resources &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.createSpecialAnimationGDResources this)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance)
        jset externalEventNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance)
        jset externalLayoutNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance)
        jset externalActionNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance)
        jset externalConditionNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance)
        jset externalOtherEventNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance)
        jset externalObjectEventNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationActionGDNodes.getInstance)
        jset actionNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationConditionGDNodes.getInstance)
        jset conditionNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance)
        jset otherEventNodes (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance)
        jset objectEventNodes (assignedValue)
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game0CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game1CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game2CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game3CreateInstance.getInstance))) imageResources resources)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game4CreateInstance.getInstance))) imageResources resources)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.build this)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


build :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
build object_ = jmethod object_ "build" (\() -&gt; (build_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))) ()

build_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
build_super object_ = (build_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder))

build_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO (())
build_impl this = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
            scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
            scaleLayout &lt;- jpure (1)
            scaleTouchButtons &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
            tempGameLayerUtil &lt;- (TempGameLayerUtil.getInstance)
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[717]),2)) - 65536"/><xsl:text>)))))
            when ((jindex ((jget (javaCast ((jget (this).globals)) :: GDSceneGlobals.GDSceneGlobals).anyKeyProcessorArray)) (0)) == javaNull) $ do
                assignedValue &lt;- (GameInputProcessor.getInstance)
                jsetIndex ((jget (javaCast ((jget (this).globals)) :: GDSceneGlobals.GDSceneGlobals).anyKeyProcessorArray)) (0) (assignedValue)
            Control.Monad.void (GameInputProcessorUtil.init (jget (javaCast ((jget (this).globals)) :: GDSceneGlobals.GDSceneGlobals).inputProcessorArray))
            Control.Monad.void (GameInputProcessorUtil.init (jget (javaCast ((jget (this).globals)) :: GDSceneGlobals.GDSceneGlobals).unmappedInputProcessorArray))
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "DepartScene - completed newCanvas is now false" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
            jset ((jget (this).gameGlobalsFactory)).newCanvas (False)
            jset ((jget ((jget (this).globals)).eventListenerInterfaceLastPoint)).initialized (True)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
        pure ()


-- Java anonymous class new GDNode() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder0_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (anonymous_ :: GDNode.GDNode) = do
    touchMotionGestureFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: TouchMotionGestureFactory.TouchMotionGestureFactory) (TouchMotionGestureFactory.getInstance)
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder0_processMotion this touchMotionGestureFactory gdUtil gameGlobals anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder0_processMotion (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                jpure (True)
 ) :: IO (Bool)

-- Java anonymous class new GDNode() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (anonymous_ :: GDNode.GDNode) = do
    gdUtil &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDUtil.GDUtil) (GDUtil.getInstance)
    gameGlobals &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GDGameGlobals.GDGameGlobals) (GDGameGlobals.getInstance)
    jregisterMethod (jheaderOf anonymous_) "processMotion" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_processMotion this gdUtil gameGlobals anonymous_)
    jregisterMethod (jheaderOf anonymous_) "processReleased" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_processReleased this gdUtil gameGlobals anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_processMotion (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (anonymous_ :: GDNode.GDNode) (motionGestureEvent :: MotionGestureEvent.MotionGestureEvent) (lastMotionGestureInput :: MotionGestureInput.MotionGestureInput) = ( do
                (GDNode.processMotion ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>)))) motionGestureEvent lastMotionGestureInput)
 ) :: IO (Bool)

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder1_processReleased (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder) (gdUtil :: IORef (GDUtil.GDUtil)) (gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)) (anonymous_ :: GDNode.GDNode) = ( do
                (GDNode.processReleased_j0 ((jindex ((jget ((jget gameGlobals)).nodeArray)) ((jget ((jget gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>)))))
 ) :: IO (Bool)
-- Java nested class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener: move it to its own module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener


-- GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener, module GDMotionGestureEventListener) where

import GDMotionGestureEventListener hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, onMotionGestureEvent, onMotionGestureEvent_super, onMotionGestureEvent_impl, onScrolledMotionGestureEvent, onScrolledMotionGestureEvent_super, onScrolledMotionGestureEvent_impl, jouter, gameGlobalsFactory, globals)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GameInputProcessorUtil -- org.allbinary.game.input.GameInputProcessorUtil
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified DisplayChangeEvent -- org.allbinary.graphics.displayable.event.DisplayChangeEvent
import qualified DisplayChangeEventHandler -- org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
import qualified DisplayChangeEventListener -- org.allbinary.graphics.displayable.event.DisplayChangeEventListener
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDInitialVariables -- org.allbinary.game.layout.GDInitialVariables
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified MyCanvas -- org.allbinary.graphics.displayable.MyCanvas
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified BaseMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified NullRunnable -- org.allbinary.thread.NullRunnable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
    { header_ :: JavaHeader
    , base :: GDMotionGestureEventListener.GDMotionGestureEventListener
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener where
    javaNull = javaNullRecord "MouseBaseMotionGestureEventListener"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.MouseBaseMotionGestureEventListener"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDMotionGestureEventListener.GDMotionGestureEventListener) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)) =&gt; JavaFieldOf.JFieldOf "jouter" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener a where
    jfieldOf object = object.jouter

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener a where
    jfieldOf object = object.globals

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
newRecord_ = do
    base &lt;- GDMotionGestureEventListener.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener header_ base jouter gameGlobalsFactory globals
    jregisterLevel header_ this
    jregisterMethod header_ "onMotionGestureEvent" (\() -&gt; onMotionGestureEvent_impl this)
    jregisterMethod header_ "onScrolledMotionGestureEvent" (\() -&gt; onScrolledMotionGestureEvent_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -&gt; IO ()
initFields_ this = do
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    pure ()


onMotionGestureEvent :: (JavaObjectClass this_) =&gt; this_ -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onMotionGestureEvent object_ a1 = jmethod object_ "onMotionGestureEvent" (\() -&gt; (onMotionGestureEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener))) () a1

onMotionGestureEvent_super :: (JavaObjectClass this_) =&gt; this_ -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onMotionGestureEvent_super object_ a1 = (onMotionGestureEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener)) a1

onMotionGestureEvent_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onMotionGestureEvent_impl this motionGestureEvent = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            logUtil &lt;- (LogUtil.getInstance)
            commonStrings &lt;- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) this (jget (commonStrings).pROCESS) e)
            ) $ do
            readIORef (JavaFieldOf.jfieldOf @"initialized" (this)) &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
                javaReturn (())
            assignedValue &lt;- (MotionGestureEvent.getCurrentPoint motionGestureEvent)
            jset ((jget (this).gameGlobalsFactory)).point (assignedValue)
            Control.Monad.void (BasicArrayList.add ((jindex ((jget ((jget (this).globals)).motionEventListOfList)) ((jget ((jget (this).globals)).inUseMotionEventListIndex)))) motionGestureEvent)
    pure ()


onScrolledMotionGestureEvent :: (JavaObjectClass this_) =&gt; this_ -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onScrolledMotionGestureEvent object_ a1 = jmethod object_ "onScrolledMotionGestureEvent" (\() -&gt; (onScrolledMotionGestureEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener))) () a1

onScrolledMotionGestureEvent_super :: (JavaObjectClass this_) =&gt; this_ -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onScrolledMotionGestureEvent_super object_ a1 = (onScrolledMotionGestureEvent_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener)) a1

onScrolledMotionGestureEvent_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -&gt; MotionGestureEvent.MotionGestureEvent -&gt; IO (())
onScrolledMotionGestureEvent_impl this motionGestureEvent = do
        Control.Monad.void (BasicArrayList.add ((jindex ((jget ((jget (this).globals)).scrollingMotionEventListOfList)) ((jget ((jget (this).globals)).inUseScrollingMotionEventListIndex)))) motionGestureEvent)
        pure ()

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>MouseBaseMotionGestureEventListener -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -&gt; IO ()
init_1 this jouter = do
        GDMotionGestureEventListener.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        pure ()


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="concat(translate(substring($scene/objects[16]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[16]/name,2))"/>
<xsl:variable name="name2" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
