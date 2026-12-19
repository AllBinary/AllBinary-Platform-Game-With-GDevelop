<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
module GDResources where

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

default (Int, Int64, Double)

data GDResources = GDResources
    { header_ :: JavaHeader
    , currentLayoutRequiredTotal :: IORef (Int)
    , bLANK :: IORef (String)
</xsl:text><xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix,'//'))]"><xsl:text>    , </xsl:text><xsl:value-of select="concat(translate(substring(@name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(@name,2))"/><xsl:text> :: IORef (String)
</xsl:text></xsl:for-each><xsl:text>    , resourceStringArray :: IORef (JavaArray (String))
    }

instance JavaNull GDResources where
    javaNull = javaNullRecord "GDResources"

instance JavaEquals GDResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDResources where
    (==) = jrecordEquals

instance JavaObjectClass GDResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.gd.resource.GDResources"

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "currentLayoutRequiredTotal" GDResources a where
    jfieldOf object = object.currentLayoutRequiredTotal

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "bLANK" GDResources a where
    jfieldOf object = object.bLANK

</xsl:text><xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix,'//'))]"><xsl:text>instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="concat(translate(substring(@name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(@name,2))"/><xsl:text>" GDResources a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="concat(translate(substring(@name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(@name,2))"/><xsl:text>

</xsl:text></xsl:for-each><xsl:text>instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "resourceStringArray" GDResources a where
    jfieldOf object = object.resourceStringArray

instance_ :: GDResources
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDResources
newRecord_ = do
    header_ &lt;- newJavaHeader
    currentLayoutRequiredTotal &lt;- newIORef 0
    bLANK &lt;- newIORef ""
</xsl:text><xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix,'//'))]"><xsl:text>    </xsl:text><xsl:value-of select="concat(translate(substring(@name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(@name,2))"/><xsl:text> &lt;- newIORef ""
</xsl:text></xsl:for-each><xsl:text>    resourceStringArray &lt;- newIORef javaNull
    let this = GDResources header_ currentLayoutRequiredTotal bLANK</xsl:text><xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix,'//'))]"><xsl:text> </xsl:text><xsl:value-of select="concat(translate(substring(@name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(@name,2))"/><xsl:text></xsl:text></xsl:for-each><xsl:text> resourceStringArray
    jregisterLevel header_ this
    pure this

initFields_ :: GDResources -&gt; IO ()
initFields_ this = do
    jset this.bLANK ("blank.png")
</xsl:text><xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix,'//'))]"><xsl:text>    jset this.</xsl:text><xsl:value-of select="concat(translate(substring(@name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(@name,2))"/><xsl:text> ("</xsl:text><xsl:value-of select="@value"/><xsl:text>")
</xsl:text></xsl:for-each><xsl:text>    jset this.resourceStringArray ((jarrayFromList [(jget (this).bLANK)</xsl:text><xsl:for-each select="arrayResource[not(starts-with(@prefix,'//'))]"><xsl:text>, (jget (this).</xsl:text><xsl:value-of select="concat(translate(substring(@name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(@name,2))"/><xsl:text>)</xsl:text></xsl:for-each><xsl:text>]))
    pure ()

new_ :: IO GDResources
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDResources -&gt; IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDResources)
getInstance = do
        jpure (GDResources.instance_)


</xsl:text>
</xsl:template>
</xsl:stylesheet>
