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
-- package org.allbinary.game.level
module GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder where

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
import qualified ByteArrayInputStream -- java.io.ByteArrayInputStream
import qualified InputStream -- java.io.InputStream
import qualified Arrays -- java.util.Arrays
import qualified Image -- javax.microedition.lcdui.Image
import qualified TiledLayer -- javax.microedition.lcdui.game.TiledLayer
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified ArtificialIntelligenceInterfaceFactoryInterfaceFactory -- org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources
import qualified GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals
import qualified GDGameGlobals -- org.allbinary.game.canvas.GDGameGlobals
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified AllBinaryJ2METiledLayer -- org.allbinary.game.layer.AllBinaryJ2METiledLayer
import qualified AllBinaryTiledLayer -- org.allbinary.game.layer.AllBinaryTiledLayer
import qualified GDCustomGameLayer -- org.allbinary.game.layer.GDCustomGameLayer
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified TempMapMovementBehavior -- org.allbinary.game.layer.special.TempMapMovementBehavior
import qualified TempNoMapMovementBehavior -- org.allbinary.game.layer.special.TempNoMapMovementBehavior
import qualified TempMovementBehaviorFactory -- org.allbinary.game.layer.special.TempMovementBehaviorFactory
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GDGeographicMap -- org.allbinary.game.map.GDGeographicMap
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified GDResources -- org.allbinary.game.gd.resource.GDResources
import qualified GDLazyResources -- org.allbinary.game.gd.resource.GDLazyResources
import qualified StaticTileLayerIntoPositionViewPosition -- org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified DisplayInfoSingleton -- org.allbinary.graphics.displayable.DisplayInfoSingleton
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified DisplayChangeEvent -- org.allbinary.graphics.displayable.event.DisplayChangeEvent
import qualified DisplayChangeEventHandler -- org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
import qualified DisplayChangeEventListener -- org.allbinary.graphics.displayable.event.DisplayChangeEventListener
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified LayerInterfaceFactory -- org.allbinary.layer.LayerInterfaceFactory
import qualified LayerInterfaceVisitor -- org.allbinary.layer.LayerInterfaceVisitor
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified PlatformAssetManager -- org.allbinary.logic.system.PlatformAssetManager
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified BasicGeographicMapUtil -- org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
import qualified BasicGeographicMapCellPositionFactory -- org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified GeographicMapInterface -- org.allbinary.media.graphics.geography.map.GeographicMapInterface
import qualified TileSetToGeographicMapUtil -- org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TiledMapLoaderFromJSONFactory -- org.mapeditor.loader.TiledMapLoaderFromJSONFactory
import qualified TileLayer -- org.mapeditor.core.TileLayer
import qualified TileSet -- org.mapeditor.core.TileSet
import qualified TiledMap -- org.mapeditor.core.TiledMap
import qualified GDJSONMapReader -- org.mapeditor.io.GDJSONMapReader
import qualified TiledJSONUtil -- org.mapeditor.io.TiledJSONUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig

default (Int, Int64, Double)

-- implements LayerInterfaceVisitor
data GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , commonSeps :: IORef (CommonSeps.CommonSeps)
    , cOLORS :: IORef (JavaArray (BasicColor.BasicColor))
    , gdResources :: IORef (GDResources.GDResources)
    , layerManager :: IORef (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
    , generatedWidth :: IORef (Int)
    , generatedHeight :: IORef (Int)
    }

instance JavaNull GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder where
    javaNull = javaNullRecord "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder"

instance JavaEquals GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder where
    (==) = jrecordEquals

instance JavaObjectClass GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder"

instance (a ~ (LogUtil.LogUtil)) =&gt; JavaFieldOf.JFieldOf "logUtil" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) =&gt; JavaFieldOf.JFieldOf "commonStrings" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder a where
    jfieldOf object = object.commonStrings

instance (a ~ (CommonSeps.CommonSeps)) =&gt; JavaFieldOf.JFieldOf "commonSeps" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder a where
    jfieldOf object = object.commonSeps

instance (a ~ (JavaArray (BasicColor.BasicColor))) =&gt; JavaFieldOf.JFieldOf "cOLORS" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder a where
    jfieldOf object = object.cOLORS

instance (a ~ (GDResources.GDResources)) =&gt; JavaFieldOf.JFieldOf "gdResources" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder a where
    jfieldOf object = object.gdResources

instance (a ~ (AllBinaryGameLayerManager.AllBinaryGameLayerManager)) =&gt; JavaFieldOf.JFieldOf "layerManager" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder a where
    jfieldOf object = object.layerManager

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "generatedWidth" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder a where
    jfieldOf object = object.generatedWidth

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "generatedHeight" GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder a where
    jfieldOf object = object.generatedHeight

toString :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString object_ = jmethod object_ "toString" (\() -&gt; jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
newRecord_ = do
    header_ &lt;- newJavaHeader
    logUtil &lt;- newIORef javaNull
    commonStrings &lt;- newIORef javaNull
    commonSeps &lt;- newIORef javaNull
    cOLORS &lt;- newIORef javaNull
    gdResources &lt;- newIORef javaNull
    layerManager &lt;- newIORef javaNull
    generatedWidth &lt;- newIORef 0
    generatedHeight &lt;- newIORef 0
    let this = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder header_ logUtil commonStrings commonSeps cOLORS gdResources layerManager generatedWidth generatedHeight
    jregisterLevel header_ this
    LayerInterfaceVisitor.registerInterface_ header_
    jregisterMethod header_ "init" (\() -&gt; init_impl this)
    jregisterMethod header_ "build" (\() -&gt; build_impl this)
    jregisterMethod header_ "visit" (\() -&gt; visit_impl this)
    pure this

initFields_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder -&gt; IO ()
initFields_ this = do
    jset this.logUtil =&lt;&lt; (LogUtil.getInstance)
    jset this.commonStrings =&lt;&lt; (CommonStrings.getInstance)
    jset this.commonSeps =&lt;&lt; (CommonSeps.getInstance)
    jset this.cOLORS ((jarrayFromList [(jget ((jio (BasicColorFactory.getInstance))).rED), (jget ((jio (BasicColorFactory.getInstance))).gREEN)]))
    jset this.gdResources =&lt;&lt; (GDResources.getInstance)
    pure ()

new_1 :: AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
new_1 layerManager = do
    this &lt;- newRecord_
    init_1 this layerManager
    pure this

init_1 :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder -&gt; AllBinaryGameLayerManager.AllBinaryGameLayerManager -&gt; IO ()
init_1 this layerManager = do
        initFields_ this
        jset (this).layerManager (layerManager)
        pure ()


-- throws Exception
init :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
init object_ = jmethod object_ "init" (\() -&gt; (init_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder))) ()

init_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
init_super object_ = (init_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder))

init_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder -&gt; IO (())
init_impl this = do
        scale &lt;- jpure ((jget ((jio (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.getInstance))).scale))
        scaleLayout &lt;- jpure (</xsl:text><xsl:value-of select="1 + number(contains(name,'Scaled'))"/><xsl:text>)
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>        scaleTouchButtons &lt;- jpure (1.0)
</xsl:text></xsl:when><xsl:otherwise><xsl:text>        scaleTouchButtons &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>) (</xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>) (</xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>))
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>        layerInterfaceFactory &lt;- (LayerInterfaceFactory.getInstance)
        Control.Monad.void (LayerInterfaceFactory.init layerInterfaceFactory)
        assignedValue &lt;- (TempNoMapMovementBehavior.getInstance)
        jset ((jio (TempMovementBehaviorFactory.getInstance))).movementBehavior (javaCast assignedValue)
        artificialIntelligenceInterfaceFactoryInterfaceFactory &lt;- (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance)
        Control.Monad.void (ArtificialIntelligenceInterfaceFactoryInterfaceFactory.clear artificialIntelligenceInterfaceFactoryInterfaceFactory)
        pure ()


-- throws Exception
build :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
build object_ = jmethod object_ "build" (\() -&gt; (build_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder))) ()

build_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
build_super object_ = (build_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder))

build_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder -&gt; IO (())
build_impl this = do
        Control.Monad.void (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.init this)
        pure ()


-- throws Exception
visit :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
visit object_ a1 = jmethod object_ "visit" (\() -&gt; (visit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder))) () a1

visit_super :: (JavaObjectClass this_) =&gt; this_ -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
visit_super object_ a1 = (visit_impl (javaCast object_ :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder)) a1

visit_impl :: GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder -&gt; AllBinaryLayer.AllBinaryLayer -&gt; IO (())
visit_impl this layerInterface = do
        Control.Monad.void (AllBinaryLayer.setVisible layerInterface True)
        Control.Monad.void (AllBinaryGameLayerManager.append ((jget (this).layerManager)) layerInterface)
        pure ()


</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
