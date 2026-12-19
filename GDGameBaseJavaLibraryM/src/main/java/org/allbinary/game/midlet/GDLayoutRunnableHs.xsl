<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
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
-- package org.allbinary.game.midlet
module GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable where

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
import qualified DemoGameMidletEvent -- same package or java.lang
import qualified DemoGameMidletStateFactory -- same package or java.lang
import qualified DemoGameMidlet -- same package or java.lang
import qualified DemoGameMidletEventHandler -- same package or java.lang
import qualified GameCanvasRunnableInterface -- same package or java.lang
import qualified AllBinaryMidlet -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified InputMapping -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified GDGameMIDlet -- org.allbinary.game.GDGameMIDlet
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified MyCommandsFactory -- org.allbinary.graphics.displayable.command.MyCommandsFactory
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified Runnable

default (Int, Int64, Double)

-- implements Runnable
data GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , demoGameMidlet :: IORef (GDGameMIDlet.GDGameMIDlet)
    , hashtable :: IORef (ABHashtable.ABHashtable)
    , startGameMidletEvent :: IORef (DemoGameMidletEvent.DemoGameMidletEvent)
    }

instance JavaNull GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable where
    javaNull = javaNullRecord "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable"

instance JavaEquals GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable where
    (==) = jrecordEquals

instance JavaObjectClass GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable"

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) =&gt; JavaFieldOf.JFieldOf "commonStrings" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable a where
    jfieldOf object = object.commonStrings

instance (a ~ (GDGameMIDlet.GDGameMIDlet)) =&gt; JavaFieldOf.JFieldOf "demoGameMidlet" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable a where
    jfieldOf object = object.demoGameMidlet

instance (a ~ (ABHashtable.ABHashtable)) =&gt; JavaFieldOf.JFieldOf "hashtable" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable a where
    jfieldOf object = object.hashtable

instance (a ~ (DemoGameMidletEvent.DemoGameMidletEvent)) =&gt; JavaFieldOf.JFieldOf "startGameMidletEvent" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable a where
    jfieldOf object = object.startGameMidletEvent

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable
newRecord_ = do
    header_ &lt;- newJavaHeader
    logUtil &lt;- newIORef javaNull
    commonStrings &lt;- newIORef javaNull
    demoGameMidlet &lt;- newIORef javaNull
    hashtable &lt;- newIORef javaNull
    startGameMidletEvent &lt;- newIORef javaNull
    let this = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable header_ logUtil commonStrings demoGameMidlet hashtable startGameMidletEvent
    jregisterLevel header_ this
    Runnable.registerInterface_ header_
    jregisterMethod header_ "run" (\() -&gt; run_impl this)
    pure this

initFields_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.commonStrings =&lt;&lt; (CommonStrings.getInstance)
    pure ()

new_2 :: DemoGameMidlet.DemoGameMidlet -&gt; ABHashtable.ABHashtable -&gt; IO GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable
new_2 demoGameMidlet hashtable = do
    this &lt;- newRecord_
    init_2 this demoGameMidlet hashtable
    pure this

init_2 :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable -&gt; DemoGameMidlet.DemoGameMidlet -&gt; ABHashtable.ABHashtable -&gt; IO ()
init_2 this demoGameMidlet hashtable = do
        initFields_ this
        jset (this).demoGameMidlet ((javaCast demoGameMidlet :: GDGameMIDlet.GDGameMIDlet))
        jset (this).hashtable (hashtable)
        assignedValue &lt;- (DemoGameMidletEvent.new_2 this (jget ((jio (DemoGameMidletStateFactory.getInstance))).sTART_GAME))
        jset (this).startGameMidletEvent (assignedValue)
        pure ()


run :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
run object_ = jmethod object_ "run" (\() -&gt; (run_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable))) ()

run_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
run_super object_ = (run_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable))

run_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnable -&gt; IO (())
run_impl this = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).rUN) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART_RUNNABLE) this (jget ((jget (this).commonStrings)).rUN))
            Control.Monad.void (GDGameMIDlet.commandAction ((jget (this).demoGameMidlet)) (jget ((jio (MyCommandsFactory.getInstance))).sET_DISPLAYABLE) (javaCast (jio (ProgressCanvasFactory.getInstance))))
            Control.Monad.void (GDGameMIDlet.stopGameCanvasRunnableInterface ((jget (this).demoGameMidlet)))
            Control.Monad.void (GDGameMIDlet.setGameCanvasRunnableInterface ((jget (this).demoGameMidlet)) (jio (GDGameMIDlet.createGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>CanvasRunnableInterface_j0 ((jget (this).demoGameMidlet)))))
            Control.Monad.void (GameCanvasRunnableInterface.setLoadStateHashtable ((jio (GDGameMIDlet.getGameCanvasRunnableInterface ((jget (this).demoGameMidlet))))) (jget (this).hashtable))
            Control.Monad.void (GDGameMIDlet.startGameCanvasRunnableInterface ((jget (this).demoGameMidlet)))
            Control.Monad.void (DemoGameMidletEventHandler.fireEvent ((jio (DemoGameMidletEventHandler.getInstance))) (javaCast (jget (this).startGameMidletEvent)))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eND_RUNNABLE) this (jget ((jget (this).commonStrings)).rUN))
        pure ()


</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
