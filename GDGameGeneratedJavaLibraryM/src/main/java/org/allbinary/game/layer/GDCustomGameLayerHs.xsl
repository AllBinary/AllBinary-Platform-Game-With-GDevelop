<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:if test="layouts/objects[type='TileMap::TileMap' or type='TiledSpriteObject::TiledSprite']"><xsl:message terminate="yes">This Haskell desktop layer supports non-tiled layouts.</xsl:message></xsl:if><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDCustomGameLayer (module GDCustomGameLayer, module GDGameLayer) where

import GDGameLayer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, onMeasure, onMeasure_super, onMeasure_impl, upp, upp_super, upp_impl, leftp, leftp_super, leftp_impl, rightp, rightp_super, rightp_impl, reset, reset_super, reset_impl, terrainMove, terrainMove_super, terrainMove_impl, terrainEvent, terrainEvent_super, terrainEvent_impl, setValue, setValue_super, setValue_impl, value, value_super, value_impl, </xsl:text><xsl:for-each select="layouts"><xsl:text>handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>, handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_super, handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_impl, </xsl:text></xsl:for-each><xsl:text>basicGeographicMapUtil, gdBehaviorUtil, gdUtil, gameGlobals, groupCommonFactory, scale)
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
import qualified GDAnimationBehaviorBase -- same package or java.lang
import qualified GDTwodBehavior -- same package or java.lang
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified TiledLayer -- javax.microedition.lcdui.game.TiledLayer
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified IndexedAnimationInterface -- org.allbinary.animation.IndexedAnimationInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified TextInterface -- org.allbinary.animation.text.TextInterface
import qualified Direction -- org.allbinary.direction.Direction
import qualified DirectionFactory -- org.allbinary.direction.DirectionFactory
import qualified GDGameGlobals -- org.allbinary.game.canvas.GDGameGlobals
import qualified GameTypeFactory -- org.allbinary.game.GameTypeFactory
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified InputFeatureFactory -- org.allbinary.game.configuration.feature.InputFeatureFactory
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupCommonFactory -- org.allbinary.game.identification.GroupCommonFactory
import qualified GDSliderAnimationBehavior -- org.allbinary.game.layer.form.GDSliderAnimationBehavior
import qualified GDTextInputAnimationBehavior -- org.allbinary.game.layer.form.GDTextInputAnimationBehavior
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified GameInputProcessorUtil -- org.allbinary.game.input.GameInputProcessorUtil
import qualified GameKeyEventSourceInterface -- org.allbinary.game.input.GameKeyEventSourceInterface
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified PlayerGameInput -- org.allbinary.game.input.PlayerGameInput
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified GameKeyEventHandler -- org.allbinary.game.input.event.GameKeyEventHandler
import qualified Special1GameInputProcessor -- org.allbinary.game.layer.special.Special1GameInputProcessor
import qualified Special2GameInputProcessor -- org.allbinary.game.layer.special.Special2GameInputProcessor
import qualified SpecialFireGameInputProcessor -- org.allbinary.game.layer.special.SpecialFireGameInputProcessor
import qualified SpecialLeftGameInputProcessor -- org.allbinary.game.layer.special.SpecialLeftGameInputProcessor
import qualified SpecialRightGameInputProcessor -- org.allbinary.game.layer.special.SpecialRightGameInputProcessor
import qualified SpecialUpGameInputProcessor -- org.allbinary.game.layer.special.SpecialUpGameInputProcessor
import qualified TempMapMovementBehavior -- org.allbinary.game.layer.special.TempMapMovementBehavior
import qualified TempMovementBehaviorFactory -- org.allbinary.game.layer.special.TempMovementBehaviorFactory
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified RemoteInfo -- org.allbinary.game.multiplayer.layer.RemoteInfo
import qualified BasicAccelerationProperties -- org.allbinary.game.physics.acceleration.BasicAccelerationProperties
import qualified VelocityProperties -- org.allbinary.game.physics.velocity.VelocityProperties
import qualified StaticTileLayerIntoPositionViewPosition -- org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified BasicGeographicMapUtil -- org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCellType -- org.allbinary.media.graphics.geography.map.GeographicMapCellType
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified GeographicMapEventHandler -- org.allbinary.media.graphics.geography.map.GeographicMapEventHandler
import qualified SimpleGeographicMapCellPositionFactory -- org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified ViewPosition -- org.allbinary.view.ViewPosition
import qualified ViewPositionBase -- org.allbinary.view.ViewPositionBase
import qualified ABHashtable -- org.allbinary.util.ABHashtable
</xsl:text><xsl:for-each select="layouts"><xsl:text>import qualified GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil
</xsl:text></xsl:for-each><xsl:text>import qualified TopViewCharacterInterface -- org.allbinary.game.behavior.topview.TopViewCharacterInterface
import qualified GDGameLayer

default (Int, Int64, Double)

-- implements TopViewCharacterInterface
data GDCustomGameLayer = GDCustomGameLayer
    { header_ :: JavaHeader
    , base :: GDGameLayer.GDGameLayer
    , basicGeographicMapUtil :: IORef (BasicGeographicMapUtil.BasicGeographicMapUtil)
    , gdBehaviorUtil :: IORef (GDBehaviorUtil.GDBehaviorUtil)
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , groupCommonFactory :: IORef (GroupCommonFactory.GroupCommonFactory)
    , scale :: IORef (Float)
    }

instance JavaNull GDCustomGameLayer where
    javaNull = javaNullRecord "GDCustomGameLayer"

instance JavaEquals GDCustomGameLayer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCustomGameLayer where
    (==) = jrecordEquals

instance JavaObjectClass GDCustomGameLayer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDCustomGameLayer"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDGameLayer.GDGameLayer) a =&gt; JavaFieldOf.JFieldOf n GDCustomGameLayer a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicGeographicMapUtil.BasicGeographicMapUtil)) =&gt; JavaFieldOf.JFieldOf "basicGeographicMapUtil" GDCustomGameLayer a where
    jfieldOf object = object.basicGeographicMapUtil

instance (a ~ (GDBehaviorUtil.GDBehaviorUtil)) =&gt; JavaFieldOf.JFieldOf "gdBehaviorUtil" GDCustomGameLayer a where
    jfieldOf object = object.gdBehaviorUtil

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GDCustomGameLayer a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GDCustomGameLayer a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GroupCommonFactory.GroupCommonFactory)) =&gt; JavaFieldOf.JFieldOf "groupCommonFactory" GDCustomGameLayer a where
    jfieldOf object = object.groupCommonFactory

instance (a ~ (Float)) =&gt; JavaFieldOf.JFieldOf "scale" GDCustomGameLayer a where
    jfieldOf object = object.scale

newRecord_ :: IO GDCustomGameLayer
newRecord_ = do
    base &lt;- GDGameLayer.newRecord_
    let header_ = base.header_
    basicGeographicMapUtil &lt;- newIORef javaNull
    gdBehaviorUtil &lt;- newIORef javaNull
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    groupCommonFactory &lt;- newIORef javaNull
    scale &lt;- newIORef 0.0
    let this = GDCustomGameLayer header_ base basicGeographicMapUtil gdBehaviorUtil gdUtil gameGlobals groupCommonFactory scale
    jregisterLevel header_ this
    TopViewCharacterInterface.registerInterface_ header_
    jregisterMethod header_ "onMeasure" (\() -&gt; onMeasure_impl this)
    jregisterMethod header_ "upp" (\() -&gt; upp_impl this)
    jregisterMethod header_ "leftp" (\() -&gt; leftp_impl this)
    jregisterMethod header_ "rightp" (\() -&gt; rightp_impl this)
    jregisterMethod header_ "reset" (\() -&gt; reset_impl this)
    jregisterMethod header_ "terrainMove" (\() -&gt; terrainMove_impl this)
    jregisterMethod header_ "terrainEvent" (\() -&gt; terrainEvent_impl this)
    jregisterMethod header_ "setValue" (\() -&gt; setValue_impl this)
    jregisterMethod header_ "value" (\() -&gt; value_impl this)
</xsl:text><xsl:for-each select="layouts"><xsl:text>    jregisterMethod header_ "handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>" (\() -&gt; handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_impl this)
</xsl:text></xsl:for-each><xsl:text>    pure this

initFields_ :: GDCustomGameLayer -&gt; IO ()
initFields_ this = do
    jset this.basicGeographicMapUtil =&lt;&lt; (BasicGeographicMapUtil.getInstance)
    jset this.gdBehaviorUtil =&lt;&lt; (GDBehaviorUtil.getInstance_j0)
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.groupCommonFactory =&lt;&lt; (GroupCommonFactory.getInstance)
    pure ()

new_15 :: Int -&gt; Animation.Animation -&gt; BasicArrayList.BasicArrayList -&gt; BasicArrayList.BasicArrayList -&gt; BasicArrayList.BasicArrayList -&gt; RemoteInfo.RemoteInfo -&gt; JavaArray (Group.Group) -&gt; String -&gt; JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -&gt; JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface) -&gt; Rectangle.Rectangle -&gt; JavaArray (JavaArray (Rectangle.Rectangle)) -&gt; GDObject.GDObject -&gt; GDAnimationBehaviorBase.GDAnimationBehaviorBase -&gt; Bool -&gt; IO GDCustomGameLayer
new_15 layoutIndex primitiveDrawing gameLayerList gameLayerDestroyedList behaviorList remoteInfo groupInterface gdName animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays gdObject animationBehavior resetAnimationBehavior = do
    this &lt;- newRecord_
    init_15 this layoutIndex primitiveDrawing gameLayerList gameLayerDestroyedList behaviorList remoteInfo groupInterface gdName animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays gdObject animationBehavior resetAnimationBehavior
    pure this

init_15 :: GDCustomGameLayer -&gt; Int -&gt; Animation.Animation -&gt; BasicArrayList.BasicArrayList -&gt; BasicArrayList.BasicArrayList -&gt; BasicArrayList.BasicArrayList -&gt; RemoteInfo.RemoteInfo -&gt; JavaArray (Group.Group) -&gt; String -&gt; JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -&gt; JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface) -&gt; Rectangle.Rectangle -&gt; JavaArray (JavaArray (Rectangle.Rectangle)) -&gt; GDObject.GDObject -&gt; GDAnimationBehaviorBase.GDAnimationBehaviorBase -&gt; Bool -&gt; IO ()
init_15 this layoutIndex primitiveDrawing gameLayerList gameLayerDestroyedList behaviorList remoteInfo groupInterface gdName animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays gdObject animationBehavior resetAnimationBehavior = do
        GDGameLayer.init_16 this.base (primitiveDrawing) (gameLayerList) (gameLayerDestroyedList) (behaviorList) (jio (VelocityProperties.new_2 9600 9600)) (remoteInfo) (groupInterface) (gdName) (animationInterfaceFactoryInterfaceArray) (proceduralAnimationInterfaceFactoryInterfaceArray) (layerInfo) (rectangleArrayOfArrays) (jio (ViewPosition.getInstanceD)) (gdObject) (animationBehavior) (resetAnimationBehavior)
        initFields_ this
        pure () -- super(...) is in the record above
        features &lt;- (Features.getInstance)
        openGLFeatureFactory &lt;- (OpenGLFeatureFactory.getInstance)
        isThreed &lt;- newIORef =&lt;&lt; jpure (False :: Bool)
        (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_2D_AND_3D))) &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ || (jio (Features.isFeature features (javaCast (jget (openGLFeatureFactory).oPENGL_3D))))) $ do
            jset isThreed (True)
</xsl:text><xsl:for-each select="layouts"><xsl:text>        when (layoutIndex == </xsl:text><xsl:value-of select="position()-1"/><xsl:text>) $ do
            Control.Monad.void (GDCustomGameLayer.handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text> this)
            assignedValue &lt;- (GDConfig.getScaleThreed ((jio (GDConfig.getInstance))) (jget ((jio (GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil.getInstance))).scale))
            jset (this).scale (assignedValue)
</xsl:text></xsl:for-each><xsl:text>        pure ()


onMeasure :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
onMeasure object_ = jmethod object_ "onMeasure" (\() -&gt; (onMeasure_impl (javaCast object_ :: GDCustomGameLayer))) ()

onMeasure_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
onMeasure_super object_ = (onMeasure_impl (javaCast object_ :: GDCustomGameLayer))

onMeasure_impl :: GDCustomGameLayer -&gt; IO (())
onMeasure_impl this = do
        textInterface &lt;- jpure (((javaCast (jindex ((jget (JavaFieldOf.jfieldOf @"initIndexedAnimationInterfaceArrayP" (this)))) (0)) :: TextInterface.TextInterface)))
        jset ((jget (JavaFieldOf.jfieldOf @"gdObject" (this)))).width ((Prelude.truncate (((Prelude.fromIntegral (jio (TextInterface.getWidth textInterface))) / (jget (this).scale)))))
        assignedValue &lt;- (TextInterface.getFontHeight textInterface)
        jset ((jget (JavaFieldOf.jfieldOf @"gdObject" (this)))).height (assignedValue)
        Control.Monad.void (GDGameLayer.setWidth this (jget ((jget (JavaFieldOf.jfieldOf @"gdObject" (this)))).width))
        Control.Monad.void (GDGameLayer.setHeight this (jget ((jget (JavaFieldOf.jfieldOf @"gdObject" (this)))).height))
        pure ()


upp :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
upp object_ = jmethod object_ "upp" (\() -&gt; (upp_impl (javaCast object_ :: GDCustomGameLayer))) ()

upp_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
upp_super object_ = (upp_impl (javaCast object_ :: GDCustomGameLayer))

upp_impl :: GDCustomGameLayer -&gt; IO (())
upp_impl this = do
        pure ()


leftp :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
leftp object_ = jmethod object_ "leftp" (\() -&gt; (leftp_impl (javaCast object_ :: GDCustomGameLayer))) ()

leftp_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
leftp_super object_ = (leftp_impl (javaCast object_ :: GDCustomGameLayer))

leftp_impl :: GDCustomGameLayer -&gt; IO (())
leftp_impl this = do
        pure ()


rightp :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
rightp object_ = jmethod object_ "rightp" (\() -&gt; (rightp_impl (javaCast object_ :: GDCustomGameLayer))) ()

rightp_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
rightp_super object_ = (rightp_impl (javaCast object_ :: GDCustomGameLayer))

rightp_impl :: GDCustomGameLayer -&gt; IO (())
rightp_impl this = do
        pure ()


-- throws Exception
reset :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset object_ = jmethod object_ "reset" (\() -&gt; (reset_impl (javaCast object_ :: GDCustomGameLayer))) ()

reset_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
reset_super object_ = (reset_impl (javaCast object_ :: GDCustomGameLayer))

reset_impl :: GDCustomGameLayer -&gt; IO (())
reset_impl this = do
        pure ()


terrainMove :: (JavaObjectClass this_) =&gt; this_ -&gt; JavaArray (BasicGeographicMap.BasicGeographicMap) -&gt; JavaArray (GeographicMapCellType.GeographicMapCellType) -&gt; Int -&gt; Int -&gt; IO (())
terrainMove object_ a1 a2 a3 a4 = jmethod object_ "terrainMove" (\() -&gt; (terrainMove_impl (javaCast object_ :: GDCustomGameLayer))) () a1 a2 a3 a4

terrainMove_super :: (JavaObjectClass this_) =&gt; this_ -&gt; JavaArray (BasicGeographicMap.BasicGeographicMap) -&gt; JavaArray (GeographicMapCellType.GeographicMapCellType) -&gt; Int -&gt; Int -&gt; IO (())
terrainMove_super object_ a1 a2 a3 a4 = (terrainMove_impl (javaCast object_ :: GDCustomGameLayer)) a1 a2 a3 a4

terrainMove_impl :: GDCustomGameLayer -&gt; JavaArray (BasicGeographicMap.BasicGeographicMap) -&gt; JavaArray (GeographicMapCellType.GeographicMapCellType) -&gt; Int -&gt; Int -&gt; IO (())
terrainMove_impl this geographicMapInterfaceArray geographicMapCellTypeArray dx dy = do
        pure ()


-- throws Exception
terrainEvent :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; JavaArray (BasicGeographicMap.BasicGeographicMap) -&gt; JavaArray (GeographicMapCellType.GeographicMapCellType) -&gt; GeographicMapCellPosition.GeographicMapCellPosition -&gt; IO (())
terrainEvent object_ a1 a2 a3 a4 a5 = jmethod object_ "terrainEvent" (\() -&gt; (terrainEvent_impl (javaCast object_ :: GDCustomGameLayer))) () a1 a2 a3 a4 a5

terrainEvent_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; Int -&gt; JavaArray (BasicGeographicMap.BasicGeographicMap) -&gt; JavaArray (GeographicMapCellType.GeographicMapCellType) -&gt; GeographicMapCellPosition.GeographicMapCellPosition -&gt; IO (())
terrainEvent_super object_ a1 a2 a3 a4 a5 = (terrainEvent_impl (javaCast object_ :: GDCustomGameLayer)) a1 a2 a3 a4 a5

terrainEvent_impl :: GDCustomGameLayer -&gt; Int -&gt; Int -&gt; JavaArray (BasicGeographicMap.BasicGeographicMap) -&gt; JavaArray (GeographicMapCellType.GeographicMapCellType) -&gt; GeographicMapCellPosition.GeographicMapCellPosition -&gt; IO (())
terrainEvent_impl this dx dy geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition = do
        pure ()


setValue :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
setValue object_ a1 = jmethod object_ "setValue" (\() -&gt; (setValue_impl (javaCast object_ :: GDCustomGameLayer))) () a1

setValue_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; IO (())
setValue_super object_ a1 = (setValue_impl (javaCast object_ :: GDCustomGameLayer)) a1

setValue_impl :: GDCustomGameLayer -&gt; Int -&gt; IO (())
setValue_impl this value = do
        Control.Monad.void (GDSliderAnimationBehavior.setValue (((javaCast (jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior this))))) :: GDSliderAnimationBehavior.GDSliderAnimationBehavior))) value)
        pure ()


value :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Int)
value object_ = jmethod object_ "value" (\() -&gt; (value_impl (javaCast object_ :: GDCustomGameLayer))) ()

value_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (Int)
value_super object_ = (value_impl (javaCast object_ :: GDCustomGameLayer))

value_impl :: GDCustomGameLayer -&gt; IO (Int)
value_impl this = do
        (GDSliderAnimationBehavior.value (((javaCast (jio (GDTwodBehavior.getAnimationBehavior ((jio (GDGameLayer.getDimensionalBehavior this))))) :: GDSliderAnimationBehavior.GDSliderAnimationBehavior))))


</xsl:text><xsl:for-each select="layouts"><xsl:text>handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text> :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text> object_ = jmethod object_ "handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>" (\() -&gt; (handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_impl (javaCast object_ :: GDCustomGameLayer))) ()

handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_super object_ = (handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_impl (javaCast object_ :: GDCustomGameLayer))

handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_impl :: GDCustomGameLayer -&gt; IO (())
handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_impl this = do
        pure ()


</xsl:text></xsl:for-each><xsl:text></xsl:text>
</xsl:template>
</xsl:stylesheet>
