<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--game
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module GDGameSounds (module GDGameSounds, module BaseSoundsFactory) where

import BaseSoundsFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl, getSoundInterfaceArray, getSoundInterfaceArray_super, getSoundInterfaceArray_impl, soundInterfaceArray)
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
import qualified Sound -- same package or java.lang
import qualified SelectSound -- same package or java.lang
import qualified ErrorSound -- same package or java.lang
</xsl:text><xsl:for-each select="layouts"><xsl:text>import qualified GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory -- same package or java.lang
</xsl:text></xsl:for-each><xsl:text>import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified BaseSoundsFactory

default (Int, Int64, Double)

data GDGameSounds = GDGameSounds
    { header_ :: JavaHeader
    , base :: BaseSoundsFactory.BaseSoundsFactory
    , soundInterfaceArray :: IORef (JavaArray (Sound.Sound))
    }

instance JavaNull GDGameSounds where
    javaNull = javaNullRecord "GDGameSounds"

instance JavaEquals GDGameSounds where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameSounds where
    (==) = jrecordEquals

instance JavaObjectClass GDGameSounds where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.GDGameSounds"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseSoundsFactory.BaseSoundsFactory) a =&gt; JavaFieldOf.JFieldOf n GDGameSounds a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (JavaArray (Sound.Sound))) =&gt; JavaFieldOf.JFieldOf "soundInterfaceArray" GDGameSounds a where
    jfieldOf object = object.soundInterfaceArray

newRecord_ :: IO GDGameSounds
newRecord_ = do
    base &lt;- BaseSoundsFactory.newRecord_
    let header_ = base.header_
    soundInterfaceArray &lt;- newIORef javaNull
    let this = GDGameSounds header_ base soundInterfaceArray
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -&gt; init_impl this)
    jregisterMethod header_ "getSoundInterfaceArray" (\() -&gt; getSoundInterfaceArray_impl this)
    pure this

initFields_ :: GDGameSounds -&gt; IO ()
initFields_ this = do
    jset this.soundInterfaceArray ((jnewArray (0) javaNull))
    pure ()

new_ :: IO GDGameSounds
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGameSounds -&gt; IO ()
init_ this = do
    BaseSoundsFactory.init_ this.base
    initFields_ this


init :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
init object_ = jmethod object_ "init" (\() -&gt; (init_impl (javaCast object_ :: GDGameSounds))) ()

init_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
init_super object_ = (init_impl (javaCast object_ :: GDGameSounds))

init_impl :: GDGameSounds -&gt; IO (())
init_impl this = do
        index &lt;- jpure (0)
        list &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        Control.Monad.void (BasicArrayList.add list (jio (SelectSound.getInstance)))
        Control.Monad.void (BasicArrayList.add list (jio (ErrorSound.getInstance)))
</xsl:text><xsl:for-each select="layouts"><xsl:text>        gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory &lt;- (GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory.getInstance)
        Control.Monad.void (BasicArrayList.addAllList list (jget (gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory).soundList))
        gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory &lt;- (GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.getInstance)
        Control.Monad.void (BasicArrayList.addAllList list (jget (gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory).soundList))
</xsl:text></xsl:for-each><xsl:text>        size &lt;- (BasicArrayList.size list)
        jset (this).soundInterfaceArray ((jnewArray (size) javaNull))
        forM_ [0 .. size - 1] $ \index2 -&gt; javaIteration (pure ()) $ do
            jsetIndex ((jget (this).soundInterfaceArray)) (index2) ((javaCast (jio (BasicArrayList.get list index2)) :: Sound.Sound))
        pure ()


-- throws Exception
getSoundInterfaceArray :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (JavaArray (Sound.Sound))
getSoundInterfaceArray object_ = jmethod object_ "getSoundInterfaceArray" (\() -&gt; (getSoundInterfaceArray_impl (javaCast object_ :: GDGameSounds))) ()

getSoundInterfaceArray_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (JavaArray (Sound.Sound))
getSoundInterfaceArray_super object_ = (getSoundInterfaceArray_impl (javaCast object_ :: GDGameSounds))

getSoundInterfaceArray_impl :: GDGameSounds -&gt; IO (JavaArray (Sound.Sound))
getSoundInterfaceArray_impl this = do
        jpure ((jget (this).soundInterfaceArray))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
