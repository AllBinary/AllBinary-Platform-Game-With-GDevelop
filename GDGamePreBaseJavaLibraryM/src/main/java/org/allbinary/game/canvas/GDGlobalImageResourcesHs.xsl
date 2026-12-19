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
-- package org.allbinary.game.canvas
module GDGlobalSpecialAnimationImageResources (module GDGlobalSpecialAnimationImageResources, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstanceOrCreate, getInstanceOrCreate_super, getInstanceOrCreate_impl, getInstance, getInstance_super, getInstance_impl, validateSprites, validateSprites_super, validateSprites_impl, instance_, imageCopyUtil, imageScaleUtil, imageCache, gdResources, animationInterfaceFactoryInterfaceFactory, platformAssetManager)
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
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GDGlobalSpecialAnimationResources -- org.allbinary.game.canvas.GDGlobalSpecialAnimationResources
import qualified GDResources -- org.allbinary.game.gd.resource.GDResources
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified PlatformAssetManager -- org.allbinary.logic.system.PlatformAssetManager
import qualified ImageCopyUtil -- org.allbinary.media.image.ImageCopyUtil
import qualified ImageScaleUtil -- org.allbinary.media.image.ImageScaleUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationImageResources
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , imageCopyUtil :: IORef (ImageCopyUtil.ImageCopyUtil)
    , imageScaleUtil :: IORef (ImageScaleUtil.ImageScaleUtil)
    , imageCache :: IORef (ImageCache.ImageCache)
    , gdResources :: IORef (GDResources.GDResources)
    , animationInterfaceFactoryInterfaceFactory :: IORef (GDGlobalSpecialAnimationResources.GDGlobalSpecialAnimationResources)
    , platformAssetManager :: IORef (PlatformAssetManager.PlatformAssetManager)
    }

instance JavaNull GDGlobalSpecialAnimationImageResources where
    javaNull = javaNullRecord "GDGlobalSpecialAnimationImageResources"

instance JavaEquals GDGlobalSpecialAnimationImageResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGlobalSpecialAnimationImageResources where
    (==) = jrecordEquals

instance JavaObjectClass GDGlobalSpecialAnimationImageResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GDGlobalSpecialAnimationImageResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (ImageCopyUtil.ImageCopyUtil)) =&gt; JavaFieldOf.JFieldOf "imageCopyUtil" GDGlobalSpecialAnimationImageResources a where
    jfieldOf object = object.imageCopyUtil

instance (a ~ (ImageScaleUtil.ImageScaleUtil)) =&gt; JavaFieldOf.JFieldOf "imageScaleUtil" GDGlobalSpecialAnimationImageResources a where
    jfieldOf object = object.imageScaleUtil

instance (a ~ (ImageCache.ImageCache)) =&gt; JavaFieldOf.JFieldOf "imageCache" GDGlobalSpecialAnimationImageResources a where
    jfieldOf object = object.imageCache

instance (a ~ (GDResources.GDResources)) =&gt; JavaFieldOf.JFieldOf "gdResources" GDGlobalSpecialAnimationImageResources a where
    jfieldOf object = object.gdResources

instance (a ~ (GDGlobalSpecialAnimationResources.GDGlobalSpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "animationInterfaceFactoryInterfaceFactory" GDGlobalSpecialAnimationImageResources a where
    jfieldOf object = object.animationInterfaceFactoryInterfaceFactory

instance (a ~ (PlatformAssetManager.PlatformAssetManager)) =&gt; JavaFieldOf.JFieldOf "platformAssetManager" GDGlobalSpecialAnimationImageResources a where
    jfieldOf object = object.platformAssetManager

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GDGlobalSpecialAnimationImageResources
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    imageCopyUtil &lt;- newIORef javaNull
    imageScaleUtil &lt;- newIORef javaNull
    imageCache &lt;- newIORef javaNull
    gdResources &lt;- newIORef javaNull
    animationInterfaceFactoryInterfaceFactory &lt;- newIORef javaNull
    platformAssetManager &lt;- newIORef javaNull
    let this = GDGlobalSpecialAnimationImageResources header_ base imageCopyUtil imageScaleUtil imageCache gdResources animationInterfaceFactoryInterfaceFactory platformAssetManager
    jregisterLevel header_ this
    jregisterMethod header_ "validateSprites" (\() -&gt; validateSprites_impl this)
    pure this

initFields_ :: GDGlobalSpecialAnimationImageResources -&gt; IO ()
initFields_ this = do
    jset this.imageCopyUtil =&lt;&lt; (ImageCopyUtil.getInstance)
    jset this.imageScaleUtil =&lt;&lt; (ImageScaleUtil.getInstance)
    jset this.imageCache =&lt;&lt; (ImageCacheFactory.getInstance)
    jset this.gdResources =&lt;&lt; (GDResources.getInstance)
    jset this.animationInterfaceFactoryInterfaceFactory =&lt;&lt; (GDGlobalSpecialAnimationResources.getInstance)
    jset this.platformAssetManager =&lt;&lt; (PlatformAssetManager.getInstance)
    pure ()


-- throws Exception
getInstanceOrCreate :: IO (GDGlobalSpecialAnimationImageResources)
getInstanceOrCreate = do
        readIORef GDGlobalSpecialAnimationImageResources.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GDGlobalSpecialAnimationImageResources.instance_ (assignedValue)
        jpure ((javaCast (jget GDGlobalSpecialAnimationImageResources.instance_) :: GDGlobalSpecialAnimationImageResources))


getInstance :: IO (GDGlobalSpecialAnimationImageResources)
getInstance = do
        jpure ((javaCast (jget GDGlobalSpecialAnimationImageResources.instance_) :: GDGlobalSpecialAnimationImageResources))

new_ :: IO GDGlobalSpecialAnimationImageResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGlobalSpecialAnimationImageResources -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pointFactory &lt;- (PointFactory.getInstance)
        hashTable &lt;- (ImageCache.getHashtableP ((jget (this).imageCache)))
        scale &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
        size &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
        pure ()
        pure ()


validateSprites :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; JavaArray (String) -&gt; JavaArray (Image.Image) -&gt; IO (())
validateSprites object_ a1 a2 a3 = jmethod object_ "validateSprites" (\() -&gt; (validateSprites_impl (javaCast object_ :: GDGlobalSpecialAnimationImageResources))) () a1 a2 a3

validateSprites_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; JavaArray (String) -&gt; JavaArray (Image.Image) -&gt; IO (())
validateSprites_super object_ a1 a2 a3 = (validateSprites_impl (javaCast object_ :: GDGlobalSpecialAnimationImageResources)) a1 a2 a3

validateSprites_impl :: GDGlobalSpecialAnimationImageResources -&gt; String -&gt; JavaArray (String) -&gt; JavaArray (Image.Image) -&gt; IO (())
validateSprites_impl this name resourceArray imageArray = do
        commonSeps &lt;- (CommonSeps.getInstance)
        size &lt;- jpure ((jlength imageArray))
        image &lt;- newIORef =&lt;&lt; jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            jset image ((jindex imageArray (index)))
            when (((jio (Image.getWidth ((jget image)))) &gt; (jio (Image.getHeight ((jget image))))) &amp;&amp; (((jio (Image.getWidth ((jget image)))) `rem` (jio (Image.getHeight ((jget image))))) /= 0)) $ do
                Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.new_))) index))) name))) (jio (Image.getWidth ((jget image))))))) (jget (commonSeps).cOLON)))) (jio (Image.getHeight ((jget image))))))))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS) (JavaException "Exception" ""))
        pure ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
