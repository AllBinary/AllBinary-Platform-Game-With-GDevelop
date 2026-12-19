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
module GDGameMIDlet (module GDGameMIDlet, module SpecialDemoGameMidlet) where

import SpecialDemoGameMidlet hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getHelpPaintable, getHelpPaintable_super, getHelpPaintable_impl, createDemoGameCanvasRunnableInterface, createDemoGameCanvasRunnableInterface_super, createDemoGameCanvasRunnableInterface_impl, </xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text>createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0, createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0_super, createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0_impl, createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface, createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1, createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1_super, createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1_impl, createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface, setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface, setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_super, setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_impl, </xsl:text><xsl:if test="position()=1"><xsl:text>createGameCanvasRunnable, createGameCanvasRunnable_super, createGameCanvasRunnable_impl, </xsl:text></xsl:if><xsl:text></xsl:text></xsl:for-each><xsl:text>createHighScoresCanvas, createHighScoresCanvas_super, createHighScoresCanvas_impl, getHighestLevel, getHighestLevel_super, getHighestLevel_impl, createGameLayerManager, createGameLayerManager_super, createGameLayerManager_impl, mediaShutdown, mediaShutdown_super, mediaShutdown_impl, setDisplay, setDisplay_super, setDisplay_impl, startGameCanvasRunnableInterface, startGameCanvasRunnableInterface_super, startGameCanvasRunnableInterface_impl, commandAction, commandAction_super, commandAction_impl, gameTickTimeDelayHelper, gameGlobalsFactory)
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
import qualified GDGameCommandFactory -- same package or java.lang
import qualified TimeDelayHelper -- same package or java.lang
import qualified ProgressCanvas -- same package or java.lang
import qualified ThreadPool -- same package or java.lang
import qualified AbeClientInformationInterface -- same package or java.lang
import qualified DemoGameMidlet -- same package or java.lang
import qualified GameMidlet -- same package or java.lang
import qualified ProgressMidlet -- same package or java.lang
import qualified AllBinaryMidlet -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified InputMappingHelpPaintable -- same package or java.lang
import qualified AllBinaryGameCanvas -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified GameCommandCanvas -- same package or java.lang
import qualified HighScoresBase -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified InputMapping -- same package or java.lang
import qualified Command -- javax.microedition.lcdui.Command
import qualified Displayable -- javax.microedition.lcdui.Displayable
</xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text>import qualified GDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>Canvas -- org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>Canvas
import qualified GDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnable -- org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnable
</xsl:text></xsl:for-each><xsl:text>import qualified RunnableCanvas -- org.allbinary.canvas.RunnableCanvas
import qualified GDGameInputMappingHelpPaintable -- org.allbinary.game.canvas.GDGameInputMappingHelpPaintable
import qualified GDGameSoftwareInfo -- org.allbinary.game.canvas.GDGameSoftwareInfo
import qualified GameCommandsFactory -- org.allbinary.game.commands.GameCommandsFactory
import qualified GDGameLayerManager -- org.allbinary.game.layer.GDGameLayerManager
import qualified GDGameSoundsFactory -- org.allbinary.media.audio.GDGameSoundsFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified GameInfo -- org.allbinary.game.GameInfo
import qualified GameMode -- org.allbinary.game.GameMode
import qualified GameTypeFactory -- org.allbinary.game.GameTypeFactory
import qualified LicenseCheckRunnableFactory -- org.allbinary.game.midlet.LicenseCheckRunnableFactory
import qualified LicensedDemoSetupFactory -- org.allbinary.game.midlet.LicensedDemoSetupFactory
import qualified PlayerTypesFactory -- org.allbinary.game.PlayerTypesFactory
import qualified HighScoresCanvasNoInputProcessorFactory -- org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory
import qualified GameCanvasRunnableInterface -- org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
import qualified GroupFactory -- org.allbinary.game.identification.GroupFactory
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified LicenseLevelUtil -- org.allbinary.game.midlet.LicenseLevelUtil
import qualified LicenseLoadingTypeFactory -- org.allbinary.game.midlet.LicenseLoadingTypeFactory
import qualified SpecialDemoGameMidlet -- org.allbinary.game.midlet.SpecialDemoGameMidlet
import qualified HelpPaintable -- org.allbinary.game.paint.help.HelpPaintable
import qualified BasicHighScoresFactory -- org.allbinary.game.score.BasicHighScoresFactory
import qualified NoHighScoresFactory -- org.allbinary.game.score.NoHighScoresFactory
import qualified HighScoresPaintable -- org.allbinary.game.score.HighScoresPaintable
import qualified HighScoresCanvas -- org.allbinary.game.score.displayable.HighScoresCanvas
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified OpenGLESImageExclusionUtil -- org.allbinary.image.opengles.OpenGLESImageExclusionUtil
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified ClientInformationFactory -- org.allbinary.logic.system.security.licensing.ClientInformationFactory
import qualified AllBinaryMediaManagerShutdown -- org.allbinary.media.audio.AllBinaryMediaManagerShutdown
import qualified EarlySoundsFactory -- org.allbinary.media.audio.EarlySoundsFactory
import qualified MidletStrings -- org.allbinary.midlet.MidletStrings
import qualified PrimaryThreadPool -- org.allbinary.thread.PrimaryThreadPool
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified ABHashtable -- org.allbinary.util.ABHashtable

default (Int, Int64, Double)

data GDGameMIDlet = GDGameMIDlet
    { header_ :: JavaHeader
    , base :: SpecialDemoGameMidlet.SpecialDemoGameMidlet
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    , gameGlobalsFactory :: IORef (GameGlobalsFactory.GameGlobalsFactory)
    }

instance JavaNull GDGameMIDlet where
    javaNull = javaNullRecord "GDGameMIDlet"

instance JavaEquals GDGameMIDlet where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameMIDlet where
    (==) = jrecordEquals

instance JavaObjectClass GDGameMIDlet where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.GDGameMIDlet"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialDemoGameMidlet.SpecialDemoGameMidlet) a =&gt; JavaFieldOf.JFieldOf n GDGameMIDlet a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) =&gt; JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GDGameMIDlet a where
    jfieldOf object = object.gameTickTimeDelayHelper

instance (a ~ (GameGlobalsFactory.GameGlobalsFactory)) =&gt; JavaFieldOf.JFieldOf "gameGlobalsFactory" GDGameMIDlet a where
    jfieldOf object = object.gameGlobalsFactory

newRecord_ :: IO GDGameMIDlet
newRecord_ = do
    base &lt;- SpecialDemoGameMidlet.newRecord_
    let header_ = base.header_
    gameTickTimeDelayHelper &lt;- newIORef javaNull
    gameGlobalsFactory &lt;- newIORef javaNull
    let this = GDGameMIDlet header_ base gameTickTimeDelayHelper gameGlobalsFactory
    jregisterLevel header_ this
    jregisterMethod header_ "getHelpPaintable" (\() -&gt; getHelpPaintable_impl this)
    jregisterMethod header_ "createDemoGameCanvasRunnableInterface" (\() -&gt; createDemoGameCanvasRunnableInterface_impl this)
</xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text>    jregisterMethod header_ "createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface" (\() -&gt; createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0_impl this)
    jregisterMethod header_ "createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_1" (\() -&gt; createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1_impl this)
    jregisterMethod header_ "setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface" (\() -&gt; setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_impl this)
</xsl:text><xsl:if test="position()=1"><xsl:text>    jregisterMethod header_ "createGameCanvasRunnable" (\() -&gt; createGameCanvasRunnable_impl this)
</xsl:text></xsl:if><xsl:text></xsl:text></xsl:for-each><xsl:text>    jregisterMethod header_ "createHighScoresCanvas" (\() -&gt; createHighScoresCanvas_impl this)
    jregisterMethod header_ "getHighestLevel" (\() -&gt; getHighestLevel_impl this)
    jregisterMethod header_ "createGameLayerManager" (\() -&gt; createGameLayerManager_impl this)
    jregisterMethod header_ "mediaShutdown" (\() -&gt; mediaShutdown_impl this)
    jregisterMethod header_ "setDisplay" (\() -&gt; setDisplay_impl this)
    jregisterMethod header_ "startGameCanvasRunnableInterface" (\() -&gt; startGameCanvasRunnableInterface_impl this)
    jregisterMethod header_ "commandAction" (\() -&gt; commandAction_impl this)
    pure this

initFields_ :: GDGameMIDlet -&gt; IO ()
initFields_ this = do
    jset this.gameTickTimeDelayHelper =&lt;&lt; (GameTickTimeDelayHelperFactory.getInstance)
    jset this.gameGlobalsFactory =&lt;&lt; (GameGlobalsFactory.getInstance)
    pure ()

new_1 :: ClientInformationFactory.ClientInformationFactory -&gt; IO GDGameMIDlet
new_1 clientInformationFactory = do
    this &lt;- newRecord_
    init_1 this clientInformationFactory
    pure this

init_1 :: GDGameMIDlet -&gt; ClientInformationFactory.ClientInformationFactory -&gt; IO ()
init_1 this clientInformationFactory = do
        SpecialDemoGameMidlet.init_4 this.base (clientInformationFactory) (jget ((jio (LicenseLoadingTypeFactory.getIntance))).oTHER) (jio (LicensedDemoSetupFactory.new_)) (jio (LicenseCheckRunnableFactory.new_))
        initFields_ this
        pure () -- super(...) is in the record above
        sIZE &lt;- jpure (26)
        groupNames &lt;- jpure ((jnewArray (sIZE) javaNull))
        gROUP_ &lt;- jpure ("Group ")
        stringBuilder &lt;- (StringMaker.new_)
        forM_ [0 .. sIZE - 1] $ \index -&gt; javaIteration (pure ()) $ do
            Control.Monad.void (StringMaker.delete stringBuilder 0 (jio (StringMaker.length stringBuilder)))
            assignedValue &lt;- (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append stringBuilder gROUP_))) index))))
            jsetIndex groupNames (index) (assignedValue)
        Control.Monad.void (GroupFactory.init ((jio (GroupFactory.getInstance))) (Prelude.fromIntegral sIZE) groupNames)
        Control.Monad.void (GroupLayerManagerListener.init ((jio (GroupLayerManagerListener.getInstance))) sIZE)
        openGLESImageExclusionUtil &lt;- (OpenGLESImageExclusionUtil.getInstance)
        pure ()
        pure ()


-- throws Exception
getHelpPaintable :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (HelpPaintable.HelpPaintable)
getHelpPaintable object_ = jmethod object_ "getHelpPaintable" (\() -&gt; (getHelpPaintable_impl (javaCast object_ :: GDGameMIDlet))) ()

getHelpPaintable_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (HelpPaintable.HelpPaintable)
getHelpPaintable_super object_ = (getHelpPaintable_impl (javaCast object_ :: GDGameMIDlet))

getHelpPaintable_impl :: GDGameMIDlet -&gt; IO (HelpPaintable.HelpPaintable)
getHelpPaintable_impl this = do
        (GDGameInputMappingHelpPaintable.getInstance)


</xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text></xsl:text><xsl:if test="position()=1"><xsl:text>-- throws Exception
createDemoGameCanvasRunnableInterface :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createDemoGameCanvasRunnableInterface object_ = jmethod object_ "createDemoGameCanvasRunnableInterface" (\() -&gt; (createDemoGameCanvasRunnableInterface_impl (javaCast object_ :: GDGameMIDlet))) ()

createDemoGameCanvasRunnableInterface_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createDemoGameCanvasRunnableInterface_super object_ = (createDemoGameCanvasRunnableInterface_impl (javaCast object_ :: GDGameMIDlet))

createDemoGameCanvasRunnableInterface_impl :: GDGameMIDlet -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createDemoGameCanvasRunnableInterface_impl this = do
        (GDGameMIDlet.createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0 this)


</xsl:text></xsl:if><xsl:text></xsl:text><xsl:if test="position()=2 or last()=1"><xsl:text>-- throws Exception
createGameCanvasRunnable :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createGameCanvasRunnable object_ a1 = jmethod object_ "createGameCanvasRunnable" (\() -&gt; (createGameCanvasRunnable_impl (javaCast object_ :: GDGameMIDlet))) () a1

createGameCanvasRunnable_super :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createGameCanvasRunnable_super object_ a1 = (createGameCanvasRunnable_impl (javaCast object_ :: GDGameMIDlet)) a1

createGameCanvasRunnable_impl :: GDGameMIDlet -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createGameCanvasRunnable_impl this allBinaryGameLayerManager = do
        (GDGameMIDlet.createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1 this allBinaryGameLayerManager)


</xsl:text></xsl:if><xsl:text>-- throws Exception
createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0 :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0 object_ = jmethod object_ "createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface" (\() -&gt; (createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0_impl (javaCast object_ :: GDGameMIDlet))) ()

createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0_super object_ = (createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0_impl (javaCast object_ :: GDGameMIDlet))

createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0_impl :: GDGameMIDlet -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0_impl this = do
        (fmap (\value_ -&gt; javaCast value_ :: GameCanvasRunnableInterface.GameCanvasRunnableInterface) (GDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>Canvas.new_3 (jget (JavaFieldOf.jfieldOf @"abeClientInformation" (this))) (javaCast this) (jio (GDGameMIDlet.createGameLayerManager this))))


-- throws Exception
createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1 :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1 object_ a1 = jmethod object_ "createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_1" (\() -&gt; (createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1_impl (javaCast object_ :: GDGameMIDlet))) () a1

createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1_super :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1_super object_ a1 = (createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1_impl (javaCast object_ :: GDGameMIDlet)) a1

createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1_impl :: GDGameMIDlet -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1_impl this allBinaryGameLayerManager = do
        (fmap (\value_ -&gt; javaCast value_ :: GameCanvasRunnableInterface.GameCanvasRunnableInterface) (GDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>Canvas.new_3 (jget (JavaFieldOf.jfieldOf @"abeClientInformation" (this))) (javaCast this) allBinaryGameLayerManager))

-- The Java overloads of createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface by their parameter count
class JArity_GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface f_ where
    createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface :: f_
instance (JavaObjectClass this_, r_ ~ (GameCanvasRunnableInterface.GameCanvasRunnableInterface)) =&gt; JArity_GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface (this_ -&gt; IO r_) where
    createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface = createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j0
instance (JavaObjectClass this_, a1 ~ (AllBinaryGameLayerManager.AllBinaryGameLayerManager), r_ ~ (GameCanvasRunnableInterface.GameCanvasRunnableInterface)) =&gt; JArity_GDGameMIDlet_createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface (this_ -&gt; a1 -&gt; IO r_) where
    createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface = createGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_j1


-- throws Exception
setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface object_ = jmethod object_ "setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface" (\() -&gt; (setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_impl (javaCast object_ :: GDGameMIDlet))) ()

setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_super object_ = (setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_impl (javaCast object_ :: GDGameMIDlet))

setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_impl :: GDGameMIDlet -&gt; IO (())
setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this "setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>Canvas")
        Control.Monad.void (ProgressCanvas.start ((jio (ProgressCanvasFactory.getInstance))))
        hashtable &lt;- (SpecialDemoGameMidlet.getStartStateHashtable this)
        Control.Monad.void (SpecialDemoGameMidlet.setStartStateHashtable this (jget ((jio (StdUtil.getInstance))).nULL_TABLE))
        Control.Monad.void (ThreadPool.runTask ((jio (PrimaryThreadPool.getInstance))) (javaCast (jio (GDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnable.new_2 (javaCast this) hashtable))))
        pure ()


</xsl:text></xsl:for-each><xsl:text>-- throws Exception
createHighScoresCanvas :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (HighScoresCanvas.HighScoresCanvas)
createHighScoresCanvas object_ = jmethod object_ "createHighScoresCanvas" (\() -&gt; (createHighScoresCanvas_impl (javaCast object_ :: GDGameMIDlet))) ()

createHighScoresCanvas_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (HighScoresCanvas.HighScoresCanvas)
createHighScoresCanvas_super object_ = (createHighScoresCanvas_impl (javaCast object_ :: GDGameMIDlet))

createHighScoresCanvas_impl :: GDGameMIDlet -&gt; IO (HighScoresCanvas.HighScoresCanvas)
createHighScoresCanvas_impl this = do
        layerManager &lt;- (GDGameMIDlet.createGameLayerManager this)
        (HighScoresCanvas.new_6 (javaCast this) layerManager (jio (AllBinaryGameLayerManager.getGameInfo layerManager)) (jio (HighScoresPaintable.new_)) (javaCast (jio (NoHighScoresFactory.getInstance))) (javaCast (jio (HighScoresCanvasNoInputProcessorFactory.new_))))


getHighestLevel :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Int)
getHighestLevel object_ = jmethod object_ "getHighestLevel" (\() -&gt; (getHighestLevel_impl (javaCast object_ :: GDGameMIDlet))) ()

getHighestLevel_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Int)
getHighestLevel_super object_ = (getHighestLevel_impl (javaCast object_ :: GDGameMIDlet))

getHighestLevel_impl :: GDGameMIDlet -&gt; IO (Int)
getHighestLevel_impl this = do
        Control.Monad.void (PreLogUtil.put "******************Demo Level Limited To: 6" this "getMaxLevel")
        (LicenseLevelUtil.getMaxLevel ((jio (LicenseLevelUtil.getInstance))) (jget GDGameLayerManager.mAX_LEVEL) 6)


createGameLayerManager :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
createGameLayerManager object_ = jmethod object_ "createGameLayerManager" (\() -&gt; (createGameLayerManager_impl (javaCast object_ :: GDGameMIDlet))) ()

createGameLayerManager_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
createGameLayerManager_super object_ = (createGameLayerManager_impl (javaCast object_ :: GDGameMIDlet))

createGameLayerManager_impl :: GDGameMIDlet -&gt; IO (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
createGameLayerManager_impl this = do
        gameInfo &lt;- (GameInfo.new_5 (jget ((jio (GameTypeFactory.getInstance))).sINGLE_PLAYER) (jget GameMode.sERVER) (jget ((jio (PlayerTypesFactory.getInstance))).pLAYER_TYPE_ONE) (jio (GDGameMIDlet.getHighestLevel this)) 1)
        basicColorFactory &lt;- (BasicColorFactory.getInstance)
        backgroundBasicColor &lt;- jpure ((jget (basicColorFactory).bLACK))
        foregroundBasicColor &lt;- jpure ((jget (basicColorFactory).wHITE))
        (fmap (\value_ -&gt; javaCast value_ :: AllBinaryGameLayerManager.AllBinaryGameLayerManager) (GDGameLayerManager.new_3 backgroundBasicColor foregroundBasicColor gameInfo))


-- throws Exception
mediaShutdown :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
mediaShutdown object_ = jmethod object_ "mediaShutdown" (\() -&gt; (mediaShutdown_impl (javaCast object_ :: GDGameMIDlet))) ()

mediaShutdown_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
mediaShutdown_super object_ = (mediaShutdown_impl (javaCast object_ :: GDGameMIDlet))

mediaShutdown_impl :: GDGameMIDlet -&gt; IO (())
mediaShutdown_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this "mediaShutdown - postStopGameCanvasRunnableInterface")
        Control.Monad.void (AllBinaryMediaManagerShutdown.shutdown (javaCast (jio (EarlySoundsFactory.getInstance))))
        Control.Monad.void (AllBinaryMediaManagerShutdown.shutdown (jio (GDGameSoundsFactory.getInstance)))
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this "mediaShutdown - postStopGameCanvasRunnableInterface")
        pure ()


setDisplay :: (JavaObjectClass this_) =&gt; this_ -&gt; Displayable.Displayable -&gt; IO (())
setDisplay object_ a1 = jmethod object_ "setDisplay" (\() -&gt; (setDisplay_impl (javaCast object_ :: GDGameMIDlet))) () a1

setDisplay_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Displayable.Displayable -&gt; IO (())
setDisplay_super object_ a1 = (setDisplay_impl (javaCast object_ :: GDGameMIDlet)) a1

setDisplay_impl :: GDGameMIDlet -&gt; Displayable.Displayable -&gt; IO (())
setDisplay_impl this newDisplay = do
        assignedValue &lt;- jcurrentTimeMillis
        jset ((jget (this).gameGlobalsFactory)).newDisplaybleTime (assignedValue)
        Control.Monad.void (SpecialDemoGameMidlet.setDisplay_super this.base newDisplay)
        pure ()


-- throws Exception
startGameCanvasRunnableInterface :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
startGameCanvasRunnableInterface object_ = jmethod object_ "startGameCanvasRunnableInterface" (\() -&gt; (startGameCanvasRunnableInterface_impl (javaCast object_ :: GDGameMIDlet))) ()

startGameCanvasRunnableInterface_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
startGameCanvasRunnableInterface_super object_ = (startGameCanvasRunnableInterface_impl (javaCast object_ :: GDGameMIDlet))

startGameCanvasRunnableInterface_impl :: GDGameMIDlet -&gt; IO (())
startGameCanvasRunnableInterface_impl this = do
        jset ((jget (this).gameGlobalsFactory)).newCanvas (True)
        Control.Monad.void (SpecialDemoGameMidlet.startGameCanvasRunnableInterface_super this.base)
        pure ()


commandAction :: (JavaObjectClass this_) =&gt; this_ -&gt; Command.Command -&gt; Displayable.Displayable -&gt; IO (())
commandAction object_ a1 a2 = jmethod object_ "commandAction" (\() -&gt; (commandAction_impl (javaCast object_ :: GDGameMIDlet))) () a1 a2

commandAction_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Command.Command -&gt; Displayable.Displayable -&gt; IO (())
commandAction_super object_ a1 a2 = (commandAction_impl (javaCast object_ :: GDGameMIDlet)) a1 a2

commandAction_impl :: GDGameMIDlet -&gt; Command.Command -&gt; Displayable.Displayable -&gt; IO (())
commandAction_impl this command displayable2 = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jio (MidletStrings.getInstance))).cOMMAND_ACTION) e)
            when (command /= (jget ((jio (GameCommandsFactory.getInstance))).eXIT_COMMAND)) $ do
                Control.Monad.void (SpecialDemoGameMidlet.exitProgress this False)
            ) $ do
            gdGameCommandFactory &lt;- (GDGameCommandFactory.getInstance)
            displayable &lt;- (SpecialDemoGameMidlet.getCurrentDisplayable this)
            when (javaInstanceOf displayable "RunnableCanvas") $ do
                runnableCanvas &lt;- jpure ((javaCast displayable :: RunnableCanvas.RunnableCanvas))
                Control.Monad.void (RunnableCanvas.end2 runnableCanvas)
</xsl:text><xsl:for-each select="layouts"><xsl:variable name="className"><xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name,'_',' ')"/></xsl:call-template></xsl:variable>
<xsl:variable name="cmd" select="concat(translate(substring(name,1,1),$upper,$lower),translate(substring(name,2),concat($lower,' '),concat($upper,'_')))"/>
<xsl:text>            </xsl:text><xsl:if test="position() &gt; 1">else </xsl:if><xsl:text>if (jtoObject (command) == jtoObject ((jget (gdGameCommandFactory).</xsl:text><xsl:value-of select="$cmd"/><xsl:text>_GD_LAYOUT))) then do
                (TimeDelayHelper.isTimeTNT ((jget (JavaFieldOf.jfieldOf @"gameStartTimeHelper" (this))))) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
                    Control.Monad.void (GDGameMIDlet.setGDGame</xsl:text><xsl:value-of select="translate($className,' ','')"/><xsl:text>CanvasRunnableInterface this)
                else do
                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Starting Game Too Often" this (jget ((jio (MidletStrings.getInstance))).cOMMAND_ACTION))
</xsl:text></xsl:for-each><xsl:text>            else do
                Control.Monad.void (SpecialDemoGameMidlet.commandAction_super this.base command displayable2)
        pure ()


</xsl:text>
</xsl:template>
</xsl:stylesheet>
