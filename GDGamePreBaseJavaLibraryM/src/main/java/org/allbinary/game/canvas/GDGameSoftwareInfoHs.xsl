<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
  <xsl:choose>
    <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
    <xsl:otherwise><xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="properties/packageName"/>
      <xsl:with-param name="char" select="'.'"/>
    </xsl:call-template></xsl:otherwise>
  </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
  <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDGameSoftwareInfo where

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
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified SoftwareInformation -- org.allbinary.logic.system.SoftwareInformation
import qualified ClientInformation -- org.allbinary.logic.system.security.licensing.ClientInformation

default (Int, Int64, Double)

data GDGameSoftwareInfo = GDGameSoftwareInfo
    { header_ :: JavaHeader
    }

instance JavaNull GDGameSoftwareInfo where
    javaNull = javaNullRecord "GDGameSoftwareInfo"

instance JavaEquals GDGameSoftwareInfo where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameSoftwareInfo where
    (==) = jrecordEquals

instance JavaObjectClass GDGameSoftwareInfo where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGameSoftwareInfo"

{-# NOINLINE tEMP_HACK_CLIENT_INFORMATION #-}
tEMP_HACK_CLIENT_INFORMATION = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

sINGLETON :: SoftwareInformation.SoftwareInformation
{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO ((SoftwareInformation.new_3 "</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame" "1.2.0" "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>"))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameSoftwareInfo
newRecord_ = do
    header_ &lt;- newJavaHeader
    let this = GDGameSoftwareInfo header_
    jregisterLevel header_ this
    pure this

initFields_ :: GDGameSoftwareInfo -&gt; IO ()
initFields_ this = do
    pure ()

new_ :: IO GDGameSoftwareInfo
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGameSoftwareInfo -&gt; IO ()
init_ this = do
    initFields_ this


setTempClientInformation :: ClientInformation.ClientInformation -&gt; IO (())
setTempClientInformation clientInformation = do
        jset GDGameSoftwareInfo.tEMP_HACK_CLIENT_INFORMATION ((jtoObject clientInformation))
        pure ()


getInstance :: IO (SoftwareInformation.SoftwareInformation)
getInstance = do
        jpure (GDGameSoftwareInfo.sINGLETON)


</xsl:text>
</xsl:template>
</xsl:stylesheet>
