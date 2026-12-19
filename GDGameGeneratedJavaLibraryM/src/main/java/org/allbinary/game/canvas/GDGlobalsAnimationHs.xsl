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
module GDGlobalsSpecialAnimation (module GDGlobalsSpecialAnimation, module GDSpecialAnimation) where

import GDSpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, process, process_super, process_impl, paint, paint_super, paint_impl, instance_, nullUtil, arrayUtil, pointFactory, gdUtil, gameGlobals, gdExtensionGDNodes)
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
import qualified BasicColor -- same package or java.lang
import qualified SpecialAnimation -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified BasicColorSetUtil -- org.allbinary.graphics.color.BasicColorSetUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDSpecialAnimation

default (Int, Int64, Double)

data GDGlobalsSpecialAnimation = GDGlobalsSpecialAnimation
    { header_ :: JavaHeader
    , base :: GDSpecialAnimation.GDSpecialAnimation
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , pointFactory :: IORef (PointFactory.PointFactory)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    }

instance JavaNull GDGlobalsSpecialAnimation where
    javaNull = javaNullRecord "GDGlobalsSpecialAnimation"

instance JavaEquals GDGlobalsSpecialAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGlobalsSpecialAnimation where
    (==) = jrecordEquals

instance JavaObjectClass GDGlobalsSpecialAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGlobalsSpecialAnimation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDSpecialAnimation.GDSpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GDGlobalsSpecialAnimation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GDGlobalsSpecialAnimation a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GDGlobalsSpecialAnimation a where
    jfieldOf object = object.arrayUtil

instance (a ~ (PointFactory.PointFactory)) =&gt; JavaFieldOf.JFieldOf "pointFactory" GDGlobalsSpecialAnimation a where
    jfieldOf object = object.pointFactory

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GDGlobalsSpecialAnimation a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GDGlobalsSpecialAnimation a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GDGlobalsSpecialAnimation a where
    jfieldOf object = object.gdExtensionGDNodes

instance_ :: GDGlobalsSpecialAnimation
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDGlobalsSpecialAnimation
newRecord_ = do
    base &lt;- GDSpecialAnimation.newRecord_
    let header_ = base.header_
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    pointFactory &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    let this = GDGlobalsSpecialAnimation header_ base nullUtil arrayUtil pointFactory gdUtil gameGlobals gdExtensionGDNodes
    jregisterLevel header_ this
    jregisterMethod header_ "process_1" (\() -&gt; process_impl this)
    jregisterMethod header_ "paint" (\() -&gt; paint_impl this)
    pure this

initFields_ :: GDGlobalsSpecialAnimation -&gt; IO ()
initFields_ this = do
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.pointFactory =&lt;&lt; (PointFactory.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    pure ()


getInstance :: IO (GDGlobalsSpecialAnimation)
getInstance = do
        jpure (GDGlobalsSpecialAnimation.instance_)

new_ :: IO GDGlobalsSpecialAnimation
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGlobalsSpecialAnimation -&gt; IO ()
init_ this = do
        GDSpecialAnimation.init_ this.base
        initFields_ this
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


process :: (JavaObjectClass this_) =&gt; this_ -&gt; Int64 -&gt; IO (())
process object_ a1 = jmethod object_ "process_1" (\() -&gt; (process_impl (javaCast object_ :: GDGlobalsSpecialAnimation))) () a1

process_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int64 -&gt; IO (())
process_super object_ a1 = (process_impl (javaCast object_ :: GDGlobalsSpecialAnimation)) a1

process_impl :: GDGlobalsSpecialAnimation -&gt; Int64 -&gt; IO (())
process_impl this timeDelta = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS) e)
            ) $ do
            size &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
            pure ()
        pure ()


paint :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; Int -&gt; Int -&gt; IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -&gt; (paint_impl (javaCast object_ :: GDGlobalsSpecialAnimation))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Graphics.Graphics -&gt; Int -&gt; Int -&gt; IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDGlobalsSpecialAnimation)) a1 a2 a3

paint_impl :: GDGlobalsSpecialAnimation -&gt; Graphics.Graphics -&gt; Int -&gt; Int -&gt; IO (())
paint_impl this graphics x y = do
        basicColorUtil &lt;- (BasicColorSetUtil.getInstance)
        Control.Monad.void (BasicColorSetUtil.setBasicColorP3 basicColorUtil graphics (jget ((jio (BasicColorFactory.getInstance))).rED) (jio (BasicColor.intValue ((jget ((jio (BasicColorFactory.getInstance))).rED)))))
        pure ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
