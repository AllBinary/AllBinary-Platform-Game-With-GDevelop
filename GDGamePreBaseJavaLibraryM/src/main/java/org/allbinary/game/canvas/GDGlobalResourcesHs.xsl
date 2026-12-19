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
module GDGlobalSpecialAnimationResources (module GDGlobalSpecialAnimationResources, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_)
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
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig

default (Int, Int64, Double)

data GDGlobalSpecialAnimationResources = GDGlobalSpecialAnimationResources
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    }

instance JavaNull GDGlobalSpecialAnimationResources where
    javaNull = javaNullRecord "GDGlobalSpecialAnimationResources"

instance JavaEquals GDGlobalSpecialAnimationResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGlobalSpecialAnimationResources where
    (==) = jrecordEquals

instance JavaObjectClass GDGlobalSpecialAnimationResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGlobalSpecialAnimationResources"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GDGlobalSpecialAnimationResources a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: IORef (GDGlobalSpecialAnimationResources)
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_) &gt;&gt;= newIORef)

newRecord_ :: IO GDGlobalSpecialAnimationResources
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    let this = GDGlobalSpecialAnimationResources header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: GDGlobalSpecialAnimationResources -&gt; IO ()
initFields_ this = do
    pure ()


getInstance :: IO (GDGlobalSpecialAnimationResources)
getInstance = do
        jpure ((jget GDGlobalSpecialAnimationResources.instance_))

new_ :: IO GDGlobalSpecialAnimationResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGlobalSpecialAnimationResources -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
