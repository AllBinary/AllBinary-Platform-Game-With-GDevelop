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
--instancesAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
module GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (module GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, module BaseResourceAnimationInterfaceFactoryInterfaceFactory) where

import BaseResourceAnimationInterfaceFactoryInterfaceFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init_Method_j1, init_Method_j1_super, init_Method_j1_impl, init_Method, init_Method_j2, init_Method_j2_super, init_Method_j2_impl, init_Method, isLoadingLevel, isLoadingLevel_super, isLoadingLevel_impl, isFeature, isFeature_super, isFeature_impl, addRectangles, addRectangles_super, addRectangles_impl, pointFactory, specialAnimationResources, scale, naN, angleIncrement, sequenceArray)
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
import qualified ResourceLoadingLevel -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified ImageCacheBase -- same package or java.lang
import qualified Image -- javax.microedition.lcdui.Image
import qualified Font -- javax.microedition.lcdui.Font
import qualified AnimationBehaviorFactory -- org.allbinary.animation.AnimationBehaviorFactory
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import qualified BaseAnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
import qualified IndexedAnimationBehaviorFactory -- org.allbinary.animation.IndexedAnimationBehaviorFactory
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified SliderAnimationInterfaceFactory -- org.allbinary.animation.compound.SliderAnimationInterfaceFactory
import qualified SimultaneousCompoundIndexedAnimationInterfaceFactory -- org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
import qualified BaseResourceAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
import qualified LazyImageRotationAnimationFactory -- org.allbinary.animation.image.LazyImageRotationAnimationFactory
import qualified AllBinaryJ2SEImageRotationAnimationFactory -- org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
import qualified OneRowSpriteIndexedAnimationFactory -- org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
import qualified CustomTextAnimationFactory -- org.allbinary.animation.text.CustomTextAnimationFactory
import qualified CustomTextBoxIndexedAnimationFactory -- org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
import qualified GDGlobalSpecialAnimationResources -- org.allbinary.game.canvas.GDGlobalSpecialAnimationResources
import qualified ResourceLoadingLevelFactory -- org.allbinary.game.resource.ResourceLoadingLevelFactory
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GraphicsFeatureFactory -- org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified PrimitiveIntUtil -- org.allbinary.logic.math.PrimitiveIntUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogFactory -- org.allbinary.logic.communication.log.LogFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig

default (Int, Int64, Double)

data GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    { header_ :: JavaHeader
    , base :: BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory
    , pointFactory :: IORef (PointFactory.PointFactory)
    , specialAnimationResources :: IORef (GDGlobalSpecialAnimationResources.GDGlobalSpecialAnimationResources)
    , scale :: IORef (Float)
    , naN :: IORef (Int)
    , angleIncrement :: IORef (Int16)
    , sequenceArray :: IORef (JavaArray (Int))
    }

instance JavaNull GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaNull = javaNullRecord "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance JavaEquals GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory) a =&gt; JavaFieldOf.JFieldOf n GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.pointFactory

instance (a ~ (GDGlobalSpecialAnimationResources.GDGlobalSpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "specialAnimationResources" GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.specialAnimationResources

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.scale

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "naN" GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.naN

instance (a ~ (Int16)) =&gt; JavaFieldOf.JFieldOf "angleIncrement" GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.angleIncrement

instance (a ~ (JavaArray (Int))) =&gt; JavaFieldOf.JFieldOf "sequenceArray" GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.sequenceArray

newRecord_ :: IO GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
newRecord_ = do
    base &lt;- BaseResourceAnimationInterfaceFactoryInterfaceFactory.newRecord_
    let header_ = base.header_
    pointFactory &lt;- newIORef javaNull
    specialAnimationResources &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    naN &lt;- newIORef 0
    angleIncrement &lt;- newIORef 0
    sequenceArray &lt;- newIORef javaNull
    let this = GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory header_ base pointFactory specialAnimationResources scale naN angleIncrement sequenceArray
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -&gt; init_Method_j1_impl this)
    jregisterMethod header_ "init_2" (\() -&gt; init_Method_j2_impl this)
    jregisterMethod header_ "isLoadingLevel" (\() -&gt; isLoadingLevel_impl this)
    jregisterMethod header_ "isFeature" (\() -&gt; isFeature_impl this)
    jregisterMethod header_ "addRectangles" (\() -&gt; addRectangles_impl this)
    pure this

initFields_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO ()
initFields_ this = do
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.specialAnimationResources =&lt;&lt; (GDGlobalSpecialAnimationResources.getInstance)
    jset this.scale =&lt;&lt; (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
    jset this.naN (0)
    jset this.angleIncrement (1)
    jset this.sequenceArray ((jarrayFromList [(Prelude.negate 1)] :: JavaArray Int))
    pure ()

new_ :: IO GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO ()
init_ this = do
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_4 this.base ("Game Image Animations") (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance))))) (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance))))) (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance)))))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
init_Method_j1 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1 object_ a1 = jmethod object_ "init" (\() -&gt; (init_Method_j1_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

init_Method_j1_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1_super object_ a1 = (init_Method_j1_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

init_Method_j1_impl :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (())
init_Method_j1_impl this level = do
        Control.Monad.void (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j2 this (jio (ImageCacheFactory.getInstance)) level)
        pure ()


-- throws Exception
init_Method_j2 :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2 object_ a1 a2 = jmethod object_ "init_2" (\() -&gt; (init_Method_j2_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1 a2

init_Method_j2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_super object_ a1 a2 = (init_Method_j2_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1 a2

init_Method_j2_impl :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_impl this imageCache level = do
    javaCatchReturn $ do
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized this) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            javaReturn (())
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            pure ()
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_super this.base level)
    pure ()

-- The Java overloads of init_Method by their parameter count
class JArity_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method f_ where
    init_Method :: f_
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (())) =&gt; JArity_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; IO r_) where
    init_Method = init_Method_j1
instance (JavaObjectClass this_, a1 ~ (ImageCache.ImageCache), a2 ~ (Int), r_ ~ (())) =&gt; JArity_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; a2 -&gt; IO r_) where
    init_Method = init_Method_j2


isLoadingLevel :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel object_ a1 = jmethod object_ "isLoadingLevel" (\() -&gt; (isLoadingLevel_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

isLoadingLevel_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel_super object_ a1 = (isLoadingLevel_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

isLoadingLevel_impl :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (Bool)
isLoadingLevel_impl this level = do
    javaCatchReturn $ do
        if (level == (jio (ResourceLoadingLevel.getLevel ((jget ((jio (ResourceLoadingLevelFactory.getInstance))).lOAD_GAME))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn =&lt;&lt; (BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel_super this.base level)


isFeature :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature object_ = jmethod object_ "isFeature" (\() -&gt; (isFeature_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

isFeature_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature_super object_ = (isFeature_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

isFeature_impl :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (Bool)
isFeature_impl this = do
    javaCatchReturn $ do
        features &lt;- (Features.getInstance)
        if (((jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_GRAPHICS)))) &amp;&amp; (jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_TO_ARRAY_GRAPHICS))))) &amp;&amp; (Prelude.not (jio (Features.isDefault features (javaCast (jget ((jio (OpenGLFeatureFactory.getInstance))).oPENGL)))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


-- throws Exception
addRectangles :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles object_ = jmethod object_ "addRectangles" (\() -&gt; (addRectangles_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

addRectangles_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles_super object_ = (addRectangles_impl (javaCast object_ :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

addRectangles_impl :: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (())
addRectangles_impl this = do
        pure ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
