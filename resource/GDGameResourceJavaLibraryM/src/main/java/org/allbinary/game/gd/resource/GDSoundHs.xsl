<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GDNAME"/><xsl:param name="GD_FILE_NAME"/><xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.gd.resource
module GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound (module GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound, module CompositeSound) where

import CompositeSound hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, getDuration, getDuration_super, getDuration_impl, soundInterface)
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
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified CompositeSound -- org.allbinary.media.audio.CompositeSound

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound
    { header_ :: JavaHeader
    , base :: CompositeSound.CompositeSound
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound"

instance JavaEquals GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CompositeSound.CompositeSound) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

soundInterface :: IORef (Sound.Sound)
{-# NOINLINE soundInterface #-}
soundInterface = unsafePerformIO ((fmap (\value_ -&gt; javaCast value_ :: Sound.Sound) (new_)) &gt;&gt;= newIORef)

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound
newRecord_ = do
    base &lt;- CompositeSound.newRecord_
    let header_ = base.header_
    let this = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "getDuration" (\() -&gt; getDuration_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound -&gt; IO ()
initFields_ this = do
    pure ()

new_ :: IO GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound -&gt; IO ()
init_ this = do
        CompositeSound.init_1 this.base ("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


getInstance :: IO (Sound.Sound)
getInstance = do
        jpure ((jget GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface))


getDuration :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Int)
getDuration object_ = jmethod object_ "getDuration" (\() -&gt; (getDuration_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound))) ()

getDuration_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Int)
getDuration_super object_ = (getDuration_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound))

getDuration_impl :: GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound -&gt; IO (Int)
getDuration_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (</xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>) :: Int32) :: Int))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
