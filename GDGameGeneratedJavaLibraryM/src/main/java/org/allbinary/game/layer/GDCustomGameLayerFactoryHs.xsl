<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:if test="layouts/objects[type='TileMap::TileMap' or type='TiledSpriteObject::TiledSprite']"><xsl:message terminate="yes">This Haskell desktop layer supports non-tiled layouts.</xsl:message></xsl:if><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
module GDCustomGameLayerFactory (module GDCustomGameLayerFactory, module GDGameLayerFactory) where

import GDGameLayerFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, create, create_super, create_impl, init, init_super, init_impl, primitiveDrawingAnimationFactory, width, height)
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
import qualified GDAnimationBehaviorBaseFactory -- same package or java.lang
import qualified GDCustomGameLayer -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified CollidableBaseBehavior -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified Animation -- org.allbinary.animation.Animation
import qualified AnimationInterfaceFactoryInterface -- org.allbinary.animation.AnimationInterfaceFactoryInterface
import qualified BasicAnimationInterfaceFactoryInterface -- org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
import qualified ProceduralAnimationInterfaceFactoryInterface -- org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import qualified Group -- org.allbinary.game.identification.Group
import qualified GDCustomCollidableBehavior -- org.allbinary.game.layer.special.GDCustomCollidableBehavior
import qualified GDCustomMaskCollidableBehavior -- org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified RemoteInfo -- org.allbinary.game.multiplayer.layer.RemoteInfo
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified GDGameLayerFactory

default (Int, Int64, Double)

data GDCustomGameLayerFactory = GDCustomGameLayerFactory
    { header_ :: JavaHeader
    , base :: GDGameLayerFactory.GDGameLayerFactory
    , primitiveDrawingAnimationFactory :: IORef (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)
    , width :: IORef (Int)
    , height :: IORef (Int)
    }

instance JavaNull GDCustomGameLayerFactory where
    javaNull = javaNullRecord "GDCustomGameLayerFactory"

instance JavaEquals GDCustomGameLayerFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCustomGameLayerFactory where
    (==) = jrecordEquals

instance JavaObjectClass GDCustomGameLayerFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.GDCustomGameLayerFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDGameLayerFactory.GDGameLayerFactory) a =&gt; JavaFieldOf.JFieldOf n GDCustomGameLayerFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface)) =&gt; JavaFieldOf.JFieldOf "primitiveDrawingAnimationFactory" GDCustomGameLayerFactory a where
    jfieldOf object = object.primitiveDrawingAnimationFactory

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "width" GDCustomGameLayerFactory a where
    jfieldOf object = object.width

instance (a ~ (Int)) =&gt; JavaFieldOf.JFieldOf "height" GDCustomGameLayerFactory a where
    jfieldOf object = object.height

newRecord_ :: IO GDCustomGameLayerFactory
newRecord_ = do
    base &lt;- GDGameLayerFactory.newRecord_
    let header_ = base.header_
    primitiveDrawingAnimationFactory &lt;- newIORef javaNull
    width &lt;- newIORef 0
    height &lt;- newIORef 0
    let this = GDCustomGameLayerFactory header_ base primitiveDrawingAnimationFactory width height
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -&gt; create_impl this)
    jregisterMethod header_ "init" (\() -&gt; init_impl this)
    pure this

initFields_ :: GDCustomGameLayerFactory -&gt; IO ()
initFields_ this = do
    pure ()

new_10 :: AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface -&gt; BasicArrayList.BasicArrayList -&gt; BasicArrayList.BasicArrayList -&gt; JavaArray (Group.Group) -&gt; BasicArrayList.BasicArrayList -&gt; JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -&gt; JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface) -&gt; Rectangle.Rectangle -&gt; JavaArray (JavaArray (Rectangle.Rectangle)) -&gt; GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory -&gt; IO GDCustomGameLayerFactory
new_10 primitiveDrawingAnimationFactory gameLayerList gameLayerDestroyedList groupInterface behaviorList animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory = do
    this &lt;- newRecord_
    init_10 this primitiveDrawingAnimationFactory gameLayerList gameLayerDestroyedList groupInterface behaviorList animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory
    pure this

init_10 :: GDCustomGameLayerFactory -&gt; AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface -&gt; BasicArrayList.BasicArrayList -&gt; BasicArrayList.BasicArrayList -&gt; JavaArray (Group.Group) -&gt; BasicArrayList.BasicArrayList -&gt; JavaArray (AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface) -&gt; JavaArray (BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface) -&gt; Rectangle.Rectangle -&gt; JavaArray (JavaArray (Rectangle.Rectangle)) -&gt; GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory -&gt; IO ()
init_10 this primitiveDrawingAnimationFactory gameLayerList gameLayerDestroyedList groupInterface behaviorList animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory = do
        GDGameLayerFactory.init_10 this.base (gameLayerList) (gameLayerDestroyedList) (groupInterface) (behaviorList) (animationInterfaceFactoryInterfaceArray) (proceduralAnimationInterfaceFactoryInterfaceArray) (layerInfo) (rectangleArrayOfArrays) (animationBehaviorFactory) (</xsl:text><xsl:choose><xsl:when test="properties/resetAnimationBehavior='false'"><xsl:text>False</xsl:text></xsl:when><xsl:otherwise><xsl:text>True</xsl:text></xsl:otherwise></xsl:choose><xsl:text>)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).primitiveDrawingAnimationFactory (primitiveDrawingAnimationFactory)
        assignedValue &lt;- (Rectangle.getWidth layerInfo)
        jset (this).width (assignedValue)
        assignedValue &lt;- (Rectangle.getHeight layerInfo)
        jset (this).height (assignedValue)
        pure ()


-- throws Exception
create :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; String -&gt; GDObject.GDObject -&gt; Float -&gt; Float -&gt; GDConditionWithGroupActions.GDConditionWithGroupActions -&gt; IO (GDGameLayer.GDGameLayer)
create object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "create" (\() -&gt; (create_impl (javaCast object_ :: GDCustomGameLayerFactory))) () a1 a2 a3 a4 a5 a6

create_super :: (JavaObjectClass this_) =&gt; this_ -&gt; Int -&gt; String -&gt; GDObject.GDObject -&gt; Float -&gt; Float -&gt; GDConditionWithGroupActions.GDConditionWithGroupActions -&gt; IO (GDGameLayer.GDGameLayer)
create_super object_ a1 a2 a3 a4 a5 a6 = (create_impl (javaCast object_ :: GDCustomGameLayerFactory)) a1 a2 a3 a4 a5 a6

create_impl :: GDCustomGameLayerFactory -&gt; Int -&gt; String -&gt; GDObject.GDObject -&gt; Float -&gt; Float -&gt; GDConditionWithGroupActions.GDConditionWithGroupActions -&gt; IO (GDGameLayer.GDGameLayer)
create_impl this layoutIndex name gdObject scaleX scaleY collidableBehavior = do
        when (Prelude.not (Data.List.isPrefixOf (jget (gdObject).name) name)) $ do
            stringUtil &lt;- (StringUtil.getInstance)
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) name))) " 0GDObject name: "))) (jget (gdObject).name)))) " animationInterfaceFactoryInterfaceArray size: "))) (jlength (jget (JavaFieldOf.jfieldOf @"animationInterfaceFactoryInterfaceArray" (this))))))) " animationInterfaceFactoryInterfaceArray[0]: "))) (jio (StringUtil.toString stringUtil (jindex ((jget (JavaFieldOf.jfieldOf @"animationInterfaceFactoryInterfaceArray" (this)))) (0))))))))) this "create" (JavaException "Exception" ""))
        gdObjectWidth &lt;- (GDObject.width_Method gdObject javaNull)
        gdObjectHeight &lt;- (GDObject.height_Method gdObject javaNull)
        if (((gdObjectWidth /= 0) &amp;&amp; (gdObjectHeight /= 0)) &amp;&amp; ((((jget (this).width) /= gdObjectWidth) || ((jget (this).height) /= gdObjectHeight)))) then do
            Control.Monad.void (Rectangle.setWidth ((jget (JavaFieldOf.jfieldOf @"layerInfo" (this)))) gdObjectWidth)
            Control.Monad.void (Rectangle.setHeight ((jget (JavaFieldOf.jfieldOf @"layerInfo" (this)))) gdObjectHeight)
        else do
            Control.Monad.void (Rectangle.setWidth ((jget (JavaFieldOf.jfieldOf @"layerInfo" (this)))) (jget (this).width))
            Control.Monad.void (Rectangle.setHeight ((jget (JavaFieldOf.jfieldOf @"layerInfo" (this)))) (jget (this).height))
        rectangle &lt;- (GDCustomGameLayerFactory.init this gdObject (scaleX) (scaleY))
        gameLayer &lt;- (GDCustomGameLayer.new_15 layoutIndex (jio (AnimationInterfaceFactoryInterface.getInstance ((jget (this).primitiveDrawingAnimationFactory)) 0)) (jget (JavaFieldOf.jfieldOf @"gameLayerList" (this))) (jget (JavaFieldOf.jfieldOf @"gameLayerDestroyedList" (this))) (jget (JavaFieldOf.jfieldOf @"behaviorList" (this))) (RemoteInfo.rEMOTE_INFO) (jget (JavaFieldOf.jfieldOf @"groupInterface" (this))) name (jget (JavaFieldOf.jfieldOf @"animationInterfaceFactoryInterfaceArray" (this))) (jget (JavaFieldOf.jfieldOf @"proceduralAnimationInterfaceFactoryInterfaceArray" (this))) rectangle (jget (JavaFieldOf.jfieldOf @"rectangleArrayOfArrays" (this))) gdObject (jio (GDAnimationBehaviorBaseFactory.create ((jget (JavaFieldOf.jfieldOf @"animationBehaviorFactory" (this)))))) (jget (JavaFieldOf.jfieldOf @"resetAnimationBehavior" (this))))
        (GDCustomGameLayer.hasCollisionMask gameLayer) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
            Control.Monad.void (GDCustomGameLayer.setCollidableInferface gameLayer (javaCast (jio (GDCustomMaskCollidableBehavior.new_2 collidableBehavior True))))
        else do
            Control.Monad.void (GDCustomGameLayer.setCollidableInferface gameLayer (javaCast (jio (GDCustomCollidableBehavior.new_2 collidableBehavior True))))
        jpure ((javaCast gameLayer :: GDGameLayer.GDGameLayer))


init :: (JavaObjectClass this_) =&gt; this_ -&gt; GDObject.GDObject -&gt; Float -&gt; Float -&gt; IO (Rectangle.Rectangle)
init object_ a1 a2 a3 = jmethod object_ "init" (\() -&gt; (init_impl (javaCast object_ :: GDCustomGameLayerFactory))) () a1 a2 a3

init_super :: (JavaObjectClass this_) =&gt; this_ -&gt; GDObject.GDObject -&gt; Float -&gt; Float -&gt; IO (Rectangle.Rectangle)
init_super object_ a1 a2 a3 = (init_impl (javaCast object_ :: GDCustomGameLayerFactory)) a1 a2 a3

init_impl :: GDCustomGameLayerFactory -&gt; GDObject.GDObject -&gt; Float -&gt; Float -&gt; IO (Rectangle.Rectangle)
init_impl this gdObject scaleX scaleY = do
        Control.Monad.void (GDObject.updateScale gdObject (scaleX) (scaleY))
        rectangle &lt;- (Rectangle.new_3 (jget ((jio (PointFactory.getInstance))).zERO_ZERO) (Prelude.truncate (((Prelude.fromIntegral (jio (Rectangle.getWidth ((jget (JavaFieldOf.jfieldOf @"layerInfo" (this))))))) * scaleX))) (Prelude.truncate (((Prelude.fromIntegral (jio (Rectangle.getHeight ((jget (JavaFieldOf.jfieldOf @"layerInfo" (this))))))) * scaleY))))
        jpure (rectangle)


</xsl:text>
</xsl:template>
</xsl:stylesheet>
