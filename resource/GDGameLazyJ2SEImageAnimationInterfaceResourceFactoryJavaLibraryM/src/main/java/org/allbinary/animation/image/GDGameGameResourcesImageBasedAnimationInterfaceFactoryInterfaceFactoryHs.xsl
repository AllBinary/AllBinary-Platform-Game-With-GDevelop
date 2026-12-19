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
--instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name8"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, module </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory) where

import </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name10"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init_Method_j1, init_Method_j1_super, init_Method_j1_impl, init_Method, init_Method_j2, init_Method_j2_super, init_Method_j2_impl, init_Method, addInvader1SpriteAnimations, addInvader1SpriteAnimations_super, addInvader1SpriteAnimations_impl, addInvader2SpriteAnimations, addInvader2SpriteAnimations_super, addInvader2SpriteAnimations_impl, addInvader3SpriteAnimations, addInvader3SpriteAnimations_super, addInvader3SpriteAnimations_impl, addShipSpriteAnimations, addShipSpriteAnimations_super, addShipSpriteAnimations_impl, addBackgroundSpriteAnimations, addBackgroundSpriteAnimations_super, addBackgroundSpriteAnimations_impl, addBulletSpriteAnimations, addBulletSpriteAnimations_super, addBulletSpriteAnimations_impl, addLeftSpriteAnimations, addLeftSpriteAnimations_super, addLeftSpriteAnimations_impl, addRightSpriteAnimations, addRightSpriteAnimations_super, addRightSpriteAnimations_impl, addFireSpriteAnimations, addFireSpriteAnimations_super, addFireSpriteAnimations_impl, addScoreTEXTTextObjectAnimations, addScoreTEXTTextObjectAnimations_super, addScoreTEXTTextObjectAnimations_impl, addScoreNUMTextObjectAnimations, addScoreNUMTextObjectAnimations_super, addScoreNUMTextObjectAnimations_impl, addUFOSpriteAnimations, addUFOSpriteAnimations_super, addUFOSpriteAnimations_impl, addBombSpriteAnimations, addBombSpriteAnimations_super, addBombSpriteAnimations_impl, addCountTextObjectAnimations, addCountTextObjectAnimations_super, addCountTextObjectAnimations_impl, addBombTextNUMTextObjectAnimations, addBombTextNUMTextObjectAnimations_super, addBombTextNUMTextObjectAnimations_impl, addBaseSpriteAnimations, addBaseSpriteAnimations_super, addBaseSpriteAnimations_impl, isLoadingLevel, isLoadingLevel_super, isLoadingLevel_impl, isFeature, isFeature_super, isFeature_impl, addRectangles, addRectangles_super, addRectangles_impl, stringUtil, pointFactory, specialAnimationResources, scale, halfScale, scaleTouchButtons, animationScale, naN, angleIncrement, sequenceArray)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -- same package or java.lang
import qualified ResourceLoadingLevel -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageAnimationFactory -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified ImageCacheBase -- same package or java.lang
import qualified Image -- javax.microedition.lcdui.Image
import qualified Font -- javax.microedition.lcdui.Font
import qualified AnimationBehaviorFactory -- org.allbinary.animation.AnimationBehaviorFactory
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import qualified </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
import qualified IndexedAnimationBehaviorFactory -- org.allbinary.animation.IndexedAnimationBehaviorFactory
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified SliderAnimationInterfaceFactory -- org.allbinary.animation.compound.SliderAnimationInterfaceFactory
import qualified SimultaneousCompoundIndexedAnimationInterfaceFactory -- org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
import qualified </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.resource.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory
import qualified LazyImageRotationAnimationFactory -- org.allbinary.animation.image.LazyImageRotationAnimationFactory
import qualified AllBinaryJ2SEImageRotationAnimationFactory -- org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
import qualified OneRowSpriteIndexedAnimationFactory -- org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
import qualified CustomTextAnimationFactory -- org.allbinary.animation.text.CustomTextAnimationFactory
import qualified CustomTextBoxIndexedAnimationFactory -- org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import qualified ResourceLoadingLevelFactory -- org.allbinary.game.resource.ResourceLoadingLevelFactory
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GraphicsFeatureFactory -- org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified PrimitiveIntUtil -- org.allbinary.logic.math.PrimitiveIntUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogFactory -- org.allbinary.logic.communication.log.LogFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text> :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory
    , stringUtil :: IORef (StringUtil.StringUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , specialAnimationResources :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    , scale :: IORef (Float)
    , halfScale :: IORef (Float)
    , scaleTouchButtons :: IORef (Float)
    , animationScale :: IORef (Int)
    , naN :: IORef (Int)
    , angleIncrement :: IORef (Int16)
    , sequenceArray :: IORef (JavaArray (Int))
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.stringUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.pointFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "specialAnimationResources" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.specialAnimationResources

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.scale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "halfScale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.halfScale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scaleTouchButtons" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.scaleTouchButtons

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "animationScale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.animationScale

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "naN" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.naN

instance (a ~ (Int16)) =&gt; JavaFieldOf.JFieldOf "angleIncrement" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.angleIncrement

instance (a ~ (JavaArray (Int))) =&gt; JavaFieldOf.JFieldOf "sequenceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.sequenceArray

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name10"/><xsl:text> &lt;- </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name10"/><xsl:text>.header_
    stringUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    specialAnimationResources &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    halfScale &lt;- newIORef 0.0
    scaleTouchButtons &lt;- newIORef 0.0
    animationScale &lt;- newIORef 0
    naN &lt;- newIORef 0
    angleIncrement &lt;- newIORef 0
    sequenceArray &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory header_ </xsl:text><xsl:value-of select="$name10"/><xsl:text> stringUtil pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale naN angleIncrement sequenceArray
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -&gt; init_Method_j1_impl this)
    jregisterMethod header_ "init_2" (\() -&gt; init_Method_j2_impl this)
    jregisterMethod header_ "addInvader1SpriteAnimations" (\() -&gt; addInvader1SpriteAnimations_impl this)
    jregisterMethod header_ "addInvader2SpriteAnimations" (\() -&gt; addInvader2SpriteAnimations_impl this)
    jregisterMethod header_ "addInvader3SpriteAnimations" (\() -&gt; addInvader3SpriteAnimations_impl this)
    jregisterMethod header_ "addShipSpriteAnimations" (\() -&gt; addShipSpriteAnimations_impl this)
    jregisterMethod header_ "addBackgroundSpriteAnimations" (\() -&gt; addBackgroundSpriteAnimations_impl this)
    jregisterMethod header_ "addBulletSpriteAnimations" (\() -&gt; addBulletSpriteAnimations_impl this)
    jregisterMethod header_ "addLeftSpriteAnimations" (\() -&gt; addLeftSpriteAnimations_impl this)
    jregisterMethod header_ "addRightSpriteAnimations" (\() -&gt; addRightSpriteAnimations_impl this)
    jregisterMethod header_ "addFireSpriteAnimations" (\() -&gt; addFireSpriteAnimations_impl this)
    jregisterMethod header_ "addScoreTEXTTextObjectAnimations" (\() -&gt; addScoreTEXTTextObjectAnimations_impl this)
    jregisterMethod header_ "addScoreNUMTextObjectAnimations" (\() -&gt; addScoreNUMTextObjectAnimations_impl this)
    jregisterMethod header_ "addUFOSpriteAnimations" (\() -&gt; addUFOSpriteAnimations_impl this)
    jregisterMethod header_ "addBombSpriteAnimations" (\() -&gt; addBombSpriteAnimations_impl this)
    jregisterMethod header_ "addCountTextObjectAnimations" (\() -&gt; addCountTextObjectAnimations_impl this)
    jregisterMethod header_ "addBombTextNUMTextObjectAnimations" (\() -&gt; addBombTextNUMTextObjectAnimations_impl this)
    jregisterMethod header_ "addBaseSpriteAnimations" (\() -&gt; addBaseSpriteAnimations_impl this)
    jregisterMethod header_ "isLoadingLevel" (\() -&gt; isLoadingLevel_impl this)
    jregisterMethod header_ "isFeature" (\() -&gt; isFeature_impl this)
    jregisterMethod header_ "addRectangles" (\() -&gt; addRectangles_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.specialAnimationResources =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance)
    jset this.scale ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
    jset this.halfScale ((((jget (this).scale)) / 2.0))
    jset this.scaleTouchButtons (1.0)
    jset this.animationScale (1)
    jset this.naN (0)
    jset this.angleIncrement (1)
    jset this.sequenceArray ((jarrayFromList [(Prelude.negate 1)] :: JavaArray Int))
    pure ()

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO ()
init_ this = do
        </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.init_4 this.</xsl:text><xsl:value-of select="$name10"/><xsl:text> ("Game Image Animations") (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance))))) (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance))))) (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance)))))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
init_Method_j1 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1 object_ a1 = jmethod object_ "init" (\() -&gt; (init_Method_j1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

init_Method_j1_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1_super object_ a1 = (init_Method_j1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

init_Method_j1_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (())
init_Method_j1_impl this level = do
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j2 this (jio (ImageCacheFactory.getInstance)) level)
        pure ()


-- throws Exception
init_Method_j2 :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2 object_ a1 a2 = jmethod object_ "init_2" (\() -&gt; (init_Method_j2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1 a2

init_Method_j2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_super object_ a1 a2 = (init_Method_j2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1 a2

init_Method_j2_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_impl this imageCache level = do
    javaCatchReturn $ do
        (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized this) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            javaReturn (())
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            gameTickDisplayInfoSingleton &lt;- (GameTickDisplayInfoSingleton.getInstance)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addInvader1SpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addInvader2SpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addInvader3SpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addShipSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addBackgroundSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addBulletSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addLeftSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addRightSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addFireSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addScoreTEXTTextObjectAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addScoreNUMTextObjectAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addUFOSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addBombSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addCountTextObjectAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addBombTextNUMTextObjectAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addBaseSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j1 ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new_3 (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.getHashtable this)) (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleHashtable this)) (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArraysHashtable this))))) (Prelude.negate 1))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.init_super this.</xsl:text><xsl:value-of select="$name10"/><xsl:text> level)
    pure ()

-- The Java overloads of init_Method by their parameter </xsl:text><xsl:value-of select="$name11"/><xsl:text>
class JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method f_ where
    init_Method :: f_
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (())) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; IO r_) where
    init_Method = init_Method_j1
instance (JavaObjectClass this_, a1 ~ (ImageCache.ImageCache), a2 ~ (Int), r_ ~ (())) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; a2 -&gt; IO r_) where
    init_Method = init_Method_j2


-- throws Exception
addInvader1SpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInvader1SpriteAnimations object_ a1 = jmethod object_ "addInvader1SpriteAnimations" (\() -&gt; (addInvader1SpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addInvader1SpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInvader1SpriteAnimations_super object_ a1 = (addInvader1SpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addInvader1SpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addInvader1SpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).iNVADER1_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 0 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 (Prelude.negate 1) (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNVADER1_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNVADER1_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray (0))))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).iNVADER1_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo)
        pure ()


-- throws Exception
addInvader2SpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInvader2SpriteAnimations object_ a1 = jmethod object_ "addInvader2SpriteAnimations" (\() -&gt; (addInvader2SpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addInvader2SpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInvader2SpriteAnimations_super object_ a1 = (addInvader2SpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addInvader2SpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addInvader2SpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).iNVADER2_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name14"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name15"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name15"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 1 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name14"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name14"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name14"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNVADER2_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNVADER2_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name14"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name14"/><xsl:text>ImageArray (0))))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).iNVADER2_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        hackScale &lt;- jpure ((jget (this).scale))
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>1CollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate ((0.0 * hackScale))) (Prelude.truncate ((0.0 * hackScale))))) (Prelude.truncate (((Prelude.fromIntegral ((48 - 0))) * hackScale))) (Prelude.truncate (((Prelude.fromIntegral ((48 - 0))) * hackScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name14"/><xsl:text>1CollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).iNVADER2_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addInvader3SpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInvader3SpriteAnimations object_ a1 = jmethod object_ "addInvader3SpriteAnimations" (\() -&gt; (addInvader3SpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addInvader3SpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInvader3SpriteAnimations_super object_ a1 = (addInvader3SpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addInvader3SpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addInvader3SpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).iNVADER3_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name17"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name17"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 2 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNVADER3_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNVADER3_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray (0))))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).iNVADER3_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        hackScale &lt;- jpure ((jget (this).scale))
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>1CollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate ((0.0 * hackScale))) (Prelude.truncate ((0.0 * hackScale))))) (Prelude.truncate (((Prelude.fromIntegral ((48 - 0))) * hackScale))) (Prelude.truncate (((Prelude.fromIntegral ((48 - 0))) * hackScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name16"/><xsl:text>1CollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).iNVADER3_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addShipSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addShipSpriteAnimations object_ a1 = jmethod object_ "addShipSpriteAnimations" (\() -&gt; (addShipSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addShipSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addShipSpriteAnimations_super object_ a1 = (addShipSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addShipSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addShipSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name18"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).sHIP_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name18"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 3 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name18"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name18"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name18"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name18"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).sHIP_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).sHIP_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name18"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name18"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name18"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name18"/><xsl:text>ImageArray (0))))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).sHIP_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name18"/><xsl:text>LayerInfo)
        pure ()


-- throws Exception
addBackgroundSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBackgroundSpriteAnimations object_ a1 = jmethod object_ "addBackgroundSpriteAnimations" (\() -&gt; (addBackgroundSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addBackgroundSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBackgroundSpriteAnimations_super object_ a1 = (addBackgroundSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addBackgroundSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addBackgroundSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name19"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).bACKGROUND_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name19"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name19"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 4 (javaCast . jio $ (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name19"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name19"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name19"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory0_ this)) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name19"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bACKGROUND_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name19"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bACKGROUND_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name19"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) 1000 600)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).bACKGROUND_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        autoScale &lt;- jpure (1.0)
        newX &lt;- jpure ((((((Prelude.fromIntegral (jio (Rectangle.getWidth </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo))) * 1.44) - (Prelude.fromIntegral (jio (Rectangle.getWidth </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo))))) / 2.0))
        newY &lt;- jpure ((((((Prelude.fromIntegral (jio (Rectangle.getHeight </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo))) * 1.44) - (Prelude.fromIntegral (jio (Rectangle.getHeight </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo))))) / 2.0))
        </xsl:text><xsl:value-of select="$name19"/><xsl:text>RotationCollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate (((newX * 3.0) * autoScale))) (Prelude.truncate (((newY * 3.0) * autoScale))))) (Prelude.truncate (((Prelude.fromIntegral ((jio (Rectangle.getWidth </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo)) * 3)) * autoScale))) (Prelude.truncate (((Prelude.fromIntegral ((jio (Rectangle.getHeight </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo)) * 3)) * autoScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name19"/><xsl:text>RotationCollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).bACKGROUND_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addBulletSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBulletSpriteAnimations object_ a1 = jmethod object_ "addBulletSpriteAnimations" (\() -&gt; (addBulletSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addBulletSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBulletSpriteAnimations_super object_ a1 = (addBulletSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addBulletSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addBulletSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name20"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).bULLET_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name20"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name21"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name21"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name20"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 5 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name20"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name20"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name20"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name20"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bULLET_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name20"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bULLET_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name20"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name20"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name20"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name20"/><xsl:text>ImageArray (0))))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).bULLET_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name20"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        hackScale &lt;- jpure ((jget (this).scale))
        </xsl:text><xsl:value-of select="$name20"/><xsl:text>1CollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate ((0.0 * hackScale))) (Prelude.truncate ((0.0 * hackScale))))) (Prelude.truncate (((Prelude.fromIntegral ((8 - 0))) * hackScale))) (Prelude.truncate (((Prelude.fromIntegral ((8 - 0))) * hackScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name20"/><xsl:text>1CollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).bULLET_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addLeftSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addLeftSpriteAnimations object_ a1 = jmethod object_ "addLeftSpriteAnimations" (\() -&gt; (addLeftSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addLeftSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addLeftSpriteAnimations_super object_ a1 = (addLeftSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addLeftSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addLeftSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name22"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).lEFT_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name22"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name22"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 6 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name22"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name22"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name22"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name22"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).lEFT_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name22"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).lEFT_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name22"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name22"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) 128 128)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).lEFT_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name22"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        autoScale &lt;- jpure (1.0)
        newX &lt;- jpure ((((((Prelude.fromIntegral (jio (Rectangle.getWidth </xsl:text><xsl:value-of select="$name22"/><xsl:text>LayerInfo))) * 1.44) - (Prelude.fromIntegral (jio (Rectangle.getWidth </xsl:text><xsl:value-of select="$name22"/><xsl:text>LayerInfo))))) / 2.0))
        newY &lt;- jpure ((((((Prelude.fromIntegral (jio (Rectangle.getHeight </xsl:text><xsl:value-of select="$name22"/><xsl:text>LayerInfo))) * 1.44) - (Prelude.fromIntegral (jio (Rectangle.getHeight </xsl:text><xsl:value-of select="$name22"/><xsl:text>LayerInfo))))) / 2.0))
        </xsl:text><xsl:value-of select="$name22"/><xsl:text>RotationCollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate (((newX * 3.0) * autoScale))) (Prelude.truncate (((newY * 3.0) * autoScale))))) (Prelude.truncate (((Prelude.fromIntegral ((jio (Rectangle.getWidth </xsl:text><xsl:value-of select="$name22"/><xsl:text>LayerInfo)) * 3)) * autoScale))) (Prelude.truncate (((Prelude.fromIntegral ((jio (Rectangle.getHeight </xsl:text><xsl:value-of select="$name22"/><xsl:text>LayerInfo)) * 3)) * autoScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name22"/><xsl:text>RotationCollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).lEFT_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addRightSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addRightSpriteAnimations object_ a1 = jmethod object_ "addRightSpriteAnimations" (\() -&gt; (addRightSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addRightSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addRightSpriteAnimations_super object_ a1 = (addRightSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addRightSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addRightSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name23"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).rIGHT_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name23"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name23"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 7 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name23"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name23"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name23"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name23"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).rIGHT_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name23"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).rIGHT_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name23"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name23"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) 128 128)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).rIGHT_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name23"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        hackScale &lt;- jpure ((jget (this).scale))
        </xsl:text><xsl:value-of select="$name23"/><xsl:text>1CollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate ((0.0 * hackScale))) (Prelude.truncate ((0.0 * hackScale))))) (Prelude.truncate (((Prelude.fromIntegral ((512 - 0))) * hackScale))) (Prelude.truncate (((Prelude.fromIntegral ((512 - 0))) * hackScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name23"/><xsl:text>1CollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).rIGHT_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addFireSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addFireSpriteAnimations object_ a1 = jmethod object_ "addFireSpriteAnimations" (\() -&gt; (addFireSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addFireSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addFireSpriteAnimations_super object_ a1 = (addFireSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addFireSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addFireSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name24"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).fIRE_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name24"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name24"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 8 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name24"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name24"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name24"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name24"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).fIRE_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name24"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).fIRE_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name24"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name24"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) 128 128)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).fIRE_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name24"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        autoScale &lt;- jpure (1.0)
        newX &lt;- jpure ((((((Prelude.fromIntegral (jio (Rectangle.getWidth </xsl:text><xsl:value-of select="$name24"/><xsl:text>LayerInfo))) * 1.44) - (Prelude.fromIntegral (jio (Rectangle.getWidth </xsl:text><xsl:value-of select="$name24"/><xsl:text>LayerInfo))))) / 2.0))
        newY &lt;- jpure ((((((Prelude.fromIntegral (jio (Rectangle.getHeight </xsl:text><xsl:value-of select="$name24"/><xsl:text>LayerInfo))) * 1.44) - (Prelude.fromIntegral (jio (Rectangle.getHeight </xsl:text><xsl:value-of select="$name24"/><xsl:text>LayerInfo))))) / 2.0))
        </xsl:text><xsl:value-of select="$name24"/><xsl:text>RotationCollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate (((newX * 3.0) * autoScale))) (Prelude.truncate (((newY * 3.0) * autoScale))))) (Prelude.truncate (((Prelude.fromIntegral ((jio (Rectangle.getWidth </xsl:text><xsl:value-of select="$name24"/><xsl:text>LayerInfo)) * 3)) * autoScale))) (Prelude.truncate (((Prelude.fromIntegral ((jio (Rectangle.getHeight </xsl:text><xsl:value-of select="$name24"/><xsl:text>LayerInfo)) * 3)) * autoScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name24"/><xsl:text>RotationCollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).fIRE_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addScoreTEXTTextObjectAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addScoreTEXTTextObjectAnimations object_ a1 = jmethod object_ "addScoreTEXTTextObjectAnimations" (\() -&gt; (addScoreTEXTTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addScoreTEXTTextObjectAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addScoreTEXTTextObjectAnimations_super object_ a1 = (addScoreTEXTTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addScoreTEXTTextObjectAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addScoreTEXTTextObjectAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name25"/><xsl:text>TextAnimationSize &lt;- jpure ((((20 * 3) `quot` 2)))
        </xsl:text><xsl:value-of select="$name25"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (CustomTextAnimationFactory.new_3 "SCORE:" </xsl:text><xsl:value-of select="$name25"/><xsl:text>TextAnimationSize (jio (AnimationBehaviorFactory.getInstance)))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name25"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).sCORETEXT_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name25"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).sCORETEXT_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name25"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name25"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (</xsl:text><xsl:value-of select="$name25"/><xsl:text>TextAnimationSize * ((12 - 1))) </xsl:text><xsl:value-of select="$name25"/><xsl:text>TextAnimationSize)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).sCORETEXT_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name25"/><xsl:text>LayerInfo)
        pure ()


-- throws Exception
addScoreNUMTextObjectAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addScoreNUMTextObjectAnimations object_ a1 = jmethod object_ "addScoreNUMTextObjectAnimations" (\() -&gt; (addScoreNUMTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addScoreNUMTextObjectAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addScoreNUMTextObjectAnimations_super object_ a1 = (addScoreNUMTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addScoreNUMTextObjectAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addScoreNUMTextObjectAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name26"/><xsl:text>TextAnimationSize &lt;- jpure ((((20 * 3) `quot` 2)))
        </xsl:text><xsl:value-of select="$name26"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (CustomTextAnimationFactory.new_3 "00000" </xsl:text><xsl:value-of select="$name26"/><xsl:text>TextAnimationSize (jio (AnimationBehaviorFactory.getInstance)))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name26"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).sCORENUM_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name26"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).sCORENUM_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name26"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name26"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (</xsl:text><xsl:value-of select="$name26"/><xsl:text>TextAnimationSize * ((12 - 1))) </xsl:text><xsl:value-of select="$name26"/><xsl:text>TextAnimationSize)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).sCORENUM_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name26"/><xsl:text>LayerInfo)
        pure ()


-- throws Exception
addUFOSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addUFOSpriteAnimations object_ a1 = jmethod object_ "addUFOSpriteAnimations" (\() -&gt; (addUFOSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addUFOSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addUFOSpriteAnimations_super object_ a1 = (addUFOSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addUFOSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addUFOSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name27"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).</xsl:text><xsl:value-of select="$name27"/><xsl:text>_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name27"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name28"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name28"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name27"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 11 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name27"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name27"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name27"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name27"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).</xsl:text><xsl:value-of select="$name27"/><xsl:text>_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name27"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).</xsl:text><xsl:value-of select="$name27"/><xsl:text>_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name27"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name27"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name27"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name27"/><xsl:text>ImageArray (0))))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).</xsl:text><xsl:value-of select="$name27"/><xsl:text>_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name27"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        hackScale &lt;- jpure ((jget (this).scale))
        </xsl:text><xsl:value-of select="$name27"/><xsl:text>1CollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate ((0.0 * hackScale))) (Prelude.truncate ((0.0 * hackScale))))) (Prelude.truncate (((Prelude.fromIntegral ((64 - 0))) * hackScale))) (Prelude.truncate (((Prelude.fromIntegral ((64 - 0))) * hackScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name27"/><xsl:text>1CollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).</xsl:text><xsl:value-of select="$name27"/><xsl:text>_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addBombSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBombSpriteAnimations object_ a1 = jmethod object_ "addBombSpriteAnimations" (\() -&gt; (addBombSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addBombSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBombSpriteAnimations_super object_ a1 = (addBombSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addBombSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addBombSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name29"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).bOMB_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name29"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name30"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name30"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name29"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 12 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name29"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name29"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name29"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name29"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bOMB_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name29"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bOMB_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name29"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name29"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name29"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name29"/><xsl:text>ImageArray (0))))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).bOMB_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name29"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        hackScale &lt;- jpure ((jget (this).scale))
        </xsl:text><xsl:value-of select="$name29"/><xsl:text>1CollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate ((0.0 * hackScale))) (Prelude.truncate ((0.0 * hackScale))))) (Prelude.truncate (((Prelude.fromIntegral ((16 - 0))) * hackScale))) (Prelude.truncate (((Prelude.fromIntegral ((16 - 0))) * hackScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name29"/><xsl:text>1CollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).bOMB_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addCountTextObjectAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addCountTextObjectAnimations object_ a1 = jmethod object_ "addCountTextObjectAnimations" (\() -&gt; (addCountTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addCountTextObjectAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addCountTextObjectAnimations_super object_ a1 = (addCountTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addCountTextObjectAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addCountTextObjectAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>TextAnimationSize &lt;- jpure ((((20 * 3) `quot` 2)))
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (CustomTextAnimationFactory.new_3 "24" </xsl:text><xsl:value-of select="$name11"/><xsl:text>TextAnimationSize (jio (AnimationBehaviorFactory.getInstance)))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).cOUNT_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).cOUNT_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (</xsl:text><xsl:value-of select="$name11"/><xsl:text>TextAnimationSize * ((12 - 1))) </xsl:text><xsl:value-of select="$name11"/><xsl:text>TextAnimationSize)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).cOUNT_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo)
        pure ()


-- throws Exception
addBombTextNUMTextObjectAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBombTextNUMTextObjectAnimations object_ a1 = jmethod object_ "addBombTextNUMTextObjectAnimations" (\() -&gt; (addBombTextNUMTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addBombTextNUMTextObjectAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBombTextNUMTextObjectAnimations_super object_ a1 = (addBombTextNUMTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addBombTextNUMTextObjectAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addBombTextNUMTextObjectAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name31"/><xsl:text>TextAnimationSize &lt;- jpure ((((20 * 3) `quot` 2)))
        </xsl:text><xsl:value-of select="$name31"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (CustomTextAnimationFactory.new_3 "Text" </xsl:text><xsl:value-of select="$name31"/><xsl:text>TextAnimationSize (jio (AnimationBehaviorFactory.getInstance)))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name31"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bOMBTEXTNUM_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name31"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name31"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name31"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (</xsl:text><xsl:value-of select="$name31"/><xsl:text>TextAnimationSize * ((12 - 1))) </xsl:text><xsl:value-of select="$name31"/><xsl:text>TextAnimationSize)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).bOMBTEXTNUM_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name31"/><xsl:text>LayerInfo)
        pure ()


-- throws Exception
addBaseSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBaseSpriteAnimations object_ a1 = jmethod object_ "addBaseSpriteAnimations" (\() -&gt; (addBaseSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addBaseSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBaseSpriteAnimations_super object_ a1 = (addBaseSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addBaseSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addBaseSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).bASE_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 1 15 (javaCast (jio (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True))))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bASE_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bASE_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray (0))))))
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).bASE_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        hackScale &lt;- jpure ((jget (this).scale))
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>1CollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate ((0.0 * hackScale))) (Prelude.truncate ((0.0 * hackScale))))) (Prelude.truncate (((Prelude.fromIntegral ((5 - 0))) * hackScale))) (Prelude.truncate (((Prelude.fromIntegral ((8 - 0))) * hackScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name10"/><xsl:text>1CollisionMask)
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).bASE_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


isLoadingLevel :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel object_ a1 = jmethod object_ "isLoadingLevel" (\() -&gt; (isLoadingLevel_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

isLoadingLevel_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel_super object_ a1 = (isLoadingLevel_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

isLoadingLevel_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (Bool)
isLoadingLevel_impl this level = do
    javaCatchReturn $ do
        if (level == (jio (ResourceLoadingLevel.getLevel ((jget ((jio (ResourceLoadingLevelFactory.getInstance))).lOAD_GAME))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn =&lt;&lt; (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel_super this.</xsl:text><xsl:value-of select="$name10"/><xsl:text> level)


isFeature :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature object_ = jmethod object_ "isFeature" (\() -&gt; (isFeature_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

isFeature_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature_super object_ = (isFeature_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

isFeature_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (Bool)
isFeature_impl this = do
    javaCatchReturn $ do
        features &lt;- (Features.getInstance)
        if (((jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_GRAPHICS)))) &amp;&amp; (jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_TO_ARRAY_GRAPHICS))))) &amp;&amp; (Prelude.not (jio (Features.isDefault features (javaCast (jget ((jio (OpenGLFeatureFactory.getInstance))).oPENGL)))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


-- throws Exception
addRectangles :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles object_ = jmethod object_ "addRectangles" (\() -&gt; (addRectangles_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

addRectangles_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles_super object_ = (addRectangles_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

addRectangles_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (())
addRectangles_impl this = do
        pure ()


-- Java anonymous class new LazyImageRotationAnimationFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory0_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) (anonymous_ :: LazyImageRotationAnimationFactory.LazyImageRotationAnimationFactory) = do
    jregisterMethod (jheaderOf anonymous_) "setInitialScale" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory0_setInitialScale this anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory0_setInitialScale (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) (anonymous_ :: LazyImageRotationAnimationFactory.LazyImageRotationAnimationFactory) (scaleProperties :: ScaleProperties.ScaleProperties) = ( do
                scaleProperties1 &lt;- (ScaleProperties.new_)
                jset (scaleProperties1).shouldScale ((jget (scaleProperties).shouldScale))
                jset (scaleProperties1).scaleX ((((jget (scaleProperties).scaleX) * 116.0) / 100.0))
                jset (scaleProperties1).scaleY ((((jget (scaleProperties).scaleY) * 116.0) / 100.0))
                jset (scaleProperties1).scaleWidth ((((jget (scaleProperties).scaleWidth) * 116) `quot` 100))
                jset (scaleProperties1).scaleHeight ((((jget (scaleProperties).scaleHeight) * 116) `quot` 100))
                Control.Monad.void (LazyImageRotationAnimationFactory.setInitialScale_super anonymous_ scaleProperties1)
                pure ()
 ) :: IO (())

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--instancesAsString=,:</xsl:text><xsl:value-of select="$name15"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name13"/><xsl:text>,:</xsl:text><xsl:value-of select="$name17"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, module BaseResourceAnimationInterfaceFactoryInterfaceFactory) where

import BaseResourceAnimationInterfaceFactoryInterfaceFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init_Method_j1, init_Method_j1_super, init_Method_j1_impl, init_Method, init_Method_j2, init_Method_j2_super, init_Method_j2_impl, init_Method, addBackgroundSpriteAnimations, addBackgroundSpriteAnimations_super, addBackgroundSpriteAnimations_impl, addTitleTextObjectAnimations, addTitleTextObjectAnimations_super, addTitleTextObjectAnimations_impl, addInstruction1TextObjectAnimations, addInstruction1TextObjectAnimations_super, addInstruction1TextObjectAnimations_impl, addInstruction2TextObjectAnimations, addInstruction2TextObjectAnimations_super, addInstruction2TextObjectAnimations_impl, addInstruction1bTextObjectAnimations, addInstruction1bTextObjectAnimations_super, addInstruction1bTextObjectAnimations_impl, isLoadingLevel, isLoadingLevel_super, isLoadingLevel_impl, isFeature, isFeature_super, isFeature_impl, addRectangles, addRectangles_super, addRectangles_impl, stringUtil, pointFactory, specialAnimationResources, scale, halfScale, scaleTouchButtons, animationScale, naN, angleIncrement, sequenceArray)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -- same package or java.lang
import qualified ResourceLoadingLevel -- same package or java.lang
import qualified BaseImageAnimationFactory -- same package or java.lang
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import qualified ResourceLoadingLevelFactory -- org.allbinary.game.resource.ResourceLoadingLevelFactory
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GraphicsFeatureFactory -- org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified PrimitiveIntUtil -- org.allbinary.logic.math.PrimitiveIntUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogFactory -- org.allbinary.logic.communication.log.LogFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    { header_ :: JavaHeader
    , base :: BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory
    , stringUtil :: IORef (StringUtil.StringUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , specialAnimationResources :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    , scale :: IORef (Float)
    , halfScale :: IORef (Float)
    , scaleTouchButtons :: IORef (Float)
    , animationScale :: IORef (Int)
    , naN :: IORef (Int)
    , angleIncrement :: IORef (Int16)
    , sequenceArray :: IORef (JavaArray (Int))
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.stringUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.pointFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "specialAnimationResources" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.specialAnimationResources

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.scale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "halfScale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.halfScale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scaleTouchButtons" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.scaleTouchButtons

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "animationScale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.animationScale

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "naN" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.naN

instance (a ~ (Int16)) =&gt; JavaFieldOf.JFieldOf "angleIncrement" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.angleIncrement

instance (a ~ (JavaArray (Int))) =&gt; JavaFieldOf.JFieldOf "sequenceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.sequenceArray

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
newRecord_ = do
    base &lt;- BaseResourceAnimationInterfaceFactoryInterfaceFactory.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    specialAnimationResources &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    halfScale &lt;- newIORef 0.0
    scaleTouchButtons &lt;- newIORef 0.0
    animationScale &lt;- newIORef 0
    naN &lt;- newIORef 0
    angleIncrement &lt;- newIORef 0
    sequenceArray &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory header_ base stringUtil pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale naN angleIncrement sequenceArray
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -&gt; init_Method_j1_impl this)
    jregisterMethod header_ "init_2" (\() -&gt; init_Method_j2_impl this)
    jregisterMethod header_ "addBackgroundSpriteAnimations" (\() -&gt; addBackgroundSpriteAnimations_impl this)
    jregisterMethod header_ "addTitleTextObjectAnimations" (\() -&gt; addTitleTextObjectAnimations_impl this)
    jregisterMethod header_ "addInstruction1TextObjectAnimations" (\() -&gt; addInstruction1TextObjectAnimations_impl this)
    jregisterMethod header_ "addInstruction2TextObjectAnimations" (\() -&gt; addInstruction2TextObjectAnimations_impl this)
    jregisterMethod header_ "addInstruction1bTextObjectAnimations" (\() -&gt; addInstruction1bTextObjectAnimations_impl this)
    jregisterMethod header_ "isLoadingLevel" (\() -&gt; isLoadingLevel_impl this)
    jregisterMethod header_ "isFeature" (\() -&gt; isFeature_impl this)
    jregisterMethod header_ "addRectangles" (\() -&gt; addRectangles_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.specialAnimationResources =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance)
    jset this.scale ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
    jset this.halfScale ((((jget (this).scale)) / 2.0))
    jset this.scaleTouchButtons =&lt;&lt; (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
    jset this.animationScale (1)
    jset this.naN (0)
    jset this.angleIncrement (1)
    jset this.sequenceArray ((jarrayFromList [(Prelude.negate 1)] :: JavaArray Int))
    pure ()

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO ()
init_ this = do
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_4 this.base ("Game Image Animations") (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance))))) (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance))))) (jio (StdUtil.createHashtable ((jio (StdUtil.getInstance)))))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
init_Method_j1 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1 object_ a1 = jmethod object_ "init" (\() -&gt; (init_Method_j1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

init_Method_j1_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1_super object_ a1 = (init_Method_j1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

init_Method_j1_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (())
init_Method_j1_impl this level = do
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j2 this (jio (ImageCacheFactory.getInstance)) level)
        pure ()


-- throws Exception
init_Method_j2 :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2 object_ a1 a2 = jmethod object_ "init_2" (\() -&gt; (init_Method_j2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1 a2

init_Method_j2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_super object_ a1 a2 = (init_Method_j2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1 a2

init_Method_j2_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_impl this imageCache level = do
    javaCatchReturn $ do
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized this) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            javaReturn (())
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            gameTickDisplayInfoSingleton &lt;- (GameTickDisplayInfoSingleton.getInstance)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addBackgroundSpriteAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addTitleTextObjectAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addInstruction1TextObjectAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addInstruction2TextObjectAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.addInstruction1bTextObjectAnimations this imageCache)
            Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j1 ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new_3 (jio (BaseResourceAnimationInterfaceFactoryInterfaceFactory.getHashtable this)) (jio (BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleHashtable this)) (jio (BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArraysHashtable this))))) (Prelude.negate 1))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_super this.base level)
    pure ()

-- The Java overloads of init_Method by their parameter count
class JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method f_ where
    init_Method :: f_
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (())) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; IO r_) where
    init_Method = init_Method_j1
instance (JavaObjectClass this_, a1 ~ (ImageCache.ImageCache), a2 ~ (Int), r_ ~ (())) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; a2 -&gt; IO r_) where
    init_Method = init_Method_j2


-- throws Exception
addBackgroundSpriteAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBackgroundSpriteAnimations object_ a1 = jmethod object_ "addBackgroundSpriteAnimations" (\() -&gt; (addBackgroundSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addBackgroundSpriteAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addBackgroundSpriteAnimations_super object_ a1 = (addBackgroundSpriteAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addBackgroundSpriteAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addBackgroundSpriteAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray &lt;- jpure ((javaCast (jio (ABHashtable.get ((jio (ImageCache.getHashtableP imageCache))) (jget ((jget (this).specialAnimationResources)).bACKGROUND_IMAGE_ARRAY_NAME))) :: JavaArray (Image.Image)))
        if (</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray == javaNull) then do
            javaThrow ((JavaException "Exception" "</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"))
        else do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray found" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (LazyImageRotationAnimationFactory.new_3 2 0 (javaCast . jio $ (AllBinaryJ2SEImageRotationAnimationFactory.new_6 (jindex </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray (0)) (jio (Image.getWidth ((jindex </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray (0))))) (jio (Image.getHeight ((jindex </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray (0))))) (jget this.angleIncrement) (javaCast (jio (IndexedAnimationBehaviorFactory.new_2 1 (1000 :: Int64)))) True)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory0_ this)) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bACKGROUND_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).bACKGROUND_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) 1077 557)
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).bACKGROUND_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo)
        rectangleArrayOfArrays &lt;- jpure ((jnewArray2 (1) (360) javaNull))
        hackScale &lt;- jpure ((jget (this).scale))
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>1CollisionMask &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) (Prelude.truncate ((0.0 * hackScale))) (Prelude.truncate ((0.0 * hackScale))))) (Prelude.truncate (((Prelude.fromIntegral ((2250 - 0))) * hackScale))) (Prelude.truncate (((Prelude.fromIntegral ((1500 - 0))) * hackScale))))
        forM_ [0 .. 1 - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            forM_ [0 .. 360 - 1] $ \index -&gt; javaIteration (pure ()) $ do
                jsetIndex ((jindex rectangleArrayOfArrays (index2))) (index) (</xsl:text><xsl:value-of select="$name12"/><xsl:text>1CollisionMask)
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays this (jget ((jget (this).specialAnimationResources)).bACKGROUND_ANIMATION_NAME) rectangleArrayOfArrays)
        pure ()


-- throws Exception
addTitleTextObjectAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addTitleTextObjectAnimations object_ a1 = jmethod object_ "addTitleTextObjectAnimations" (\() -&gt; (addTitleTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addTitleTextObjectAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addTitleTextObjectAnimations_super object_ a1 = (addTitleTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addTitleTextObjectAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addTitleTextObjectAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>TextAnimationSize &lt;- jpure ((((34 * 3) `quot` 2)))
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (CustomTextAnimationFactory.new_3 "Mini Space Invaders" </xsl:text><xsl:value-of select="$name14"/><xsl:text>TextAnimationSize (jio (AnimationBehaviorFactory.getInstance)))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).tITLE_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).tITLE_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (</xsl:text><xsl:value-of select="$name14"/><xsl:text>TextAnimationSize * ((12 - 1))) </xsl:text><xsl:value-of select="$name14"/><xsl:text>TextAnimationSize)
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).tITLE_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo)
        pure ()


-- throws Exception
addInstruction1TextObjectAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInstruction1TextObjectAnimations object_ a1 = jmethod object_ "addInstruction1TextObjectAnimations" (\() -&gt; (addInstruction1TextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addInstruction1TextObjectAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInstruction1TextObjectAnimations_super object_ a1 = (addInstruction1TextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addInstruction1TextObjectAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addInstruction1TextObjectAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>TextAnimationSize &lt;- jpure ((((20 * 3) `quot` 2)))
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (CustomTextAnimationFactory.new_3 "Desktop - Left, Right to move base, Ctrl or Space to Fire. " </xsl:text><xsl:value-of select="$name16"/><xsl:text>TextAnimationSize (jio (AnimationBehaviorFactory.getInstance)))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (</xsl:text><xsl:value-of select="$name16"/><xsl:text>TextAnimationSize * ((12 - 1))) </xsl:text><xsl:value-of select="$name16"/><xsl:text>TextAnimationSize)
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo)
        pure ()


-- throws Exception
addInstruction2TextObjectAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInstruction2TextObjectAnimations object_ a1 = jmethod object_ "addInstruction2TextObjectAnimations" (\() -&gt; (addInstruction2TextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addInstruction2TextObjectAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInstruction2TextObjectAnimations_super object_ a1 = (addInstruction2TextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addInstruction2TextObjectAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addInstruction2TextObjectAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name18"/><xsl:text>TextAnimationSize &lt;- jpure ((((28 * 3) `quot` 2)))
        </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (CustomTextAnimationFactory.new_3 "Touch or press any key to start." </xsl:text><xsl:value-of select="$name18"/><xsl:text>TextAnimationSize (jio (AnimationBehaviorFactory.getInstance)))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name18"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNSTRUCTION2_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNSTRUCTION2_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name18"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name18"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (</xsl:text><xsl:value-of select="$name18"/><xsl:text>TextAnimationSize * ((12 - 1))) </xsl:text><xsl:value-of select="$name18"/><xsl:text>TextAnimationSize)
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).iNSTRUCTION2_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name18"/><xsl:text>LayerInfo)
        pure ()


-- throws Exception
addInstruction1bTextObjectAnimations :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInstruction1bTextObjectAnimations object_ a1 = jmethod object_ "addInstruction1bTextObjectAnimations" (\() -&gt; (addInstruction1bTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

addInstruction1bTextObjectAnimations_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; IO (())
addInstruction1bTextObjectAnimations_super object_ a1 = (addInstruction1bTextObjectAnimations_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

addInstruction1bTextObjectAnimations_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; IO (())
addInstruction1bTextObjectAnimations_impl this imageCache = do
        </xsl:text><xsl:value-of select="$name19"/><xsl:text>TextAnimationSize &lt;- jpure ((((20 * 3) `quot` 2)))
        </xsl:text><xsl:value-of select="$name19"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jarrayFromList [(javaCast (jio (CustomTextAnimationFactory.new_3 "Mobile - Use touch controls" </xsl:text><xsl:value-of select="$name19"/><xsl:text>TextAnimationSize (jio (AnimationBehaviorFactory.getInstance)))) :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)]))
        </xsl:text><xsl:value-of select="$name19"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- jpure ((jnewArray (0) javaNull))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1B_ANIMATION_NAME) (javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name19"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))))
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.add this (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1B_PROCEDURAL_ANIMATION_NAME) (javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.new_1 </xsl:text><xsl:value-of select="$name19"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))))
        </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo &lt;- (Rectangle.new_3 (jio (PointFactory.createXY ((jget (this).pointFactory)) 0 0)) (</xsl:text><xsl:value-of select="$name19"/><xsl:text>TextAnimationSize * ((12 - 1))) </xsl:text><xsl:value-of select="$name19"/><xsl:text>TextAnimationSize)
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle this (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1B_RECTANGLE_NAME) </xsl:text><xsl:value-of select="$name19"/><xsl:text>LayerInfo)
        pure ()


isLoadingLevel :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel object_ a1 = jmethod object_ "isLoadingLevel" (\() -&gt; (isLoadingLevel_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

isLoadingLevel_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel_super object_ a1 = (isLoadingLevel_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

isLoadingLevel_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (Bool)
isLoadingLevel_impl this level = do
    javaCatchReturn $ do
        if (level == (jio (ResourceLoadingLevel.getLevel ((jget ((jio (ResourceLoadingLevelFactory.getInstance))).lOAD_GAME))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn =&lt;&lt; (BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel_super this.base level)


isFeature :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature object_ = jmethod object_ "isFeature" (\() -&gt; (isFeature_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

isFeature_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature_super object_ = (isFeature_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

isFeature_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (Bool)
isFeature_impl this = do
    javaCatchReturn $ do
        features &lt;- (Features.getInstance)
        if (((jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_GRAPHICS)))) &amp;&amp; (jio (Features.isFeature features (javaCast (jget ((jio (GraphicsFeatureFactory.getInstance))).iMAGE_TO_ARRAY_GRAPHICS))))) &amp;&amp; (Prelude.not (jio (Features.isDefault features (javaCast (jget ((jio (OpenGLFeatureFactory.getInstance))).oPENGL)))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


-- throws Exception
addRectangles :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles object_ = jmethod object_ "addRectangles" (\() -&gt; (addRectangles_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

addRectangles_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles_super object_ = (addRectangles_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

addRectangles_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (())
addRectangles_impl this = do
        pure ()


-- Java anonymous class new LazyImageRotationAnimationFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory0_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) (anonymous_ :: LazyImageRotationAnimationFactory.LazyImageRotationAnimationFactory) = do
    jregisterMethod (jheaderOf anonymous_) "setInitialScale" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory0_setInitialScale this anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory0_setInitialScale (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) (anonymous_ :: LazyImageRotationAnimationFactory.LazyImageRotationAnimationFactory) (scaleProperties :: ScaleProperties.ScaleProperties) = ( do
                scaleProperties1 &lt;- (ScaleProperties.new_)
                jset (scaleProperties1).shouldScale ((jget (scaleProperties).shouldScale))
                jset (scaleProperties1).scaleX ((((jget (scaleProperties).scaleX) * 116.0) / 100.0))
                jset (scaleProperties1).scaleY ((((jget (scaleProperties).scaleY) * 116.0) / 100.0))
                jset (scaleProperties1).scaleWidth ((((jget (scaleProperties).scaleWidth) * 116) `quot` 100))
                jset (scaleProperties1).scaleHeight ((((jget (scaleProperties).scaleHeight) * 116) `quot` 100))
                Control.Monad.void (LazyImageRotationAnimationFactory.setInitialScale_super anonymous_ scaleProperties1)
                pure ()
 ) :: IO (())

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[4]/name"/>
<xsl:variable name="name1" select="$scene/objects[7]/name"/>
<xsl:variable name="name2" select="$scene/objects[8]/name"/>
<xsl:variable name="name3" select="$scene/objects[9]/name"/>
<xsl:variable name="name4" select="$scene/objects[14]/name"/>
<xsl:variable name="name5" select="$scene/objects[11]/name"/>
<xsl:variable name="name6" select="$scene/objects[10]/name"/>
<xsl:variable name="name7" select="$scene/objects[15]/name"/>
<xsl:variable name="name8" select="$scene/objects[5]/name"/>
<xsl:variable name="name9" select="$scene/objects[16]/name"/>
<xsl:variable name="name10" select="concat(translate(substring($scene/objects[16]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[16]/name,2))"/>
<xsl:variable name="name11" select="concat(translate(substring($scene/objects[14]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[14]/name,2))"/>
<xsl:variable name="name12" select="concat(translate(substring($scene/objects[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[1]/name,2))"/>
<xsl:variable name="name13" select="$scene/objects[1]/name"/>
<xsl:variable name="name14" select="concat(translate(substring($scene/objects[2]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[2]/name,2))"/>
<xsl:variable name="name15" select="$scene/objects[2]/name"/>
<xsl:variable name="name16" select="concat(translate(substring($scene/objects[3]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[3]/name,2))"/>
<xsl:variable name="name17" select="$scene/objects[3]/name"/>
<xsl:variable name="name18" select="concat(translate(substring($scene/objects[4]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[4]/name,2))"/>
<xsl:variable name="name19" select="concat(translate(substring($scene/objects[5]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[5]/name,2))"/>
<xsl:variable name="name20" select="concat(translate(substring($scene/objects[6]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[6]/name,2))"/>
<xsl:variable name="name21" select="$scene/objects[6]/name"/>
<xsl:variable name="name22" select="concat(translate(substring($scene/objects[7]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[7]/name,2))"/>
<xsl:variable name="name23" select="concat(translate(substring($scene/objects[8]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[8]/name,2))"/>
<xsl:variable name="name24" select="concat(translate(substring($scene/objects[9]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[9]/name,2))"/>
<xsl:variable name="name25" select="concat(translate(substring($scene/objects[10]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[10]/name,2))"/>
<xsl:variable name="name26" select="concat(translate(substring($scene/objects[11]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[11]/name,2))"/>
<xsl:variable name="name27" select="concat(translate(substring($scene/objects[12]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[12]/name,2))"/>
<xsl:variable name="name28" select="$scene/objects[12]/name"/>
<xsl:variable name="name29" select="concat(translate(substring($scene/objects[13]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[13]/name,2))"/>
<xsl:variable name="name30" select="$scene/objects[13]/name"/>
<xsl:variable name="name31" select="concat(translate(substring($scene/objects[15]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[15]/name,2))"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
