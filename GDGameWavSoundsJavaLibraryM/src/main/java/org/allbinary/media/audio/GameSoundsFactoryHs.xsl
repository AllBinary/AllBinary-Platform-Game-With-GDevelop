<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts[position()=$GD_CURRENT_INDEX+1]"><xsl:variable name="used" select=".//events/actions[type/value='PlaySound' or type/value='PlaySoundCanal' or type/value='PreloadSound' or type/value='PlaySoundOnChannel']/parameters[2]"/><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--game
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
module GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory where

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
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogFactory -- org.allbinary.logic.communication.log.LogFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
</xsl:text><xsl:for-each select="/game/resources/resources[file=$used and (contains(file,'.ogg') or contains(file,'.wav') or contains(file,'.mp3'))]">
<xsl:variable name="fileName"><xsl:call-template name="after-lastIndexOf">
<xsl:with-param name="string" select="file"/><xsl:with-param name="char" select="'/'"/>
</xsl:call-template></xsl:variable>
<xsl:variable name="camel"><xsl:call-template name="camelcase">
<xsl:with-param name="text" select="translate(substring-before($fileName,'.'),'_',' ')"/>
</xsl:call-template></xsl:variable>
<xsl:variable name="sound" select="translate($camel,' ','')"/>
<xsl:if test="$sound!='Select' and $sound!='Error'">
<xsl:text>import qualified GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound -- org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound
</xsl:text></xsl:if></xsl:for-each><xsl:text>
default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , soundList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory"

instance JavaEquals GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory"

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) =&gt; JavaFieldOf.JFieldOf "commonStrings" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory a where
    jfieldOf object = object.commonStrings

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "soundList" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory a where
    jfieldOf object = object.soundList

instance_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory
newRecord_ = do
    header_ &lt;- newJavaHeader
    logUtil &lt;- newIORef javaNull
    commonStrings &lt;- newIORef javaNull
    soundList &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory header_ logUtil commonStrings soundList
    jregisterLevel header_ this
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.commonStrings =&lt;&lt; (CommonStrings.getInstance)
    jset this.soundList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()


getInstance :: IO (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory)
getInstance = do
        jpure (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory.instance_)

new_ :: IO GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameSoundsFactory -&gt; IO ()
init_ this = do
        initFields_ this
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).cONSTRUCTOR) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
</xsl:text><xsl:for-each select="/game/resources/resources[file=$used and (contains(file,'.ogg') or contains(file,'.wav') or contains(file,'.mp3'))]">
<xsl:variable name="fileName"><xsl:call-template name="after-lastIndexOf">
<xsl:with-param name="string" select="file"/><xsl:with-param name="char" select="'/'"/>
</xsl:call-template></xsl:variable>
<xsl:variable name="camel"><xsl:call-template name="camelcase">
<xsl:with-param name="text" select="translate(substring-before($fileName,'.'),'_',' ')"/>
</xsl:call-template></xsl:variable>
<xsl:variable name="sound" select="translate($camel,' ','')"/>
<xsl:if test="$sound!='Select' and $sound!='Error'">
<xsl:text>            Control.Monad.void (BasicArrayList.add ((jget (this).soundList)) (jio (GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance)))
</xsl:text></xsl:if></xsl:for-each><xsl:text>        pure ()


</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
