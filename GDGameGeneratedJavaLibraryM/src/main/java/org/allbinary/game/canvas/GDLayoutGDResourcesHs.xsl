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
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name1"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstanceOrCreate, getInstanceOrCreate_super, getInstanceOrCreate_impl, getInstance, getInstance_super, getInstance_impl, instance_, pointFactory, basicColorUtil, smallBasicColorCacheFactory, globals, specialAnimationResources, animationInterfaceFactoryInterfaceFactory, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList, </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name17"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name17"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name18"/><xsl:text>ResourceAnimationInterfaceFactoryInterfaceFactory -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import qualified </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified RotationAnimationFactory -- org.allbinary.animation.RotationAnimationFactory
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified SliderAnimationInterfaceFactory -- org.allbinary.animation.compound.SliderAnimationInterfaceFactory
import qualified NullAnimationFactory -- org.allbinary.animation.NullAnimationFactory
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified CustomTextAnimationFactory -- org.allbinary.animation.text.CustomTextAnimationFactory
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDCustomGameLayerFactory -- org.allbinary.game.layer.GDCustomGameLayerFactory
import qualified Group -- org.allbinary.game.identification.Group
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDSingleAnimationBehaviorFactory -- org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
import qualified GDIndividualAnimationBehaviorFactory -- org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
import qualified GDAnimationBehaviorBase -- org.allbinary.game.layer.GDAnimationBehaviorBase
import qualified GDAnimationBehaviorBaseFactory -- org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing
import qualified GDRectOnlyPrimitiveDrawing -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
import qualified GDPrimitiveDrawingLinesOnly -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
import qualified GDPrimitiveDrawingLinesOnlyAnimationFactory -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
import qualified GDPrimitiveDrawingAnimationFactory -- org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
import qualified GDRectOnlyPrimitiveDrawingAnimationFactory -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
import qualified GDSoftJoystickAnimationBehaviorBaseFactory -- org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
import qualified GDSliderAnimationBehaviorFactory -- org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
import qualified GDTextInputAnimationBehaviorFactory -- org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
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
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified GDRotationBehaviorFactory -- org.allbinary.game.layer.GDRotationBehaviorFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified NullGDGameLayerFactory -- org.allbinary.game.layer.NullGDGameLayerFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text> :: SpecialAnimation.SpecialAnimation
    , pointFactory :: IORef (PointFactory.PointFactory)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , specialAnimationResources :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    , animationInterfaceFactoryInterfaceFactory :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    , </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList :: IORef (BasicArrayList.BasicArrayList)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name17"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name17"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.pointFactory

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.globals

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "specialAnimationResources" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.specialAnimationResources

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) =&gt; JavaFieldOf.JFieldOf "animationInterfaceFactoryInterfaceFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.animationInterfaceFactoryInterfaceFactory

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name17"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name17"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name17"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name17"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
newRecord_ = do
    </xsl:text><xsl:value-of select="$name1"/><xsl:text> &lt;- SpecialAnimation.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name1"/><xsl:text>.header_
    pointFactory &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    specialAnimationResources &lt;- newIORef javaNull
    animationInterfaceFactoryInterfaceFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name17"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name17"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources header_ </xsl:text><xsl:value-of select="$name1"/><xsl:text> pointFactory basicColorUtil smallBasicColorCacheFactory globals specialAnimationResources animationInterfaceFactoryInterfaceFactory </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name17"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name17"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory
    jregisterLevel header_ this
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources -&gt; IO ()
initFields_ this = do
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.specialAnimationResources =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance)
    jset this.animationInterfaceFactoryInterfaceFactory =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new_)
    jset this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    pure ()


-- throws Exception
getInstanceOrCreate :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
getInstanceOrCreate = do
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources))


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
getInstance = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources))

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.</xsl:text><xsl:value-of select="$name1"/><xsl:text> (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        scale &lt;- (GDConfig.getScaleThreed ((jio (GDConfig.getInstance))) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j1 ((jget (this).animationInterfaceFactoryInterfaceFactory)) 0)
        colorAsInt &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
        basicColor &lt;- newIORef =&lt;&lt; jpure (javaNull)
        size &lt;- jpure (0)
        animationInterfaceFactoryInterfaceComposite1 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER1_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite1)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite1 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER1_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite1)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER1_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER1_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface), (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite2 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER2_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite2)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite2 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER2_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite2)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER2_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER2_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface), (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite3 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER3_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite3)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite3 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER3_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite3)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER3_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNVADER3_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface), (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite4 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sHIP_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite4)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite4 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sHIP_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite4)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sHIP_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sHIP_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite5 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bACKGROUND_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite5)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite5 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bACKGROUND_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite5)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bACKGROUND_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bACKGROUND_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite6 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bULLET_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite6)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite6 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bULLET_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite6)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bULLET_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bULLET_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite7 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).lEFT_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite7)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite7 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).lEFT_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite7)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).lEFT_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).lEFT_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite8 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).rIGHT_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite8)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite8 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).rIGHT_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite8)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).rIGHT_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).rIGHT_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite9 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).fIRE_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite9)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite9 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).fIRE_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite9)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).fIRE_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).fIRE_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite10 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sCORETEXT_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite10)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite10 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sCORETEXT_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite10)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sCORETEXT_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sCORETEXT_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 255 255 255)
        jset colorAsInt (assignedValue)
        assignedValue &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jget colorAsInt))
        jset basicColor (assignedValue)
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
        jset (</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory).basicColor ((jget basicColor))
        Control.Monad.void (Rectangle.setWidth ((jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo)) (Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory))) / scale))))
        Control.Monad.void (Rectangle.setHeight ((jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo)) ((jio (CustomTextAnimationFactory.getHeight </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory))))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays) (jio (GDAnimationBehaviorBaseFactory.getInstance)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources0_ this scale </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory))
        jset (this).</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite11 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sCORENUM_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite11)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite11 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sCORENUM_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite11)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sCORENUM_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).sCORENUM_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 255 255 255)
        jset colorAsInt (assignedValue)
        assignedValue &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jget colorAsInt))
        jset basicColor (assignedValue)
        </xsl:text><xsl:value-of select="$name13"/><xsl:text>CustomTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
        jset (</xsl:text><xsl:value-of select="$name13"/><xsl:text>CustomTextAnimationFactory).basicColor ((jget basicColor))
        Control.Monad.void (Rectangle.setWidth ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo)) (Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name13"/><xsl:text>CustomTextAnimationFactory))) / scale))))
        Control.Monad.void (Rectangle.setHeight ((jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo)) ((jio (CustomTextAnimationFactory.getHeight </xsl:text><xsl:value-of select="$name13"/><xsl:text>CustomTextAnimationFactory))))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays) (jio (GDAnimationBehaviorBaseFactory.getInstance)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources1_ this scale </xsl:text><xsl:value-of select="$name13"/><xsl:text>CustomTextAnimationFactory))
        jset (this).</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite12 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite12)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite12 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite12)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite13 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bOMB_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite13)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite13 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bOMB_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite13)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bOMB_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bOMB_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite14 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).cOUNT_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite14)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite14 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).cOUNT_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite14)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).cOUNT_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).cOUNT_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 255 255 255)
        jset colorAsInt (assignedValue)
        assignedValue &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jget colorAsInt))
        jset basicColor (assignedValue)
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
        jset (</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory).basicColor ((jget basicColor))
        Control.Monad.void (Rectangle.setWidth ((jget (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo)) (Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory))) / scale))))
        Control.Monad.void (Rectangle.setHeight ((jget (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo)) ((jio (CustomTextAnimationFactory.getHeight </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory))))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays) (jio (GDAnimationBehaviorBaseFactory.getInstance)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources2_ this scale </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory))
        jset (this).</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite15 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bOMBTEXTNUM_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite15)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite15 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite15)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bOMBTEXTNUM_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bOMBTEXTNUM_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name17"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 255 255 255)
        jset colorAsInt (assignedValue)
        assignedValue &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jget colorAsInt))
        jset basicColor (assignedValue)
        </xsl:text><xsl:value-of select="$name17"/><xsl:text>CustomTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
        jset (</xsl:text><xsl:value-of select="$name17"/><xsl:text>CustomTextAnimationFactory).basicColor ((jget basicColor))
        Control.Monad.void (Rectangle.setWidth ((jget (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo)) (Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name17"/><xsl:text>CustomTextAnimationFactory))) / scale))))
        Control.Monad.void (Rectangle.setHeight ((jget (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo)) ((jio (CustomTextAnimationFactory.getHeight </xsl:text><xsl:value-of select="$name17"/><xsl:text>CustomTextAnimationFactory))))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name17"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>RectangleArrayOfArrays) (jio (GDAnimationBehaviorBaseFactory.getInstance)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources3_ this scale </xsl:text><xsl:value-of select="$name17"/><xsl:text>CustomTextAnimationFactory))
        jset (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite16 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bASE_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite16)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite16 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bASE_PROCEDURAL_ANIMATION_NAME))) :: </xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (</xsl:text><xsl:value-of select="$name18"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite16)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bASE_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bASE_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory (assignedValue)
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList)) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList)) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactoryList)) (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory))
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


-- Java anonymous class new GDCustomGameLayerFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources0_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) = do
    pointFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: PointFactory.PointFactory) (PointFactory.getInstance)
    jregisterMethod (jheaderOf anonymous_) "init" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources0_init this scale </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory pointFactory anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources0_init (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (pointFactory :: IORef (PointFactory.PointFactory)) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) (gdObject :: GDObject.GDObject) (scaleX :: Float) (scaleY :: Float) = ( do
                customTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.animationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
                jset (gdObject).width ((Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory))) / scale))))
                jset (gdObject).height (((jio (CustomTextAnimationFactory.getHeight customTextAnimationFactory))))
                rectangle &lt;- (Rectangle.new_3 (jget ((jget pointFactory)).zERO_ZERO) (Prelude.fromInteger (jnumericInteger ((jio (getWidth ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.layerInfo))))))) (Prelude.fromInteger (jnumericInteger ((jio (getHeight ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.layerInfo))))))))
                jpure (rectangle)
 ) :: IO (Rectangle.Rectangle)

-- Java anonymous class new GDCustomGameLayerFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources1_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name13"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) = do
    pointFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: PointFactory.PointFactory) (PointFactory.getInstance)
    jregisterMethod (jheaderOf anonymous_) "init" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources1_init this scale </xsl:text><xsl:value-of select="$name13"/><xsl:text>CustomTextAnimationFactory pointFactory anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources1_init (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name13"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (pointFactory :: IORef (PointFactory.PointFactory)) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) (gdObject :: GDObject.GDObject) (scaleX :: Float) (scaleY :: Float) = ( do
                customTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.animationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
                jset (gdObject).width ((Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name13"/><xsl:text>CustomTextAnimationFactory))) / scale))))
                jset (gdObject).height (((jio (CustomTextAnimationFactory.getHeight customTextAnimationFactory))))
                rectangle &lt;- (Rectangle.new_3 (jget ((jget pointFactory)).zERO_ZERO) (Prelude.fromInteger (jnumericInteger ((jio (getWidth ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.layerInfo))))))) (Prelude.fromInteger (jnumericInteger ((jio (getHeight ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.layerInfo))))))))
                jpure (rectangle)
 ) :: IO (Rectangle.Rectangle)

-- Java anonymous class new GDCustomGameLayerFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources2_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) = do
    pointFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: PointFactory.PointFactory) (PointFactory.getInstance)
    jregisterMethod (jheaderOf anonymous_) "init" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources2_init this scale </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory pointFactory anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources2_init (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (pointFactory :: IORef (PointFactory.PointFactory)) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) (gdObject :: GDObject.GDObject) (scaleX :: Float) (scaleY :: Float) = ( do
                customTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.animationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
                jset (gdObject).width ((Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory))) / scale))))
                jset (gdObject).height (((jio (CustomTextAnimationFactory.getHeight customTextAnimationFactory))))
                rectangle &lt;- (Rectangle.new_3 (jget ((jget pointFactory)).zERO_ZERO) (Prelude.fromInteger (jnumericInteger ((jio (getWidth ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.layerInfo))))))) (Prelude.fromInteger (jnumericInteger ((jio (getHeight ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.layerInfo))))))))
                jpure (rectangle)
 ) :: IO (Rectangle.Rectangle)

-- Java anonymous class new GDCustomGameLayerFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources3_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name17"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) = do
    pointFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: PointFactory.PointFactory) (PointFactory.getInstance)
    jregisterMethod (jheaderOf anonymous_) "init" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources3_init this scale </xsl:text><xsl:value-of select="$name17"/><xsl:text>CustomTextAnimationFactory pointFactory anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources3_init (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name17"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (pointFactory :: IORef (PointFactory.PointFactory)) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) (gdObject :: GDObject.GDObject) (scaleX :: Float) (scaleY :: Float) = ( do
                customTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.animationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
                jset (gdObject).width ((Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name17"/><xsl:text>CustomTextAnimationFactory))) / scale))))
                jset (gdObject).height (((jio (CustomTextAnimationFactory.getHeight customTextAnimationFactory))))
                rectangle &lt;- (Rectangle.new_3 (jget ((jget pointFactory)).zERO_ZERO) (Prelude.fromInteger (jnumericInteger ((jio (getWidth ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.layerInfo))))))) (Prelude.fromInteger (jnumericInteger ((jio (getHeight ((jget (anonymous_).</xsl:text><xsl:value-of select="$name1"/><xsl:text>.layerInfo))))))))
                jpure (rectangle)
 ) :: IO (Rectangle.Rectangle)

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstanceOrCreate, getInstanceOrCreate_super, getInstanceOrCreate_impl, getInstance, getInstance_super, getInstance_impl, instance_, pointFactory, basicColorUtil, smallBasicColorCacheFactory, globals, specialAnimationResources, animationInterfaceFactoryInterfaceFactory, </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory, </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified BaseResourceAnimationInterfaceFactoryInterfaceFactory -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified AnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
import qualified BaseAnimationInterfaceFactoryInterfaceComposite -- org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified RotationAnimationFactory -- org.allbinary.animation.RotationAnimationFactory
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified SliderAnimationInterfaceFactory -- org.allbinary.animation.compound.SliderAnimationInterfaceFactory
import qualified NullAnimationFactory -- org.allbinary.animation.NullAnimationFactory
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified CustomTextAnimationFactory -- org.allbinary.animation.text.CustomTextAnimationFactory
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GDCustomGameLayerFactory -- org.allbinary.game.layer.GDCustomGameLayerFactory
import qualified Group -- org.allbinary.game.identification.Group
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDSingleAnimationBehaviorFactory -- org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
import qualified GDIndividualAnimationBehaviorFactory -- org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
import qualified GDAnimationBehaviorBase -- org.allbinary.game.layer.GDAnimationBehaviorBase
import qualified GDAnimationBehaviorBaseFactory -- org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing
import qualified GDRectOnlyPrimitiveDrawing -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
import qualified GDPrimitiveDrawingLinesOnly -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
import qualified GDPrimitiveDrawingLinesOnlyAnimationFactory -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
import qualified GDPrimitiveDrawingAnimationFactory -- org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
import qualified GDRectOnlyPrimitiveDrawingAnimationFactory -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
import qualified GDSoftJoystickAnimationBehaviorBaseFactory -- org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
import qualified GDSliderAnimationBehaviorFactory -- org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
import qualified GDTextInputAnimationBehaviorFactory -- org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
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
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified GDRotationBehaviorFactory -- org.allbinary.game.layer.GDRotationBehaviorFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified NullGDGameLayerFactory -- org.allbinary.game.layer.NullGDGameLayerFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , pointFactory :: IORef (PointFactory.PointFactory)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , specialAnimationResources :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
    , animationInterfaceFactoryInterfaceFactory :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray :: IORef (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo :: IORef (Rectangle.Rectangle)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays :: IORef (JavaArray (JavaArray (Rectangle.Rectangle)))
    , </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    , </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory :: IORef (GDGameLayerFactory.GDGameLayerFactory)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.pointFactory

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.globals

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)) =&gt; JavaFieldOf.JFieldOf "specialAnimationResources" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.specialAnimationResources

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)) =&gt; JavaFieldOf.JFieldOf "animationInterfaceFactoryInterfaceFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.animationInterfaceFactoryInterfaceFactory

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray

instance (a ~ (JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray

instance (a ~ (Rectangle.Rectangle)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo

instance (a ~ (JavaArray (JavaArray (Rectangle.Rectangle)))) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory

instance (a ~ (GDGameLayerFactory.GDGameLayerFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    pointFactory &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    specialAnimationResources &lt;- newIORef javaNull
    animationInterfaceFactoryInterfaceFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources header_ base pointFactory basicColorUtil smallBasicColorCacheFactory globals specialAnimationResources animationInterfaceFactoryInterfaceFactory </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory
    jregisterLevel header_ this
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources -&gt; IO ()
initFields_ this = do
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.specialAnimationResources =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance)
    jset this.animationInterfaceFactoryInterfaceFactory =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new_)
    jset this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    jset this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory ((javaCast NullGDGameLayerFactory.nULL_GD_GAME_LAYER_FACTORY :: GDGameLayerFactory.GDGameLayerFactory))
    pure ()


-- throws Exception
getInstanceOrCreate :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
getInstanceOrCreate = do
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources))


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources)
getInstance = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources))

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        scale &lt;- (GDConfig.getScaleThreed ((jio (GDConfig.getInstance))) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance))).scale))
        Control.Monad.void (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_Method_j1 ((jget (this).animationInterfaceFactoryInterfaceFactory)) 1)
        colorAsInt &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
        basicColor &lt;- newIORef =&lt;&lt; jpure (javaNull)
        size &lt;- jpure (0)
        animationInterfaceFactoryInterfaceComposite1 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bACKGROUND_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite1)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        baseAnimationInterfaceFactoryInterfaceComposite1 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bACKGROUND_PROCEDURAL_ANIMATION_NAME))) :: BaseAnimationInterfaceFactoryInterfaceComposite.BaseAnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray baseAnimationInterfaceFactoryInterfaceComposite1)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bACKGROUND_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).bACKGROUND_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays) (jio (GDRotationBehaviorFactory.getInstance))))
        jset (this).</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite2 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).tITLE_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite2)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        baseAnimationInterfaceFactoryInterfaceComposite2 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).tITLE_PROCEDURAL_ANIMATION_NAME))) :: BaseAnimationInterfaceFactoryInterfaceComposite.BaseAnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray baseAnimationInterfaceFactoryInterfaceComposite2)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).tITLE_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).tITLE_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 178 0 0)
        jset colorAsInt (assignedValue)
        assignedValue &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jget colorAsInt))
        jset basicColor (assignedValue)
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
        jset (</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory).basicColor ((jget basicColor))
        Control.Monad.void (Rectangle.setWidth ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo)) (Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory))) / scale))))
        Control.Monad.void (Rectangle.setHeight ((jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo)) ((jio (CustomTextAnimationFactory.getHeight </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory))))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays) (jio (GDAnimationBehaviorBaseFactory.getInstance)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources0_ this scale </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory))
        jset (this).</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite3 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite3)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        baseAnimationInterfaceFactoryInterfaceComposite3 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1_PROCEDURAL_ANIMATION_NAME))) :: BaseAnimationInterfaceFactoryInterfaceComposite.BaseAnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray baseAnimationInterfaceFactoryInterfaceComposite3)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 250 251 133)
        jset colorAsInt (assignedValue)
        assignedValue &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jget colorAsInt))
        jset basicColor (assignedValue)
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
        jset (</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory).basicColor ((jget basicColor))
        Control.Monad.void (Rectangle.setWidth ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo)) (Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory))) / scale))))
        Control.Monad.void (Rectangle.setHeight ((jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo)) ((jio (CustomTextAnimationFactory.getHeight </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory))))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays) (jio (GDAnimationBehaviorBaseFactory.getInstance)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources1_ this scale </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory))
        jset (this).</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite4 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION2_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite4)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        baseAnimationInterfaceFactoryInterfaceComposite4 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION2_PROCEDURAL_ANIMATION_NAME))) :: BaseAnimationInterfaceFactoryInterfaceComposite.BaseAnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray baseAnimationInterfaceFactoryInterfaceComposite4)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION2_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION2_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 145 218 76)
        jset colorAsInt (assignedValue)
        assignedValue &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jget colorAsInt))
        jset basicColor (assignedValue)
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
        jset (</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory).basicColor ((jget basicColor))
        Control.Monad.void (Rectangle.setWidth ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo)) (Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory))) / scale))))
        Control.Monad.void (Rectangle.setHeight ((jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo)) ((jio (CustomTextAnimationFactory.getHeight </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory))))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays) (jio (GDAnimationBehaviorBaseFactory.getInstance)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources2_ this scale </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory))
        jset (this).</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory (assignedValue)
        animationInterfaceFactoryInterfaceComposite5 &lt;- jpure ((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1B_ANIMATION_NAME))) :: AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray ((javaCast (jio (AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray animationInterfaceFactoryInterfaceComposite5)) :: JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)))
        baseAnimationInterfaceFactoryInterfaceComposite5 &lt;- jpure (((javaCast (jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1B_PROCEDURAL_ANIMATION_NAME))) :: BaseAnimationInterfaceFactoryInterfaceComposite.BaseAnimationInterfaceFactoryInterfaceComposite)))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray ((javaCast (jio (BaseAnimationInterfaceFactoryInterfaceComposite.getBasicAnimationInterfaceFactoryInterfaceArray baseAnimationInterfaceFactoryInterfaceComposite5)) :: JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface)))
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangle ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1B_RECTANGLE_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo (assignedValue)
        assignedValue &lt;- (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays ((jget (this).animationInterfaceFactoryInterfaceFactory)) (jget ((jget (this).specialAnimationResources)).iNSTRUCTION1B_ANIMATION_NAME))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays (assignedValue)
        </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        assignedValue &lt;- (BasicColorUtil.getARGB ((jget (this).basicColorUtil)) 255 250 251 133)
        jset colorAsInt (assignedValue)
        assignedValue &lt;- (SmallBasicColorCacheFactory.getAndOrCreate ((jget (this).smallBasicColorCacheFactory)) (jget colorAsInt))
        jset basicColor (assignedValue)
        </xsl:text><xsl:value-of select="$name7"/><xsl:text>CustomTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
        jset (</xsl:text><xsl:value-of select="$name7"/><xsl:text>CustomTextAnimationFactory).basicColor ((jget basicColor))
        Control.Monad.void (Rectangle.setWidth ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo)) (Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name7"/><xsl:text>CustomTextAnimationFactory))) / scale))))
        Control.Monad.void (Rectangle.setHeight ((jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo)) ((jio (CustomTextAnimationFactory.getHeight </xsl:text><xsl:value-of select="$name7"/><xsl:text>CustomTextAnimationFactory))))
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: GDGameLayerFactory.GDGameLayerFactory) (GDCustomGameLayerFactory.new_10 (javaCast (jio (NullAnimationFactory.getFactoryInstance))) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList) (jarrayFromList [(jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface)]) </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList (jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo) (jget (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays) (jio (GDAnimationBehaviorBaseFactory.getInstance)) &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources3_ this scale </xsl:text><xsl:value-of select="$name7"/><xsl:text>CustomTextAnimationFactory))
        jset (this).</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory (assignedValue)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


-- Java anonymous class new GDCustomGameLayerFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources0_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) = do
    pointFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: PointFactory.PointFactory) (PointFactory.getInstance)
    jregisterMethod (jheaderOf anonymous_) "init" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources0_init this scale </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory pointFactory anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources0_init (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (pointFactory :: IORef (PointFactory.PointFactory)) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) (gdObject :: GDObject.GDObject) (scaleX :: Float) (scaleY :: Float) = ( do
                customTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (anonymous_).base.animationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
                jset (gdObject).width ((Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory))) / scale))))
                jset (gdObject).height (((jio (CustomTextAnimationFactory.getHeight customTextAnimationFactory))))
                rectangle &lt;- (Rectangle.new_3 (jget ((jget pointFactory)).zERO_ZERO) (Prelude.fromInteger (jnumericInteger ((jio (getWidth ((jget (anonymous_).base.layerInfo))))))) (Prelude.fromInteger (jnumericInteger ((jio (getHeight ((jget (anonymous_).base.layerInfo))))))))
                jpure (rectangle)
 ) :: IO (Rectangle.Rectangle)

-- Java anonymous class new GDCustomGameLayerFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources1_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) = do
    pointFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: PointFactory.PointFactory) (PointFactory.getInstance)
    jregisterMethod (jheaderOf anonymous_) "init" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources1_init this scale </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory pointFactory anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources1_init (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (pointFactory :: IORef (PointFactory.PointFactory)) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) (gdObject :: GDObject.GDObject) (scaleX :: Float) (scaleY :: Float) = ( do
                customTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (anonymous_).base.animationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
                jset (gdObject).width ((Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory))) / scale))))
                jset (gdObject).height (((jio (CustomTextAnimationFactory.getHeight customTextAnimationFactory))))
                rectangle &lt;- (Rectangle.new_3 (jget ((jget pointFactory)).zERO_ZERO) (Prelude.fromInteger (jnumericInteger ((jio (getWidth ((jget (anonymous_).base.layerInfo))))))) (Prelude.fromInteger (jnumericInteger ((jio (getHeight ((jget (anonymous_).base.layerInfo))))))))
                jpure (rectangle)
 ) :: IO (Rectangle.Rectangle)

-- Java anonymous class new GDCustomGameLayerFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources2_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) = do
    pointFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: PointFactory.PointFactory) (PointFactory.getInstance)
    jregisterMethod (jheaderOf anonymous_) "init" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources2_init this scale </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory pointFactory anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources2_init (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (pointFactory :: IORef (PointFactory.PointFactory)) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) (gdObject :: GDObject.GDObject) (scaleX :: Float) (scaleY :: Float) = ( do
                customTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (anonymous_).base.animationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
                jset (gdObject).width ((Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory))) / scale))))
                jset (gdObject).height (((jio (CustomTextAnimationFactory.getHeight customTextAnimationFactory))))
                rectangle &lt;- (Rectangle.new_3 (jget ((jget pointFactory)).zERO_ZERO) (Prelude.fromInteger (jnumericInteger ((jio (getWidth ((jget (anonymous_).base.layerInfo))))))) (Prelude.fromInteger (jnumericInteger ((jio (getHeight ((jget (anonymous_).base.layerInfo))))))))
                jpure (rectangle)
 ) :: IO (Rectangle.Rectangle)

-- Java anonymous class new GDCustomGameLayerFactory() {...}
anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources3_ (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name7"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) = do
    pointFactory &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: PointFactory.PointFactory) (PointFactory.getInstance)
    jregisterMethod (jheaderOf anonymous_) "init" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources3_init this scale </xsl:text><xsl:value-of select="$name7"/><xsl:text>CustomTextAnimationFactory pointFactory anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources3_init (this :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources) (scale :: Float) (</xsl:text><xsl:value-of select="$name7"/><xsl:text>CustomTextAnimationFactory :: CustomTextAnimationFactory.CustomTextAnimationFactory) (pointFactory :: IORef (PointFactory.PointFactory)) (anonymous_ :: GDCustomGameLayerFactory.GDCustomGameLayerFactory) (gdObject :: GDObject.GDObject) (scaleX :: Float) (scaleY :: Float) = ( do
                customTextAnimationFactory &lt;- jpure ((javaCast (jindex ((jget (anonymous_).base.animationInterfaceFactoryInterfaceArray)) (0)) :: CustomTextAnimationFactory.CustomTextAnimationFactory))
                jset (gdObject).width ((Prelude.truncate (((Prelude.fromIntegral (jio (CustomTextAnimationFactory.getWidth </xsl:text><xsl:value-of select="$name7"/><xsl:text>CustomTextAnimationFactory))) / scale))))
                jset (gdObject).height (((jio (CustomTextAnimationFactory.getHeight customTextAnimationFactory))))
                rectangle &lt;- (Rectangle.new_3 (jget ((jget pointFactory)).zERO_ZERO) (Prelude.fromInteger (jnumericInteger ((jio (getWidth ((jget (anonymous_).base.layerInfo))))))) (Prelude.fromInteger (jnumericInteger ((jio (getHeight ((jget (anonymous_).base.layerInfo))))))))
                jpure (rectangle)
 ) :: IO (Rectangle.Rectangle)

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="concat(translate(substring($scene/objects[16]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[16]/name,2))"/>
<xsl:variable name="name2" select="concat(translate(substring($scene/objectsGroups[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objectsGroups[1]/name,2))"/>
<xsl:variable name="name3" select="concat(translate(substring($scene/objects[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[1]/name,2))"/>
<xsl:variable name="name4" select="concat(translate(substring($scene/objects[2]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[2]/name,2))"/>
<xsl:variable name="name5" select="concat(translate(substring($scene/objects[3]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[3]/name,2))"/>
<xsl:variable name="name6" select="concat(translate(substring($scene/objects[4]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[4]/name,2))"/>
<xsl:variable name="name7" select="concat(translate(substring($scene/objects[5]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[5]/name,2))"/>
<xsl:variable name="name8" select="concat(translate(substring($scene/objects[6]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[6]/name,2))"/>
<xsl:variable name="name9" select="concat(translate(substring($scene/objects[7]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[7]/name,2))"/>
<xsl:variable name="name10" select="concat(translate(substring($scene/objects[8]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[8]/name,2))"/>
<xsl:variable name="name11" select="concat(translate(substring($scene/objects[9]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[9]/name,2))"/>
<xsl:variable name="name12" select="concat(translate(substring($scene/objects[10]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[10]/name,2))"/>
<xsl:variable name="name13" select="concat(translate(substring($scene/objects[11]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[11]/name,2))"/>
<xsl:variable name="name14" select="concat(translate(substring($scene/objects[12]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[12]/name,2))"/>
<xsl:variable name="name15" select="concat(translate(substring($scene/objects[13]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[13]/name,2))"/>
<xsl:variable name="name16" select="concat(translate(substring($scene/objects[14]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[14]/name,2))"/>
<xsl:variable name="name17" select="concat(translate(substring($scene/objects[15]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[15]/name,2))"/>
<xsl:variable name="name18" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
