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
module GD0SpecialAnimationExternalOtherEventGDNodes (module GD0SpecialAnimationExternalOtherEventGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, stringUtil, nullUtil, arrayUtil, objectStrings, gameTickDisplayInfoSingleton, smallIntegerSingletonFactory, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdObjectsFactory, imageResources, resources)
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
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified SecondaryThreadPool -- org.allbinary.thread.SecondaryThreadPool
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD0SpecialAnimationExternalOtherEventGDNodes = GD0SpecialAnimationExternalOtherEventGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , stringUtil :: IORef (StringUtil.StringUtil)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , objectStrings :: IORef (GDObjectStrings.GDObjectStrings)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD0GDObjectsFactory.GD0GDObjectsFactory)
    , imageResources :: IORef (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)
    , resources :: IORef (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)
    }

instance JavaNull GD0SpecialAnimationExternalOtherEventGDNodes where
    javaNull = javaNullRecord "GD0SpecialAnimationExternalOtherEventGDNodes"

instance JavaEquals GD0SpecialAnimationExternalOtherEventGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD0SpecialAnimationExternalOtherEventGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD0SpecialAnimationExternalOtherEventGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD0SpecialAnimationExternalOtherEventGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GDObjectStrings.GDObjectStrings)) =&gt; JavaFieldOf.JFieldOf "objectStrings" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.objectStrings

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD0SpecialAnimationGlobals.GD0SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD0GDObjectsFactory.GD0GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD0SpecialAnimationImageResources.GD0SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD0SpecialAnimationGDResources.GD0SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD0SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.resources

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD0SpecialAnimationExternalOtherEventGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    objectStrings &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    let this = GD0SpecialAnimationExternalOtherEventGDNodes header_ base stringUtil nullUtil arrayUtil objectStrings gameTickDisplayInfoSingleton smallIntegerSingletonFactory gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
    jregisterLevel header_ this
    pure this

initFields_ :: GD0SpecialAnimationExternalOtherEventGDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.objectStrings =&lt;&lt; (GDObjectStrings.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD0SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD0GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD0SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD0SpecialAnimationGDResources.getInstance)
    pure ()


getInstance :: IO (GD0SpecialAnimationExternalOtherEventGDNodes)
getInstance = do
        readIORef GD0SpecialAnimationExternalOtherEventGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD0SpecialAnimationExternalOtherEventGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD0SpecialAnimationExternalOtherEventGDNodes.instance_) :: GD0SpecialAnimationExternalOtherEventGDNodes))

new_ :: IO GD0SpecialAnimationExternalOtherEventGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD0SpecialAnimationExternalOtherEventGDNodes -&gt; IO ()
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
module GD1SpecialAnimationExternalOtherEventGDNodes (module GD1SpecialAnimationExternalOtherEventGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, stringUtil, nullUtil, arrayUtil, objectStrings, gameTickDisplayInfoSingleton, smallIntegerSingletonFactory, gdUtil, gameGlobals, gdExtensionGDNodes, globals, gdObjectsFactory, imageResources, resources)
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
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectStrings -- org.allbinary.game.layout.GDObjectStrings
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified SecondaryThreadPool -- org.allbinary.thread.SecondaryThreadPool
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD1SpecialAnimationExternalOtherEventGDNodes = GD1SpecialAnimationExternalOtherEventGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , stringUtil :: IORef (StringUtil.StringUtil)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , objectStrings :: IORef (GDObjectStrings.GDObjectStrings)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , smallIntegerSingletonFactory :: IORef (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD1GDObjectsFactory.GD1GDObjectsFactory)
    , imageResources :: IORef (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)
    , resources :: IORef (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)
    }

instance JavaNull GD1SpecialAnimationExternalOtherEventGDNodes where
    javaNull = javaNullRecord "GD1SpecialAnimationExternalOtherEventGDNodes"

instance JavaEquals GD1SpecialAnimationExternalOtherEventGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD1SpecialAnimationExternalOtherEventGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD1SpecialAnimationExternalOtherEventGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD1SpecialAnimationExternalOtherEventGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GDObjectStrings.GDObjectStrings)) =&gt; JavaFieldOf.JFieldOf "objectStrings" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.objectStrings

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) =&gt; JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (SmallIntegerSingletonFactory.SmallIntegerSingletonFactory)) =&gt; JavaFieldOf.JFieldOf "smallIntegerSingletonFactory" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.smallIntegerSingletonFactory

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD1SpecialAnimationGlobals.GD1SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.globals

instance (a ~ (GD1GDObjectsFactory.GD1GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.gdObjectsFactory

instance (a ~ (GD1SpecialAnimationImageResources.GD1SpecialAnimationImageResources)) =&gt; JavaFieldOf.JFieldOf "imageResources" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.imageResources

instance (a ~ (GD1SpecialAnimationGDResources.GD1SpecialAnimationGDResources)) =&gt; JavaFieldOf.JFieldOf "resources" GD1SpecialAnimationExternalOtherEventGDNodes a where
    jfieldOf object = object.resources

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD1SpecialAnimationExternalOtherEventGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    objectStrings &lt;- newIORef javaNull
    gameTickDisplayInfoSingleton &lt;- newIORef javaNull
    smallIntegerSingletonFactory &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    imageResources &lt;- newIORef javaNull
    resources &lt;- newIORef javaNull
    let this = GD1SpecialAnimationExternalOtherEventGDNodes header_ base stringUtil nullUtil arrayUtil objectStrings gameTickDisplayInfoSingleton smallIntegerSingletonFactory gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
    jregisterLevel header_ this
    pure this

initFields_ :: GD1SpecialAnimationExternalOtherEventGDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.objectStrings =&lt;&lt; (GDObjectStrings.getInstance)
    jset this.gameTickDisplayInfoSingleton =&lt;&lt; (GameTickDisplayInfoSingleton.getInstance)
    jset this.smallIntegerSingletonFactory =&lt;&lt; (SmallIntegerSingletonFactory.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD1SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD1GDObjectsFactory.getInstance)
    jset this.imageResources =&lt;&lt; (GD1SpecialAnimationImageResources.getInstance)
    jset this.resources =&lt;&lt; (GD1SpecialAnimationGDResources.getInstance)
    pure ()


getInstance :: IO (GD1SpecialAnimationExternalOtherEventGDNodes)
getInstance = do
        readIORef GD1SpecialAnimationExternalOtherEventGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD1SpecialAnimationExternalOtherEventGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD1SpecialAnimationExternalOtherEventGDNodes.instance_) :: GD1SpecialAnimationExternalOtherEventGDNodes))

new_ :: IO GD1SpecialAnimationExternalOtherEventGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD1SpecialAnimationExternalOtherEventGDNodes -&gt; IO ()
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
