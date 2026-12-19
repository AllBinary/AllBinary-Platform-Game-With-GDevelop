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
--layoutName=Phase1
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, module GDSpecialAnimation) where

import GDSpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name0"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance_j2, getInstance_j2_super, getInstance_j2_impl, getInstance, getInstance_j0, getInstance_j0_super, getInstance_j0_impl, getInstance, processMotionEvents, processMotionEvents_super, processMotionEvents_impl, process, process_super, process_impl, paint, paint_super, paint_impl, textObjectText5, textObjectText5_super, textObjectText5_impl, textObjectText6, textObjectText6_super, textObjectText6_impl, textObjectText7, textObjectText7_super, textObjectText7_impl, textObjectText8, textObjectText8_super, textObjectText8_impl, open, open_super, open_impl, close, close_super, close_impl, reinitInstances, reinitInstances_super, reinitInstances_impl, reset, reset_super, reset_impl, getGlobals, getGlobals_super, getGlobals_impl, instance_, nullUtil, arrayUtil, pointFactory, rectangleCollisionUtil, gameTickTimeDelayHelper, gdNodeStatsFactory, stringBuilder, gdNodes, gdUtil, gameGlobals, gdExtensionGDNodes, gdGlobalsSpecialAnimation, globals, builder, touchMotionGestureFactory, clear)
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
import qualified ABToGBUtil -- same package or java.lang
import qualified GDGameGlobals -- same package or java.lang
import qualified GDGlobalsSpecialAnimation -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name1"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name3"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name4"/><xsl:text> -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDBehavior -- same package or java.lang
import qualified GDAnimationBehaviorBase -- same package or java.lang
import qualified GDTwodBehavior -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified RawKeyEventHandler -- org.allbinary.game.input.event.RawKeyEventHandler
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDFormInputProcessor -- org.allbinary.game.layer.form.GDFormInputProcessor
import qualified </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDNodeStats -- org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDNodeStats
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified BasicColorSetUtil -- org.allbinary.graphics.color.BasicColorSetUtil
import qualified MyCanvas -- org.allbinary.graphics.displayable.MyCanvas
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified BasicMotionGesturesHandler -- org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified MovedMotionGesturesHandler -- org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
import qualified ScrolledMotionGesturesHandler -- org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDSpecialAnimation

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name0"/><xsl:text> :: GDSpecialAnimation.GDSpecialAnimation
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , gdNodeStatsFactory :: IORef (</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDNodeStats.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDNodeStats)
    , stringBuilder :: IORef (StringMaker.StringMaker)
    , gdNodes :: IORef (GDNodes.GDNodes)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , gdGlobalsSpecialAnimation :: IORef (GDGlobalsSpecialAnimation.GDGlobalsSpecialAnimation)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , builder :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)
    , touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)
    , clear :: IORef (Bool)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDSpecialAnimation.GDSpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name0"/><xsl:text>

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.arrayUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.pointFactory

instance (a ~ (RectangleCollisionUtil.RectangleCollisionUtil)) =&gt; JavaFieldOf.JFieldOf "rectangleCollisionUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.rectangleCollisionUtil

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDNodeStats.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (StringMaker.StringMaker)) =&gt; JavaFieldOf.JFieldOf "stringBuilder" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.stringBuilder

instance (a ~ (GDNodes.GDNodes)) =&gt; JavaFieldOf.JFieldOf "gdNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdNodes

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GDGlobalsSpecialAnimation.GDGlobalsSpecialAnimation)) =&gt; JavaFieldOf.JFieldOf "gdGlobalsSpecialAnimation" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdGlobalsSpecialAnimation

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.globals

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)) =&gt; JavaFieldOf.JFieldOf "builder" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.builder

instance (a ~ (TouchMotionGestureFactory.TouchMotionGestureFactory)) =&gt; JavaFieldOf.JFieldOf "touchMotionGestureFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.touchMotionGestureFactory

instance (a ~ (Bool)) =&gt; JavaFieldOf.JFieldOf "clear" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.clear

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
newRecord_ = do
    </xsl:text><xsl:value-of select="$name0"/><xsl:text> &lt;- GDSpecialAnimation.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name0"/><xsl:text>.header_
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    rectangleCollisionUtil &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    stringBuilder &lt;- newIORef javaNull
    gdNodes &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    gdGlobalsSpecialAnimation &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    builder &lt;- newIORef javaNull
    touchMotionGestureFactory &lt;- newIORef javaNull
    clear &lt;- newIORef False
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation header_ </xsl:text><xsl:value-of select="$name0"/><xsl:text> nullUtil arrayUtil pointFactory rectangleCollisionUtil gameTickTimeDelayHelper gdNodeStatsFactory stringBuilder gdNodes gdUtil gameGlobals gdExtensionGDNodes gdGlobalsSpecialAnimation globals builder touchMotionGestureFactory clear
    jregisterLevel header_ this
    jregisterMethod header_ "processMotionEvents" (\() -&gt; processMotionEvents_impl this)
    jregisterMethod header_ "process" (\() -&gt; process_impl this)
    jregisterMethod header_ "paint" (\() -&gt; paint_impl this)
    jregisterMethod header_ "textObjectText5" (\() -&gt; textObjectText5_impl this)
    jregisterMethod header_ "textObjectText6" (\() -&gt; textObjectText6_impl this)
    jregisterMethod header_ "textObjectText7" (\() -&gt; textObjectText7_impl this)
    jregisterMethod header_ "textObjectText8" (\() -&gt; textObjectText8_impl this)
    jregisterMethod header_ "open" (\() -&gt; open_impl this)
    jregisterMethod header_ "close" (\() -&gt; close_impl this)
    jregisterMethod header_ "reinitInstances" (\() -&gt; reinitInstances_impl this)
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getGlobals" (\() -&gt; getGlobals_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO ()
initFields_ this = do
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.rectangleCollisionUtil =&lt;&lt; (RectangleCollisionUtil.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.stringBuilder =&lt;&lt; (StringMaker.new_)
    jset this.gdNodes =&lt;&lt; (GDNodeUtil.getOrCreateInstance ((jio (GDNodeUtil.getInstance))) 0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.gdGlobalsSpecialAnimation =&lt;&lt; (GDGlobalsSpecialAnimation.getInstance)
    jset this.touchMotionGestureFactory =&lt;&lt; (TouchMotionGestureFactory.getInstance)
    jset this.clear (False)
    pure ()


-- throws Exception
getInstance_j2 :: MyCanvas.MyCanvas -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
getInstance_j2 abCanvas allBinaryGameLayerManager = do
        abToGBUtil &lt;- (ABToGBUtil.getInstance)
        jset (abToGBUtil).abCanvas ((javaCast abCanvas))
        jset (abToGBUtil).allBinaryGameLayerManager (allBinaryGameLayerManager)
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_ &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) then do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_ (assignedValue)
        else do
            myInstance &lt;- jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.reinitInstances myInstance)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))


getInstance_j0 :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
getInstance_j0 = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

-- The Java overloads of getInstance by their parameter </xsl:text><xsl:value-of select="$name6"/><xsl:text>
class JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_getInstance f_ where
    getInstance :: f_
instance (a1 ~ (MyCanvas.MyCanvas), a2 ~ (AllBinaryGameLayerManager.AllBinaryGameLayerManager), r_ ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_getInstance (a1 -&gt; a2 -&gt; IO r_) where
    getInstance = getInstance_j2
instance (r_ ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_getInstance (IO r_) where
    getInstance = getInstance_j0

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO ()
init_ this = do
        GDSpecialAnimation.init_ this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>
        initFields_ this
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        scaleLayout &lt;- jpure (1)
        scaleTouchButtons &lt;- jpure (1.0)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDNodeStats.reset ((jget (this).gdNodeStatsFactory)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate)
        jset (this).globals (assignedValue)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new_)
        jset (this).builder (assignedValue)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDNodeStats.log ((jget (this).gdNodeStatsFactory)) (jget (this).stringBuilder) this)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


-- throws Exception
processMotionEvents :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processMotionEvents object_ = jmethod object_ "processMotionEvents" (\() -&gt; (processMotionEvents_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

processMotionEvents_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processMotionEvents_super object_ = (processMotionEvents_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

processMotionEvents_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
processMotionEvents_impl this = do
        motionEventList &lt;- jpure ((javaCast (jindex ((jget ((jget (this).globals)).motionEventListOfList)) ((jget ((jget (this).globals)).processingMotionEventListIndex))) :: BasicArrayList.BasicArrayList))
        motionEventSize &lt;- newIORef =&lt;&lt; (BasicArrayList.size motionEventList)
        motionGestureEvent &lt;- newIORef =&lt;&lt; jpure (javaNull)
        motionGestureInput &lt;- newIORef =&lt;&lt; jpure (javaNull)
        pressedAlready &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
        Control.Exception.handle (\JavaBreak -&gt; pure ()) $ forM_ [0 .. (jget motionEventSize) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset motionGestureEvent ((javaCast (jio (BasicArrayList.get motionEventList index)) :: MotionGestureEvent.MotionGestureEvent))
            assignedValue &lt;- (MotionGestureEvent.getMotionGesture ((jget motionGestureEvent)))
            jset motionGestureInput (assignedValue)
            readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).pRESSED)) then do
                jset ((jget (this).globals)).lastMotionGestureInput ((jget motionGestureInput))
                jset pressedAlready (True)
            else readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).rELEASED)) $ do
                readIORef pressedAlready &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    jset motionEventSize (index)
                    throwIO JavaBreak
                jset ((jget (this).globals)).lastMotionGestureInput ((jget motionGestureInput))
            Control.Monad.void (GDNode.processMotion ((jget ((jget (this).globals)).lastPointGDNode)) (jget motionGestureEvent) (jget ((jget (this).globals)).lastMotionGestureInput))
            Control.Monad.void (GDNode.processMotion ((jget ((jget (this).globals)).mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>)) (jget motionGestureEvent) (jget ((jget (this).globals)).lastMotionGestureInput))
            readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).rELEASED)) $ do
                Control.Monad.void (GDNode.processReleased_j0 ((jget ((jget (this).globals)).mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>)))
        forM_ [0 .. (jget motionEventSize) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.removeAt motionEventList 0)
        scrollingMotionEventList &lt;- jpure ((javaCast (jindex ((jget ((jget (this).globals)).scrollingMotionEventListOfList)) ((jget ((jget (this).globals)).processingMotionEventListIndex))) :: BasicArrayList.BasicArrayList))
        assignedValue &lt;- (BasicArrayList.size scrollingMotionEventList)
        jset motionEventSize (assignedValue)
        jset pressedAlready (False)
        Control.Exception.handle (\JavaBreak -&gt; pure ()) $ forM_ [0 .. (jget motionEventSize) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset motionGestureEvent ((javaCast (jio (BasicArrayList.get scrollingMotionEventList index)) :: MotionGestureEvent.MotionGestureEvent))
            assignedValue &lt;- (MotionGestureEvent.getMotionGesture ((jget motionGestureEvent)))
            jset motionGestureInput (assignedValue)
            readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).pRESSED)) then do
                jset ((jget (this).globals)).lastMotionGestureInput ((jget motionGestureInput))
                jset pressedAlready (True)
            else readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).rELEASED)) $ do
                readIORef pressedAlready &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    jset motionEventSize (index)
                    throwIO JavaBreak
                jset ((jget (this).globals)).lastScrollingMotionGestureInput ((jget motionGestureInput))
        forM_ [0 .. (jget motionEventSize) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.removeAt scrollingMotionEventList 0)
        pure ()


process :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
process object_ = jmethod object_ "process" (\() -&gt; (process_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

process_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
process_super object_ = (process_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

process_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
process_impl this = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS) e)
            ) $ do
            Control.Monad.void (GameTickTimeDelayHelper.loop_ ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)))
            readIORef ((jget (this).globals)).processingMotionEventListIndex &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == 0) then do
                jset ((jget (this).globals)).processingMotionEventListIndex (1)
                jset ((jget (this).globals)).inUseMotionEventListIndex (0)
            else do
                jset ((jget (this).globals)).processingMotionEventListIndex (0)
                jset ((jget (this).globals)).inUseMotionEventListIndex (1)
            readIORef ((jget (this).globals)).processingScrollingMotionEventListIndex &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == 0) then do
                jset ((jget (this).globals)).processingScrollingMotionEventListIndex (1)
                jset ((jget (this).globals)).inUseScrollingMotionEventListIndex (0)
            else do
                jset ((jget (this).globals)).processingScrollingMotionEventListIndex (0)
                jset ((jget (this).globals)).inUseScrollingMotionEventListIndex (1)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processMotionEvents this)
            Control.Monad.void (GDNodes.process ((jget (this).gdNodes)))
            Control.Monad.void (GDGlobalsSpecialAnimation.process ((jget (this).gdGlobalsSpecialAnimation)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[3]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[201]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[203]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[213]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[224]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[361]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[371]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[381]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[391]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[401]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[411]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[412]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[463]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[464]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[472]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[480]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[497]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[498]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[521]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[540]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[555]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[565]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[566]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[580]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[599]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[600]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[613]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[627]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[650]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[651]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[661]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[662]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[667]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[669]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[677]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[678]),2)) - 65536"/><xsl:text>)))))
            size &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                removeList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    (GDBehavior.process ((jget ((jget (this).globals)).destroyOutsideBehavior)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList) index (jget ((jget (this).globals)).graphics)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (BasicArrayList.add removeList (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList)) index)))
                gdGameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jio (BasicArrayList.size removeList)) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gdGameLayer ((javaCast (jio (BasicArrayList.get removeList index)) :: GDGameLayer.GDGameLayer))
                    Control.Monad.void (GDGameLayer.setDestroyed ((jget gdGameLayer)) True)
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                removeList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    (GDBehavior.process ((jget ((jget (this).globals)).destroyOutsideBehavior)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDGameLayerList) index (jget ((jget (this).globals)).graphics)) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                        Control.Monad.void (BasicArrayList.add removeList (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDGameLayerList)) index)))
                gdGameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jio (BasicArrayList.size removeList)) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gdGameLayer ((javaCast (jio (BasicArrayList.get removeList index)) :: GDGameLayer.GDGameLayer))
                    Control.Monad.void (GDGameLayer.setDestroyed ((jget gdGameLayer)) True)
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            jset ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).lastStartTime ((jget ((jget (this).gameTickTimeDelayHelper)).startTime))
        pure ()


paint :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; Int -&gt; Int -&gt; IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -&gt; (paint_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; Int -&gt; Int -&gt; IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2 a3

paint_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Graphics.Graphics -&gt; Int -&gt; Int -&gt; IO (())
paint_impl this graphics x y = do
        basicColorUtil &lt;- (BasicColorSetUtil.getInstance)
        Control.Monad.void (BasicColorSetUtil.setBasicColorP3 basicColorUtil graphics (jget ((jio (BasicColorFactory.getInstance))).rED) (jio (BasicColor.intValue ((jget ((jio (BasicColorFactory.getInstance))).rED)))))
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.textObjectText5 this x y)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.textObjectText6 this x y)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.textObjectText7 this x y)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.textObjectText8 this x y)
        pure ()


textObjectText5 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText5 object_ a1 a2 = jmethod object_ "textObjectText5" (\() -&gt; (textObjectText5_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2

textObjectText5_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText5_super object_ a1 a2 = (textObjectText5_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2

textObjectText5_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Int -&gt; Int -&gt; IO (())
textObjectText5_impl this x y = do
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>Size &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList)))
        when (</xsl:text><xsl:value-of select="$name6"/><xsl:text>Size /= 0) $ do
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList)) 0)) :: GDGameLayer.GDGameLayer))
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDobject &lt;- jpure ((javaCast (jget (</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayer).gdObject) :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>.</xsl:text><xsl:value-of select="$name1"/><xsl:text>))
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>X &lt;- jpure ((x + (jget (javaCast </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDobject :: GDObject.GDObject).xP)))
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>Y &lt;- jpure ((y + (jget (javaCast </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDobject :: GDObject.GDObject).yP)))
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) </xsl:text><xsl:value-of select="$name6"/><xsl:text>X </xsl:text><xsl:value-of select="$name6"/><xsl:text>Y)) (jio (</xsl:text><xsl:value-of select="$name1"/><xsl:text>.width_Method </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))) (jio (</xsl:text><xsl:value-of select="$name1"/><xsl:text>.height_Method </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))))
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList)) </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle)
        pure ()


textObjectText6 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText6 object_ a1 a2 = jmethod object_ "textObjectText6" (\() -&gt; (textObjectText6_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2

textObjectText6_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText6_super object_ a1 a2 = (textObjectText6_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2

textObjectText6_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Int -&gt; Int -&gt; IO (())
textObjectText6_impl this x y = do
        </xsl:text><xsl:value-of select="$name17"/><xsl:text>Size &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleList)))
        when (</xsl:text><xsl:value-of select="$name17"/><xsl:text>Size /= 0) $ do
            </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerList)) 0)) :: GDGameLayer.GDGameLayer))
            </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDobject &lt;- jpure ((javaCast (jget (</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayer).gdObject) :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>.</xsl:text><xsl:value-of select="$name2"/><xsl:text>))
            </xsl:text><xsl:value-of select="$name17"/><xsl:text>X &lt;- jpure ((x + (jget (javaCast </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDobject :: GDObject.GDObject).xP)))
            </xsl:text><xsl:value-of select="$name17"/><xsl:text>Y &lt;- jpure ((y + (jget (javaCast </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDobject :: GDObject.GDObject).yP)))
            </xsl:text><xsl:value-of select="$name17"/><xsl:text>Rectangle &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) </xsl:text><xsl:value-of select="$name17"/><xsl:text>X </xsl:text><xsl:value-of select="$name17"/><xsl:text>Y)) (jio (</xsl:text><xsl:value-of select="$name2"/><xsl:text>.width_Method </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))) (jio (</xsl:text><xsl:value-of select="$name2"/><xsl:text>.height_Method </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))))
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleList)) </xsl:text><xsl:value-of select="$name17"/><xsl:text>Rectangle)
        pure ()


textObjectText7 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText7 object_ a1 a2 = jmethod object_ "textObjectText7" (\() -&gt; (textObjectText7_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2

textObjectText7_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText7_super object_ a1 a2 = (textObjectText7_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2

textObjectText7_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Int -&gt; Int -&gt; IO (())
textObjectText7_impl this x y = do
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>Size &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList)))
        when (</xsl:text><xsl:value-of select="$name16"/><xsl:text>Size /= 0) $ do
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList)) 0)) :: GDGameLayer.GDGameLayer))
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDobject &lt;- jpure ((javaCast (jget (</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayer).gdObject) :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>.</xsl:text><xsl:value-of select="$name3"/><xsl:text>))
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>X &lt;- jpure ((x + (jget (javaCast </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDobject :: GDObject.GDObject).xP)))
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>Y &lt;- jpure ((y + (jget (javaCast </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDobject :: GDObject.GDObject).yP)))
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) </xsl:text><xsl:value-of select="$name16"/><xsl:text>X </xsl:text><xsl:value-of select="$name16"/><xsl:text>Y)) (jio (</xsl:text><xsl:value-of select="$name3"/><xsl:text>.width_Method </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))) (jio (</xsl:text><xsl:value-of select="$name3"/><xsl:text>.height_Method </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))))
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList)) </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle)
        pure ()


textObjectText8 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText8 object_ a1 a2 = jmethod object_ "textObjectText8" (\() -&gt; (textObjectText8_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2

textObjectText8_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText8_super object_ a1 a2 = (textObjectText8_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2

textObjectText8_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Int -&gt; Int -&gt; IO (())
textObjectText8_impl this x y = do
        </xsl:text><xsl:value-of select="$name20"/><xsl:text>Size &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>RectangleList)))
        when (</xsl:text><xsl:value-of select="$name20"/><xsl:text>Size /= 0) $ do
            </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDGameLayerList)) 0)) :: GDGameLayer.GDGameLayer))
            </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDobject &lt;- jpure ((javaCast (jget (</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDGameLayer).gdObject) :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>.</xsl:text><xsl:value-of select="$name4"/><xsl:text>))
            </xsl:text><xsl:value-of select="$name20"/><xsl:text>X &lt;- jpure ((x + (jget (javaCast </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDobject :: GDObject.GDObject).xP)))
            </xsl:text><xsl:value-of select="$name20"/><xsl:text>Y &lt;- jpure ((y + (jget (javaCast </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDobject :: GDObject.GDObject).yP)))
            </xsl:text><xsl:value-of select="$name20"/><xsl:text>Rectangle &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) </xsl:text><xsl:value-of select="$name20"/><xsl:text>X </xsl:text><xsl:value-of select="$name20"/><xsl:text>Y)) (jio (</xsl:text><xsl:value-of select="$name4"/><xsl:text>.width_Method </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))) (jio (</xsl:text><xsl:value-of select="$name4"/><xsl:text>.height_Method </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))))
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>RectangleList)) </xsl:text><xsl:value-of select="$name20"/><xsl:text>Rectangle)
        pure ()


open :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
open object_ = jmethod object_ "open" (\() -&gt; (open_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

open_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
open_super object_ = (open_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

open_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
open_impl this = do
        Control.Monad.void (BasicMotionGesturesHandler.addListenerInterface ((jio (BasicMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (MovedMotionGesturesHandler.addListenerInterface ((jio (MovedMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (ScrolledMotionGesturesHandler.addListenerInterface ((jio (ScrolledMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (GDFormInputProcessor.open ((jio (GDFormInputProcessor.getInstance))))
        pure ()


close :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
close object_ = jmethod object_ "close" (\() -&gt; (close_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

close_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
close_super object_ = (close_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

close_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
close_impl this = do
        Control.Monad.void (GDFormInputProcessor.close ((jio (GDFormInputProcessor.getInstance))))
        Control.Monad.void (MovedMotionGesturesHandler.removeListener ((jio (MovedMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (BasicMotionGesturesHandler.removeListener ((jio (BasicMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (ScrolledMotionGesturesHandler.removeListener ((jio (ScrolledMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        motionEventListOfList &lt;- jpure ((jget ((jget (this).globals)).motionEventListOfList))
        size &lt;- jpure ((jlength motionEventListOfList))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            motionEventList &lt;- jpure ((jindex motionEventListOfList (index)))
            Control.Monad.void (BasicArrayList.clear motionEventList)
        jset ((jget (this).globals)).lastMotionGestureInput ((jget ((jget (this).touchMotionGestureFactory)).nO_MOTION))
        pure ()


-- throws Exception
reinitInstances :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reinitInstances object_ = jmethod object_ "reinitInstances" (\() -&gt; (reinitInstances_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

reinitInstances_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reinitInstances_super object_ = (reinitInstances_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

reinitInstances_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
reinitInstances_impl this = do
    javaCatchReturn $ do
        readIORef (this).clear &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.reset ((jget (this).globals)))
        abToGBUtil &lt;- (ABToGBUtil.getInstance)
        allBinaryGameLayerManager &lt;- jpure ((jget (abToGBUtil).allBinaryGameLayerManager))
        size &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
        gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDInstanceGDGameLayerList))
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.build ((jget (this).builder)))
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "This layout should not be the highscore layout" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
        jset ((jget (this).globals)).highscoreSubmissionComplete (False)
        jset (this).clear (False)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

reset_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
reset_impl this = do
        jset (this).clear (True)
        Control.Monad.void (GDFormInputProcessor.reset ((jio (GDFormInputProcessor.getInstance))))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name18"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name19"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>RectangleList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name20"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (GDNodes.clear ((jget (this).gdNodes)))
        pure ()


getGlobals :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDSceneGlobals.GDSceneGlobals)
getGlobals object_ = jmethod object_ "getGlobals" (\() -&gt; (getGlobals_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

getGlobals_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDSceneGlobals.GDSceneGlobals)
getGlobals_super object_ = (getGlobals_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

getGlobals_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (GDSceneGlobals.GDSceneGlobals)
getGlobals_impl this = do
        jpure ((javaCast (jget (this).globals) :: GDSceneGlobals.GDSceneGlobals))


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--layoutName=</xsl:text><xsl:value-of select="$name21"/><xsl:text>
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, module GDSpecialAnimation) where

import GDSpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance_j2, getInstance_j2_super, getInstance_j2_impl, getInstance, getInstance_j0, getInstance_j0_super, getInstance_j0_impl, getInstance, processMotionEvents, processMotionEvents_super, processMotionEvents_impl, process, process_super, process_impl, paint, paint_super, paint_impl, textObjectText1, textObjectText1_super, textObjectText1_impl, textObjectText2, textObjectText2_super, textObjectText2_impl, textObjectText4, textObjectText4_super, textObjectText4_impl, textObjectText5, textObjectText5_super, textObjectText5_impl, open, open_super, open_impl, close, close_super, close_impl, reinitInstances, reinitInstances_super, reinitInstances_impl, reset, reset_super, reset_impl, getGlobals, getGlobals_super, getGlobals_impl, instance_, nullUtil, arrayUtil, pointFactory, rectangleCollisionUtil, gameTickTimeDelayHelper, gdNodeStatsFactory, stringBuilder, gdNodes, gdUtil, gameGlobals, gdExtensionGDNodes, gdGlobalsSpecialAnimation, globals, builder, touchMotionGestureFactory, clear)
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
import qualified ABToGBUtil -- same package or java.lang
import qualified GDGameGlobals -- same package or java.lang
import qualified GDGlobalsSpecialAnimation -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name21"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name22"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name23"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name24"/><xsl:text> -- same package or java.lang
import qualified GDSceneGlobals -- same package or java.lang
import qualified GDAnimationBehaviorBase -- same package or java.lang
import qualified GDTwodBehavior -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified RawKeyEventHandler -- org.allbinary.game.input.event.RawKeyEventHandler
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDFormInputProcessor -- org.allbinary.game.layer.form.GDFormInputProcessor
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified BasicColorSetUtil -- org.allbinary.graphics.color.BasicColorSetUtil
import qualified MyCanvas -- org.allbinary.graphics.displayable.MyCanvas
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified BasicMotionGesturesHandler -- org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified MovedMotionGesturesHandler -- org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
import qualified ScrolledMotionGesturesHandler -- org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDSpecialAnimation

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
    { header_ :: JavaHeader
    , base :: GDSpecialAnimation.GDSpecialAnimation
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    , stringBuilder :: IORef (StringMaker.StringMaker)
    , gdNodes :: IORef (GDNodes.GDNodes)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , gdGlobalsSpecialAnimation :: IORef (GDGlobalsSpecialAnimation.GDGlobalsSpecialAnimation)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , builder :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)
    , touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)
    , clear :: IORef (Bool)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDSpecialAnimation.GDSpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.arrayUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.pointFactory

instance (a ~ (RectangleCollisionUtil.RectangleCollisionUtil)) =&gt; JavaFieldOf.JFieldOf "rectangleCollisionUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.rectangleCollisionUtil

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (StringMaker.StringMaker)) =&gt; JavaFieldOf.JFieldOf "stringBuilder" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.stringBuilder

instance (a ~ (GDNodes.GDNodes)) =&gt; JavaFieldOf.JFieldOf "gdNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdNodes

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GDGlobalsSpecialAnimation.GDGlobalsSpecialAnimation)) =&gt; JavaFieldOf.JFieldOf "gdGlobalsSpecialAnimation" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.gdGlobalsSpecialAnimation

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.globals

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder)) =&gt; JavaFieldOf.JFieldOf "builder" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.builder

instance (a ~ (TouchMotionGestureFactory.TouchMotionGestureFactory)) =&gt; JavaFieldOf.JFieldOf "touchMotionGestureFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.touchMotionGestureFactory

instance (a ~ (Bool)) =&gt; JavaFieldOf.JFieldOf "clear" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation a where
    jfieldOf object = object.clear

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
newRecord_ = do
    base &lt;- GDSpecialAnimation.newRecord_
    let header_ = base.header_
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    rectangleCollisionUtil &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    stringBuilder &lt;- newIORef javaNull
    gdNodes &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    gdGlobalsSpecialAnimation &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    builder &lt;- newIORef javaNull
    touchMotionGestureFactory &lt;- newIORef javaNull
    clear &lt;- newIORef False
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation header_ base nullUtil arrayUtil pointFactory rectangleCollisionUtil gameTickTimeDelayHelper gdNodeStatsFactory stringBuilder gdNodes gdUtil gameGlobals gdExtensionGDNodes gdGlobalsSpecialAnimation globals builder touchMotionGestureFactory clear
    jregisterLevel header_ this
    jregisterMethod header_ "processMotionEvents" (\() -&gt; processMotionEvents_impl this)
    jregisterMethod header_ "process" (\() -&gt; process_impl this)
    jregisterMethod header_ "paint" (\() -&gt; paint_impl this)
    jregisterMethod header_ "textObjectText1" (\() -&gt; textObjectText1_impl this)
    jregisterMethod header_ "textObjectText2" (\() -&gt; textObjectText2_impl this)
    jregisterMethod header_ "textObjectText4" (\() -&gt; textObjectText4_impl this)
    jregisterMethod header_ "textObjectText5" (\() -&gt; textObjectText5_impl this)
    jregisterMethod header_ "open" (\() -&gt; open_impl this)
    jregisterMethod header_ "close" (\() -&gt; close_impl this)
    jregisterMethod header_ "reinitInstances" (\() -&gt; reinitInstances_impl this)
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getGlobals" (\() -&gt; getGlobals_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO ()
initFields_ this = do
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.rectangleCollisionUtil =&lt;&lt; (RectangleCollisionUtil.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.stringBuilder =&lt;&lt; (StringMaker.new_)
    jset this.gdNodes =&lt;&lt; (GDNodeUtil.getOrCreateInstance ((jio (GDNodeUtil.getInstance))) 1)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.gdGlobalsSpecialAnimation =&lt;&lt; (GDGlobalsSpecialAnimation.getInstance)
    jset this.touchMotionGestureFactory =&lt;&lt; (TouchMotionGestureFactory.getInstance)
    jset this.clear (False)
    pure ()


-- throws Exception
getInstance_j2 :: MyCanvas.MyCanvas -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
getInstance_j2 abCanvas allBinaryGameLayerManager = do
        abToGBUtil &lt;- (ABToGBUtil.getInstance)
        jset (abToGBUtil).abCanvas ((javaCast abCanvas))
        jset (abToGBUtil).allBinaryGameLayerManager (allBinaryGameLayerManager)
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_ &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) then do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_ (assignedValue)
        else do
            myInstance &lt;- jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.reinitInstances myInstance)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))


getInstance_j0 :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)
getInstance_j0 = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

-- The Java overloads of getInstance by their parameter count
class JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_getInstance f_ where
    getInstance :: f_
instance (a1 ~ (MyCanvas.MyCanvas), a2 ~ (AllBinaryGameLayerManager.AllBinaryGameLayerManager), r_ ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_getInstance (a1 -&gt; a2 -&gt; IO r_) where
    getInstance = getInstance_j2
instance (r_ ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation_getInstance (IO r_) where
    getInstance = getInstance_j0

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO ()
init_ this = do
        GDSpecialAnimation.init_ this.base
        initFields_ this
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        scaleLayout &lt;- jpure (1)
        scaleTouchButtons &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
        Control.Monad.void (BaseGDNodeStats.reset ((jget (this).gdNodeStatsFactory)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstanceOrCreate)
        jset (this).globals (assignedValue)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.getInstanceOrCreate)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.new_)
        jset (this).builder (assignedValue)
        Control.Monad.void (BaseGDNodeStats.log ((jget (this).gdNodeStatsFactory)) (jget (this).stringBuilder) this)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


-- throws Exception
processMotionEvents :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processMotionEvents object_ = jmethod object_ "processMotionEvents" (\() -&gt; (processMotionEvents_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

processMotionEvents_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
processMotionEvents_super object_ = (processMotionEvents_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

processMotionEvents_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
processMotionEvents_impl this = do
        motionEventList &lt;- jpure ((javaCast (jindex ((jget ((jget (this).globals)).motionEventListOfList)) ((jget ((jget (this).globals)).processingMotionEventListIndex))) :: BasicArrayList.BasicArrayList))
        motionEventSize &lt;- newIORef =&lt;&lt; (BasicArrayList.size motionEventList)
        motionGestureEvent &lt;- newIORef =&lt;&lt; jpure (javaNull)
        motionGestureInput &lt;- newIORef =&lt;&lt; jpure (javaNull)
        pressedAlready &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
        Control.Exception.handle (\JavaBreak -&gt; pure ()) $ forM_ [0 .. (jget motionEventSize) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset motionGestureEvent ((javaCast (jio (BasicArrayList.get motionEventList index)) :: MotionGestureEvent.MotionGestureEvent))
            assignedValue &lt;- (MotionGestureEvent.getMotionGesture ((jget motionGestureEvent)))
            jset motionGestureInput (assignedValue)
            readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).pRESSED)) then do
                jset ((jget (this).globals)).lastMotionGestureInput ((jget motionGestureInput))
                jset pressedAlready (True)
            else readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).rELEASED)) $ do
                readIORef pressedAlready &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    jset motionEventSize (index)
                    throwIO JavaBreak
                jset ((jget (this).globals)).lastMotionGestureInput ((jget motionGestureInput))
            Control.Monad.void (GDNode.processMotion ((jget ((jget (this).globals)).lastPointGDNode)) (jget motionGestureEvent) (jget ((jget (this).globals)).lastMotionGestureInput))
            Control.Monad.void (GDNode.processMotion ((jget ((jget (this).globals)).mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>)) (jget motionGestureEvent) (jget ((jget (this).globals)).lastMotionGestureInput))
            readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).rELEASED)) $ do
                Control.Monad.void (GDNode.processReleased_j0 ((jget ((jget (this).globals)).mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>)))
        forM_ [0 .. (jget motionEventSize) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.removeAt motionEventList 0)
        scrollingMotionEventList &lt;- jpure ((javaCast (jindex ((jget ((jget (this).globals)).scrollingMotionEventListOfList)) ((jget ((jget (this).globals)).processingMotionEventListIndex))) :: BasicArrayList.BasicArrayList))
        assignedValue &lt;- (BasicArrayList.size scrollingMotionEventList)
        jset motionEventSize (assignedValue)
        jset pressedAlready (False)
        Control.Exception.handle (\JavaBreak -&gt; pure ()) $ forM_ [0 .. (jget motionEventSize) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset motionGestureEvent ((javaCast (jio (BasicArrayList.get scrollingMotionEventList index)) :: MotionGestureEvent.MotionGestureEvent))
            assignedValue &lt;- (MotionGestureEvent.getMotionGesture ((jget motionGestureEvent)))
            jset motionGestureInput (assignedValue)
            readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).pRESSED)) then do
                jset ((jget (this).globals)).lastMotionGestureInput ((jget motionGestureInput))
                jset pressedAlready (True)
            else readIORef motionGestureInput &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget (this).touchMotionGestureFactory)).rELEASED)) $ do
                readIORef pressedAlready &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
                    jset motionEventSize (index)
                    throwIO JavaBreak
                jset ((jget (this).globals)).lastScrollingMotionGestureInput ((jget motionGestureInput))
        forM_ [0 .. (jget motionEventSize) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            Control.Monad.void (BasicArrayList.removeAt scrollingMotionEventList 0)
        pure ()


process :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
process object_ = jmethod object_ "process" (\() -&gt; (process_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

process_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
process_super object_ = (process_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

process_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
process_impl this = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS) e)
            ) $ do
            Control.Monad.void (GameTickTimeDelayHelper.loop_ ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)))
            readIORef ((jget (this).globals)).processingMotionEventListIndex &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == 0) then do
                jset ((jget (this).globals)).processingMotionEventListIndex (1)
                jset ((jget (this).globals)).inUseMotionEventListIndex (0)
            else do
                jset ((jget (this).globals)).processingMotionEventListIndex (0)
                jset ((jget (this).globals)).inUseMotionEventListIndex (1)
            readIORef ((jget (this).globals)).processingScrollingMotionEventListIndex &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ == 0) then do
                jset ((jget (this).globals)).processingScrollingMotionEventListIndex (1)
                jset ((jget (this).globals)).inUseScrollingMotionEventListIndex (0)
            else do
                jset ((jget (this).globals)).processingScrollingMotionEventListIndex (0)
                jset ((jget (this).globals)).inUseScrollingMotionEventListIndex (1)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.processMotionEvents this)
            Control.Monad.void (GDNodes.process ((jget (this).gdNodes)))
            Control.Monad.void (GDGlobalsSpecialAnimation.process ((jget (this).gdGlobalsSpecialAnimation)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[710]),2)) - 65536"/><xsl:text>)))))
            Control.Monad.void (GDNode.process ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[716]),2)) - 65536"/><xsl:text>)))))
            size &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ /= (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)))
                jset size (assignedValue)
                gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
                forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
                    jset gameLayer (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)) index)) :: GDGameLayer.GDGameLayer)))
                    Control.Monad.void (GDGameLayer.process ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                    Control.Monad.void (GDGameLayer.animate ((jget gameLayer)) (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
            jset ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).lastStartTime ((jget ((jget (this).gameTickTimeDelayHelper)).startTime))
        pure ()


paint :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; Int -&gt; Int -&gt; IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -&gt; (paint_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; Int -&gt; Int -&gt; IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2 a3

paint_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Graphics.Graphics -&gt; Int -&gt; Int -&gt; IO (())
paint_impl this graphics x y = do
        basicColorUtil &lt;- (BasicColorSetUtil.getInstance)
        Control.Monad.void (BasicColorSetUtil.setBasicColorP3 basicColorUtil graphics (jget ((jio (BasicColorFactory.getInstance))).rED) (jio (BasicColor.intValue ((jget ((jio (BasicColorFactory.getInstance))).rED)))))
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.textObjectText1 this x y)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.textObjectText2 this x y)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.textObjectText4 this x y)
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation.textObjectText5 this x y)
        pure ()


textObjectText1 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText1 object_ a1 a2 = jmethod object_ "textObjectText1" (\() -&gt; (textObjectText1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2

textObjectText1_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText1_super object_ a1 a2 = (textObjectText1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2

textObjectText1_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Int -&gt; Int -&gt; IO (())
textObjectText1_impl this x y = do
        </xsl:text><xsl:value-of select="$name8"/><xsl:text>Size &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList)))
        when (</xsl:text><xsl:value-of select="$name8"/><xsl:text>Size /= 0) $ do
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)) 0)) :: GDGameLayer.GDGameLayer))
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDobject &lt;- jpure ((javaCast (jget (</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayer).gdObject) :: </xsl:text><xsl:value-of select="$name21"/><xsl:text>.</xsl:text><xsl:value-of select="$name21"/><xsl:text>))
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>X &lt;- jpure ((x + (jget (javaCast </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDobject :: GDObject.GDObject).xP)))
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>Y &lt;- jpure ((y + (jget (javaCast </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDobject :: GDObject.GDObject).yP)))
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) </xsl:text><xsl:value-of select="$name8"/><xsl:text>X </xsl:text><xsl:value-of select="$name8"/><xsl:text>Y)) (jio (</xsl:text><xsl:value-of select="$name21"/><xsl:text>.width_Method </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))) (jio (</xsl:text><xsl:value-of select="$name21"/><xsl:text>.height_Method </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))))
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList)) </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle)
        pure ()


textObjectText2 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText2 object_ a1 a2 = jmethod object_ "textObjectText2" (\() -&gt; (textObjectText2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2

textObjectText2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText2_super object_ a1 a2 = (textObjectText2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2

textObjectText2_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Int -&gt; Int -&gt; IO (())
textObjectText2_impl this x y = do
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>Size &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList)))
        when (</xsl:text><xsl:value-of select="$name10"/><xsl:text>Size /= 0) $ do
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)) 0)) :: GDGameLayer.GDGameLayer))
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject &lt;- jpure ((javaCast (jget (</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer).gdObject) :: </xsl:text><xsl:value-of select="$name22"/><xsl:text>.</xsl:text><xsl:value-of select="$name22"/><xsl:text>))
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>X &lt;- jpure ((x + (jget (javaCast </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject :: GDObject.GDObject).xP)))
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y &lt;- jpure ((y + (jget (javaCast </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject :: GDObject.GDObject).yP)))
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) </xsl:text><xsl:value-of select="$name10"/><xsl:text>X </xsl:text><xsl:value-of select="$name10"/><xsl:text>Y)) (jio (</xsl:text><xsl:value-of select="$name22"/><xsl:text>.width_Method </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))) (jio (</xsl:text><xsl:value-of select="$name22"/><xsl:text>.height_Method </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))))
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList)) </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle)
        pure ()


textObjectText4 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText4 object_ a1 a2 = jmethod object_ "textObjectText4" (\() -&gt; (textObjectText4_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2

textObjectText4_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText4_super object_ a1 a2 = (textObjectText4_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2

textObjectText4_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Int -&gt; Int -&gt; IO (())
textObjectText4_impl this x y = do
        </xsl:text><xsl:value-of select="$name9"/><xsl:text>Size &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList)))
        when (</xsl:text><xsl:value-of select="$name9"/><xsl:text>Size /= 0) $ do
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)) 0)) :: GDGameLayer.GDGameLayer))
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject &lt;- jpure ((javaCast (jget (</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayer).gdObject) :: </xsl:text><xsl:value-of select="$name23"/><xsl:text>.</xsl:text><xsl:value-of select="$name23"/><xsl:text>))
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>X &lt;- jpure ((x + (jget (javaCast </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject :: GDObject.GDObject).xP)))
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>Y &lt;- jpure ((y + (jget (javaCast </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject :: GDObject.GDObject).yP)))
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) </xsl:text><xsl:value-of select="$name9"/><xsl:text>X </xsl:text><xsl:value-of select="$name9"/><xsl:text>Y)) (jio (</xsl:text><xsl:value-of select="$name23"/><xsl:text>.width_Method </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))) (jio (</xsl:text><xsl:value-of select="$name23"/><xsl:text>.height_Method </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))))
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList)) </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle)
        pure ()


textObjectText5 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText5 object_ a1 a2 = jmethod object_ "textObjectText5" (\() -&gt; (textObjectText5_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) () a1 a2

textObjectText5_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (())
textObjectText5_super object_ a1 a2 = (textObjectText5_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation)) a1 a2

textObjectText5_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; Int -&gt; Int -&gt; IO (())
textObjectText5_impl this x y = do
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>Size &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList)))
        when (</xsl:text><xsl:value-of select="$name11"/><xsl:text>Size /= 0) $ do
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer &lt;- jpure ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)) 0)) :: GDGameLayer.GDGameLayer))
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject &lt;- jpure ((javaCast (jget (</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer).gdObject) :: </xsl:text><xsl:value-of select="$name24"/><xsl:text>.</xsl:text><xsl:value-of select="$name24"/><xsl:text>))
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>X &lt;- jpure ((x + (jget (javaCast </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject :: GDObject.GDObject).xP)))
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>Y &lt;- jpure ((y + (jget (javaCast </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject :: GDObject.GDObject).yP)))
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) </xsl:text><xsl:value-of select="$name11"/><xsl:text>X </xsl:text><xsl:value-of select="$name11"/><xsl:text>Y)) (jio (</xsl:text><xsl:value-of select="$name24"/><xsl:text>.width_Method </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))) (jio (</xsl:text><xsl:value-of select="$name24"/><xsl:text>.height_Method </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject (jget ((jget (this).globals)).graphics))))
            Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList)) </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle)
        pure ()


open :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
open object_ = jmethod object_ "open" (\() -&gt; (open_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

open_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
open_super object_ = (open_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

open_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
open_impl this = do
        Control.Monad.void (BasicMotionGesturesHandler.addListenerInterface ((jio (BasicMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (MovedMotionGesturesHandler.addListenerInterface ((jio (MovedMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (ScrolledMotionGesturesHandler.addListenerInterface ((jio (ScrolledMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (GDFormInputProcessor.open ((jio (GDFormInputProcessor.getInstance))))
        pure ()


close :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
close object_ = jmethod object_ "close" (\() -&gt; (close_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

close_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
close_super object_ = (close_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

close_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
close_impl this = do
        Control.Monad.void (GDFormInputProcessor.close ((jio (GDFormInputProcessor.getInstance))))
        Control.Monad.void (MovedMotionGesturesHandler.removeListener ((jio (MovedMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (BasicMotionGesturesHandler.removeListener ((jio (BasicMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        Control.Monad.void (ScrolledMotionGesturesHandler.removeListener ((jio (ScrolledMotionGesturesHandler.getInstance))) (javaCast (jget ((jget (this).globals)).eventListenerInterfaceLastPoint)))
        motionEventListOfList &lt;- jpure ((jget ((jget (this).globals)).motionEventListOfList))
        size &lt;- jpure ((jlength motionEventListOfList))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            motionEventList &lt;- jpure ((jindex motionEventListOfList (index)))
            Control.Monad.void (BasicArrayList.clear motionEventList)
        jset ((jget (this).globals)).lastMotionGestureInput ((jget ((jget (this).touchMotionGestureFactory)).nO_MOTION))
        pure ()


-- throws Exception
reinitInstances :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reinitInstances object_ = jmethod object_ "reinitInstances" (\() -&gt; (reinitInstances_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

reinitInstances_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reinitInstances_super object_ = (reinitInstances_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

reinitInstances_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
reinitInstances_impl this = do
    javaCatchReturn $ do
        readIORef (this).clear &gt;&gt;= \javaGuardValue_ -&gt; when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.reset ((jget (this).globals)))
        abToGBUtil &lt;- (ABToGBUtil.getInstance)
        allBinaryGameLayerManager &lt;- jpure ((jget (abToGBUtil).allBinaryGameLayerManager))
        size &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
        gameLayer &lt;- newIORef =&lt;&lt; jpure (javaNull)
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList))
        assignedValue &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList)))
        jset size (assignedValue)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset gameLayer ((javaCast (jio (BasicArrayList.get ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList)) index)) :: GDGameLayer.GDGameLayer))
            Control.Monad.void (GDAnimationBehaviorBase.add ((jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior ((jget gameLayer)))))))) (jget gameLayer))
            Control.Monad.void (GDObject.reset ((jget ((jget gameLayer)).gdObject)))
            Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager ((jget gameLayer)) allBinaryGameLayerManager)
            Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast (jget gameLayer)))
        Control.Monad.void (BasicArrayList.addAllList ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList))
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder.build ((jget (this).builder)))
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "This layout should not be the highscore layout" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS))
        jset ((jget (this).globals)).highscoreSubmissionComplete (False)
        jset (this).clear (False)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

reset_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (())
reset_impl this = do
        jset (this).clear (True)
        Control.Monad.void (GDFormInputProcessor.reset ((jio (GDFormInputProcessor.getInstance))))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList)))
        Control.Monad.void (BasicArrayList.clear ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList)))
        Control.Monad.void (GDNodes.clear ((jget (this).gdNodes)))
        pure ()


getGlobals :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDSceneGlobals.GDSceneGlobals)
getGlobals object_ = jmethod object_ "getGlobals" (\() -&gt; (getGlobals_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))) ()

getGlobals_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GDSceneGlobals.GDSceneGlobals)
getGlobals_super object_ = (getGlobals_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation))

getGlobals_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation -&gt; IO (GDSceneGlobals.GDSceneGlobals)
getGlobals_impl this = do
        jpure ((javaCast (jget (this).globals) :: GDSceneGlobals.GDSceneGlobals))


</xsl:text></xsl:template>
<xsl:variable name="name0" select="concat(translate(substring($scene/objects[16]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[16]/name,2))"/>
<xsl:variable name="name1" select="$scene/objects[14]/name"/>
<xsl:variable name="name2" select="$scene/objects[11]/name"/>
<xsl:variable name="name3" select="$scene/objects[10]/name"/>
<xsl:variable name="name4" select="$scene/objects[15]/name"/>
<xsl:variable name="name5" select="$scene/objects[16]/name"/>
<xsl:variable name="name6" select="concat(translate(substring($scene/objects[14]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[14]/name,2))"/>
<xsl:variable name="name7" select="concat(translate(substring($scene/objects[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[1]/name,2))"/>
<xsl:variable name="name8" select="concat(translate(substring($scene/objects[2]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[2]/name,2))"/>
<xsl:variable name="name9" select="concat(translate(substring($scene/objects[3]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[3]/name,2))"/>
<xsl:variable name="name10" select="concat(translate(substring($scene/objects[4]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[4]/name,2))"/>
<xsl:variable name="name11" select="concat(translate(substring($scene/objects[5]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[5]/name,2))"/>
<xsl:variable name="name12" select="concat(translate(substring($scene/objects[6]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[6]/name,2))"/>
<xsl:variable name="name13" select="concat(translate(substring($scene/objects[7]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[7]/name,2))"/>
<xsl:variable name="name14" select="concat(translate(substring($scene/objects[8]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[8]/name,2))"/>
<xsl:variable name="name15" select="concat(translate(substring($scene/objects[9]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[9]/name,2))"/>
<xsl:variable name="name16" select="concat(translate(substring($scene/objects[10]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[10]/name,2))"/>
<xsl:variable name="name17" select="concat(translate(substring($scene/objects[11]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[11]/name,2))"/>
<xsl:variable name="name18" select="concat(translate(substring($scene/objects[12]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[12]/name,2))"/>
<xsl:variable name="name19" select="concat(translate(substring($scene/objects[13]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[13]/name,2))"/>
<xsl:variable name="name20" select="concat(translate(substring($scene/objects[15]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[15]/name,2))"/>
<xsl:variable name="name21" select="$scene/objects[2]/name"/>
<xsl:variable name="name22" select="$scene/objects[4]/name"/>
<xsl:variable name="name23" select="$scene/objects[3]/name"/>
<xsl:variable name="name24" select="$scene/objects[5]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
