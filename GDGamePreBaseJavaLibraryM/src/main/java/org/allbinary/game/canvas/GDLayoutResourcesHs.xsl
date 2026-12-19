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
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name9"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, iNVADER1_IMAGE_ARRAY_NAME, iNVADER1_ANIMATION_NAME, iNVADER1_PROCEDURAL_ANIMATION_NAME, iNVADER1_RECTANGLE_NAME, iNVADER2_IMAGE_ARRAY_NAME, iNVADER2_ANIMATION_NAME, iNVADER2_PROCEDURAL_ANIMATION_NAME, iNVADER2_RECTANGLE_NAME, iNVADER3_IMAGE_ARRAY_NAME, iNVADER3_ANIMATION_NAME, iNVADER3_PROCEDURAL_ANIMATION_NAME, iNVADER3_RECTANGLE_NAME, sHIP_IMAGE_ARRAY_NAME, sHIP_ANIMATION_NAME, sHIP_PROCEDURAL_ANIMATION_NAME, sHIP_RECTANGLE_NAME, bACKGROUND_IMAGE_ARRAY_NAME, bACKGROUND_ANIMATION_NAME, bACKGROUND_PROCEDURAL_ANIMATION_NAME, bACKGROUND_RECTANGLE_NAME, bULLET_IMAGE_ARRAY_NAME, bULLET_ANIMATION_NAME, bULLET_PROCEDURAL_ANIMATION_NAME, bULLET_RECTANGLE_NAME, lEFT_IMAGE_ARRAY_NAME, lEFT_ANIMATION_NAME, lEFT_PROCEDURAL_ANIMATION_NAME, lEFT_RECTANGLE_NAME, rIGHT_IMAGE_ARRAY_NAME, rIGHT_ANIMATION_NAME, rIGHT_PROCEDURAL_ANIMATION_NAME, rIGHT_RECTANGLE_NAME, fIRE_IMAGE_ARRAY_NAME, fIRE_ANIMATION_NAME, fIRE_PROCEDURAL_ANIMATION_NAME, fIRE_RECTANGLE_NAME, sCORETEXT_IMAGE_ARRAY_NAME, sCORETEXT_ANIMATION_NAME, sCORETEXT_PROCEDURAL_ANIMATION_NAME, sCORETEXT_RECTANGLE_NAME, sCORENUM_IMAGE_ARRAY_NAME, sCORENUM_ANIMATION_NAME, sCORENUM_PROCEDURAL_ANIMATION_NAME, sCORENUM_RECTANGLE_NAME, </xsl:text><xsl:value-of select="$name10"/><xsl:text>_IMAGE_ARRAY_NAME, </xsl:text><xsl:value-of select="$name10"/><xsl:text>_ANIMATION_NAME, </xsl:text><xsl:value-of select="$name10"/><xsl:text>_PROCEDURAL_ANIMATION_NAME, </xsl:text><xsl:value-of select="$name10"/><xsl:text>_RECTANGLE_NAME, bOMB_IMAGE_ARRAY_NAME, bOMB_ANIMATION_NAME, bOMB_PROCEDURAL_ANIMATION_NAME, bOMB_RECTANGLE_NAME, cOUNT_IMAGE_ARRAY_NAME, cOUNT_ANIMATION_NAME, cOUNT_PROCEDURAL_ANIMATION_NAME, cOUNT_RECTANGLE_NAME, bOMBTEXTNUM_IMAGE_ARRAY_NAME, bOMBTEXTNUM_ANIMATION_NAME, bOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, bOMBTEXTNUM_RECTANGLE_NAME, bASE_IMAGE_ARRAY_NAME, bASE_ANIMATION_NAME, bASE_PROCEDURAL_ANIMATION_NAME, bASE_RECTANGLE_NAME)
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
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name9"/><xsl:text> :: SpecialAnimation.SpecialAnimation
    , iNVADER1_IMAGE_ARRAY_NAME :: IORef (String)
    , iNVADER1_ANIMATION_NAME :: IORef (String)
    , iNVADER1_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , iNVADER1_RECTANGLE_NAME :: IORef (String)
    , iNVADER2_IMAGE_ARRAY_NAME :: IORef (String)
    , iNVADER2_ANIMATION_NAME :: IORef (String)
    , iNVADER2_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , iNVADER2_RECTANGLE_NAME :: IORef (String)
    , iNVADER3_IMAGE_ARRAY_NAME :: IORef (String)
    , iNVADER3_ANIMATION_NAME :: IORef (String)
    , iNVADER3_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , iNVADER3_RECTANGLE_NAME :: IORef (String)
    , sHIP_IMAGE_ARRAY_NAME :: IORef (String)
    , sHIP_ANIMATION_NAME :: IORef (String)
    , sHIP_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , sHIP_RECTANGLE_NAME :: IORef (String)
    , bACKGROUND_IMAGE_ARRAY_NAME :: IORef (String)
    , bACKGROUND_ANIMATION_NAME :: IORef (String)
    , bACKGROUND_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , bACKGROUND_RECTANGLE_NAME :: IORef (String)
    , bULLET_IMAGE_ARRAY_NAME :: IORef (String)
    , bULLET_ANIMATION_NAME :: IORef (String)
    , bULLET_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , bULLET_RECTANGLE_NAME :: IORef (String)
    , lEFT_IMAGE_ARRAY_NAME :: IORef (String)
    , lEFT_ANIMATION_NAME :: IORef (String)
    , lEFT_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , lEFT_RECTANGLE_NAME :: IORef (String)
    , rIGHT_IMAGE_ARRAY_NAME :: IORef (String)
    , rIGHT_ANIMATION_NAME :: IORef (String)
    , rIGHT_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , rIGHT_RECTANGLE_NAME :: IORef (String)
    , fIRE_IMAGE_ARRAY_NAME :: IORef (String)
    , fIRE_ANIMATION_NAME :: IORef (String)
    , fIRE_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , fIRE_RECTANGLE_NAME :: IORef (String)
    , sCORETEXT_IMAGE_ARRAY_NAME :: IORef (String)
    , sCORETEXT_ANIMATION_NAME :: IORef (String)
    , sCORETEXT_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , sCORETEXT_RECTANGLE_NAME :: IORef (String)
    , sCORENUM_IMAGE_ARRAY_NAME :: IORef (String)
    , sCORENUM_ANIMATION_NAME :: IORef (String)
    , sCORENUM_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , sCORENUM_RECTANGLE_NAME :: IORef (String)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>_IMAGE_ARRAY_NAME :: IORef (String)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>_ANIMATION_NAME :: IORef (String)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , </xsl:text><xsl:value-of select="$name10"/><xsl:text>_RECTANGLE_NAME :: IORef (String)
    , bOMB_IMAGE_ARRAY_NAME :: IORef (String)
    , bOMB_ANIMATION_NAME :: IORef (String)
    , bOMB_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , bOMB_RECTANGLE_NAME :: IORef (String)
    , cOUNT_IMAGE_ARRAY_NAME :: IORef (String)
    , cOUNT_ANIMATION_NAME :: IORef (String)
    , cOUNT_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , cOUNT_RECTANGLE_NAME :: IORef (String)
    , bOMBTEXTNUM_IMAGE_ARRAY_NAME :: IORef (String)
    , bOMBTEXTNUM_ANIMATION_NAME :: IORef (String)
    , bOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , bOMBTEXTNUM_RECTANGLE_NAME :: IORef (String)
    , bASE_IMAGE_ARRAY_NAME :: IORef (String)
    , bASE_ANIMATION_NAME :: IORef (String)
    , bASE_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , bASE_RECTANGLE_NAME :: IORef (String)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name9"/><xsl:text>

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER1_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER1_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER1_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER1_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER1_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER1_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER1_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER1_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER2_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER2_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER2_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER2_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER2_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER2_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER2_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER2_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER3_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER3_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER3_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER3_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER3_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER3_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNVADER3_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNVADER3_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sHIP_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sHIP_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sHIP_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sHIP_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sHIP_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sHIP_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sHIP_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sHIP_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bACKGROUND_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bACKGROUND_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bACKGROUND_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bACKGROUND_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bULLET_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bULLET_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bULLET_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bULLET_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bULLET_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bULLET_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bULLET_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bULLET_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "lEFT_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.lEFT_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "lEFT_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.lEFT_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "lEFT_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.lEFT_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "lEFT_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.lEFT_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "rIGHT_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.rIGHT_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "rIGHT_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.rIGHT_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "rIGHT_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.rIGHT_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "rIGHT_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.rIGHT_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "fIRE_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.fIRE_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "fIRE_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.fIRE_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "fIRE_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.fIRE_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "fIRE_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.fIRE_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORETEXT_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sCORETEXT_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORETEXT_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sCORETEXT_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORETEXT_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sCORETEXT_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORETEXT_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sCORETEXT_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORENUM_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sCORENUM_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORENUM_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sCORENUM_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORENUM_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sCORENUM_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sCORENUM_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.sCORENUM_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name10"/><xsl:text>_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMB_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bOMB_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMB_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bOMB_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMB_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bOMB_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMB_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bOMB_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "cOUNT_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.cOUNT_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "cOUNT_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.cOUNT_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "cOUNT_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.cOUNT_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "cOUNT_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.cOUNT_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMBTEXTNUM_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bOMBTEXTNUM_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMBTEXTNUM_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bOMBTEXTNUM_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bOMBTEXTNUM_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bOMBTEXTNUM_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bASE_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bASE_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bASE_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bASE_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bASE_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bASE_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bASE_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bASE_RECTANGLE_NAME

instance_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
newRecord_ = do
    </xsl:text><xsl:value-of select="$name9"/><xsl:text> &lt;- SpecialAnimation.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name9"/><xsl:text>.header_
    iNVADER1_IMAGE_ARRAY_NAME &lt;- newIORef ""
    iNVADER1_ANIMATION_NAME &lt;- newIORef ""
    iNVADER1_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    iNVADER1_RECTANGLE_NAME &lt;- newIORef ""
    iNVADER2_IMAGE_ARRAY_NAME &lt;- newIORef ""
    iNVADER2_ANIMATION_NAME &lt;- newIORef ""
    iNVADER2_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    iNVADER2_RECTANGLE_NAME &lt;- newIORef ""
    iNVADER3_IMAGE_ARRAY_NAME &lt;- newIORef ""
    iNVADER3_ANIMATION_NAME &lt;- newIORef ""
    iNVADER3_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    iNVADER3_RECTANGLE_NAME &lt;- newIORef ""
    sHIP_IMAGE_ARRAY_NAME &lt;- newIORef ""
    sHIP_ANIMATION_NAME &lt;- newIORef ""
    sHIP_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    sHIP_RECTANGLE_NAME &lt;- newIORef ""
    bACKGROUND_IMAGE_ARRAY_NAME &lt;- newIORef ""
    bACKGROUND_ANIMATION_NAME &lt;- newIORef ""
    bACKGROUND_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    bACKGROUND_RECTANGLE_NAME &lt;- newIORef ""
    bULLET_IMAGE_ARRAY_NAME &lt;- newIORef ""
    bULLET_ANIMATION_NAME &lt;- newIORef ""
    bULLET_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    bULLET_RECTANGLE_NAME &lt;- newIORef ""
    lEFT_IMAGE_ARRAY_NAME &lt;- newIORef ""
    lEFT_ANIMATION_NAME &lt;- newIORef ""
    lEFT_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    lEFT_RECTANGLE_NAME &lt;- newIORef ""
    rIGHT_IMAGE_ARRAY_NAME &lt;- newIORef ""
    rIGHT_ANIMATION_NAME &lt;- newIORef ""
    rIGHT_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    rIGHT_RECTANGLE_NAME &lt;- newIORef ""
    fIRE_IMAGE_ARRAY_NAME &lt;- newIORef ""
    fIRE_ANIMATION_NAME &lt;- newIORef ""
    fIRE_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    fIRE_RECTANGLE_NAME &lt;- newIORef ""
    sCORETEXT_IMAGE_ARRAY_NAME &lt;- newIORef ""
    sCORETEXT_ANIMATION_NAME &lt;- newIORef ""
    sCORETEXT_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    sCORETEXT_RECTANGLE_NAME &lt;- newIORef ""
    sCORENUM_IMAGE_ARRAY_NAME &lt;- newIORef ""
    sCORENUM_ANIMATION_NAME &lt;- newIORef ""
    sCORENUM_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    sCORENUM_RECTANGLE_NAME &lt;- newIORef ""
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>_IMAGE_ARRAY_NAME &lt;- newIORef ""
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>_ANIMATION_NAME &lt;- newIORef ""
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>_RECTANGLE_NAME &lt;- newIORef ""
    bOMB_IMAGE_ARRAY_NAME &lt;- newIORef ""
    bOMB_ANIMATION_NAME &lt;- newIORef ""
    bOMB_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    bOMB_RECTANGLE_NAME &lt;- newIORef ""
    cOUNT_IMAGE_ARRAY_NAME &lt;- newIORef ""
    cOUNT_ANIMATION_NAME &lt;- newIORef ""
    cOUNT_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    cOUNT_RECTANGLE_NAME &lt;- newIORef ""
    bOMBTEXTNUM_IMAGE_ARRAY_NAME &lt;- newIORef ""
    bOMBTEXTNUM_ANIMATION_NAME &lt;- newIORef ""
    bOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    bOMBTEXTNUM_RECTANGLE_NAME &lt;- newIORef ""
    bASE_IMAGE_ARRAY_NAME &lt;- newIORef ""
    bASE_ANIMATION_NAME &lt;- newIORef ""
    bASE_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    bASE_RECTANGLE_NAME &lt;- newIORef ""
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources header_ </xsl:text><xsl:value-of select="$name9"/><xsl:text> iNVADER1_IMAGE_ARRAY_NAME iNVADER1_ANIMATION_NAME iNVADER1_PROCEDURAL_ANIMATION_NAME iNVADER1_RECTANGLE_NAME iNVADER2_IMAGE_ARRAY_NAME iNVADER2_ANIMATION_NAME iNVADER2_PROCEDURAL_ANIMATION_NAME iNVADER2_RECTANGLE_NAME iNVADER3_IMAGE_ARRAY_NAME iNVADER3_ANIMATION_NAME iNVADER3_PROCEDURAL_ANIMATION_NAME iNVADER3_RECTANGLE_NAME sHIP_IMAGE_ARRAY_NAME sHIP_ANIMATION_NAME sHIP_PROCEDURAL_ANIMATION_NAME sHIP_RECTANGLE_NAME bACKGROUND_IMAGE_ARRAY_NAME bACKGROUND_ANIMATION_NAME bACKGROUND_PROCEDURAL_ANIMATION_NAME bACKGROUND_RECTANGLE_NAME bULLET_IMAGE_ARRAY_NAME bULLET_ANIMATION_NAME bULLET_PROCEDURAL_ANIMATION_NAME bULLET_RECTANGLE_NAME lEFT_IMAGE_ARRAY_NAME lEFT_ANIMATION_NAME lEFT_PROCEDURAL_ANIMATION_NAME lEFT_RECTANGLE_NAME rIGHT_IMAGE_ARRAY_NAME rIGHT_ANIMATION_NAME rIGHT_PROCEDURAL_ANIMATION_NAME rIGHT_RECTANGLE_NAME fIRE_IMAGE_ARRAY_NAME fIRE_ANIMATION_NAME fIRE_PROCEDURAL_ANIMATION_NAME fIRE_RECTANGLE_NAME sCORETEXT_IMAGE_ARRAY_NAME sCORETEXT_ANIMATION_NAME sCORETEXT_PROCEDURAL_ANIMATION_NAME sCORETEXT_RECTANGLE_NAME sCORENUM_IMAGE_ARRAY_NAME sCORENUM_ANIMATION_NAME sCORENUM_PROCEDURAL_ANIMATION_NAME sCORENUM_RECTANGLE_NAME </xsl:text><xsl:value-of select="$name10"/><xsl:text>_IMAGE_ARRAY_NAME </xsl:text><xsl:value-of select="$name10"/><xsl:text>_ANIMATION_NAME </xsl:text><xsl:value-of select="$name10"/><xsl:text>_PROCEDURAL_ANIMATION_NAME </xsl:text><xsl:value-of select="$name10"/><xsl:text>_RECTANGLE_NAME bOMB_IMAGE_ARRAY_NAME bOMB_ANIMATION_NAME bOMB_PROCEDURAL_ANIMATION_NAME bOMB_RECTANGLE_NAME cOUNT_IMAGE_ARRAY_NAME cOUNT_ANIMATION_NAME cOUNT_PROCEDURAL_ANIMATION_NAME cOUNT_RECTANGLE_NAME bOMBTEXTNUM_IMAGE_ARRAY_NAME bOMBTEXTNUM_ANIMATION_NAME bOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME bOMBTEXTNUM_RECTANGLE_NAME bASE_IMAGE_ARRAY_NAME bASE_ANIMATION_NAME bASE_PROCEDURAL_ANIMATION_NAME bASE_RECTANGLE_NAME
    jregisterLevel header_ this
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -&gt; IO ()
initFields_ this = do
    jset this.iNVADER1_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array")
    jset this.iNVADER1_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation")
    jset this.iNVADER1_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation")
    jset this.iNVADER1_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle")
    jset this.iNVADER2_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array")
    jset this.iNVADER2_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation")
    jset this.iNVADER2_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation")
    jset this.iNVADER2_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle")
    jset this.iNVADER3_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_image_array")
    jset this.iNVADER3_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_animation")
    jset this.iNVADER3_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_procedural_animation")
    jset this.iNVADER3_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_rectangle")
    jset this.sHIP_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array")
    jset this.sHIP_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation")
    jset this.sHIP_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation")
    jset this.sHIP_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle")
    jset this.bACKGROUND_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array")
    jset this.bACKGROUND_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation")
    jset this.bACKGROUND_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation")
    jset this.bACKGROUND_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle")
    jset this.bULLET_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name14"/><xsl:text>_image_array")
    jset this.bULLET_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name14"/><xsl:text>_animation")
    jset this.bULLET_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name14"/><xsl:text>_procedural_animation")
    jset this.bULLET_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name14"/><xsl:text>_rectangle")
    jset this.lEFT_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name1"/><xsl:text>_image_array")
    jset this.lEFT_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name1"/><xsl:text>_animation")
    jset this.lEFT_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name1"/><xsl:text>_procedural_animation")
    jset this.lEFT_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name1"/><xsl:text>_rectangle")
    jset this.rIGHT_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name2"/><xsl:text>_image_array")
    jset this.rIGHT_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name2"/><xsl:text>_animation")
    jset this.rIGHT_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name2"/><xsl:text>_procedural_animation")
    jset this.rIGHT_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name2"/><xsl:text>_rectangle")
    jset this.fIRE_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name3"/><xsl:text>_image_array")
    jset this.fIRE_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name3"/><xsl:text>_animation")
    jset this.fIRE_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name3"/><xsl:text>_procedural_animation")
    jset this.fIRE_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name3"/><xsl:text>_rectangle")
    jset this.sCORETEXT_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name6"/><xsl:text>_image_array")
    jset this.sCORETEXT_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name6"/><xsl:text>_animation")
    jset this.sCORETEXT_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name6"/><xsl:text>_procedural_animation")
    jset this.sCORETEXT_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name6"/><xsl:text>_rectangle")
    jset this.sCORENUM_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name5"/><xsl:text>_image_array")
    jset this.sCORENUM_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name5"/><xsl:text>_animation")
    jset this.sCORENUM_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name5"/><xsl:text>_procedural_animation")
    jset this.sCORENUM_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name5"/><xsl:text>_rectangle")
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name15"/><xsl:text>_image_array")
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name15"/><xsl:text>_animation")
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name15"/><xsl:text>_procedural_animation")
    jset this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name15"/><xsl:text>_rectangle")
    jset this.bOMB_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name16"/><xsl:text>_image_array")
    jset this.bOMB_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name16"/><xsl:text>_animation")
    jset this.bOMB_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name16"/><xsl:text>_procedural_animation")
    jset this.bOMB_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name16"/><xsl:text>_rectangle")
    jset this.cOUNT_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name4"/><xsl:text>_image_array")
    jset this.cOUNT_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name4"/><xsl:text>_animation")
    jset this.cOUNT_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name4"/><xsl:text>_procedural_animation")
    jset this.cOUNT_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name4"/><xsl:text>_rectangle")
    jset this.bOMBTEXTNUM_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name7"/><xsl:text>_image_array")
    jset this.bOMBTEXTNUM_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name7"/><xsl:text>_animation")
    jset this.bOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name7"/><xsl:text>_procedural_animation")
    jset this.bOMBTEXTNUM_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name7"/><xsl:text>_rectangle")
    jset this.bASE_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name17"/><xsl:text>_image_array")
    jset this.bASE_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name17"/><xsl:text>_animation")
    jset this.bASE_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name17"/><xsl:text>_procedural_animation")
    jset this.bASE_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name17"/><xsl:text>_rectangle")
    pure ()


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
getInstance = do
        jpure (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance_)

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.</xsl:text><xsl:value-of select="$name9"/><xsl:text> (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--instancesAsString=,:</xsl:text><xsl:value-of select="$name12"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name13"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, bACKGROUND_IMAGE_ARRAY_NAME, bACKGROUND_ANIMATION_NAME, bACKGROUND_PROCEDURAL_ANIMATION_NAME, bACKGROUND_RECTANGLE_NAME, tITLE_IMAGE_ARRAY_NAME, tITLE_ANIMATION_NAME, tITLE_PROCEDURAL_ANIMATION_NAME, tITLE_RECTANGLE_NAME, iNSTRUCTION1_IMAGE_ARRAY_NAME, iNSTRUCTION1_ANIMATION_NAME, iNSTRUCTION1_PROCEDURAL_ANIMATION_NAME, iNSTRUCTION1_RECTANGLE_NAME, iNSTRUCTION2_IMAGE_ARRAY_NAME, iNSTRUCTION2_ANIMATION_NAME, iNSTRUCTION2_PROCEDURAL_ANIMATION_NAME, iNSTRUCTION2_RECTANGLE_NAME, iNSTRUCTION1B_IMAGE_ARRAY_NAME, iNSTRUCTION1B_ANIMATION_NAME, iNSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, iNSTRUCTION1B_RECTANGLE_NAME)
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
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , bACKGROUND_IMAGE_ARRAY_NAME :: IORef (String)
    , bACKGROUND_ANIMATION_NAME :: IORef (String)
    , bACKGROUND_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , bACKGROUND_RECTANGLE_NAME :: IORef (String)
    , tITLE_IMAGE_ARRAY_NAME :: IORef (String)
    , tITLE_ANIMATION_NAME :: IORef (String)
    , tITLE_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , tITLE_RECTANGLE_NAME :: IORef (String)
    , iNSTRUCTION1_IMAGE_ARRAY_NAME :: IORef (String)
    , iNSTRUCTION1_ANIMATION_NAME :: IORef (String)
    , iNSTRUCTION1_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , iNSTRUCTION1_RECTANGLE_NAME :: IORef (String)
    , iNSTRUCTION2_IMAGE_ARRAY_NAME :: IORef (String)
    , iNSTRUCTION2_ANIMATION_NAME :: IORef (String)
    , iNSTRUCTION2_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , iNSTRUCTION2_RECTANGLE_NAME :: IORef (String)
    , iNSTRUCTION1B_IMAGE_ARRAY_NAME :: IORef (String)
    , iNSTRUCTION1B_ANIMATION_NAME :: IORef (String)
    , iNSTRUCTION1B_PROCEDURAL_ANIMATION_NAME :: IORef (String)
    , iNSTRUCTION1B_RECTANGLE_NAME :: IORef (String)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bACKGROUND_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bACKGROUND_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bACKGROUND_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bACKGROUND_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.bACKGROUND_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "tITLE_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.tITLE_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "tITLE_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.tITLE_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "tITLE_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.tITLE_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "tITLE_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.tITLE_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION1_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION1_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION1_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION1_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION2_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION2_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION2_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION2_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION2_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION2_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION2_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION2_RECTANGLE_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1B_IMAGE_ARRAY_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION1B_IMAGE_ARRAY_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1B_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION1B_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1B_PROCEDURAL_ANIMATION_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION1B_PROCEDURAL_ANIMATION_NAME

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "iNSTRUCTION1B_RECTANGLE_NAME" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources a where
    jfieldOf object = object.iNSTRUCTION1B_RECTANGLE_NAME

instance_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    bACKGROUND_IMAGE_ARRAY_NAME &lt;- newIORef ""
    bACKGROUND_ANIMATION_NAME &lt;- newIORef ""
    bACKGROUND_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    bACKGROUND_RECTANGLE_NAME &lt;- newIORef ""
    tITLE_IMAGE_ARRAY_NAME &lt;- newIORef ""
    tITLE_ANIMATION_NAME &lt;- newIORef ""
    tITLE_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    tITLE_RECTANGLE_NAME &lt;- newIORef ""
    iNSTRUCTION1_IMAGE_ARRAY_NAME &lt;- newIORef ""
    iNSTRUCTION1_ANIMATION_NAME &lt;- newIORef ""
    iNSTRUCTION1_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    iNSTRUCTION1_RECTANGLE_NAME &lt;- newIORef ""
    iNSTRUCTION2_IMAGE_ARRAY_NAME &lt;- newIORef ""
    iNSTRUCTION2_ANIMATION_NAME &lt;- newIORef ""
    iNSTRUCTION2_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    iNSTRUCTION2_RECTANGLE_NAME &lt;- newIORef ""
    iNSTRUCTION1B_IMAGE_ARRAY_NAME &lt;- newIORef ""
    iNSTRUCTION1B_ANIMATION_NAME &lt;- newIORef ""
    iNSTRUCTION1B_PROCEDURAL_ANIMATION_NAME &lt;- newIORef ""
    iNSTRUCTION1B_RECTANGLE_NAME &lt;- newIORef ""
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources header_ base bACKGROUND_IMAGE_ARRAY_NAME bACKGROUND_ANIMATION_NAME bACKGROUND_PROCEDURAL_ANIMATION_NAME bACKGROUND_RECTANGLE_NAME tITLE_IMAGE_ARRAY_NAME tITLE_ANIMATION_NAME tITLE_PROCEDURAL_ANIMATION_NAME tITLE_RECTANGLE_NAME iNSTRUCTION1_IMAGE_ARRAY_NAME iNSTRUCTION1_ANIMATION_NAME iNSTRUCTION1_PROCEDURAL_ANIMATION_NAME iNSTRUCTION1_RECTANGLE_NAME iNSTRUCTION2_IMAGE_ARRAY_NAME iNSTRUCTION2_ANIMATION_NAME iNSTRUCTION2_PROCEDURAL_ANIMATION_NAME iNSTRUCTION2_RECTANGLE_NAME iNSTRUCTION1B_IMAGE_ARRAY_NAME iNSTRUCTION1B_ANIMATION_NAME iNSTRUCTION1B_PROCEDURAL_ANIMATION_NAME iNSTRUCTION1B_RECTANGLE_NAME
    jregisterLevel header_ this
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -&gt; IO ()
initFields_ this = do
    jset this.bACKGROUND_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array")
    jset this.bACKGROUND_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation")
    jset this.bACKGROUND_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation")
    jset this.bACKGROUND_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle")
    jset this.tITLE_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array")
    jset this.tITLE_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation")
    jset this.tITLE_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation")
    jset this.tITLE_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle")
    jset this.iNSTRUCTION1_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_image_array")
    jset this.iNSTRUCTION1_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_animation")
    jset this.iNSTRUCTION1_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_procedural_animation")
    jset this.iNSTRUCTION1_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_rectangle")
    jset this.iNSTRUCTION2_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array")
    jset this.iNSTRUCTION2_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation")
    jset this.iNSTRUCTION2_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation")
    jset this.iNSTRUCTION2_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle")
    jset this.iNSTRUCTION1B_IMAGE_ARRAY_NAME ("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array")
    jset this.iNSTRUCTION1B_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation")
    jset this.iNSTRUCTION1B_PROCEDURAL_ANIMATION_NAME ("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation")
    jset this.iNSTRUCTION1B_RECTANGLE_NAME ("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle")
    pure ()


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources)
getInstance = do
        jpure (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance_)

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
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
<xsl:variable name="name9" select="concat(translate(substring($scene/objects[16]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[16]/name,2))"/>
<xsl:variable name="name10" select="concat(translate(substring($scene/objects[12]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[12]/name,2))"/>
<xsl:variable name="name11" select="$scene/objects[1]/name"/>
<xsl:variable name="name12" select="$scene/objects[2]/name"/>
<xsl:variable name="name13" select="$scene/objects[3]/name"/>
<xsl:variable name="name14" select="$scene/objects[6]/name"/>
<xsl:variable name="name15" select="$scene/objects[12]/name"/>
<xsl:variable name="name16" select="$scene/objects[13]/name"/>
<xsl:variable name="name17" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
