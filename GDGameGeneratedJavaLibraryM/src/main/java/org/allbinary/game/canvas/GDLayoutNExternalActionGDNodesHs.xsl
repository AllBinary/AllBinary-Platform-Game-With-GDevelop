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
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action
module GD0ExternalAction0GDNodes where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified ABToGBUtil -- org.allbinary.game.canvas.ABToGBUtil
import qualified GD0LayoutUtil -- org.allbinary.game.canvas.GD0LayoutUtil
import qualified GD0GDObjectsFactory -- org.allbinary.game.canvas.GD0GDObjectsFactory
import qualified GD0SpecialAnimationGDResources -- org.allbinary.game.canvas.GD0SpecialAnimationGDResources
import qualified GD0SpecialAnimationGlobals -- org.allbinary.game.canvas.GD0SpecialAnimationGlobals
import qualified GD0SpecialAnimationImageResources -- org.allbinary.game.canvas.GD0SpecialAnimationImageResources
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDGameGlobals -- org.allbinary.game.canvas.GDGameGlobals
import qualified GDGameSoftwareInfo -- org.allbinary.game.canvas.GDGameSoftwareInfo
import qualified GDGlobalsGDObjectsFactory -- org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
import qualified GDGlobalsGDResources -- org.allbinary.game.canvas.GDGlobalsGDResources
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDRectOnlyPrimitiveDrawing -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
import qualified GDPrimitiveDrawingLinesOnly -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified PathFindingBehavior -- org.allbinary.game.layer.behavior.PathFindingBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD0ExternalAction0GDNodes = GD0ExternalAction0GDNodes
    { header_ :: JavaHeader
    , stringUtil :: IORef (StringUtil.StringUtil)
    , eMPTY_STRING :: IORef (String)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD0GDObjectsFactory.GD0GDObjectsFactory)
    , imageResources :: IORef (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)
    , resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    , scale :: IORef (Float)
    , halfScale :: IORef (Float)
    , scaleTouchButtons :: IORef (Float)
    }

instance JavaNull GD0ExternalAction0GDNodes where
    javaNull = javaNullRecord "GD0ExternalAction0GDNodes"

instance JavaEquals GD0ExternalAction0GDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD0ExternalAction0GDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD0ExternalAction0GDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes"

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "eMPTY_STRING" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.eMPTY_STRING

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.pointFactory

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD0GDObjectsFactory.GD0GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.resources

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.abeClientInformation

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.scale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "halfScale" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.halfScale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scaleTouchButtons" GD0ExternalAction0GDNodes a where
    jfieldOf object = object.scaleTouchButtons

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GD0ExternalAction0GDNodes
newRecord_ = do
    header_ &lt;- newJavaHeader
    stringUtil &lt;- newIORef javaNull
    eMPTY_STRING &lt;- newIORef ""
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    halfScale &lt;- newIORef 0.0
    scaleTouchButtons &lt;- newIORef 0.0
    let this = GD0ExternalAction0GDNodes header_ stringUtil eMPTY_STRING nullUtil arrayUtil basicColorUtil smallBasicColorCacheFactory pointFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources abeClientInformation scale halfScale scaleTouchButtons
    jregisterLevel header_ this
    pure this

initFields_ :: GD0ExternalAction0GDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.eMPTY_STRING ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD0SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD0GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD0SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD0SpecialAnimationGDResources.getInstance)
    jset this.abeClientInformation ((javaCast (jget GDGameSoftwareInfo.tEMP_HACK_CLIENT_INFORMATION) :: AbeClientInformationInterface.AbeClientInformationInterface))
    jset this.scale ((jget ((jio (GD0LayoutUtil.getInstance))).scale))
    jset this.halfScale ((((jget (this).scale)) / 2.0))
    jset this.scaleTouchButtons (1.0)
    pure ()

new_ :: IO GD0ExternalAction0GDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD0ExternalAction0GDNodes -&gt; IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GD0ExternalAction0GDNodes)
getInstance = do
        readIORef GD0ExternalAction0GDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD0ExternalAction0GDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD0ExternalAction0GDNodes.instance_) :: GD0ExternalAction0GDNodes))


</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action
module GD0ExternalAction1GDNodes where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified ABToGBUtil -- org.allbinary.game.canvas.ABToGBUtil
import qualified GD0LayoutUtil -- org.allbinary.game.canvas.GD0LayoutUtil
import qualified GD0GDObjectsFactory -- org.allbinary.game.canvas.GD0GDObjectsFactory
import qualified GD0SpecialAnimationGDResources -- org.allbinary.game.canvas.GD0SpecialAnimationGDResources
import qualified GD0SpecialAnimationGlobals -- org.allbinary.game.canvas.GD0SpecialAnimationGlobals
import qualified GD0SpecialAnimationImageResources -- org.allbinary.game.canvas.GD0SpecialAnimationImageResources
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDGameGlobals -- org.allbinary.game.canvas.GDGameGlobals
import qualified GDGameSoftwareInfo -- org.allbinary.game.canvas.GDGameSoftwareInfo
import qualified GDGlobalsGDObjectsFactory -- org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
import qualified GDGlobalsGDResources -- org.allbinary.game.canvas.GDGlobalsGDResources
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDRectOnlyPrimitiveDrawing -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
import qualified GDPrimitiveDrawingLinesOnly -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified PathFindingBehavior -- org.allbinary.game.layer.behavior.PathFindingBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD0ExternalAction1GDNodes = GD0ExternalAction1GDNodes
    { header_ :: JavaHeader
    , stringUtil :: IORef (StringUtil.StringUtil)
    , eMPTY_STRING :: IORef (String)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD0GDObjectsFactory.GD0GDObjectsFactory)
    , imageResources :: IORef (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)
    , resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    , scale :: IORef (Float)
    , halfScale :: IORef (Float)
    , scaleTouchButtons :: IORef (Float)
    }

instance JavaNull GD0ExternalAction1GDNodes where
    javaNull = javaNullRecord "GD0ExternalAction1GDNodes"

instance JavaEquals GD0ExternalAction1GDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD0ExternalAction1GDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD0ExternalAction1GDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes"

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "eMPTY_STRING" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.eMPTY_STRING

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.pointFactory

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD0GDObjectsFactory.GD0GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.resources

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.abeClientInformation

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.scale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "halfScale" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.halfScale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scaleTouchButtons" GD0ExternalAction1GDNodes a where
    jfieldOf object = object.scaleTouchButtons

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GD0ExternalAction1GDNodes
newRecord_ = do
    header_ &lt;- newJavaHeader
    stringUtil &lt;- newIORef javaNull
    eMPTY_STRING &lt;- newIORef ""
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    halfScale &lt;- newIORef 0.0
    scaleTouchButtons &lt;- newIORef 0.0
    let this = GD0ExternalAction1GDNodes header_ stringUtil eMPTY_STRING nullUtil arrayUtil basicColorUtil smallBasicColorCacheFactory pointFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources abeClientInformation scale halfScale scaleTouchButtons
    jregisterLevel header_ this
    pure this

initFields_ :: GD0ExternalAction1GDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.eMPTY_STRING ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD0SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD0GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD0SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD0SpecialAnimationGDResources.getInstance)
    jset this.abeClientInformation ((javaCast (jget GDGameSoftwareInfo.tEMP_HACK_CLIENT_INFORMATION) :: AbeClientInformationInterface.AbeClientInformationInterface))
    jset this.scale ((jget ((jio (GD0LayoutUtil.getInstance))).scale))
    jset this.halfScale ((((jget (this).scale)) / 2.0))
    jset this.scaleTouchButtons (1.0)
    pure ()

new_ :: IO GD0ExternalAction1GDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD0ExternalAction1GDNodes -&gt; IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GD0ExternalAction1GDNodes)
getInstance = do
        readIORef GD0ExternalAction1GDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD0ExternalAction1GDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD0ExternalAction1GDNodes.instance_) :: GD0ExternalAction1GDNodes))


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action
module GD1ExternalAction0GDNodes where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified ABToGBUtil -- org.allbinary.game.canvas.ABToGBUtil
import qualified GD1LayoutUtil -- org.allbinary.game.canvas.GD1LayoutUtil
import qualified GD1GDObjectsFactory -- org.allbinary.game.canvas.GD1GDObjectsFactory
import qualified GD1SpecialAnimationGDResources -- org.allbinary.game.canvas.GD1SpecialAnimationGDResources
import qualified GD1SpecialAnimationGlobals -- org.allbinary.game.canvas.GD1SpecialAnimationGlobals
import qualified GD1SpecialAnimationImageResources -- org.allbinary.game.canvas.GD1SpecialAnimationImageResources
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDGameGlobals -- org.allbinary.game.canvas.GDGameGlobals
import qualified GDGameSoftwareInfo -- org.allbinary.game.canvas.GDGameSoftwareInfo
import qualified GDGlobalsGDObjectsFactory -- org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
import qualified GDGlobalsGDResources -- org.allbinary.game.canvas.GDGlobalsGDResources
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDRectOnlyPrimitiveDrawing -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
import qualified GDPrimitiveDrawingLinesOnly -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified PathFindingBehavior -- org.allbinary.game.layer.behavior.PathFindingBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD1ExternalAction0GDNodes = GD1ExternalAction0GDNodes
    { header_ :: JavaHeader
    , stringUtil :: IORef (StringUtil.StringUtil)
    , eMPTY_STRING :: IORef (String)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD1GDObjectsFactory.GD1GDObjectsFactory)
    , imageResources :: IORef (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)
    , resources :: IORef (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    , scale :: IORef (Float)
    , halfScale :: IORef (Float)
    , scaleTouchButtons :: IORef (Float)
    }

instance JavaNull GD1ExternalAction0GDNodes where
    javaNull = javaNullRecord "GD1ExternalAction0GDNodes"

instance JavaEquals GD1ExternalAction0GDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD1ExternalAction0GDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD1ExternalAction0GDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes"

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "eMPTY_STRING" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.eMPTY_STRING

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.pointFactory

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD1GDObjectsFactory.GD1GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.resources

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.abeClientInformation

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.scale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "halfScale" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.halfScale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scaleTouchButtons" GD1ExternalAction0GDNodes a where
    jfieldOf object = object.scaleTouchButtons

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GD1ExternalAction0GDNodes
newRecord_ = do
    header_ &lt;- newJavaHeader
    stringUtil &lt;- newIORef javaNull
    eMPTY_STRING &lt;- newIORef ""
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    halfScale &lt;- newIORef 0.0
    scaleTouchButtons &lt;- newIORef 0.0
    let this = GD1ExternalAction0GDNodes header_ stringUtil eMPTY_STRING nullUtil arrayUtil basicColorUtil smallBasicColorCacheFactory pointFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources abeClientInformation scale halfScale scaleTouchButtons
    jregisterLevel header_ this
    pure this

initFields_ :: GD1ExternalAction0GDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.eMPTY_STRING ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD1SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD1GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD1SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD1SpecialAnimationGDResources.getInstance)
    jset this.abeClientInformation ((javaCast (jget GDGameSoftwareInfo.tEMP_HACK_CLIENT_INFORMATION) :: AbeClientInformationInterface.AbeClientInformationInterface))
    jset this.scale ((jget ((jio (GD1LayoutUtil.getInstance))).scale))
    jset this.halfScale ((((jget (this).scale)) / 2.0))
    jset this.scaleTouchButtons =&lt;&lt; (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
    pure ()

new_ :: IO GD1ExternalAction0GDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD1ExternalAction0GDNodes -&gt; IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GD1ExternalAction0GDNodes)
getInstance = do
        readIORef GD1ExternalAction0GDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD1ExternalAction0GDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD1ExternalAction0GDNodes.instance_) :: GD1ExternalAction0GDNodes))


</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas.node.action
module GD1ExternalAction1GDNodes where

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
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified ABToGBUtil -- org.allbinary.game.canvas.ABToGBUtil
import qualified GD1LayoutUtil -- org.allbinary.game.canvas.GD1LayoutUtil
import qualified GD1GDObjectsFactory -- org.allbinary.game.canvas.GD1GDObjectsFactory
import qualified GD1SpecialAnimationGDResources -- org.allbinary.game.canvas.GD1SpecialAnimationGDResources
import qualified GD1SpecialAnimationGlobals -- org.allbinary.game.canvas.GD1SpecialAnimationGlobals
import qualified GD1SpecialAnimationImageResources -- org.allbinary.game.canvas.GD1SpecialAnimationImageResources
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDGameGlobals -- org.allbinary.game.canvas.GDGameGlobals
import qualified GDGameSoftwareInfo -- org.allbinary.game.canvas.GDGameSoftwareInfo
import qualified GDGlobalsGDObjectsFactory -- org.allbinary.game.canvas.GDGlobalsGDObjectsFactory
import qualified GDGlobalsGDResources -- org.allbinary.game.canvas.GDGlobalsGDResources
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDRectOnlyPrimitiveDrawing -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
import qualified GDPrimitiveDrawingLinesOnly -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified PathFindingBehavior -- org.allbinary.game.layer.behavior.PathFindingBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD1ExternalAction1GDNodes = GD1ExternalAction1GDNodes
    { header_ :: JavaHeader
    , stringUtil :: IORef (StringUtil.StringUtil)
    , eMPTY_STRING :: IORef (String)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD1GDObjectsFactory.GD1GDObjectsFactory)
    , imageResources :: IORef (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)
    , resources :: IORef (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    , scale :: IORef (Float)
    , halfScale :: IORef (Float)
    , scaleTouchButtons :: IORef (Float)
    }

instance JavaNull GD1ExternalAction1GDNodes where
    javaNull = javaNullRecord "GD1ExternalAction1GDNodes"

instance JavaEquals GD1ExternalAction1GDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD1ExternalAction1GDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD1ExternalAction1GDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes"

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "eMPTY_STRING" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.eMPTY_STRING

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.pointFactory

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.gameGlobalsFactory

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD1GDObjectsFactory.GD1GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.resources

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.abeClientInformation

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.scale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "halfScale" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.halfScale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scaleTouchButtons" GD1ExternalAction1GDNodes a where
    jfieldOf object = object.scaleTouchButtons

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GD1ExternalAction1GDNodes
newRecord_ = do
    header_ &lt;- newJavaHeader
    stringUtil &lt;- newIORef javaNull
    eMPTY_STRING &lt;- newIORef ""
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    halfScale &lt;- newIORef 0.0
    scaleTouchButtons &lt;- newIORef 0.0
    let this = GD1ExternalAction1GDNodes header_ stringUtil eMPTY_STRING nullUtil arrayUtil basicColorUtil smallBasicColorCacheFactory pointFactory gameTickTimeDelayHelper gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources abeClientInformation scale halfScale scaleTouchButtons
    jregisterLevel header_ this
    pure this

initFields_ :: GD1ExternalAction1GDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.eMPTY_STRING ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD1SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD1GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD1SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD1SpecialAnimationGDResources.getInstance)
    jset this.abeClientInformation ((javaCast (jget GDGameSoftwareInfo.tEMP_HACK_CLIENT_INFORMATION) :: AbeClientInformationInterface.AbeClientInformationInterface))
    jset this.scale ((jget ((jio (GD1LayoutUtil.getInstance))).scale))
    jset this.halfScale ((((jget (this).scale)) / 2.0))
    jset this.scaleTouchButtons =&lt;&lt; (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
    pure ()

new_ :: IO GD1ExternalAction1GDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD1ExternalAction1GDNodes -&gt; IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GD1ExternalAction1GDNodes)
getInstance = do
        readIORef GD1ExternalAction1GDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD1ExternalAction1GDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD1ExternalAction1GDNodes.instance_) :: GD1ExternalAction1GDNodes))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
