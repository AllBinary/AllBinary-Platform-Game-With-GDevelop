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
module GD0SpecialAnimationExternalConditionGDNodes (module GD0SpecialAnimationExternalConditionGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, stringUtil, nullUtil, arrayUtil, rectangleCollisionUtil, basicColorUtil, smallBasicColorCacheFactory, touchScreenFactory, touchMotionGestureFactory, gameTickDisplayInfoSingleton, gameTickTimeDelayHelper, smallIntegerSingletonFactory, groupLayerManagerListener, gameGlobalsFactory, gdNodes, gdNodeStatsFactory, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdObjectsFactory, imageResources)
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
import qualified GD0LayoutUtil -- same package or java.lang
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
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDRGameInputProcessor -- org.allbinary.game.input.GDRGameInputProcessor
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchScreenFactory -- org.allbinary.input.motion.button.TouchScreenFactory
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GenericOperatingSystem -- org.allbinary.logic.system.os.GenericOperatingSystem
import qualified OperatingSystemFactory -- org.allbinary.logic.system.os.OperatingSystemFactory
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullRunnable -- org.allbinary.thread.NullRunnable
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD0SpecialAnimationExternalConditionGDNodes = GD0SpecialAnimationExternalConditionGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , stringUtil :: IORef (StringUtil.StringUtil)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , touchScreenFactory :: IORef (TouchScreenFactory.TouchScreenFactory)
    , touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gdNodes :: IORef (GDNodes.GDNodes)
    , gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD0GDObjectsFactory.GD0GDObjectsFactory)
    , imageResources :: IORef (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)
    }

instance JavaNull GD0SpecialAnimationExternalConditionGDNodes where
    javaNull = javaNullRecord "GD0SpecialAnimationExternalConditionGDNodes"

instance JavaEquals GD0SpecialAnimationExternalConditionGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD0SpecialAnimationExternalConditionGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD0SpecialAnimationExternalConditionGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD0SpecialAnimationExternalConditionGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (RectangleCollisionUtil.RectangleCollisionUtil)) =&gt; JavaFieldOf.JFieldOf "rectangleCollisionUtil" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.rectangleCollisionUtil

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (TouchScreenFactory.TouchScreenFactory)) =&gt; JavaFieldOf.JFieldOf "touchScreenFactory" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.touchScreenFactory

instance (a ~ (TouchMotionGestureFactory.TouchMotionGestureFactory)) =&gt; JavaFieldOf.JFieldOf "touchMotionGestureFactory" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.touchMotionGestureFactory

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GroupLayerManagerListener.GroupLayerManagerListener)) =&gt; JavaFieldOf.JFieldOf "groupLayerManagerListener" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.groupLayerManagerListener

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDNodes.GDNodes)) =&gt; JavaFieldOf.JFieldOf "gdNodes" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdNodes

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD0GDObjectsFactory.GD0GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD0SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.imageResources

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD0SpecialAnimationExternalConditionGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    rectangleCollisionUtil &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    touchScreenFactory &lt;- newIORef javaNull
    touchMotionGestureFactory &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    groupLayerManagerListener &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    gdNodes &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    let this = GD0SpecialAnimationExternalConditionGDNodes header_ base stringUtil nullUtil arrayUtil rectangleCollisionUtil basicColorUtil smallBasicColorCacheFactory touchScreenFactory touchMotionGestureFactory gameTickDisplayInfoSingleton gameTickTimeDelayHelper smallIntegerSingletonFactory groupLayerManagerListener gameGlobalsFactory gdNodes gdNodeStatsFactory gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources
    jregisterLevel header_ this
    pure this

initFields_ :: GD0SpecialAnimationExternalConditionGDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.rectangleCollisionUtil =&lt;&lt; (RectangleCollisionUtil.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.touchScreenFactory =&lt;&lt; (TouchScreenFactory.getInstance)
    jset this.touchMotionGestureFactory =&lt;&lt; (TouchMotionGestureFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.groupLayerManagerListener =&lt;&lt; (GroupLayerManagerListener.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.gdNodes =&lt;&lt; (GDNodeUtil.getOrCreateInstance ((jio (GDNodeUtil.getInstance))) 0)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD0SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD0GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD0SpecialAnimationImageResources.getInstance)
    pure ()


getInstance :: IO (GD0SpecialAnimationExternalConditionGDNodes)
getInstance = do
        readIORef GD0SpecialAnimationExternalConditionGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD0SpecialAnimationExternalConditionGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD0SpecialAnimationExternalConditionGDNodes.instance_) :: GD0SpecialAnimationExternalConditionGDNodes))

new_ :: IO GD0SpecialAnimationExternalConditionGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD0SpecialAnimationExternalConditionGDNodes -&gt; IO ()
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
module GD1SpecialAnimationExternalConditionGDNodes (module GD1SpecialAnimationExternalConditionGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, stringUtil, nullUtil, arrayUtil, rectangleCollisionUtil, basicColorUtil, smallBasicColorCacheFactory, touchScreenFactory, touchMotionGestureFactory, gameTickDisplayInfoSingleton, gameTickTimeDelayHelper, smallIntegerSingletonFactory, groupLayerManagerListener, gameGlobalsFactory, gdNodes, gdNodeStatsFactory, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdObjectsFactory, imageResources)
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
import qualified GD1LayoutUtil -- same package or java.lang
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
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDRGameInputProcessor -- org.allbinary.game.input.GDRGameInputProcessor
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDNodes -- org.allbinary.game.layout.GDNodes
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDNodeUtil -- org.allbinary.game.layout.GDNodeUtil
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchScreenFactory -- org.allbinary.input.motion.button.TouchScreenFactory
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GenericOperatingSystem -- org.allbinary.logic.system.os.GenericOperatingSystem
import qualified OperatingSystemFactory -- org.allbinary.logic.system.os.OperatingSystemFactory
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullRunnable -- org.allbinary.thread.NullRunnable
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD1SpecialAnimationExternalConditionGDNodes = GD1SpecialAnimationExternalConditionGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , stringUtil :: IORef (StringUtil.StringUtil)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , touchScreenFactory :: IORef (TouchScreenFactory.TouchScreenFactory)
    , touchMotionGestureFactory :: IORef (TouchMotionGestureFactory.TouchMotionGestureFactory)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , groupLayerManagerListener :: IORef (GroupLayerManagerListener.GroupLayerManagerListener)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gdNodes :: IORef (GDNodes.GDNodes)
    , gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD1GDObjectsFactory.GD1GDObjectsFactory)
    , imageResources :: IORef (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)
    }

instance JavaNull GD1SpecialAnimationExternalConditionGDNodes where
    javaNull = javaNullRecord "GD1SpecialAnimationExternalConditionGDNodes"

instance JavaEquals GD1SpecialAnimationExternalConditionGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD1SpecialAnimationExternalConditionGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD1SpecialAnimationExternalConditionGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD1SpecialAnimationExternalConditionGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (RectangleCollisionUtil.RectangleCollisionUtil)) =&gt; JavaFieldOf.JFieldOf "rectangleCollisionUtil" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.rectangleCollisionUtil

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (TouchScreenFactory.TouchScreenFactory)) =&gt; JavaFieldOf.JFieldOf "touchScreenFactory" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.touchScreenFactory

instance (a ~ (TouchMotionGestureFactory.TouchMotionGestureFactory)) =&gt; JavaFieldOf.JFieldOf "touchMotionGestureFactory" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.touchMotionGestureFactory

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GroupLayerManagerListener.GroupLayerManagerListener)) =&gt; JavaFieldOf.JFieldOf "groupLayerManagerListener" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.groupLayerManagerListener

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDNodes.GDNodes)) =&gt; JavaFieldOf.JFieldOf "gdNodes" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdNodes

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdNodeStatsFactory

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD1GDObjectsFactory.GD1GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD1SpecialAnimationExternalConditionGDNodes a where
    jfieldOf object = object.imageResources

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD1SpecialAnimationExternalConditionGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    rectangleCollisionUtil &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    touchScreenFactory &lt;- newIORef javaNull
    touchMotionGestureFactory &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    groupLayerManagerListener &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    gdNodes &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    let this = GD1SpecialAnimationExternalConditionGDNodes header_ base stringUtil nullUtil arrayUtil rectangleCollisionUtil basicColorUtil smallBasicColorCacheFactory touchScreenFactory touchMotionGestureFactory gameTickDisplayInfoSingleton gameTickTimeDelayHelper smallIntegerSingletonFactory groupLayerManagerListener gameGlobalsFactory gdNodes gdNodeStatsFactory gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources
    jregisterLevel header_ this
    pure this

initFields_ :: GD1SpecialAnimationExternalConditionGDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.rectangleCollisionUtil =&lt;&lt; (RectangleCollisionUtil.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.touchScreenFactory =&lt;&lt; (TouchScreenFactory.getInstance)
    jset this.touchMotionGestureFactory =&lt;&lt; (TouchMotionGestureFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.groupLayerManagerListener =&lt;&lt; (GroupLayerManagerListener.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.gdNodes =&lt;&lt; (GDNodeUtil.getOrCreateInstance ((jio (GDNodeUtil.getInstance))) 1)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD1SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD1GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD1SpecialAnimationImageResources.getInstance)
    pure ()


getInstance :: IO (GD1SpecialAnimationExternalConditionGDNodes)
getInstance = do
        readIORef GD1SpecialAnimationExternalConditionGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD1SpecialAnimationExternalConditionGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD1SpecialAnimationExternalConditionGDNodes.instance_) :: GD1SpecialAnimationExternalConditionGDNodes))

new_ :: IO GD1SpecialAnimationExternalConditionGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD1SpecialAnimationExternalConditionGDNodes -&gt; IO ()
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
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


</xsl:text>
</xsl:template>
</xsl:stylesheet>
