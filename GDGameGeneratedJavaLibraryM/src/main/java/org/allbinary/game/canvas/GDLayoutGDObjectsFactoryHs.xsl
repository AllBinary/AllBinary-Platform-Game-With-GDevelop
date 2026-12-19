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
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where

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
import qualified GDGameGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name0"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name1"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name3"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name4"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name6"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name7"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name8"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name9"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name10"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name11"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name12"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name13"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name14"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name15"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name16"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name22"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name23"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name24"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name25"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name26"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name27"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name28"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name29"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name30"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name31"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name33"/><xsl:text>GDObjectFactoryList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) =&gt; JavaFieldOf.JFieldOf "commonStrings" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.commonStrings

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.stringUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.pointFactory

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.globals

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name22"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name22"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name23"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name23"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name30"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name30"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDObjectFactory

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDObjectFactoryList" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDObjectFactoryList

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
newRecord_ = do
    header_ &lt;- newJavaHeader
    logUtil &lt;- newIORef javaNull
    commonStrings &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name22"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name23"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name24"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name25"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name26"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name27"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name28"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name29"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name30"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name31"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name32"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name33"/><xsl:text>GDObjectFactoryList &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory header_ logUtil commonStrings stringUtil pointFactory basicColorUtil gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name22"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name23"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name24"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name25"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name26"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name27"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name28"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name29"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name30"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name31"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name32"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name33"/><xsl:text>GDObjectFactoryList
    jregisterLevel header_ this
    jregisterMethod header_ "getEnemyIndex" (\() -&gt; getEnemyIndex_impl this)
    jregisterMethod header_ "getEnemyName" (\() -&gt; getEnemyName_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.commonStrings =&lt;&lt; (CommonStrings.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name22"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name23"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name24"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name25"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name26"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name27"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name28"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name29"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name30"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name31"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDObjectFactoryList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()


getInstanceOrCreate :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
getInstanceOrCreate = do
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory))


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
getInstance = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory))

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_ this = do
        initFields_ this
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDObjectFactoryList)) (jget (this).</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDObjectFactoryList)) (jget (this).</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory))
        Control.Monad.void (BasicArrayList.add ((jget (this).</xsl:text><xsl:value-of select="$name33"/><xsl:text>GDObjectFactoryList)) (jget (this).</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eND) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        pure ()


getEnemyIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Int)
getEnemyIndex object_ a1 = jmethod object_ "getEnemyIndex" (\() -&gt; (getEnemyIndex_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory))) () a1

getEnemyIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Int)
getEnemyIndex_super object_ a1 = (getEnemyIndex_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) a1

getEnemyIndex_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; String -&gt; IO (Int)
getEnemyIndex_impl this name = do
    javaCatchReturn $ do
        if (name == (jget ((jget (this).globals)).iNVADER1_OBJECT_NAME)) then do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        else if (name == (jget ((jget (this).globals)).iNVADER2_OBJECT_NAME)) then do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (1) :: Int32) :: Int) :: Int)
        else when (name == (jget ((jget (this).globals)).iNVADER3_OBJECT_NAME)) $ do
            javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (2) :: Int32) :: Int) :: Int)
        javaThrow ((JavaException "RuntimeException" ("Missing index for Name: " ++ name)))


getEnemyName :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getEnemyName object_ a1 = jmethod object_ "getEnemyName" (\() -&gt; (getEnemyName_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory))) () a1

getEnemyName_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getEnemyName_super object_ a1 = (getEnemyName_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) a1

getEnemyName_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; String -&gt; IO (String)
getEnemyName_impl this name = do
    javaCatchReturn $ do
        if (name == (jget ((jget (this).globals)).iNVADER1_OBJECT_NAME)) then do
            javaReturn ((jget ((jget (this).globals)).iNVADER1_OBJECT_NAME))
        else if (name == (jget ((jget (this).globals)).iNVADER2_OBJECT_NAME)) then do
            javaReturn ((jget ((jget (this).globals)).iNVADER2_OBJECT_NAME))
        else if (name == (jget ((jget (this).globals)).iNVADER3_OBJECT_NAME)) then do
            javaReturn ((jget ((jget (this).globals)).iNVADER3_OBJECT_NAME))
        else if (name == (jget ((jget (this).globals)).iNVADER1_OBJECT_NAME)) then do
            javaReturn ((jget ((jget (this).globals)).iNVADER1_OBJECT_NAME))
        else if (name == (jget ((jget (this).globals)).iNVADER2_OBJECT_NAME)) then do
            javaReturn ((jget ((jget (this).globals)).iNVADER2_OBJECT_NAME))
        else when (name == (jget ((jget (this).globals)).iNVADER3_OBJECT_NAME)) $ do
            javaReturn ((jget ((jget (this).globals)).iNVADER3_OBJECT_NAME))
        javaThrow ((JavaException "RuntimeException" ("Missing Name: " ++ name)))

-- Java nested class </xsl:text><xsl:value-of select="$name0"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name0"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name1"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name1"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name2"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name2"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name3"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name3"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name4"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name4"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>: move it to its own module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>
-- Java nested class GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name6"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name6"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name7"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name7"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name8"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name8"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name9"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name9"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name10"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name10"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name11"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name11"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name12"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name12"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name13"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name13"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name14"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name14"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name15"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name15"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name16"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name16"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory


-- GD_MODULE </xsl:text><xsl:value-of select="$name0"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name0"/><xsl:text> (module </xsl:text><xsl:value-of select="$name0"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, jouter, stringUtil, tsUtil)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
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

data </xsl:text><xsl:value-of select="$name0"/><xsl:text> = </xsl:text><xsl:value-of select="$name0"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name0"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name0"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name0"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name0"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name0"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name0"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name0"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name0"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name0"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name0"/><xsl:text> a where
    jfieldOf object = object.tsUtil

newRecord_ :: IO </xsl:text><xsl:value-of select="$name0"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name0"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter stringUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name0"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    pure ()

new_5 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name0"/><xsl:text>
new_5 jouter width height name type_ = do
    this &lt;- newRecord_
    init_5 this jouter width height name type_
    pure this

init_5 :: </xsl:text><xsl:value-of select="$name0"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; String -&gt; IO ()
init_5 this jouter width height name type_ = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (type_)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name0"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name0"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name0"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name1"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name1"/><xsl:text> (module </xsl:text><xsl:value-of select="$name1"/><xsl:text>, module </xsl:text><xsl:value-of select="$name0"/><xsl:text>) where

import </xsl:text><xsl:value-of select="$name0"/><xsl:text> hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified </xsl:text><xsl:value-of select="$name0"/><xsl:text>

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name1"/><xsl:text> = </xsl:text><xsl:value-of select="$name1"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: </xsl:text><xsl:value-of select="$name0"/><xsl:text>.</xsl:text><xsl:value-of select="$name0"/><xsl:text>
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name1"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name1"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name1"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name1"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (</xsl:text><xsl:value-of select="$name0"/><xsl:text>.</xsl:text><xsl:value-of select="$name0"/><xsl:text>) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name1"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- </xsl:text><xsl:value-of select="$name0"/><xsl:text>.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name1"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList [(jget ((jget (this).globals)).iNVADER)]))
    pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name1"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        </xsl:text><xsl:value-of select="$name0"/><xsl:text>.init_5 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (jouter) (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jindex ((jget (this).aNIMATION_NAMES)) (index)))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name1"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name1"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name2"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name2"/><xsl:text> (module </xsl:text><xsl:value-of select="$name2"/><xsl:text>, module </xsl:text><xsl:value-of select="$name0"/><xsl:text>) where

import </xsl:text><xsl:value-of select="$name0"/><xsl:text> hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified </xsl:text><xsl:value-of select="$name0"/><xsl:text>

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name2"/><xsl:text> = </xsl:text><xsl:value-of select="$name2"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: </xsl:text><xsl:value-of select="$name0"/><xsl:text>.</xsl:text><xsl:value-of select="$name0"/><xsl:text>
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name2"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name2"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name2"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name2"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (</xsl:text><xsl:value-of select="$name0"/><xsl:text>.</xsl:text><xsl:value-of select="$name0"/><xsl:text>) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name2"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- </xsl:text><xsl:value-of select="$name0"/><xsl:text>.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name2"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name2"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name2"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        </xsl:text><xsl:value-of select="$name0"/><xsl:text>.init_5 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (jouter) (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name2"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name2"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name2"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name2"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name3"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name3"/><xsl:text> (module </xsl:text><xsl:value-of select="$name3"/><xsl:text>, module </xsl:text><xsl:value-of select="$name0"/><xsl:text>) where

import </xsl:text><xsl:value-of select="$name0"/><xsl:text> hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified </xsl:text><xsl:value-of select="$name0"/><xsl:text>

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name3"/><xsl:text> = </xsl:text><xsl:value-of select="$name3"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: </xsl:text><xsl:value-of select="$name0"/><xsl:text>.</xsl:text><xsl:value-of select="$name0"/><xsl:text>
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name3"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name3"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name3"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name3"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (</xsl:text><xsl:value-of select="$name0"/><xsl:text>.</xsl:text><xsl:value-of select="$name0"/><xsl:text>) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name3"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- </xsl:text><xsl:value-of select="$name0"/><xsl:text>.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name3"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name3"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name3"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        </xsl:text><xsl:value-of select="$name0"/><xsl:text>.init_5 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (jouter) (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name3"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name3"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name3"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name3"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name3"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name4"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name4"/><xsl:text> (module </xsl:text><xsl:value-of select="$name4"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name4"/><xsl:text> = </xsl:text><xsl:value-of select="$name4"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name4"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name4"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name4"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name4"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name4"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name4"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList [(jget ((jget (this).globals)).sHIP)]))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name4"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name4"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name4"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name4"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jindex ((jget (this).aNIMATION_NAMES)) (index)))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name4"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name4"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name4"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name4"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>))

reset_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>)) a1

getAnimationFromIndex_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>)) a1

getAnimation_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>)) a1

setAnimation_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name6"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name6"/><xsl:text> (module </xsl:text><xsl:value-of select="$name6"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name6"/><xsl:text> = </xsl:text><xsl:value-of select="$name6"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name6"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name6"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name6"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name6"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name6"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name6"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name6"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name6"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name6"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name6"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name6"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name6"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name6"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name6"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name6"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name6"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name6"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name6"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name6"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name6"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name6"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name6"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name7"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name7"/><xsl:text> (module </xsl:text><xsl:value-of select="$name7"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
import Prelude hiding (</xsl:text><xsl:value-of select="$name7"/><xsl:text>, </xsl:text><xsl:value-of select="$name8"/><xsl:text>)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name7"/><xsl:text> = </xsl:text><xsl:value-of select="$name7"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name7"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name7"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name7"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name7"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name7"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name7"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name7"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name7"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name7"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name7"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name7"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name7"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name7"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name7"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name7"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name7"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name7"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name7"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name7"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name7"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name7"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name7"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name8"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name8"/><xsl:text> (module </xsl:text><xsl:value-of select="$name8"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
import Prelude hiding (</xsl:text><xsl:value-of select="$name7"/><xsl:text>, </xsl:text><xsl:value-of select="$name8"/><xsl:text>)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name8"/><xsl:text> = </xsl:text><xsl:value-of select="$name8"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name8"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name8"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name8"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name8"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name8"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name8"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name8"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name8"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name8"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name8"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name8"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name8"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name8"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name8"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name8"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name8"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name8"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name8"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name8"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name8"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name8"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name8"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name9"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name9"/><xsl:text> (module </xsl:text><xsl:value-of select="$name9"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name9"/><xsl:text> = </xsl:text><xsl:value-of select="$name9"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name9"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name9"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name9"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name9"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name9"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name9"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name9"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name9"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name9"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name9"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name9"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name9"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name9"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name9"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name9"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name9"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name9"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name9"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name9"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name9"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name9"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name9"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name10"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name10"/><xsl:text> (module </xsl:text><xsl:value-of select="$name10"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, jouter, globals, stringUtil, tsUtil)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name10"/><xsl:text> = </xsl:text><xsl:value-of select="$name10"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name10"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name10"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name10"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name10"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name10"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name10"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name10"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name10"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name10"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name10"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name10"/><xsl:text> a where
    jfieldOf object = object.tsUtil

newRecord_ :: IO </xsl:text><xsl:value-of select="$name10"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name10"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name10"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name10"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name10"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name10"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name10"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name10"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name10"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name10"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name11"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name11"/><xsl:text> (module </xsl:text><xsl:value-of select="$name11"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, jouter, globals, stringUtil, tsUtil)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name11"/><xsl:text> = </xsl:text><xsl:value-of select="$name11"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name11"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name11"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name11"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name11"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name11"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name11"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name11"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name11"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name11"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name11"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name11"/><xsl:text> a where
    jfieldOf object = object.tsUtil

newRecord_ :: IO </xsl:text><xsl:value-of select="$name11"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name11"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name11"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name11"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name11"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name11"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name11"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name11"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name11"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name11"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name12"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name12"/><xsl:text> (module </xsl:text><xsl:value-of select="$name12"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name12"/><xsl:text> = </xsl:text><xsl:value-of select="$name12"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name12"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name12"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name12"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name12"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name12"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name12"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name12"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name12"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name12"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name12"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name12"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name12"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name12"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name12"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name12"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name12"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name12"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name12"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name12"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name12"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name12"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name12"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name13"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name13"/><xsl:text> (module </xsl:text><xsl:value-of select="$name13"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name13"/><xsl:text> = </xsl:text><xsl:value-of select="$name13"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name13"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name13"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name13"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name13"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name13"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name13"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name13"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name13"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name13"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name13"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name13"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name13"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name13"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name13"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name13"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name13"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name13"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name13"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name13"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name13"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name13"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name13"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name14"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name14"/><xsl:text> (module </xsl:text><xsl:value-of select="$name14"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, jouter, globals, stringUtil, tsUtil)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name14"/><xsl:text> = </xsl:text><xsl:value-of select="$name14"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name14"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name14"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name14"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name14"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name14"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name14"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name14"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name14"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name14"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name14"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name14"/><xsl:text> a where
    jfieldOf object = object.tsUtil

newRecord_ :: IO </xsl:text><xsl:value-of select="$name14"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name14"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name14"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name14"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name14"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name14"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name14"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name14"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name14"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name14"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name15"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name15"/><xsl:text> (module </xsl:text><xsl:value-of select="$name15"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, jouter, globals, stringUtil, tsUtil)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name15"/><xsl:text> = </xsl:text><xsl:value-of select="$name15"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name15"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name15"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name15"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name15"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name15"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name15"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name15"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name15"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name15"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name15"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name15"/><xsl:text> a where
    jfieldOf object = object.tsUtil

newRecord_ :: IO </xsl:text><xsl:value-of select="$name15"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name15"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name15"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name15"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name15"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name15"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name15"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name15"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name15"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name15"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name16"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name16"/><xsl:text> (module </xsl:text><xsl:value-of select="$name16"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name16"/><xsl:text> = </xsl:text><xsl:value-of select="$name16"/><xsl:text>
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull </xsl:text><xsl:value-of select="$name16"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name16"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name16"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name16"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name16"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name16"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name16"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name16"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name16"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name16"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name16"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" </xsl:text><xsl:value-of select="$name16"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO </xsl:text><xsl:value-of select="$name16"/><xsl:text>
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObject.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name16"/><xsl:text> header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name16"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name16"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name16"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.</xsl:text><xsl:value-of select="$name32"/><xsl:text> (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>)) a1

getAnimationFromIndex_impl :: </xsl:text><xsl:value-of select="$name16"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>)) a1

getAnimation_impl :: </xsl:text><xsl:value-of select="$name16"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>)) a1

setAnimation_impl :: </xsl:text><xsl:value-of select="$name16"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, </xsl:text><xsl:value-of select="$name32"/><xsl:text>, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name16"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , </xsl:text><xsl:value-of select="$name32"/><xsl:text> :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.</xsl:text><xsl:value-of select="$name32"/><xsl:text>

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    </xsl:text><xsl:value-of select="$name32"/><xsl:text> &lt;- GDObjectFactory.newRecord_
    let header_ = </xsl:text><xsl:value-of select="$name32"/><xsl:text>.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory header_ </xsl:text><xsl:value-of select="$name32"/><xsl:text> jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name16"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.</xsl:text><xsl:value-of select="$name32"/><xsl:text>
        initFields_ this
        jset (this).jouter (jouter)
        pure ()


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where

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
import qualified GDGameGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name3"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name4"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name5"/><xsl:text> -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    , </xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory :: IORef (GDObjectFactory.GDObjectFactory)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory"

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) =&gt; JavaFieldOf.JFieldOf "commonStrings" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.commonStrings

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.stringUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.pointFactory

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.globals

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory

instance (a ~ (GDObjectFactory.GDObjectFactory)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory" GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory a where
    jfieldOf object = object.</xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
newRecord_ = do
    header_ &lt;- newJavaHeader
    logUtil &lt;- newIORef javaNull
    commonStrings &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    </xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory header_ logUtil commonStrings stringUtil pointFactory basicColorUtil gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals </xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory
    jregisterLevel header_ this
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.commonStrings =&lt;&lt; (CommonStrings.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.</xsl:text><xsl:value-of select="$name17"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name18"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name19"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name20"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    jset this.</xsl:text><xsl:value-of select="$name21"/><xsl:text>GDObjectFactory =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: GDObjectFactory.GDObjectFactory) (</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory.new_1 this))
    pure ()


getInstanceOrCreate :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
getInstanceOrCreate = do
        readIORef GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory))


getInstance :: IO (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
getInstance = do
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.instance_) :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory))

new_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_ this = do
        initFields_ this
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eND) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        pure ()

-- Java nested class Enemy: move it to its own module Enemy
-- Java nested class GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>: move it to its own module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>
-- Java nested class GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name2"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name2"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name3"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name3"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name4"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name4"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
-- Java nested class </xsl:text><xsl:value-of select="$name5"/><xsl:text>: move it to its own module </xsl:text><xsl:value-of select="$name5"/><xsl:text>
-- Java nested class </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory: move it to its own module </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory


-- GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, getAnimationFromIndex, getAnimationFromIndex_super, getAnimationFromIndex_impl, getAnimation, getAnimation_super, getAnimation_impl, setAnimation, setAnimation_super, setAnimation_impl, jouter, globals, stringUtil, tsUtil, aNIMATION_NAMES)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> = GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>
    { header_ :: JavaHeader
    , base :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    , aNIMATION_NAMES :: IORef (JavaArray (String))
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.tsUtil

instance (a ~ (JavaArray (String))) =&gt; JavaFieldOf.JFieldOf "aNIMATION_NAMES" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> a where
    jfieldOf object = object.aNIMATION_NAMES

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>
newRecord_ = do
    base &lt;- GDObject.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    aNIMATION_NAMES &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> header_ base jouter globals stringUtil tsUtil aNIMATION_NAMES
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "getAnimationFromIndex" (\() -&gt; getAnimationFromIndex_impl this)
    jregisterMethod header_ "getAnimation" (\() -&gt; getAnimation_impl this)
    jregisterMethod header_ "setAnimation" (\() -&gt; setAnimation_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    jset this.aNIMATION_NAMES ((jarrayFromList []))
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>))

reset_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.base (width) (height) (name) (jget ((jio (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance))).sPRITE)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()


getAnimationFromIndex :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex object_ a1 = jmethod object_ "getAnimationFromIndex" (\() -&gt; (getAnimationFromIndex_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>))) () a1

getAnimationFromIndex_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (String)
getAnimationFromIndex_super object_ a1 = (getAnimationFromIndex_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>)) a1

getAnimationFromIndex_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; Int -&gt; IO (String)
getAnimationFromIndex_impl this index = do
        jpure ((jget ((jget (this).stringUtil)).eMPTY_STRING))


getAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation object_ a1 = jmethod object_ "getAnimation" (\() -&gt; (getAnimation_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>))) () a1

getAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
getAnimation_super object_ a1 = (getAnimation_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>)) a1

getAnimation_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; String -&gt; IO (String)
getAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            (TsUtil.compareTo ((jget (this).tsUtil)) (jindex ((jget (this).aNIMATION_NAMES)) (index)) animationName) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == 0) $ do
                javaReturn ((jindex ((jget (this).aNIMATION_NAMES)) (index)))
        javaThrow ((JavaException "RuntimeException" animationName))


setAnimation :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation object_ a1 = jmethod object_ "setAnimation" (\() -&gt; (setAnimation_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>))) () a1

setAnimation_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (Bool)
setAnimation_super object_ a1 = (setAnimation_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>)) a1

setAnimation_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> -&gt; String -&gt; IO (Bool)
setAnimation_impl this animationName = do
    javaCatchReturn $ do
        size &lt;- jpure ((jlength (jget (this).aNIMATION_NAMES)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            when ((jindex ((jget (this).aNIMATION_NAMES)) (index)) == animationName) $ do
                readIORef (JavaFieldOf.jfieldOf @"animation" (this)) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ /= index) then do
                    jset (JavaFieldOf.jfieldOf @"animation" (this)) (index)
                    javaReturn (True :: Bool)
                else if ((jlength (jget (this).aNIMATION_NAMES)) == 1) then do
                    javaReturn (True :: Bool)
                else do
                    javaReturn (False :: Bool)
        jpure (False)



-- GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory (module GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , base :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    base &lt;- GDObjectFactory.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory header_ base jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text></xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name2"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name2"/><xsl:text> (module </xsl:text><xsl:value-of select="$name2"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, jouter, globals, stringUtil, tsUtil)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name2"/><xsl:text> = </xsl:text><xsl:value-of select="$name2"/><xsl:text>
    { header_ :: JavaHeader
    , base :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name2"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name2"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name2"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name2"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name2"/><xsl:text> a where
    jfieldOf object = object.tsUtil

newRecord_ :: IO </xsl:text><xsl:value-of select="$name2"/><xsl:text>
newRecord_ = do
    base &lt;- GDObject.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name2"/><xsl:text> header_ base jouter globals stringUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name2"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name2"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name2"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.base (width) (height) (name) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name2"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , base :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    base &lt;- GDObjectFactory.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory header_ base jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name2"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name3"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name3"/><xsl:text> (module </xsl:text><xsl:value-of select="$name3"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, jouter, globals, stringUtil, tsUtil)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name3"/><xsl:text> = </xsl:text><xsl:value-of select="$name3"/><xsl:text>
    { header_ :: JavaHeader
    , base :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name3"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name3"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name3"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name3"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name3"/><xsl:text> a where
    jfieldOf object = object.tsUtil

newRecord_ :: IO </xsl:text><xsl:value-of select="$name3"/><xsl:text>
newRecord_ = do
    base &lt;- GDObject.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name3"/><xsl:text> header_ base jouter globals stringUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name3"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name3"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name3"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.base (width) (height) (name) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name3"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , base :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    base &lt;- GDObjectFactory.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory header_ base jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name3"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name4"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name4"/><xsl:text> (module </xsl:text><xsl:value-of select="$name4"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, jouter, globals, stringUtil, tsUtil)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name4"/><xsl:text> = </xsl:text><xsl:value-of select="$name4"/><xsl:text>
    { header_ :: JavaHeader
    , base :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name4"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name4"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name4"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name4"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name4"/><xsl:text> a where
    jfieldOf object = object.tsUtil

newRecord_ :: IO </xsl:text><xsl:value-of select="$name4"/><xsl:text>
newRecord_ = do
    base &lt;- GDObject.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name4"/><xsl:text> header_ base jouter globals stringUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name4"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name4"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name4"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.base (width) (height) (name) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name4"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , base :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    base &lt;- GDObjectFactory.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory header_ base jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name4"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name5"/><xsl:text>
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name5"/><xsl:text> (module </xsl:text><xsl:value-of select="$name5"/><xsl:text>, module GDObject) where

import GDObject hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, reset, reset_super, reset_impl, jouter, globals, stringUtil, tsUtil)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GDInitialVariables -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name5"/><xsl:text> = </xsl:text><xsl:value-of select="$name5"/><xsl:text>
    { header_ :: JavaHeader
    , base :: GDObject.GDObject
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name5"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$name5"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name5"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name5"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObject.GDObject) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = object.jouter

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (TsUtil.TsUtil)) =&gt; JavaFieldOf.JFieldOf "tsUtil" </xsl:text><xsl:value-of select="$name5"/><xsl:text> a where
    jfieldOf object = object.tsUtil

newRecord_ :: IO </xsl:text><xsl:value-of select="$name5"/><xsl:text>
newRecord_ = do
    base &lt;- GDObject.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    tsUtil &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name5"/><xsl:text> header_ base jouter globals stringUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name5"/><xsl:text> -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.tsUtil =&lt;&lt; (TsUtil.getInstance)
    pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name5"/><xsl:text>))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name5"/><xsl:text>))

reset_impl :: </xsl:text><xsl:value-of select="$name5"/><xsl:text> -&gt; IO (())
reset_impl this = do
        Control.Monad.void (GDInitialVariables.reset ((jget (JavaFieldOf.jfieldOf @"initialVariables" (this)))))
        pure ()

new_4 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO </xsl:text><xsl:value-of select="$name5"/><xsl:text>
new_4 jouter width height name = do
    this &lt;- newRecord_
    init_4 this jouter width height name
    pure this

init_4 :: </xsl:text><xsl:value-of select="$name5"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO ()
init_4 this jouter width height name = do
        GDObject.init_4 this.base (width) (height) (name) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        pure ()



-- GD_MODULE </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory (module </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory, module GDObjectFactory) where

import GDObjectFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, get, get_super, get_impl, jouter)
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
import qualified GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified </xsl:text><xsl:value-of select="$name5"/><xsl:text> -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified SoftJoystickInterface -- org.allbinary.game.layer.SoftJoystickInterface
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
    { header_ :: JavaHeader
    , base :: GDObjectFactory.GDObjectFactory
    , jouter :: IORef (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory"

instance JavaEquals </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDObjectFactory.GDObjectFactory) a =&gt; JavaFieldOf.JFieldOf n </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "jouter" </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory a where
    jfieldOf object = object.jouter

newRecord_ :: IO </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
newRecord_ = do
    base &lt;- GDObjectFactory.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    let this = </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory header_ base jouter
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -&gt; get_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory -&gt; IO ()
initFields_ this = do
    pure ()


get :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -&gt; (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory))) () a1 a2 a3

get_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory)) a1 a2 a3

get_impl :: </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory -&gt; Int -&gt; Int -&gt; String -&gt; IO (GDObject.GDObject)
get_impl this width height name = do
        (fmap (\value_ -&gt; javaCast value_ :: GDObject.GDObject) (</xsl:text><xsl:value-of select="$name5"/><xsl:text>.new_4 (jget (this).jouter) width height name))

new_1 :: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
new_1 jouter = do
    this &lt;- newRecord_
    init_1 this jouter
    pure this

init_1 :: </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory -&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory -&gt; IO ()
init_1 this jouter = do
        GDObjectFactory.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        pure ()


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:variable name="name17" select="concat(translate(substring($scene/objects[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[1]/name,2))"/>
<xsl:variable name="name18" select="concat(translate(substring($scene/objects[2]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[2]/name,2))"/>
<xsl:variable name="name19" select="concat(translate(substring($scene/objects[3]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[3]/name,2))"/>
<xsl:variable name="name20" select="concat(translate(substring($scene/objects[4]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[4]/name,2))"/>
<xsl:variable name="name21" select="concat(translate(substring($scene/objects[5]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[5]/name,2))"/>
<xsl:variable name="name22" select="concat(translate(substring($scene/objects[6]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[6]/name,2))"/>
<xsl:variable name="name23" select="concat(translate(substring($scene/objects[7]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[7]/name,2))"/>
<xsl:variable name="name24" select="concat(translate(substring($scene/objects[8]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[8]/name,2))"/>
<xsl:variable name="name25" select="concat(translate(substring($scene/objects[9]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[9]/name,2))"/>
<xsl:variable name="name26" select="concat(translate(substring($scene/objects[10]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[10]/name,2))"/>
<xsl:variable name="name27" select="concat(translate(substring($scene/objects[11]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[11]/name,2))"/>
<xsl:variable name="name28" select="concat(translate(substring($scene/objects[12]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[12]/name,2))"/>
<xsl:variable name="name29" select="concat(translate(substring($scene/objects[13]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[13]/name,2))"/>
<xsl:variable name="name30" select="concat(translate(substring($scene/objects[14]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[14]/name,2))"/>
<xsl:variable name="name31" select="concat(translate(substring($scene/objects[15]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[15]/name,2))"/>
<xsl:variable name="name32" select="concat(translate(substring($scene/objects[16]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objects[16]/name,2))"/>
<xsl:variable name="name33" select="concat(translate(substring($scene/objectsGroups[1]/name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring($scene/objectsGroups[1]/name,2))"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
