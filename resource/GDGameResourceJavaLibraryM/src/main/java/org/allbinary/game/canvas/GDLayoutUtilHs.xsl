<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil where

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
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
    { header_ :: JavaHeader
    , scale :: IORef (Float)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil"

instance JavaEquals GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil"

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil a where
    jfieldOf object = object.scale

instance_ :: GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
newRecord_ = do
    header_ &lt;- newJavaHeader
    scale &lt;- newIORef 0.0
    let this = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil header_ scale
    jregisterLevel header_ this
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil -&gt; IO ()
initFields_ this = do
    jset this.scale =&lt;&lt; (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>) (</xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>) (</xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>))
    pure ()


getInstance :: IO (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil)
getInstance = do
        jpure (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.instance_)

new_ :: IO GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil -&gt; IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
