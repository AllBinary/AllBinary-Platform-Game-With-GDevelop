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
module GD0SpecialAnimationExternalActionGDNodes (module GD0SpecialAnimationExternalActionGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, gdUtil, gameGlobals, gdExtensionGDNodes, abeClientInformation)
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
import qualified GDGameSoftwareInfo -- same package or java.lang
import qualified GD0LayoutUtil -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified PathFindingBehavior -- org.allbinary.game.layer.behavior.PathFindingBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD0SpecialAnimationExternalActionGDNodes = GD0SpecialAnimationExternalActionGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    }

instance JavaNull GD0SpecialAnimationExternalActionGDNodes where
    javaNull = javaNullRecord "GD0SpecialAnimationExternalActionGDNodes"

instance JavaEquals GD0SpecialAnimationExternalActionGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD0SpecialAnimationExternalActionGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD0SpecialAnimationExternalActionGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD0SpecialAnimationExternalActionGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD0SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD0SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD0SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD0SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GD0SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = object.abeClientInformation

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD0SpecialAnimationExternalActionGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    let this = GD0SpecialAnimationExternalActionGDNodes header_ base gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
    jregisterLevel header_ this
    pure this

initFields_ :: GD0SpecialAnimationExternalActionGDNodes -&gt; IO ()
initFields_ this = do
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.abeClientInformation ((javaCast (jget GDGameSoftwareInfo.tEMP_HACK_CLIENT_INFORMATION) :: AbeClientInformationInterface.AbeClientInformationInterface))
    pure ()


getInstance :: IO (GD0SpecialAnimationExternalActionGDNodes)
getInstance = do
        readIORef GD0SpecialAnimationExternalActionGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD0SpecialAnimationExternalActionGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD0SpecialAnimationExternalActionGDNodes.instance_) :: GD0SpecialAnimationExternalActionGDNodes))

new_ :: IO GD0SpecialAnimationExternalActionGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD0SpecialAnimationExternalActionGDNodes -&gt; IO ()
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
module GD1SpecialAnimationExternalActionGDNodes (module GD1SpecialAnimationExternalActionGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, gdUtil, gameGlobals, gdExtensionGDNodes, abeClientInformation)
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
import qualified GDGameSoftwareInfo -- same package or java.lang
import qualified GD1LayoutUtil -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified PathFindingBehavior -- org.allbinary.game.layer.behavior.PathFindingBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified GDUtil -- org.allbinary.game.layout.GDUtil

default (Int, Int64, Double)

data GD1SpecialAnimationExternalActionGDNodes = GD1SpecialAnimationExternalActionGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    }

instance JavaNull GD1SpecialAnimationExternalActionGDNodes where
    javaNull = javaNullRecord "GD1SpecialAnimationExternalActionGDNodes"

instance JavaEquals GD1SpecialAnimationExternalActionGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD1SpecialAnimationExternalActionGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD1SpecialAnimationExternalActionGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD1SpecialAnimationExternalActionGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD1SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD1SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD1SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD1SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GD1SpecialAnimationExternalActionGDNodes a where
    jfieldOf object = object.abeClientInformation

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD1SpecialAnimationExternalActionGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    let this = GD1SpecialAnimationExternalActionGDNodes header_ base gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
    jregisterLevel header_ this
    pure this

initFields_ :: GD1SpecialAnimationExternalActionGDNodes -&gt; IO ()
initFields_ this = do
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.abeClientInformation ((javaCast (jget GDGameSoftwareInfo.tEMP_HACK_CLIENT_INFORMATION) :: AbeClientInformationInterface.AbeClientInformationInterface))
    pure ()


getInstance :: IO (GD1SpecialAnimationExternalActionGDNodes)
getInstance = do
        readIORef GD1SpecialAnimationExternalActionGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD1SpecialAnimationExternalActionGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD1SpecialAnimationExternalActionGDNodes.instance_) :: GD1SpecialAnimationExternalActionGDNodes))

new_ :: IO GD1SpecialAnimationExternalActionGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD1SpecialAnimationExternalActionGDNodes -&gt; IO ()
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
