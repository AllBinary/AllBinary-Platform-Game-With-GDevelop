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
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name1"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstanceOrCreate, getInstanceOrCreate_super, getInstanceOrCreate_impl, getInstance, getInstance_super, getInstance_impl, getEnemyWidth, getEnemyWidth_super, getEnemyWidth_impl, getEnemyHeight, getEnemyHeight_super, getEnemyHeight_impl, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name6"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name6"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name7"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name7"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name8"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name8"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name9"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name9"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name12"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name12"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_impl, </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_impl, validateSprites, validateSprites_super, validateSprites_impl, instance_, imageCopyUtil, imageScaleUtil, imageCache, gdResources, platformAssetManager, animationInterfaceFactoryInterfaceFactory, </xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name10"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name11"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name17"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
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
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text> :: SpecialAnimation.SpecialAnimation
    , imageCopyUtil :: IORef (ImageCopyUtil.ImageCopyUtil)
    , imageScaleUtil :: IORef (ImageScaleUtil.ImageScaleUtil)
    , imageCache :: IORef (ImageCache.ImageCache)
    , gdResources :: IORef (GDResources.GDResources)
    , platformAssetManager :: IORef (PlatformAssetManager.PlatformAssetManager)
    , animationInterfaceFactoryInterfaceFactory :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name17"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>

instance (a ~ (ImageCopyUtil.ImageCopyUtil)) =&gt; JavaFieldOf.JFieldOf "imageCopyUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.imageCopyUtil

instance (a ~ (ImageScaleUtil.ImageScaleUtil)) =&gt; JavaFieldOf.JFieldOf "imageScaleUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.imageScaleUtil

instance (a ~ (ImageCache.ImageCache)) =&gt; JavaFieldOf.JFieldOf "imageCache" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.imageCache

instance (a ~ (GDResources.GDResources)) =&gt; JavaFieldOf.JFieldOf "gdResources" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.gdResources

instance (a ~ (PlatformAssetManager.PlatformAssetManager)) =&gt; JavaFieldOf.JFieldOf "platformAssetManager" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.platformAssetManager

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "animationInterfaceFactoryInterfaceFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.animationInterfaceFactoryInterfaceFactory

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name17"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name17"/><xsl:text>Rectangle

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
newRecord_ = do
    </xsl:text><xsl:value-of select="$name1"/><xsl:text> &lt;- SpecialAnimation.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name1"/><xsl:text>.header_
    imageCopyUtil &lt;- newIORef javaNull
    imageScaleUtil &lt;- newIORef javaNull
    imageCache &lt;- newIORef javaNull
    gdResources &lt;- newIORef javaNull
    platformAssetManager &lt;- newIORef javaNull
    animationInterfaceFactoryInterfaceFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name17"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources header_ </xsl:text><xsl:value-of select="$name1"/><xsl:text> imageCopyUtil imageScaleUtil imageCache gdResources platformAssetManager animationInterfaceFactoryInterfaceFactory </xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name10"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name11"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name17"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray
    jregisterLevel header_ this
    jregisterMethod header_ "getEnemyWidth" (\() -&gt; getEnemyWidth_impl this)
    jregisterMethod header_ "getEnemyHeight" (\() -&gt; getEnemyHeight_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name10"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name10"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name11"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name11"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_impl this)
    jregisterMethod header_ "validateSprites" (\() -&gt; validateSprites_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; IO ()
initFields_ this = do
    jset this.imageCopyUtil =&lt;&lt; (ImageCopyUtil.getInstance)
    jset this.imageScaleUtil =&lt;&lt; (ImageScaleUtil.getInstance)
    jset this.imageCache =&lt;&lt; (ImageCacheFactory.getInstance)
    jset this.gdResources =&lt;&lt; (GDResources.getInstance)
    jset this.platformAssetManager =&lt;&lt; (PlatformAssetManager.getInstance)
    jset this.animationInterfaceFactoryInterfaceFactory =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance)
    jset this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()


-- throws Exception
getInstanceOrCreate :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
getInstanceOrCreate = do
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
getInstance = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))


getEnemyWidth :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
getEnemyWidth object_ a1 = jmethod object_ "getEnemyWidth" (\() -&gt; (getEnemyWidth_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

getEnemyWidth_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
getEnemyWidth_super object_ a1 = (getEnemyWidth_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

getEnemyWidth_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
getEnemyWidth_impl this createIndex = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.fromInteger (jnumericInteger ((jio (getWidth ((jindex (((javaCast (jio (BasicArrayList.get ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList)) createIndex)) :: JavaArray (Image.Image)))) (0))))))))) :: Int32) :: Int))


getEnemyHeight :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
getEnemyHeight object_ a1 = jmethod object_ "getEnemyHeight" (\() -&gt; (getEnemyHeight_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

getEnemyHeight_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
getEnemyHeight_super object_ a1 = (getEnemyHeight_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

getEnemyHeight_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
getEnemyHeight_impl this createIndex = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((Prelude.fromInteger (jnumericInteger ((jio (getHeight ((jindex (((javaCast (jio (BasicArrayList.get ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList)) createIndex)) :: JavaArray (Image.Image)))) (0))))))))) :: Int32) :: Int))


</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name10"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name10"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name11"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name11"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray)) (index))))

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.</xsl:text><xsl:value-of select="$name1"/><xsl:text> (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pointFactory &lt;- (PointFactory.getInstance)
        hashTable &lt;- (ImageCache.getHashtableP ((jget (this).imageCache)))
        scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        scaleLayout &lt;- jpure (1)
        scaleTouchButtons &lt;- jpure (1.0)
        size &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
        jset (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).a18_25_SPACE_SHIPS_05)]))
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).iNVADER1_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).a18_25_SPACE_SHIPS_29)]))
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).iNVADER2_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).a18_25_SPACE_SHIPS_44)]))
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).iNVADER3_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).pLAYER_18_25_SPACE_SHIPS_46)]))
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).sHIP_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).bG_2)]))
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).bACKGROUND_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).lASER)]))
        </xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).bULLET_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).lEFT)]))
        </xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).lEFT_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).rIGHT)]))
        </xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).rIGHT_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).fIRE)]))
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name10"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).fIRE_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle (assignedValue)
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) 0 0)
        jset (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle (assignedValue)
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) 0 0)
        jset (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).sPACESTATION_002)]))
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name11"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).bOMB)]))
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).bOMB_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle (assignedValue)
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) 0 0)
        jset (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle (assignedValue)
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) 0 0)
        jset (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>Rectangle (assignedValue)
        jset (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).bASE)]))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).bASE_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle (assignedValue)
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList)) (jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList)) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArrayList)) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray))
        pure ()


validateSprites :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; JavaArray (String) -&gt; JavaArray (Image.Image) -&gt; IO (())
validateSprites object_ a1 a2 a3 = jmethod object_ "validateSprites" (\() -&gt; (validateSprites_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1 a2 a3

validateSprites_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; JavaArray (String) -&gt; JavaArray (Image.Image) -&gt; IO (())
validateSprites_super object_ a1 a2 a3 = (validateSprites_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1 a2 a3

validateSprites_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; String -&gt; JavaArray (String) -&gt; JavaArray (Image.Image) -&gt; IO (())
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
<xsl:template name="part1"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstanceOrCreate, getInstanceOrCreate_super, getInstanceOrCreate_impl, getInstance, getInstance_super, getInstance_impl, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_super, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_super, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl, validateSprites, validateSprites_super, validateSprites_impl, instance_, imageCopyUtil, imageScaleUtil, imageCache, gdResources, platformAssetManager, animationInterfaceFactoryInterfaceFactory, </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray, </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray, </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle, </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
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
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , imageCopyUtil :: IORef (ImageCopyUtil.ImageCopyUtil)
    , imageScaleUtil :: IORef (ImageScaleUtil.ImageScaleUtil)
    , imageCache :: IORef (ImageCache.ImageCache)
    , gdResources :: IORef (GDResources.GDResources)
    , platformAssetManager :: IORef (PlatformAssetManager.PlatformAssetManager)
    , animationInterfaceFactoryInterfaceFactory :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray :: IORef (JavaArray (Image.Image))
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray :: IORef (JavaArray (String))
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle :: IORef (Rectangle.Rectangle)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (ImageCopyUtil.ImageCopyUtil)) =&gt; JavaFieldOf.JFieldOf "imageCopyUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.imageCopyUtil

instance (a ~ (ImageScaleUtil.ImageScaleUtil)) =&gt; JavaFieldOf.JFieldOf "imageScaleUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.imageScaleUtil

instance (a ~ (ImageCache.ImageCache)) =&gt; JavaFieldOf.JFieldOf "imageCache" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.imageCache

instance (a ~ (GDResources.GDResources)) =&gt; JavaFieldOf.JFieldOf "gdResources" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.gdResources

instance (a ~ (PlatformAssetManager.PlatformAssetManager)) =&gt; JavaFieldOf.JFieldOf "platformAssetManager" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.platformAssetManager

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "animationInterfaceFactoryInterfaceFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.animationInterfaceFactoryInterfaceFactory

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle

instance (a ~ (JavaArray (Image.Image))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    imageCopyUtil &lt;- newIORef javaNull
    imageScaleUtil &lt;- newIORef javaNull
    imageCache &lt;- newIORef javaNull
    gdResources &lt;- newIORef javaNull
    platformAssetManager &lt;- newIORef javaNull
    animationInterfaceFactoryInterfaceFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources header_ base imageCopyUtil imageScaleUtil imageCache gdResources platformAssetManager animationInterfaceFactoryInterfaceFactory </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle
    jregisterLevel header_ this
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width" (\() -&gt; </xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl this)
    jregisterMethod header_ "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height" (\() -&gt; </xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl this)
    jregisterMethod header_ "validateSprites" (\() -&gt; validateSprites_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; IO ()
initFields_ this = do
    jset this.imageCopyUtil =&lt;&lt; (ImageCopyUtil.getInstance)
    jset this.imageScaleUtil =&lt;&lt; (ImageScaleUtil.getInstance)
    jset this.imageCache =&lt;&lt; (ImageCacheFactory.getInstance)
    jset this.gdResources =&lt;&lt; (GDResources.getInstance)
    jset this.platformAssetManager =&lt;&lt; (PlatformAssetManager.getInstance)
    jset this.animationInterfaceFactoryInterfaceFactory =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance)
    pure ()


-- throws Exception
getInstanceOrCreate :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
getInstanceOrCreate = do
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)
getInstance = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))


</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width" (\() -&gt; (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_super object_ a1 = (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_impl this index = do
        (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)) (index))))


</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height object_ a1 = jmethod object_ "</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height" (\() -&gt; (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1

</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_super object_ a1 = (</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1

</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; Int -&gt; IO (Int)
</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_impl this index = do
        (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)) (index))))

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pointFactory &lt;- (PointFactory.getInstance)
        hashTable &lt;- (ImageCache.getHashtableP ((jget (this).imageCache)))
        scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        scaleLayout &lt;- jpure (1)
        scaleTouchButtons &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
        size &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
        jset (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray ((jarrayFromList [(jget ((jget (this).gdResources)).bG_2)]))
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0 &lt;- (ImageCache.getWithKey ((jget (this).imageCache)) (jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray)) (0)))
        jset (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray ((jarrayFromList [</xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0]))
        Control.Monad.void (ABHashtable.put hashTable (jget ((jget (this).animationInterfaceFactoryInterfaceFactory)).bACKGROUND_IMAGE_ARRAY_NAME) (jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray))
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) (jio (Image.getWidth ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)) (0))))) (jio (Image.getHeight ((jindex ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray)) (0))))))
        jset (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle (assignedValue)
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) 0 0)
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle (assignedValue)
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) 0 0)
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle (assignedValue)
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) 0 0)
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle (assignedValue)
        assignedValue &lt;- (Rectangle.new_3 (jget (pointFactory).zERO_ZERO) 0 0)
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle (assignedValue)
        pure ()


validateSprites :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; JavaArray (String) -&gt; JavaArray (Image.Image) -&gt; IO (())
validateSprites object_ a1 a2 a3 = jmethod object_ "validateSprites" (\() -&gt; (validateSprites_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources))) () a1 a2 a3

validateSprites_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; JavaArray (String) -&gt; JavaArray (Image.Image) -&gt; IO (())
validateSprites_super object_ a1 a2 a3 = (validateSprites_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources)) a1 a2 a3

validateSprites_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources -&gt; String -&gt; JavaArray (String) -&gt; JavaArray (Image.Image) -&gt; IO (())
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
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="concat(translate(substring($scene/objects[16]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[16]/name,2))"/>
<xsl:variable name="name2" select="concat(translate(substring($scene/objects[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[1]/name,2))"/>
<xsl:variable name="name3" select="concat(translate(substring($scene/objects[2]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[2]/name,2))"/>
<xsl:variable name="name4" select="concat(translate(substring($scene/objects[3]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[3]/name,2))"/>
<xsl:variable name="name5" select="concat(translate(substring($scene/objects[4]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[4]/name,2))"/>
<xsl:variable name="name6" select="concat(translate(substring($scene/objects[5]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[5]/name,2))"/>
<xsl:variable name="name7" select="concat(translate(substring($scene/objects[6]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[6]/name,2))"/>
<xsl:variable name="name8" select="concat(translate(substring($scene/objects[7]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[7]/name,2))"/>
<xsl:variable name="name9" select="concat(translate(substring($scene/objects[8]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[8]/name,2))"/>
<xsl:variable name="name10" select="concat(translate(substring($scene/objects[9]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[9]/name,2))"/>
<xsl:variable name="name11" select="concat(translate(substring($scene/objects[12]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[12]/name,2))"/>
<xsl:variable name="name12" select="concat(translate(substring($scene/objects[13]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[13]/name,2))"/>
<xsl:variable name="name13" select="concat(translate(substring($scene/objectsGroups[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objectsGroups[1]/name,2))"/>
<xsl:variable name="name14" select="concat(translate(substring($scene/objects[10]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[10]/name,2))"/>
<xsl:variable name="name15" select="concat(translate(substring($scene/objects[11]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[11]/name,2))"/>
<xsl:variable name="name16" select="concat(translate(substring($scene/objects[14]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[14]/name,2))"/>
<xsl:variable name="name17" select="concat(translate(substring($scene/objects[15]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[15]/name,2))"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
