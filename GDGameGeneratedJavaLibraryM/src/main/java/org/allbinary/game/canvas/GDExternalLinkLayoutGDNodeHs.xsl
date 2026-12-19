<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=$GD_CURRENT_INDEX+1]"/>
<xsl:variable name="layouts" select="/game/externalLayouts[associatedLayout=$scene/name]"/>

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="$layouts[position()=$GD_EXTERNAL_LAYOUT_INDEX+1]"><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--externalLayouts - externalLayoutsGDNodes
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode where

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
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources -- same package or java.lang
</xsl:text><xsl:for-each select="instances"><xsl:text>import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance -- same package or java.lang
</xsl:text></xsl:for-each><xsl:text>import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals)
    , gdObjectsFactory :: IORef (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode"

instance JavaEquals GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode"

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) =&gt; JavaFieldOf.JFieldOf "commonStrings" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode a where
    jfieldOf object = object.commonStrings

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode a where
    jfieldOf object = object.stringUtil

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode a where
    jfieldOf object = object.globals

instance (a ~ (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode a where
    jfieldOf object = object.gdObjectsFactory

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode
newRecord_ = do
    header_ &lt;- newJavaHeader
    logUtil &lt;- newIORef javaNull
    commonStrings &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    globals &lt;- newIORef javaNull
    gdObjectsFactory &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode header_ logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -&gt; init_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.commonStrings =&lt;&lt; (CommonStrings.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.gdObjectsFactory =&lt;&lt; (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory.getInstance)
    pure ()


getInstance :: IO (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode)
getInstance = do
        readIORef GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode.instance_) :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode))

new_ :: IO GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode -&gt; IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


init :: (JavaObjectClass this_) =&gt; this_ -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources -&gt; IO (())
init object_ a1 a2 = jmethod object_ "init" (\() -&gt; (init_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode))) () a1 a2

init_super :: (JavaObjectClass this_) =&gt; this_ -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources -&gt; IO (())
init_super object_ a1 a2 = (init_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode)) a1 a2

init_impl :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources -&gt; IO (())
init_impl this imageResources resources = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
            scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance))).scale))
            scaleLayout &lt;- jpure (1)
            scaleTouchButtons &lt;- jpure (1.0)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text>"))
            nODE_</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text> &lt;- (GDNode.new_1 </xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text> &gt;&gt;= anonymousGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode0_ this)
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text>)) (nODE_</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text>)
            jset ((jget (this).globals)).</xsl:text><xsl:value-of select="concat(translate(substring(name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(name,2))"/><xsl:text>GDNode (nODE_</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text>)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eND) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        pure ()


-- Java anonymous class new GDNode() {...}
anonymousGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode0_ (this :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode) (anonymous_ :: GDNode.GDNode) = do
    imageResources &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources) (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.getInstance)
    resources &lt;- newIORef =&lt;&lt; fmap (\value_ -&gt; javaCast value_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources) (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.getInstance)
    eVENT_AS_STRING_</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text> &lt;- newIORef ("Event - nodeId=</xsl:text><xsl:value-of select="generate-id(.)"/><xsl:text> - </xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text> position=</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX+1"/><xsl:text> totalRecursions=-1 type= disable=")
    jregisterMethod (jheaderOf anonymous_) "process" (\() -&gt; anonymousGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode0_process this imageResources resources eVENT_AS_STRING_</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text> anonymous_)
    pure anonymous_

anonymousGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode0_process (this :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="$GD_EXTERNAL_LAYOUT_INDEX"/><xsl:text>ExternalLinkLayoutGDNode) (imageResources :: IORef (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources)) (resources :: IORef (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources)) (eVENT_AS_STRING_</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text> :: IORef (String)) (anonymous_ :: GDNode.GDNode) = ( do
                javaCatchReturn $ do
                    Control.Monad.void (LogUtil.putF ((jget (anonymous_).logUtil)) ((jget eVENT_AS_STRING_</xsl:text><xsl:value-of select="number(substring(generate-id(.),2))-65536"/><xsl:text>) ++ "</xsl:text><xsl:value-of select="name"/><xsl:text>") anonymous_ (jget ((jget (anonymous_).commonStrings)).pROCESS))
</xsl:text><xsl:for-each select="instances"><xsl:text>                    Control.Monad.void (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance.init ((jio (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="position()-1"/><xsl:text>CreateInstance.getInstance))) (jget imageResources) (jget resources))
</xsl:text></xsl:for-each><xsl:text>                    javaReturn (True)
 ) :: IO (Bool)

</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
