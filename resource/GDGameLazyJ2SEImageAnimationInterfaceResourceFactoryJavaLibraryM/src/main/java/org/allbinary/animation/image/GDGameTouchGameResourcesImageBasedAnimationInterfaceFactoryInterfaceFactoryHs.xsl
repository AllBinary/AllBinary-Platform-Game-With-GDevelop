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
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, module </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory) where

import </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name10"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init_Method_j1, init_Method_j1_super, init_Method_j1_impl, init_Method, init_Method_j2, init_Method_j2_super, init_Method_j2_impl, init_Method, isLoadingLevel, isLoadingLevel_super, isLoadingLevel_impl, isFeature, isFeature_super, isFeature_impl, addRectangles, addRectangles_super, addRectangles_impl, pointFactory, specialAnimationResources, scale, halfScale, scaleTouchButtons, animationScale)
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
import qualified IndexedAnimation -- same package or java.lang
import qualified ImageCacheBase -- same package or java.lang
import qualified Image -- javax.microedition.lcdui.Image
import qualified AnimationBehaviorFactory -- org.allbinary.animation.AnimationBehaviorFactory
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import qualified </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
import qualified IndexedAnimationBehaviorFactory -- org.allbinary.animation.IndexedAnimationBehaviorFactory
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified LazyImageRotationAnimationFactory -- org.allbinary.animation.image.LazyImageRotationAnimationFactory
import qualified OneRowSpriteIndexedAnimationFactory -- org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
import qualified SimultaneousCompoundIndexedAnimationInterfaceFactory -- org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
import qualified </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.resource.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GraphicsFeatureFactory -- org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified OpenGLImageCacheFactory -- org.allbinary.image.opengles.OpenGLImageCacheFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified PrimitiveIntUtil -- org.allbinary.logic.math.PrimitiveIntUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogFactory -- org.allbinary.logic.communication.log.LogFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text> :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory
    , pointFactory :: IORef (PointFactory.PointFactory)
    , specialAnimationResources :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    , scale :: IORef (Float)
    , halfScale :: IORef (Float)
    , scaleTouchButtons :: IORef (Float)
    , animationScale :: IORef (Int)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.pointFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "specialAnimationResources" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.specialAnimationResources

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.scale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "halfScale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.halfScale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scaleTouchButtons" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.scaleTouchButtons

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "animationScale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.animationScale

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name10"/><xsl:text> &lt;- </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name10"/><xsl:text>.header_
    pointFactory &lt;- newIORef javaNull
    specialAnimationResources &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    halfScale &lt;- newIORef 0.0
    scaleTouchButtons &lt;- newIORef 0.0
    animationScale &lt;- newIORef 0
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory header_ </xsl:text><xsl:value-of select="$name10"/><xsl:text> pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -&gt; init_Method_j1_impl this)
    jregisterMethod header_ "init_2" (\() -&gt; init_Method_j2_impl this)
    jregisterMethod header_ "isLoadingLevel" (\() -&gt; isLoadingLevel_impl this)
    jregisterMethod header_ "isFeature" (\() -&gt; isFeature_impl this)
    jregisterMethod header_ "addRectangles" (\() -&gt; addRectangles_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO ()
initFields_ this = do
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.specialAnimationResources =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance)
    jset this.scale ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
    jset this.halfScale ((((jget (this).scale)) / 2.0))
    jset this.scaleTouchButtons (1.0)
    jset this.animationScale (1)
    pure ()

new_3 :: ABHashtable.ABHashtable -&gt; ABHashtable.ABHashtable -&gt; ABHashtable.ABHashtable -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
new_3 hashtable rectangleHashtable rectangleArrayHashtable = do
    this &lt;- newRecord_
    init_3 this hashtable rectangleHashtable rectangleArrayHashtable
    pure this

init_3 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ABHashtable.ABHashtable -&gt; ABHashtable.ABHashtable -&gt; ABHashtable.ABHashtable -&gt; IO ()
init_3 this hashtable rectangleHashtable rectangleArrayHashtable = do
        </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.init_4 this.</xsl:text><xsl:value-of select="$name10"/><xsl:text> ("Game Image Animations") (hashtable) (rectangleHashtable) (rectangleArrayHashtable)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
init_Method_j1 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1 object_ a1 = jmethod object_ "init" (\() -&gt; (init_Method_j1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

init_Method_j1_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1_super object_ a1 = (init_Method_j1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

init_Method_j1_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (())
init_Method_j1_impl this level = do
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j2 this (jio (ImageCacheFactory.getInstance)) level)
        pure ()


-- throws Exception
init_Method_j2 :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2 object_ a1 a2 = jmethod object_ "init_2" (\() -&gt; (init_Method_j2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1 a2

init_Method_j2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_super object_ a1 a2 = (init_Method_j2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1 a2

init_Method_j2_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_impl this imageCache level = do
    javaCatchReturn $ do
        (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized this) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            javaReturn (())
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            naN &lt;- jpure (0)
            angleIncrement &lt;- jpure (1)
            pure ()
        Control.Monad.void (</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory.init_super this.</xsl:text><xsl:value-of select="$name10"/><xsl:text> level)
    pure ()

-- The Java overloads of init_Method by their parameter </xsl:text><xsl:value-of select="$name11"/><xsl:text>
class JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method f_ where
    init_Method :: f_
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (())) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; IO r_) where
    init_Method = init_Method_j1
instance (JavaObjectClass this_, a1 ~ (ImageCache.ImageCache), a2 ~ (Int), r_ ~ (())) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; a2 -&gt; IO r_) where
    init_Method = init_Method_j2


isLoadingLevel :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel object_ a1 = jmethod object_ "isLoadingLevel" (\() -&gt; (isLoadingLevel_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

isLoadingLevel_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel_super object_ a1 = (isLoadingLevel_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

isLoadingLevel_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (Bool)
isLoadingLevel_impl this level = do
    javaCatchReturn $ do
        when (level == 1) $ do
            javaReturn (True :: Bool)
        jpure (False)


isFeature :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature object_ = jmethod object_ "isFeature" (\() -&gt; (isFeature_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

isFeature_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature_super object_ = (isFeature_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

isFeature_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (Bool)
isFeature_impl this = do
    javaCatchReturn $ do
        features &lt;- (Features.getInstance)
        graphicsFeatureFactory &lt;- (GraphicsFeatureFactory.getInstance)
        openGLFeatureFactory &lt;- (OpenGLFeatureFactory.getInstance)
        if ((((jio (Features.isFeature features (javaCast (jget (graphicsFeatureFactory).iMAGE_GRAPHICS)))) &amp;&amp; (jio (Features.isFeature features (javaCast (jget (graphicsFeatureFactory).iMAGE_TO_ARRAY_GRAPHICS))))) &amp;&amp; (jio (Features.isDefault features (javaCast (jget (openGLFeatureFactory).oPENGL))))) &amp;&amp; (((jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_2D_AND_3D)))) || (jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_3D))))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


-- throws Exception
addRectangles :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles object_ = jmethod object_ "addRectangles" (\() -&gt; (addRectangles_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

addRectangles_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles_super object_ = (addRectangles_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

addRectangles_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (())
addRectangles_impl this = do
        pure ()


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--instancesAsString=,:</xsl:text><xsl:value-of select="$name12"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name13"/><xsl:text>,:</xsl:text><xsl:value-of select="$name14"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.animation.image
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, module BaseResourceAnimationInterfaceFactoryInterfaceFactory) where

import BaseResourceAnimationInterfaceFactoryInterfaceFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init_Method_j1, init_Method_j1_super, init_Method_j1_impl, init_Method, init_Method_j2, init_Method_j2_super, init_Method_j2_impl, init_Method, isLoadingLevel, isLoadingLevel_super, isLoadingLevel_impl, isFeature, isFeature_super, isFeature_impl, addRectangles, addRectangles_super, addRectangles_impl, pointFactory, specialAnimationResources, scale, halfScale, scaleTouchButtons, animationScale)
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
import qualified IndexedAnimation -- same package or java.lang
import qualified ImageCacheBase -- same package or java.lang
import qualified Image -- javax.microedition.lcdui.Image
import qualified AnimationBehaviorFactory -- org.allbinary.animation.AnimationBehaviorFactory
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import qualified BaseAnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
import qualified IndexedAnimationBehaviorFactory -- org.allbinary.animation.IndexedAnimationBehaviorFactory
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified LazyImageRotationAnimationFactory -- org.allbinary.animation.image.LazyImageRotationAnimationFactory
import qualified OneRowSpriteIndexedAnimationFactory -- org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
import qualified SimultaneousCompoundIndexedAnimationInterfaceFactory -- org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
import qualified BaseResourceAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GraphicsFeatureFactory -- org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified OpenGLImageCacheFactory -- org.allbinary.image.opengles.OpenGLImageCacheFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified PrimitiveIntUtil -- org.allbinary.logic.math.PrimitiveIntUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogFactory -- org.allbinary.logic.communication.log.LogFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    { header_ :: JavaHeader
    , base :: BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory
    , pointFactory :: IORef (PointFactory.PointFactory)
    , specialAnimationResources :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    , scale :: IORef (Float)
    , halfScale :: IORef (Float)
    , scaleTouchButtons :: IORef (Float)
    , animationScale :: IORef (Int)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.pointFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "specialAnimationResources" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.specialAnimationResources

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.scale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "halfScale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.halfScale

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scaleTouchButtons" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.scaleTouchButtons

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "animationScale" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory a where
    jfieldOf object = object.animationScale

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
newRecord_ = do
    base &lt;- BaseResourceAnimationInterfaceFactoryInterfaceFactory.newRecord_
    let header_ = base.header_
    pointFactory &lt;- newIORef javaNull
    specialAnimationResources &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    halfScale &lt;- newIORef 0.0
    scaleTouchButtons &lt;- newIORef 0.0
    animationScale &lt;- newIORef 0
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory header_ base pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -&gt; init_Method_j1_impl this)
    jregisterMethod header_ "init_2" (\() -&gt; init_Method_j2_impl this)
    jregisterMethod header_ "isLoadingLevel" (\() -&gt; isLoadingLevel_impl this)
    jregisterMethod header_ "isFeature" (\() -&gt; isFeature_impl this)
    jregisterMethod header_ "addRectangles" (\() -&gt; addRectangles_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO ()
initFields_ this = do
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.specialAnimationResources =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance)
    jset this.scale ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
    jset this.halfScale ((((jget (this).scale)) / 2.0))
    jset this.scaleTouchButtons =&lt;&lt; (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
    jset this.animationScale (1)
    pure ()

new_3 :: ABHashtable.ABHashtable -&gt; ABHashtable.ABHashtable -&gt; ABHashtable.ABHashtable -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
new_3 hashtable rectangleHashtable rectangleArrayHashtable = do
    this &lt;- newRecord_
    init_3 this hashtable rectangleHashtable rectangleArrayHashtable
    pure this

init_3 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ABHashtable.ABHashtable -&gt; ABHashtable.ABHashtable -&gt; ABHashtable.ABHashtable -&gt; IO ()
init_3 this hashtable rectangleHashtable rectangleArrayHashtable = do
        BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_4 this.base ("Game Image Animations") (hashtable) (rectangleHashtable) (rectangleArrayHashtable)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
init_Method_j1 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1 object_ a1 = jmethod object_ "init" (\() -&gt; (init_Method_j1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

init_Method_j1_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
init_Method_j1_super object_ a1 = (init_Method_j1_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

init_Method_j1_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (())
init_Method_j1_impl this level = do
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j2 this (jio (ImageCacheFactory.getInstance)) level)
        pure ()


-- throws Exception
init_Method_j2 :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2 object_ a1 a2 = jmethod object_ "init_2" (\() -&gt; (init_Method_j2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1 a2

init_Method_j2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_super object_ a1 a2 = (init_Method_j2_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1 a2

init_Method_j2_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; ImageCache.ImageCache -&gt; Int -&gt; IO (())
init_Method_j2_impl this imageCache level = do
    javaCatchReturn $ do
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized this) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            javaReturn (())
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            naN &lt;- jpure (0)
            angleIncrement &lt;- jpure (1)
            pure ()
        Control.Monad.void (BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_super this.base level)
    pure ()

-- The Java overloads of init_Method by their parameter count
class JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method f_ where
    init_Method :: f_
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (())) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; IO r_) where
    init_Method = init_Method_j1
instance (JavaObjectClass this_, a1 ~ (ImageCache.ImageCache), a2 ~ (Int), r_ ~ (())) =&gt; JArity_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_init_Method (this_ -&gt; a1 -&gt; a2 -&gt; IO r_) where
    init_Method = init_Method_j2


isLoadingLevel :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel object_ a1 = jmethod object_ "isLoadingLevel" (\() -&gt; (isLoadingLevel_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) () a1

isLoadingLevel_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Bool)
isLoadingLevel_super object_ a1 = (isLoadingLevel_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) a1

isLoadingLevel_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; Int -&gt; IO (Bool)
isLoadingLevel_impl this level = do
    javaCatchReturn $ do
        when (level == 1) $ do
            javaReturn (True :: Bool)
        jpure (False)


isFeature :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature object_ = jmethod object_ "isFeature" (\() -&gt; (isFeature_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

isFeature_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Bool)
isFeature_super object_ = (isFeature_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

isFeature_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (Bool)
isFeature_impl this = do
    javaCatchReturn $ do
        features &lt;- (Features.getInstance)
        graphicsFeatureFactory &lt;- (GraphicsFeatureFactory.getInstance)
        openGLFeatureFactory &lt;- (OpenGLFeatureFactory.getInstance)
        if ((((jio (Features.isFeature features (javaCast (jget (graphicsFeatureFactory).iMAGE_GRAPHICS)))) &amp;&amp; (jio (Features.isFeature features (javaCast (jget (graphicsFeatureFactory).iMAGE_TO_ARRAY_GRAPHICS))))) &amp;&amp; (jio (Features.isDefault features (javaCast (jget (openGLFeatureFactory).oPENGL))))) &amp;&amp; (((jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_2D_AND_3D)))) || (jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_3D))))))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


-- throws Exception
addRectangles :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles object_ = jmethod object_ "addRectangles" (\() -&gt; (addRectangles_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))) ()

addRectangles_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
addRectangles_super object_ = (addRectangles_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))

addRectangles_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -&gt; IO (())
addRectangles_impl this = do
        pure ()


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
<xsl:variable name="name12" select="$scene/objects[2]/name"/>
<xsl:variable name="name13" select="$scene/objects[1]/name"/>
<xsl:variable name="name14" select="$scene/objects[3]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
