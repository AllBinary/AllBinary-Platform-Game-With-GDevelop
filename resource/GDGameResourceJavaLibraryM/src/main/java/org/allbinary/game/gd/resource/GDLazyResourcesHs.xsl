<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
module GDLazyResources where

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
import qualified GDResources -- same package or java.lang

default (Int, Int64, Double)

data GDLazyResources = GDLazyResources
    { header_ :: JavaHeader
    , gdResources :: IORef (GDResources.GDResources)
    , imageResourceWidthArray :: IORef (JavaArray (Int))
    , imageResourceHeightArray :: IORef (JavaArray (Int))
    , requiredResourcesBeforeLoadingArray :: IORef (JavaArray (String))
    }

instance JavaNull GDLazyResources where
    javaNull = javaNullRecord "GDLazyResources"

instance JavaEquals GDLazyResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDLazyResources where
    (==) = jrecordEquals

instance JavaObjectClass GDLazyResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.gd.resource.GDLazyResources"

instance (a ~ (GDResources.GDResources)) =&gt; JavaFieldOf.JFieldOf "gdResources" GDLazyResources a where
    jfieldOf object = object.gdResources

instance (a ~ (JavaArray (Int))) =&gt; JavaFieldOf.JFieldOf "imageResourceWidthArray" GDLazyResources a where
    jfieldOf object = object.imageResourceWidthArray

instance (a ~ (JavaArray (Int))) =&gt; JavaFieldOf.JFieldOf "imageResourceHeightArray" GDLazyResources a where
    jfieldOf object = object.imageResourceHeightArray

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "requiredResourcesBeforeLoadingArray" GDLazyResources a where
    jfieldOf object = object.requiredResourcesBeforeLoadingArray

instance_ :: GDLazyResources
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDLazyResources
newRecord_ = do
    header_ &lt;- newJavaHeader
    gdResources &lt;- newIORef javaNull
    imageResourceWidthArray &lt;- newIORef javaNull
    imageResourceHeightArray &lt;- newIORef javaNull
    requiredResourcesBeforeLoadingArray &lt;- newIORef javaNull
    let this = GDLazyResources header_ gdResources imageResourceWidthArray imageResourceHeightArray requiredResourcesBeforeLoadingArray
    jregisterLevel header_ this
    pure this

initFields_ :: GDLazyResources -&gt; IO ()
initFields_ this = do
    jset this.gdResources =&lt;&lt; (GDResources.getInstance)
    jset this.imageResourceWidthArray ((jarrayFromList [32</xsl:text><xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>] :: JavaArray Int))
    jset this.imageResourceHeightArray ((jarrayFromList [32</xsl:text><xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>] :: JavaArray Int))
    jset this.requiredResourcesBeforeLoadingArray ((jarrayFromList [</xsl:text><xsl:for-each select="required"><xsl:text></xsl:text><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>(jget ((jget (this).gdResources)).</xsl:text><xsl:value-of select="concat(translate(substring(@name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(@name,2))"/><xsl:text>)</xsl:text></xsl:for-each><xsl:text>]))
    pure ()

new_ :: IO GDLazyResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDLazyResources -&gt; IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDLazyResources)
getInstance = do
        jpure (GDLazyResources.instance_)


</xsl:text>
</xsl:template>
</xsl:stylesheet>
