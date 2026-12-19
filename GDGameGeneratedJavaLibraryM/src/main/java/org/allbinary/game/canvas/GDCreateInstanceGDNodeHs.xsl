<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
<xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position()=$GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="class" select="concat('GD',$GD_CURRENT_INDEX,'Game',$GD_CREATE_INSTANCE_INDEX,'CreateInstance')"/>

<xsl:for-each select="$scene/instances[position()=$GD_CREATE_INSTANCE_INDEX + 1]">
  <xsl:variable name="first" select="translate(substring(name,1,1),$upper,$lower)"/>
  <xsl:variable name="field" select="concat($first,substring(name,2))"/>
  <xsl:variable name="upperField" select="concat($first,translate(substring(name,2),$lower,$upper))"/>
  <xsl:variable name="z">
    <xsl:choose>
      <xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder"/></xsl:when>
      <xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder + 200"/></xsl:when>
      <xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder + 400"/></xsl:when>
      <xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder + 600"/></xsl:when>
      <xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder + 800"/></xsl:when>
      <xsl:otherwise><xsl:value-of select="zOrder"/></xsl:otherwise>
    </xsl:choose>
  </xsl:variable>
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--layoutIndex=</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module </xsl:text><xsl:value-of select="$class"/><xsl:text> where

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
import qualified ABToGBUtil -- same package or java.lang
import qualified </xsl:text><xsl:choose><xsl:when test="count(/game/layouts/objects[name=current()/name]) &gt; 1"><xsl:text>GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text></xsl:text><xsl:value-of select="name"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="name"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources -- same package or java.lang
import qualified GDObjectFactory -- same package or java.lang
import qualified GDGameLayerFactory -- same package or java.lang
</xsl:text><xsl:choose><xsl:when test="width &gt; 0 and height &gt; 0"><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text>import qualified Rectangle -- same package or java.lang
</xsl:text></xsl:otherwise></xsl:choose><xsl:text>import qualified GameTickTimeDelayHelper -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified GameInput -- same package or java.lang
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
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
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

data </xsl:text><xsl:value-of select="$class"/><xsl:text> = </xsl:text><xsl:value-of select="$class"/><xsl:text>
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

instance JavaNull </xsl:text><xsl:value-of select="$class"/><xsl:text> where
    javaNull = javaNullRecord "</xsl:text><xsl:value-of select="$class"/><xsl:text>"

instance JavaEquals </xsl:text><xsl:value-of select="$class"/><xsl:text> where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq </xsl:text><xsl:value-of select="$class"/><xsl:text> where
    (==) = jrecordEquals

instance JavaObjectClass </xsl:text><xsl:value-of select="$class"/><xsl:text> where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$class"/><xsl:text>"

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" </xsl:text><xsl:value-of select="$class"/><xsl:text> a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) =&gt; JavaFieldOf.JFieldOf "commonStrings" </xsl:text><xsl:value-of select="$class"/><xsl:text> a where
    jfieldOf object = object.commonStrings

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" </xsl:text><xsl:value-of select="$class"/><xsl:text> a where
    jfieldOf object = object.stringUtil

instance (a ~ (NullUtil.NullUtil)) =&gt; JavaFieldOf.JFieldOf "nullUtil" </xsl:text><xsl:value-of select="$class"/><xsl:text> a where
    jfieldOf object = object.nullUtil

instance (a ~ (ArrayUtil.ArrayUtil)) =&gt; JavaFieldOf.JFieldOf "arrayUtil" </xsl:text><xsl:value-of select="$class"/><xsl:text> a where
    jfieldOf object = object.arrayUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" </xsl:text><xsl:value-of select="$class"/><xsl:text> a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" </xsl:text><xsl:value-of select="$class"/><xsl:text> a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" </xsl:text><xsl:value-of select="$class"/><xsl:text> a where
    jfieldOf object = object.globals

instance (a ~ (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GDObjectsFactory)) =&gt; JavaFieldOf.JFieldOf "gdObjectsFactory" </xsl:text><xsl:value-of select="$class"/><xsl:text> a where
    jfieldOf object = object.gdObjectsFactory

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO </xsl:text><xsl:value-of select="$class"/><xsl:text>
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
    let this = </xsl:text><xsl:value-of select="$class"/><xsl:text> header_ logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -&gt; init_impl this)
    pure this

initFields_ :: </xsl:text><xsl:value-of select="$class"/><xsl:text> -&gt; IO ()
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


getInstance :: IO (</xsl:text><xsl:value-of select="$class"/><xsl:text>)
getInstance = do
        readIORef </xsl:text><xsl:value-of select="$class"/><xsl:text>.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset </xsl:text><xsl:value-of select="$class"/><xsl:text>.instance_ (assignedValue)
        jpure ((javaCast (jget </xsl:text><xsl:value-of select="$class"/><xsl:text>.instance_) :: </xsl:text><xsl:value-of select="$class"/><xsl:text>))

new_ :: IO </xsl:text><xsl:value-of select="$class"/><xsl:text>
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: </xsl:text><xsl:value-of select="$class"/><xsl:text> -&gt; IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


init :: (JavaObjectClass this_) =&gt; this_ -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources -&gt; IO (())
init object_ a1 a2 = jmethod object_ "init" (\() -&gt; (init_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$class"/><xsl:text>))) () a1 a2

init_super :: (JavaObjectClass this_) =&gt; this_ -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources -&gt; IO (())
init_super object_ a1 a2 = (init_impl (javaCast object_ :: </xsl:text><xsl:value-of select="$class"/><xsl:text>)) a1 a2

init_impl :: </xsl:text><xsl:value-of select="$class"/><xsl:text> -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources -&gt; GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources -&gt; IO (())
init_impl this imageResources resources = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).cONSTRUCTOR) e)
            ) $ do
            scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil.getInstance))).scale))
            scaleLayout &lt;- jpure (</xsl:text><xsl:value-of select="1 + number(contains($scene/name,'Scaled'))"/><xsl:text>)
            scaleTouchButtons &lt;- </xsl:text><xsl:choose><xsl:when test="$GD_CURRENT_INDEX=1"><xsl:text>(GDConfig.getGameScale ((jio (GDConfig.getInstance))) (</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>) (</xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>) (</xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>))</xsl:text></xsl:when><xsl:otherwise><xsl:text>jpure (1.0)</xsl:text></xsl:otherwise></xsl:choose><xsl:text>
            baseLayerScale &lt;- jpure (scale)
            abToGBUtil &lt;- (ABToGBUtil.getInstance)
            allBinaryGameLayerManager &lt;- jpure ((jget (abToGBUtil).allBinaryGameLayerManager))
            when True $ do
                width &lt;- jpure (</xsl:text><xsl:choose><xsl:when test="width &gt; 0"><xsl:text></xsl:text><xsl:value-of select="width"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text>(jio (Rectangle.getWidth ((jget (imageResources).</xsl:text><xsl:value-of select="$field"/><xsl:text>Rectangle))))</xsl:text></xsl:otherwise></xsl:choose><xsl:text>)
                height &lt;- jpure (</xsl:text><xsl:choose><xsl:when test="height &gt; 0"><xsl:text></xsl:text><xsl:value-of select="height"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text>(jio (Rectangle.getHeight ((jget (imageResources).</xsl:text><xsl:value-of select="$field"/><xsl:text>Rectangle))))</xsl:text></xsl:otherwise></xsl:choose><xsl:text>)
                customScale &lt;- jpure (1.0)
                tempX &lt;- jpure ((</xsl:text><xsl:choose><xsl:when test="x &lt; 0"><xsl:text>(Prelude.fromIntegral ((Prelude.negate </xsl:text><xsl:value-of select="-x"/><xsl:text>) :: Int))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(x,'0.0########')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * baseLayerScale))
                tempY &lt;- jpure ((</xsl:text><xsl:choose><xsl:when test="y &lt; 0"><xsl:text>(Prelude.fromIntegral ((Prelude.negate </xsl:text><xsl:value-of select="-y"/><xsl:text>) :: Int))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(y,'0.0########')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * baseLayerScale))
                </xsl:text><xsl:value-of select="$field"/><xsl:text>X &lt;- jpure ((Prelude.truncate tempX))
                </xsl:text><xsl:value-of select="$field"/><xsl:text>Y &lt;- jpure ((Prelude.truncate tempY))
                readIORef ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayerList)).objectArray &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jget (this).nullUtil)).nULL_OBJECT_ARRAY)) $ do
                    Control.Monad.void (BasicArrayList.ensureCapacity ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayerList)) 1)
                </xsl:text><xsl:value-of select="$field"/><xsl:text> &lt;- jpure ((javaCast (jio (GDObjectFactory.get ((jget ((jget (this).gdObjectsFactory)).</xsl:text><xsl:value-of select="$field"/><xsl:text>GDObjectFactory)) width height (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$upperField"/><xsl:text>_OBJECT_NAME))) :: </xsl:text><xsl:choose><xsl:when test="count(/game/layouts/objects[name=current()/name]) &gt; 1"><xsl:text>GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text></xsl:text><xsl:value-of select="name"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="name"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>.</xsl:text><xsl:choose><xsl:when test="count(/game/layouts/objects[name=current()/name]) &gt; 1"><xsl:text>GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text></xsl:text><xsl:value-of select="name"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="name"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>))
                Control.Monad.void (</xsl:text><xsl:choose><xsl:when test="count(/game/layouts/objects[name=current()/name]) &gt; 1"><xsl:text>GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text></xsl:text><xsl:value-of select="name"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="name"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>.set </xsl:text><xsl:value-of select="$field"/><xsl:text> (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) </xsl:text><xsl:value-of select="$field"/><xsl:text>X </xsl:text><xsl:value-of select="$field"/><xsl:text>Y </xsl:text><xsl:value-of select="$z"/><xsl:text>)
                jset (JavaFieldOf.jfieldOf @"customScale" (</xsl:text><xsl:value-of select="$field"/><xsl:text>)) (customScale :: Float)
                index &lt;- (BasicArrayList.size ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayerList)))
                stringBuilder &lt;- (StringMaker.new_)
                </xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayer &lt;- (GDGameLayerFactory.create ((jget (resources).</xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayerFactory)) </xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text> (jio (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append stringBuilder (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$upperField"/><xsl:text>_OBJECT_NAME)))) (jget ((jio (CommonSeps.getInstance))).uNDERSCORE)))) index))))) (javaCast </xsl:text><xsl:value-of select="$field"/><xsl:text>) scale scale (GDConditionWithGroupActions.nULL_GD_CONDITION_WITH_GROUP_ACTIONS))
                Control.Monad.void (GDGameLayer.setAllBinaryGameLayerManager </xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayer allBinaryGameLayerManager)
                Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayerList)) </xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayer)
                Control.Monad.void (BasicArrayList.add ((jget ((jget (this).globals)).</xsl:text><xsl:value-of select="$field"/><xsl:text>GDInstanceGDGameLayerList)) </xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayer)
                Control.Monad.void (GDGameLayer.updateGDObject </xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayer (jget ((jget ((jget (this).gdUtil)).globalsGameTickTimeDelayHelper)).timeDelta))
                Control.Monad.void (AllBinaryGameLayerManager.insert allBinaryGameLayerManager (javaCast </xsl:text><xsl:value-of select="$field"/><xsl:text>GDGameLayer))
        pure ()


</xsl:text></xsl:for-each></xsl:template></xsl:stylesheet>