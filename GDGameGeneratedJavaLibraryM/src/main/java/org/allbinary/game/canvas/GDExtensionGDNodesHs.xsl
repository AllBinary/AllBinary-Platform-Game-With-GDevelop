<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:if test="eventsFunctionsExtensions[eventsFunctions or eventsBasedObjects/eventsFunctions]"><xsl:message terminate="yes">Custom extension functions require Haskell handlers.</xsl:message></xsl:if><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDExtensionGDNodes (module GDExtensionGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, mod, mod_super, mod_impl, round_overload1, round_overload1_super, round_overload1_impl, round, round_overload2, round_overload2_super, round_overload2_impl, round, round_overload3, round_overload3_super, round_overload3_impl, round, getArgumentAsNumber, getArgumentAsNumber_super, getArgumentAsNumber_impl, instance_, stringUtil, nullUtil, arrayUtil, gdUtil, gameGlobals, gdNodeStatsFactory)
import qualified Prelude
import Prelude hiding (mod, round, round, round)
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
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BaseGDNodeStats -- org.allbinary.game.layout.BaseGDNodeStats
import qualified GDNodeStatsFactory -- org.allbinary.game.layout.GDNodeStatsFactory
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil

default (Int, Int64, Double)

data GDExtensionGDNodes = GDExtensionGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , stringUtil :: IORef (StringUtil.StringUtil)
    , nullUtil :: IORef (NullUtil.NullUtil)
    , arrayUtil :: IORef (ArrayUtil.ArrayUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdNodeStatsFactory :: IORef (BaseGDNodeStats.BaseGDNodeStats)
    }

instance JavaNull GDExtensionGDNodes where
    javaNull = javaNullRecord "GDExtensionGDNodes"

instance JavaEquals GDExtensionGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDExtensionGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GDExtensionGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDExtensionGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GDExtensionGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GDExtensionGDNodes a where
    jfieldOf object = object.stringUtil

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" GDExtensionGDNodes a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" GDExtensionGDNodes a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GDExtensionGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GDExtensionGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (BaseGDNodeStats.BaseGDNodeStats)) =&gt; JavaFieldOf.JFieldOf "gdNodeStatsFactory" GDExtensionGDNodes a where
    jfieldOf object = object.gdNodeStatsFactory

instance_ :: GDExtensionGDNodes
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDExtensionGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    nullUtil &lt;- newIORef javaNull
    arrayUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdNodeStatsFactory &lt;- newIORef javaNull
    let this = GDExtensionGDNodes header_ base stringUtil nullUtil arrayUtil gdUtil gameGlobals gdNodeStatsFactory
    jregisterLevel header_ this
    jregisterMethod header_ "mod" (\() -&gt; mod_impl this)
    jregisterMethod header_ "round_overload1" (\() -&gt; round_overload1_impl this)
    jregisterMethod header_ "round_overload2" (\() -&gt; round_overload2_impl this)
    jregisterMethod header_ "round_overload3" (\() -&gt; round_overload3_impl this)
    jregisterMethod header_ "getArgumentAsNumber" (\() -&gt; getArgumentAsNumber_impl this)
    pure this

initFields_ :: GDExtensionGDNodes -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.nullUtil =&lt;&lt; (NullUtil.getInstance)
    jset this.arrayUtil =&lt;&lt; (ArrayUtil.getInstance)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdNodeStatsFactory =&lt;&lt; (GDNodeStatsFactory.getInstance)
    pure ()


getInstance :: IO (GDExtensionGDNodes)
getInstance = do
        jpure (GDExtensionGDNodes.instance_)

new_ :: IO GDExtensionGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDExtensionGDNodes -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


mod :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (Int)
mod object_ a1 a2 = jmethod object_ "mod" (\() -&gt; (mod_impl (javaCast object_ :: GDExtensionGDNodes))) () a1 a2

mod_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; IO (Int)
mod_super object_ a1 a2 = (mod_impl (javaCast object_ :: GDExtensionGDNodes)) a1 a2

mod_impl :: GDExtensionGDNodes -&gt; Int -&gt; Int -&gt; IO (Int)
mod_impl this value mod = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((value `rem` mod)) :: Int32) :: Int))


-- Java overloads of round: calls the overload for the types of the arguments
round :: (JavaObjectClass this_, JavaObjectClass o1) =&gt; this_ -&gt; o1 -&gt; IO (JavaObject)
round this a1
    | joverloadMatches a1 (javaNull :: Int) = fmap jtoObject (round_overload1 this (javaCast a1 :: Int))
    | joverloadMatches a1 (javaNull :: Int64) = fmap jtoObject (round_overload2 this (javaCast a1 :: Int64))
    | joverloadMatches a1 (javaNull :: Float) = fmap jtoObject (round_overload3 this (javaCast a1 :: Float))
    | jisWidenedArgument a1 (javaNull :: Int64) = fmap jtoObject (round_overload2 this (jwidenArgument a1 :: Int64))
    | jisWidenedArgument a1 (javaNull :: Float) = fmap jtoObject (round_overload3 this (jwidenArgument a1 :: Float))
    | otherwise = fmap jtoObject (round_overload3 this (javaCast a1 :: Float))

round_overload1 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
round_overload1 object_ a1 = jmethod object_ "round_overload1" (\() -&gt; (round_overload1_impl (javaCast object_ :: GDExtensionGDNodes))) () a1

round_overload1_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
round_overload1_super object_ a1 = (round_overload1_impl (javaCast object_ :: GDExtensionGDNodes)) a1

round_overload1_impl :: GDExtensionGDNodes -&gt; Int -&gt; IO (Int)
round_overload1_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


round_overload2 :: (JavaObjectClass this_) =&gt; this_ -&gt; Int64 -&gt; IO (Int64)
round_overload2 object_ a1 = jmethod object_ "round_overload2" (\() -&gt; (round_overload2_impl (javaCast object_ :: GDExtensionGDNodes))) () a1

round_overload2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int64 -&gt; IO (Int64)
round_overload2_super object_ a1 = (round_overload2_impl (javaCast object_ :: GDExtensionGDNodes)) a1

round_overload2_impl :: GDExtensionGDNodes -&gt; Int64 -&gt; IO (Int64)
round_overload2_impl this value = do
        jpure (value)


round_overload3 :: (JavaObjectClass this_) =&gt; this_ -&gt; Float -&gt; IO (Float)
round_overload3 object_ a1 = jmethod object_ "round_overload3" (\() -&gt; (round_overload3_impl (javaCast object_ :: GDExtensionGDNodes))) () a1

round_overload3_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Float -&gt; IO (Float)
round_overload3_super object_ a1 = (round_overload3_impl (javaCast object_ :: GDExtensionGDNodes)) a1

round_overload3_impl :: GDExtensionGDNodes -&gt; Float -&gt; IO (Float)
round_overload3_impl this value = do
        jpure ((Prelude.realToFrac (jnumericDouble (Prelude.round value))))


getArgumentAsNumber :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
getArgumentAsNumber object_ a1 = jmethod object_ "getArgumentAsNumber" (\() -&gt; (getArgumentAsNumber_impl (javaCast object_ :: GDExtensionGDNodes))) () a1

getArgumentAsNumber_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (Int)
getArgumentAsNumber_super object_ a1 = (getArgumentAsNumber_impl (javaCast object_ :: GDExtensionGDNodes)) a1

getArgumentAsNumber_impl :: GDExtensionGDNodes -&gt; Int -&gt; IO (Int)
getArgumentAsNumber_impl this value = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (value) :: Int32) :: Int))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
