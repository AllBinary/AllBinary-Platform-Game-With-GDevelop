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
--game
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDGameGlobals (module GDGameGlobals, module GDGlobals) where

import GDGlobals hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, layerManagerEventListenerRemove, layerManagerEventListenerRemove_super, layerManagerEventListenerRemove_impl, reset, reset_super, reset_impl, variableString, variableString_super, variableString_impl, instance_, logUtil, stringUtil, basicColorUtil, smallBasicColorCacheFactory, gameLayerStrings, highScoresHelper</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>, </xsl:text><xsl:choose><xsl:when test="self::parameters">pARAM_NODE_</xsl:when><xsl:otherwise>nODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>, mAX_NODES, nodeArray, channelSoundArray, sPRITE, tEXTOBJECT__TEXT, eventListenerInterfaceLastPoint, scoreLong, difficultyNominator, defaultDenominator, controlsTimeoutTime, player_hold_num0_key, player_turnright_key, player_turnleft_key, tempGameLayerArray, creationIndex, layerManagerEventListener)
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
import qualified GlobalsLayerManagerEventListener -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified CustomTextAnimation -- org.allbinary.animation.text.CustomTextAnimation
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified GDGameLayerStrings -- org.allbinary.game.layer.GDGameLayerStrings
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified DestroyOutsideBehavior -- org.allbinary.game.layer.behavior.DestroyOutsideBehavior
import qualified GDBehavior -- org.allbinary.game.layer.behavior.GDBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified HighScoresHelper2 -- org.allbinary.game.score.HighScoresHelper2
import qualified HighScoresHelperBase -- org.allbinary.game.score.HighScoresHelperBase
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified BaseMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LayerManagerEvent -- org.allbinary.layer.event.LayerManagerEvent
import qualified LayerManagerEventHandler -- org.allbinary.layer.event.LayerManagerEventHandler
import qualified LayerManagerEventListener -- org.allbinary.layer.event.LayerManagerEventListener
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDGlobals

default (Int, Int64, Double)

data GDGameGlobals = GDGameGlobals
    { header_ :: JavaHeader
    , base :: GDGlobals.GDGlobals
    , logUtil :: IORef (LogUtil.LogUtil)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , basicColorUtil :: IORef (BasicColorUtil.BasicColorUtil)
    , smallBasicColorCacheFactory :: IORef (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)
    , gameLayerStrings :: IORef (GDGameLayerStrings.GDGameLayerStrings)
    , highScoresHelper :: IORef (HighScoresHelperBase.HighScoresHelperBase)
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>    , </xsl:text><xsl:choose><xsl:when test="self::parameters">pARAM_NODE_</xsl:when><xsl:otherwise>nODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> :: IORef (Int)
</xsl:text></xsl:for-each>
<xsl:text>    , mAX_NODES :: IORef (Int)
    , nodeArray :: IORef (JavaArray (GDNode.GDNode))
    , channelSoundArray :: IORef (JavaArray (BasicArrayList.BasicArrayList))
    , sPRITE :: IORef (String)
    , tEXTOBJECT__TEXT :: IORef (String)
    , eventListenerInterfaceLastPoint :: IORef (GDMotionGestureEventListener.GDMotionGestureEventListener)
    , scoreLong :: IORef (Int64)
    , difficultyNominator :: IORef (Int)
    , defaultDenominator :: IORef (Int)
    , controlsTimeoutTime :: IORef (Int64)
    , player_hold_num0_key :: IORef (String)
    , player_turnright_key :: IORef (String)
    , player_turnleft_key :: IORef (String)
    , tempGameLayerArray :: IORef (JavaArray (GDGameLayer.GDGameLayer))
    , creationIndex :: IORef (JavaArray (Int))
    , layerManagerEventListener :: IORef (LayerManagerEventListener.LayerManagerEventListener)
    }

instance JavaNull GDGameGlobals where
    javaNull = javaNullRecord "GDGameGlobals"

instance JavaEquals GDGameGlobals where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameGlobals where
    (==) = jrecordEquals

instance JavaObjectClass GDGameGlobals where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDGameGlobals"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDGlobals.GDGlobals) a =&gt; JavaFieldOf.JFieldOf n GDGameGlobals a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GDGameGlobals a where
    jfieldOf object = object.logUtil

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GDGameGlobals a where
    jfieldOf object = object.stringUtil

instance (a ~ (BasicColorUtil.BasicColorUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GDGameGlobals a where
    jfieldOf object = object.basicColorUtil

instance (a ~ (SmallBasicColorCacheFactory.SmallBasicColorCacheFactory)) =&gt; JavaFieldOf.JFieldOf "smallBasicColorCacheFactory" GDGameGlobals a where
    jfieldOf object = object.smallBasicColorCacheFactory

instance (a ~ (GDGameLayerStrings.GDGameLayerStrings)) =&gt; JavaFieldOf.JFieldOf "gameLayerStrings" GDGameGlobals a where
    jfieldOf object = object.gameLayerStrings

instance (a ~ (HighScoresHelperBase.HighScoresHelperBase)) =&gt; JavaFieldOf.JFieldOf "highScoresHelper" GDGameGlobals a where
    jfieldOf object = object.highScoresHelper

</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "</xsl:text><xsl:choose><xsl:when test="self::parameters">pARAM_NODE_</xsl:when><xsl:otherwise>nODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text>" GDGameGlobals a where
    jfieldOf object = object.</xsl:text><xsl:choose><xsl:when test="self::parameters">pARAM_NODE_</xsl:when><xsl:otherwise>nODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text>

</xsl:text></xsl:for-each>
<xsl:text>instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "mAX_NODES" GDGameGlobals a where
    jfieldOf object = object.mAX_NODES

instance (a ~ (JavaArray (GDNode.GDNode))) =&gt; JavaFieldOf.JFieldOf "nodeArray" GDGameGlobals a where
    jfieldOf object = object.nodeArray

instance (a ~ (JavaArray (BasicArrayList.BasicArrayList))) =&gt; JavaFieldOf.JFieldOf "channelSoundArray" GDGameGlobals a where
    jfieldOf object = object.channelSoundArray

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "sPRITE" GDGameGlobals a where
    jfieldOf object = object.sPRITE

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "tEXTOBJECT__TEXT" GDGameGlobals a where
    jfieldOf object = object.tEXTOBJECT__TEXT

instance (a ~ (GDMotionGestureEventListener.GDMotionGestureEventListener)) =&gt; JavaFieldOf.JFieldOf "eventListenerInterfaceLastPoint" GDGameGlobals a where
    jfieldOf object = object.eventListenerInterfaceLastPoint

instance (a ~ (Int64)) =&gt; JavaFieldOf.JFieldOf "scoreLong" GDGameGlobals a where
    jfieldOf object = object.scoreLong

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "difficultyNominator" GDGameGlobals a where
    jfieldOf object = object.difficultyNominator

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "defaultDenominator" GDGameGlobals a where
    jfieldOf object = object.defaultDenominator

instance (a ~ (Int64)) =&gt; JavaFieldOf.JFieldOf "controlsTimeoutTime" GDGameGlobals a where
    jfieldOf object = object.controlsTimeoutTime

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "player_hold_num0_key" GDGameGlobals a where
    jfieldOf object = object.player_hold_num0_key

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "player_turnright_key" GDGameGlobals a where
    jfieldOf object = object.player_turnright_key

instance (a ~ (String)) =&gt; JavaFieldOf.JFieldOf "player_turnleft_key" GDGameGlobals a where
    jfieldOf object = object.player_turnleft_key

instance (a ~ (JavaArray (GDGameLayer.GDGameLayer))) =&gt; JavaFieldOf.JFieldOf "tempGameLayerArray" GDGameGlobals a where
    jfieldOf object = object.tempGameLayerArray

instance (a ~ (JavaArray (Int))) =&gt; JavaFieldOf.JFieldOf "creationIndex" GDGameGlobals a where
    jfieldOf object = object.creationIndex

instance (a ~ (LayerManagerEventListener.LayerManagerEventListener)) =&gt; JavaFieldOf.JFieldOf "layerManagerEventListener" GDGameGlobals a where
    jfieldOf object = object.layerManagerEventListener

instance_ :: GDGameGlobals
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO GDGameGlobals
newRecord_ = do
    base &lt;- GDGlobals.newRecord_
    let header_ = base.header_
    logUtil &lt;- newIORef javaNull
    stringUtil &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    smallBasicColorCacheFactory &lt;- newIORef javaNull
    gameLayerStrings &lt;- newIORef javaNull
    highScoresHelper &lt;- newIORef javaNull
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>    </xsl:text><xsl:choose><xsl:when test="self::parameters">pARAM_NODE_</xsl:when><xsl:otherwise>nODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> &lt;- newIORef 0
</xsl:text></xsl:for-each>
<xsl:text>    mAX_NODES &lt;- newIORef 0
    nodeArray &lt;- newIORef javaNull
    channelSoundArray &lt;- newIORef javaNull
    sPRITE &lt;- newIORef ""
    tEXTOBJECT__TEXT &lt;- newIORef ""
    eventListenerInterfaceLastPoint &lt;- newIORef javaNull
    scoreLong &lt;- newIORef 0
    difficultyNominator &lt;- newIORef 0
    defaultDenominator &lt;- newIORef 0
    controlsTimeoutTime &lt;- newIORef 0
    player_hold_num0_key &lt;- newIORef ""
    player_turnright_key &lt;- newIORef ""
    player_turnleft_key &lt;- newIORef ""
    tempGameLayerArray &lt;- newIORef javaNull
    creationIndex &lt;- newIORef javaNull
    layerManagerEventListener &lt;- newIORef javaNull
    let this = GDGameGlobals header_ base logUtil stringUtil basicColorUtil smallBasicColorCacheFactory gameLayerStrings highScoresHelper</xsl:text>
<xsl:for-each select="$nodes"><xsl:text> </xsl:text><xsl:choose><xsl:when test="self::parameters">pARAM_NODE_</xsl:when><xsl:otherwise>nODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text> mAX_NODES nodeArray channelSoundArray sPRITE tEXTOBJECT__TEXT eventListenerInterfaceLastPoint scoreLong difficultyNominator defaultDenominator controlsTimeoutTime player_hold_num0_key player_turnright_key player_turnleft_key tempGameLayerArray creationIndex layerManagerEventListener
    jregisterLevel header_ this
    jregisterMethod header_ "layerManagerEventListenerRemove" (\() -&gt; layerManagerEventListenerRemove_impl this)
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "variableString" (\() -&gt; variableString_impl this)
    pure this

initFields_ :: GDGameGlobals -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.basicColorUtil =&lt;&lt; (BasicColorUtil.getInstance)
    jset this.smallBasicColorCacheFactory =&lt;&lt; (SmallBasicColorCacheFactory.getInstance)
    jset this.gameLayerStrings =&lt;&lt; (GDGameLayerStrings.getInstance)
    jset this.highScoresHelper =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: HighScoresHelperBase.HighScoresHelperBase) (HighScoresHelper2.new_))
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>    jset this.</xsl:text><xsl:choose><xsl:when test="self::parameters">pARAM_NODE_</xsl:when><xsl:otherwise>nODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text> (</xsl:text><xsl:value-of select="position()-1"/><xsl:text>)
</xsl:text></xsl:for-each>
<xsl:text>    jset this.mAX_NODES (</xsl:text><xsl:value-of select="count($nodes)"/><xsl:text>)
    jset this.nodeArray ((jnewArray ((jget (this).mAX_NODES)) javaNull))
    jset this.channelSoundArray ((jnewArray (16) javaNull))
    jset this.sPRITE ("Sprite")
    jset this.tEXTOBJECT__TEXT ("TextObject::Text")
    jset this.eventListenerInterfaceLastPoint (GDMotionGestureEventListener.nULL_GD_MOTION_GESTURE_EVENT_LISTENER)
    jset this.scoreLong (0)
    jset this.difficultyNominator (1000)
    jset this.defaultDenominator (1000)
    jset this.controlsTimeoutTime ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.player_hold_num0_key ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.player_turnright_key ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.player_turnleft_key ((jget ((jget (this).stringUtil)).eMPTY_STRING))
    jset this.tempGameLayerArray ((jnewArray (51) javaNull))
    jset this.creationIndex ((jnewArray (26) 0 :: JavaArray (Int)))
    pure ()


getInstance :: IO (GDGameGlobals)
getInstance = do
        jpure (GDGameGlobals.instance_)

new_ :: IO GDGameGlobals
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GDGameGlobals -&gt; IO ()
init_ this = do
        GDGlobals.init_ this.base
        initFields_ this
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        size &lt;- jpure ((jlength (jget (this).channelSoundArray)))
        forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
            assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            jsetIndex ((jget (this).channelSoundArray)) (index) (assignedValue)
        layerManagerEventHandler &lt;- (LayerManagerEventHandler.getInstance)
        assignedValue &lt;- (fmap (\value_ -&gt; javaCast value_ :: LayerManagerEventListener.LayerManagerEventListener) (GlobalsLayerManagerEventListener.new_2 this this))
        jset (this).layerManagerEventListener (assignedValue)
        Control.Monad.void (LayerManagerEventHandler.addListener layerManagerEventHandler (jget (this).layerManagerEventListener))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


layerManagerEventListenerRemove :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
layerManagerEventListenerRemove object_ a1 = jmethod object_ "layerManagerEventListenerRemove" (\() -&gt; (layerManagerEventListenerRemove_impl (javaCast object_ :: GDGameGlobals))) () a1

layerManagerEventListenerRemove_super :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
layerManagerEventListenerRemove_super object_ a1 = (layerManagerEventListenerRemove_impl (javaCast object_ :: GDGameGlobals)) a1

layerManagerEventListenerRemove_impl :: GDGameGlobals -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
layerManagerEventListenerRemove_impl this layerInterface = do
        pure ()


reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: GDGameGlobals))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDGameGlobals))

reset_impl :: GDGameGlobals -&gt; IO (())
reset_impl this = do
        pure ()


variableString :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
variableString object_ a1 = jmethod object_ "variableString" (\() -&gt; (variableString_impl (javaCast object_ :: GDGameGlobals))) () a1

variableString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; String -&gt; IO (String)
variableString_super object_ a1 = (variableString_impl (javaCast object_ :: GDGameGlobals)) a1

variableString_impl :: GDGameGlobals -&gt; String -&gt; IO (String)
variableString_impl this string = do
        jpure (string)

-- Java nested class GlobalsLayerManagerEventListener: move it to its own module GlobalsLayerManagerEventListener


-- GD_MODULE GlobalsLayerManagerEventListener
{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--game
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GlobalsLayerManagerEventListener (module GlobalsLayerManagerEventListener, module LayerManagerEventListener) where

import LayerManagerEventListener hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, onDeleteLayerManagerEvent, onDeleteLayerManagerEvent_super, onDeleteLayerManagerEvent_impl, jouter, gdGameGlobals)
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
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified CustomTextAnimation -- org.allbinary.animation.text.CustomTextAnimation
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified GDGameLayerStrings -- org.allbinary.game.layer.GDGameLayerStrings
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified DestroyOutsideBehavior -- org.allbinary.game.layer.behavior.DestroyOutsideBehavior
import qualified GDBehavior -- org.allbinary.game.layer.behavior.GDBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified HighScoresHelper2 -- org.allbinary.game.score.HighScoresHelper2
import qualified HighScoresHelperBase -- org.allbinary.game.score.HighScoresHelperBase
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified BaseMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
import qualified GDMotionGestureEventListener -- org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LayerManagerEvent -- org.allbinary.layer.event.LayerManagerEvent
import qualified LayerManagerEventHandler -- org.allbinary.layer.event.LayerManagerEventHandler
import qualified LayerManagerEventListener -- org.allbinary.layer.event.LayerManagerEventListener
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil

default (Int, Int64, Double)

data GlobalsLayerManagerEventListener = GlobalsLayerManagerEventListener
    { header_ :: JavaHeader
    , base :: LayerManagerEventListener.LayerManagerEventListener
    , jouter :: IORef (GDGameGlobals.GDGameGlobals)
    , gdGameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    }

instance JavaNull GlobalsLayerManagerEventListener where
    javaNull = javaNullRecord "GlobalsLayerManagerEventListener"

instance JavaEquals GlobalsLayerManagerEventListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GlobalsLayerManagerEventListener where
    (==) = jrecordEquals

instance JavaObjectClass GlobalsLayerManagerEventListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GlobalsLayerManagerEventListener"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (LayerManagerEventListener.LayerManagerEventListener) a =&gt; JavaFieldOf.JFieldOf n GlobalsLayerManagerEventListener a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "jouter" GlobalsLayerManagerEventListener a where
    jfieldOf object = object.jouter

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gdGameGlobals" GlobalsLayerManagerEventListener a where
    jfieldOf object = object.gdGameGlobals

newRecord_ :: IO GlobalsLayerManagerEventListener
newRecord_ = do
    base &lt;- LayerManagerEventListener.newRecord_
    let header_ = base.header_
    jouter &lt;- newIORef javaNull
    gdGameGlobals &lt;- newIORef javaNull
    let this = GlobalsLayerManagerEventListener header_ base jouter gdGameGlobals
    jregisterLevel header_ this
    jregisterMethod header_ "onDeleteLayerManagerEvent" (\() -&gt; onDeleteLayerManagerEvent_impl this)
    pure this

initFields_ :: GlobalsLayerManagerEventListener -&gt; IO ()
initFields_ this = do
    pure ()

new_2 :: GDGameGlobals.GDGameGlobals -&gt; GDGameGlobals.GDGameGlobals -&gt; IO GlobalsLayerManagerEventListener
new_2 jouter gdGameGlobals = do
    this &lt;- newRecord_
    init_2 this jouter gdGameGlobals
    pure this

init_2 :: GlobalsLayerManagerEventListener -&gt; GDGameGlobals.GDGameGlobals -&gt; GDGameGlobals.GDGameGlobals -&gt; IO ()
init_2 this jouter gdGameGlobals = do
        LayerManagerEventListener.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).gdGameGlobals (gdGameGlobals)
        pure ()


-- throws Exception
onDeleteLayerManagerEvent :: (JavaObjectClass this_) =&gt; this_ -&gt; LayerManagerEvent.LayerManagerEvent -&gt; IO (())
onDeleteLayerManagerEvent object_ a1 = jmethod object_ "onDeleteLayerManagerEvent" (\() -&gt; (onDeleteLayerManagerEvent_impl (javaCast object_ :: GlobalsLayerManagerEventListener))) () a1

onDeleteLayerManagerEvent_super :: (JavaObjectClass this_) =&gt; this_ -&gt; LayerManagerEvent.LayerManagerEvent -&gt; IO (())
onDeleteLayerManagerEvent_super object_ a1 = (onDeleteLayerManagerEvent_impl (javaCast object_ :: GlobalsLayerManagerEventListener)) a1

onDeleteLayerManagerEvent_impl :: GlobalsLayerManagerEventListener -&gt; LayerManagerEvent.LayerManagerEvent -&gt; IO (())
onDeleteLayerManagerEvent_impl this layerManagerEvent = do
        layerInterface &lt;- (LayerManagerEvent.getLayerInterface layerManagerEvent)
        Control.Monad.void (GDGameGlobals.layerManagerEventListenerRemove ((jget (this).gdGameGlobals)) layerInterface)
        pure ()


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
