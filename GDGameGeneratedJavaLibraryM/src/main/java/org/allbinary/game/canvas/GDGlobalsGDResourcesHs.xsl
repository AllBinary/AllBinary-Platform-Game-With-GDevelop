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
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDGlobalsGDResources (module GDGlobalsGDResources, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstanceOrCreate, getInstanceOrCreate_super, getInstanceOrCreate_impl, getInstance, getInstance_super, getInstance_impl, instance_, basicColorUtil, pointFactory, smallBasicColorCacheFactory, gdUtil, gameGlobals, gdExtensionGDNodes, specialAnimationResources, animationInterfaceFactoryInterfaceFactory)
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
import qualified GDGlobalSpecialAnimationResources -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified BaseResourceAnimationInterfaceFactoryInterfaceFactory -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import qualified BaseAnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified NullAnimationFactory -- org.allbinary.animation.NullAnimationFactory
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified RotationAnimationFactory -- org.allbinary.animation.RotationAnimationFactory
import qualified GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified CustomTextAnimationFactory -- org.allbinary.animation.text.CustomTextAnimationFactory
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified Group -- org.allbinary.game.identification.Group
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDCustomGameLayerFactory -- org.allbinary.game.layer.GDCustomGameLayerFactory
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDIndividualAnimationBehaviorFactory -- org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
import qualified GDAnimationBehaviorBase -- org.allbinary.game.layer.GDAnimationBehaviorBase
import qualified GDAnimationBehaviorBaseFactory -- org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified GDRotationBehaviorFactory -- org.allbinary.game.layer.GDRotationBehaviorFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GDGlobalsGDResources = GDGlobalsGDResources
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , specialAnimationResources :: IORef (GDGlobalSpecialAnimationResources.GDGlobalSpecialAnimationResources)
    , animationInterfaceFactoryInterfaceFactory :: IORef (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    }

instance JavaNull GDGlobalsGDResources where
    javaNull = javaNullRecord "GDGlobalsGDResources"

instance JavaEquals GDGlobalsGDResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGlobalsGDResources where
    (==) = jrecordEquals

instance JavaObjectClass GDGlobalsGDResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGlobalsGDResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GDGlobalsGDResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GDGlobalsGDResources a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GDGlobalsGDResources a where
    jfieldOf object = object.pointFactory

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GDGlobalsGDResources a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GDGlobalsGDResources a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GDGlobalsGDResources a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GDGlobalsGDResources a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GDGlobalSpecialAnimationResources.GDGlobalSpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "specialAnimationResources" GDGlobalsGDResources a where
    jfieldOf object = object.specialAnimationResources

instance (a ~ (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) =&gt; JavaFieldOf.JFieldOf "animationInterfaceFactoryInterfaceFactory" GDGlobalsGDResources a where
    jfieldOf object = object.animationInterfaceFactoryInterfaceFactory

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GDGlobalsGDResources
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    basicColorUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    specialAnimationResources &lt;- newIORef javaNull
    animationInterfaceFactoryInterfaceFactory &lt;- newIORef javaNull
    let this = GDGlobalsGDResources header_ base basicColorUtil pointFactory smallBasicColorCacheFactory gdUtil gameGlobals gdExtensionGDNodes specialAnimationResources animationInterfaceFactoryInterfaceFactory
    jregisterLevel header_ this
    pure this

initFields_ :: GDGlobalsGDResources -&gt; IO ()
initFields_ this = do
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.specialAnimationResources =&lt;&lt; (GDGlobalSpecialAnimationResources.getInstance)
    jset this.animationInterfaceFactoryInterfaceFactory =&lt;&lt; (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new_)
    pure ()


-- throws Exception
getInstanceOrCreate :: IO (GDGlobalsGDResources)
getInstanceOrCreate = do
        readIORef GDGlobalsGDResources.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GDGlobalsGDResources.instance_ (assignedValue)
        jpure ((javaCast (jget GDGlobalsGDResources.instance_) :: GDGlobalsGDResources))


getInstance :: IO (GDGlobalsGDResources)
getInstance = do
        jpure ((javaCast (jget GDGlobalsGDResources.instance_) :: GDGlobalsGDResources))

new_ :: IO GDGlobalsGDResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGlobalsGDResources -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        features &lt;- (Features.getInstance)
        openGLFeatureFactory &lt;- (OpenGLFeatureFactory.getInstance)
        isThreed &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
        (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_2D_AND_3D))) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ || (jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_3D))))) $ do
            jset isThreed (True)
        Control.Monad.void (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j1 ((jget (this).animationInterfaceFactoryInterfaceFactory)) (Prelude.negate 1))
        scale &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
        colorAsInt &lt;- jpure (0)
        basicColor &lt;- newIORef =&lt;&lt; jpure ((javaNull :: BasicColor.BasicColor))
        size &lt;- jpure (0)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
