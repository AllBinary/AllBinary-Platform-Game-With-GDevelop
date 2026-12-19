<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/><xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
--
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
--
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
--
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.game
module GDGameCommandFactory where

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
import qualified Command -- javax.microedition.lcdui.Command
import qualified StringUtil -- org.allbinary.logic.string.StringUtil

default (Int, Int64, Double)

data GDGameCommandFactory = GDGameCommandFactory
    { header_ :: JavaHeader
</xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text>    , </xsl:text><xsl:value-of select="$cmd"/><xsl:text>_GD_LAYOUT :: IORef (Command.Command)
</xsl:text></xsl:for-each><xsl:text>    }

instance JavaNull GDGameCommandFactory where
    javaNull = javaNullRecord "GDGameCommandFactory"

instance JavaEquals GDGameCommandFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameCommandFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDGameCommandFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.GDGameCommandFactory"

</xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text>instance (a ~ (Command.Command)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$cmd"/><xsl:text>_GD_LAYOUT" GDGameCommandFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$cmd"/><xsl:text>_GD_LAYOUT

</xsl:text></xsl:for-each><xsl:text>instance_ :: GDGameCommandFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGameCommandFactory
newRecord_ = do
    header_ &lt;- newJavaHeader
</xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text>    </xsl:text><xsl:value-of select="$cmd"/><xsl:text>_GD_LAYOUT &lt;- newIORef javaNull
</xsl:text></xsl:for-each><xsl:text>    let this = GDGameCommandFactory header_</xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text> </xsl:text><xsl:value-of select="$cmd"/><xsl:text>_GD_LAYOUT</xsl:text></xsl:for-each><xsl:text>
    jregisterLevel header_ this
    pure this

initFields_ :: GDGameCommandFactory -&gt; IO ()
initFields_ this = do
</xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text>    jset this.</xsl:text><xsl:value-of select="$cmd"/><xsl:text>_GD_LAYOUT =&lt;&lt; (Command.new_4 "</xsl:text><xsl:value-of select="name"/><xsl:text>" (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (Command.sCREEN) 1)
</xsl:text></xsl:for-each><xsl:text>    pure ()

new_ :: IO GDGameCommandFactory
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGameCommandFactory -&gt; IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDGameCommandFactory)
getInstance = do
        jpure (GDGameCommandFactory.instance_)


</xsl:text>
</xsl:template>
</xsl:stylesheet>
