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
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDGlobalsGDObjectsFactory where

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
import qualified GDGameGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil

default (Int, Int64, Double)

data GDGlobalsGDObjectsFactory = GDGlobalsGDObjectsFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    }

instance JavaNull GDGlobalsGDObjectsFactory where
    javaNull = javaNullRecord "GDGlobalsGDObjectsFactory"

instance JavaEquals GDGlobalsGDObjectsFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGlobalsGDObjectsFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDGlobalsGDObjectsFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory"

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GDGlobalsGDObjectsFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GDGlobalsGDObjectsFactory a where
    jfieldOf object = object.stringUtil

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GDGlobalsGDObjectsFactory a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GDGlobalsGDObjectsFactory a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GDGlobalsGDObjectsFactory a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GDGlobalsGDObjectsFactory a where
    jfieldOf object = object.gdExtensionGDNodes

instance_ :: GDGlobalsGDObjectsFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGlobalsGDObjectsFactory
newRecord_ = do
    header_ &lt;- newJavaHeader
    logUtil &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    let this = GDGlobalsGDObjectsFactory header_ logUtil stringUtil gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes
    jregisterLevel header_ this
    pure this

initFields_ :: GDGlobalsGDObjectsFactory -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    pure ()


getInstanceOrCreate :: IO (GDGlobalsGDObjectsFactory)
getInstanceOrCreate = do
        jpure (GDGlobalsGDObjectsFactory.instance_)


getInstance :: IO (GDGlobalsGDObjectsFactory)
getInstance = do
        jpure (GDGlobalsGDObjectsFactory.instance_)

new_ :: IO GDGlobalsGDObjectsFactory
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGlobalsGDObjectsFactory -&gt; IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()

-- Java nested class Enemy: move it to its own module Enemy

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
