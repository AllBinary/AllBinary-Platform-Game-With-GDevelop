<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:if test="layouts/objects[type='TileMap::TileMap' or type='TiledSpriteObject::TiledSprite']"><xsl:message terminate="yes">This Haskell desktop layer supports non-tiled layouts.</xsl:message></xsl:if><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.special
module GDCustomMaskCollidableBehavior (module GDCustomMaskCollidableBehavior, module CollidableBaseBehavior) where

import CollidableBaseBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, update, update_super, update_impl, isCollision, isCollision_super, isCollision_impl, isCollision2, isCollision2_super, isCollision2_impl, collide, collide_super, collide_impl, isCollisionInterface, isCollisionInterface_super, isCollisionInterface_impl, collideInterface, collideInterface_super, collideInterface_impl, paint, paint_super, paint_impl, toString, toString_super, toString_impl, stringUtil, rectangleCollisionUtil, conditionWIthGroupActions, cOLLISION_MASK_COLOR, basicColorUtil)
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
import qualified GDConditionWithGroupActions -- same package or java.lang
import qualified GDCustomCollidableBehavior -- same package or java.lang
import qualified CollidableDestroyableDamageableLayer -- same package or java.lang
import qualified TempGameLayerUtil -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified BasicVelocityProperties -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameGlobals -- org.allbinary.game.canvas.GDGameGlobals
import qualified CollidableBaseBehavior -- org.allbinary.game.collision.CollidableBaseBehavior
import qualified CollidableInterfaceCompositeInterface -- org.allbinary.game.collision.CollidableInterfaceCompositeInterface
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupInterface -- org.allbinary.game.identification.GroupInterface
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified GDCustomGameLayer -- org.allbinary.game.layer.GDCustomGameLayer
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified BasicColorSetUtil -- org.allbinary.graphics.color.BasicColorSetUtil
import qualified ForcedLogUtil -- org.allbinary.logic.communication.log.ForcedLogUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified RectangleCollisionUtil -- org.allbinary.math.RectangleCollisionUtil
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified GeographicMapCellType -- org.allbinary.media.graphics.geography.map.GeographicMapCellType
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified ViewPositionBase -- org.allbinary.view.ViewPositionBase
import qualified SimpleGeographicMapCellPositionFactory -- org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

default (Int, Int64, Double)

data GDCustomMaskCollidableBehavior = GDCustomMaskCollidableBehavior
    { header_ :: JavaHeader
    , base :: CollidableBaseBehavior.CollidableBaseBehavior
    , stringUtil :: IORef (StringUtil.StringUtil)
    , rectangleCollisionUtil :: IORef (RectangleCollisionUtil.RectangleCollisionUtil)
    , conditionWIthGroupActions :: IORef (GDConditionWithGroupActions.GDConditionWithGroupActions)
    , cOLLISION_MASK_COLOR :: IORef (BasicColor.BasicColor)
    , basicColorUtil :: IORef (BasicColorSetUtil.BasicColorSetUtil)
    }

instance JavaNull GDCustomMaskCollidableBehavior where
    javaNull = javaNullRecord "GDCustomMaskCollidableBehavior"

instance JavaEquals GDCustomMaskCollidableBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCustomMaskCollidableBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDCustomMaskCollidableBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CollidableBaseBehavior.CollidableBaseBehavior) a =&gt; JavaFieldOf.JFieldOf n GDCustomMaskCollidableBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GDCustomMaskCollidableBehavior a where
    jfieldOf object = object.stringUtil

instance (a ~ (RectangleCollisionUtil.RectangleCollisionUtil)) =&gt; JavaFieldOf.JFieldOf "rectangleCollisionUtil" GDCustomMaskCollidableBehavior a where
    jfieldOf object = object.rectangleCollisionUtil

instance (a ~ (GDConditionWithGroupActions.GDConditionWithGroupActions)) =&gt; JavaFieldOf.JFieldOf "conditionWIthGroupActions" GDCustomMaskCollidableBehavior a where
    jfieldOf object = object.conditionWIthGroupActions

instance (a ~ (BasicColor.BasicColor)) =&gt; JavaFieldOf.JFieldOf "cOLLISION_MASK_COLOR" GDCustomMaskCollidableBehavior a where
    jfieldOf object = object.cOLLISION_MASK_COLOR

instance (a ~ (BasicColorSetUtil.BasicColorSetUtil)) =&gt; JavaFieldOf.JFieldOf "basicColorUtil" GDCustomMaskCollidableBehavior a where
    jfieldOf object = object.basicColorUtil

newRecord_ :: IO GDCustomMaskCollidableBehavior
newRecord_ = do
    base &lt;- CollidableBaseBehavior.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    rectangleCollisionUtil &lt;- newIORef javaNull
    conditionWIthGroupActions &lt;- newIORef javaNull
    cOLLISION_MASK_COLOR &lt;- newIORef javaNull
    basicColorUtil &lt;- newIORef javaNull
    let this = GDCustomMaskCollidableBehavior header_ base stringUtil rectangleCollisionUtil conditionWIthGroupActions cOLLISION_MASK_COLOR basicColorUtil
    jregisterLevel header_ this
    jregisterMethod header_ "update" (\() -&gt; update_impl this)
    jregisterMethod header_ "isCollision" (\() -&gt; isCollision_impl this)
    jregisterMethod header_ "isCollision2" (\() -&gt; isCollision2_impl this)
    jregisterMethod header_ "collide" (\() -&gt; collide_impl this)
    jregisterMethod header_ "isCollisionInterface" (\() -&gt; isCollisionInterface_impl this)
    jregisterMethod header_ "collideInterface" (\() -&gt; collideInterface_impl this)
    jregisterMethod header_ "paint" (\() -&gt; paint_impl this)
    jregisterMethod header_ "toString" (\() -&gt; toString_impl this)
    pure this

initFields_ :: GDCustomMaskCollidableBehavior -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    jset this.rectangleCollisionUtil =&lt;&lt; (RectangleCollisionUtil.getInstance)
    jset this.cOLLISION_MASK_COLOR ((jget ((jio (BasicColorFactory.getInstance))).yELLOW))
    jset this.basicColorUtil =&lt;&lt; (BasicColorSetUtil.getInstance)
    pure ()

new_2 :: GDConditionWithGroupActions.GDConditionWithGroupActions -&gt; Bool -&gt; IO GDCustomMaskCollidableBehavior
new_2 collidableBehavior collidable = do
    this &lt;- newRecord_
    init_2 this collidableBehavior collidable
    pure this

init_2 :: GDCustomMaskCollidableBehavior -&gt; GDConditionWithGroupActions.GDConditionWithGroupActions -&gt; Bool -&gt; IO ()
init_2 this collidableBehavior collidable = do
        CollidableBaseBehavior.init_1 this.base (collidable)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).conditionWIthGroupActions (collidableBehavior)
        pure ()


update :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
update object_ = jmethod object_ "update" (\() -&gt; (update_impl (javaCast object_ :: GDCustomMaskCollidableBehavior))) ()

update_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (())
update_super object_ = (update_impl (javaCast object_ :: GDCustomMaskCollidableBehavior))

update_impl :: GDCustomMaskCollidableBehavior -&gt; IO (())
update_impl this = do
        javaThrow ((JavaException "RuntimeException" (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).nOT_IMPLEMENTED)))
        pure ()


isCollision :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision object_ a1 a2 = jmethod object_ "isCollision" (\() -&gt; (isCollision_impl (javaCast object_ :: GDCustomMaskCollidableBehavior))) () a1 a2

isCollision_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision_super object_ a1 a2 = (isCollision_impl (javaCast object_ :: GDCustomMaskCollidableBehavior)) a1 a2

isCollision_impl :: GDCustomMaskCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision_impl this ownerLayer collisionLayer = do
    javaCatchReturn $ do
        when (ownerLayer == collisionLayer) $ do
            javaReturn (False :: Bool)
        gameGlobals &lt;- (GDGameGlobals.getInstance)
        customGameLayer &lt;- jpure (((javaCast collisionLayer :: GDCustomGameLayer.GDCustomGameLayer)))
        collisionMaskCustomGameLayer2 &lt;- jpure ((javaCast ownerLayer :: GDCustomGameLayer.GDCustomGameLayer))
        frame &lt;- (IndexedAnimation.getFrame ((jio (GDCustomGameLayer.getIndexedAnimationInterface collisionMaskCustomGameLayer2))))
        ownerMaskRectangle &lt;- jpure ((jindex ((jindex ((jget (javaCast (collisionMaskCustomGameLayer2) :: GDGameLayer.GDGameLayer).rectangleArrayOfArrays)) ((jget ((jget (javaCast (collisionMaskCustomGameLayer2) :: GDGameLayer.GDGameLayer).gdObject)).animation)))) (frame)))
        ownerMaskPoint &lt;- (Rectangle.getPoint ownerMaskRectangle)
        ownerViewPosition &lt;- (CollidableCompositeLayer.getViewPosition ownerLayer)
        ownerViewX &lt;- (ViewPositionBase.getX ownerViewPosition)
        ownerViewY &lt;- (ViewPositionBase.getY ownerViewPosition)
        viewPosition &lt;- (GDCustomGameLayer.getViewPosition customGameLayer)
        viewX &lt;- (ViewPositionBase.getX viewPosition)
        viewY &lt;- (ViewPositionBase.getY viewPosition)
        (GDCustomGameLayer.hasCollisionMask customGameLayer) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
            frame2 &lt;- (IndexedAnimation.getFrame ((jio (GDCustomGameLayer.getIndexedAnimationInterface customGameLayer))))
            maskRectangle &lt;- jpure ((jindex ((jindex ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).rectangleArrayOfArrays)) ((jget ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).gdObject)).animation)))) (frame2)))
            maskPoint &lt;- (Rectangle.getPoint maskRectangle)
            javaReturn =&lt;&lt; (RectangleCollisionUtil.isCollision ((jget (this).rectangleCollisionUtil)) (ownerViewX + (jio (GPoint.getX ownerMaskPoint))) (ownerViewY + (jio (GPoint.getY ownerMaskPoint))) ((ownerViewX + (jio (GPoint.getX ownerMaskPoint))) + (jio (Rectangle.getWidth ownerMaskRectangle))) ((ownerViewY + (jio (GPoint.getY ownerMaskPoint))) + (jio (Rectangle.getHeight ownerMaskRectangle))) (viewX + (jio (GPoint.getX maskPoint))) (viewY + (jio (GPoint.getY maskPoint))) ((viewX + (jio (GPoint.getX maskPoint))) + (jio (Rectangle.getWidth maskRectangle))) ((viewY + (jio (GPoint.getY maskPoint))) + (jio (Rectangle.getHeight maskRectangle))))
        else do
            javaReturn =&lt;&lt; (RectangleCollisionUtil.isCollision ((jget (this).rectangleCollisionUtil)) (ownerViewX + (jio (GPoint.getX ownerMaskPoint))) (ownerViewY + (jio (GPoint.getY ownerMaskPoint))) ((ownerViewX + (jio (GPoint.getX ownerMaskPoint))) + (jio (Rectangle.getWidth ownerMaskRectangle))) ((ownerViewY + (jio (GPoint.getY ownerMaskPoint))) + (jio (Rectangle.getHeight ownerMaskRectangle))) viewX viewY (viewX + (jio (GDCustomGameLayer.getWidth customGameLayer))) (viewY + (jio (GDCustomGameLayer.getHeight customGameLayer))))


isCollision2 :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision2 object_ a1 a2 = jmethod object_ "isCollision2" (\() -&gt; (isCollision2_impl (javaCast object_ :: GDCustomMaskCollidableBehavior))) () a1 a2

isCollision2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision2_super object_ a1 a2 = (isCollision2_impl (javaCast object_ :: GDCustomMaskCollidableBehavior)) a1 a2

isCollision2_impl :: GDCustomMaskCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision2_impl this ownerLayer collisionLayer = do
    javaCatchReturn $ do
        when (ownerLayer == collisionLayer) $ do
            javaReturn (False :: Bool)
        customGameLayer &lt;- jpure (((javaCast collisionLayer :: GDCustomGameLayer.GDCustomGameLayer)))
        (BasicArrayList.size ((jget ((jget (((javaCast (jio (GDCustomGameLayer.getCollidableInferface customGameLayer)) :: GDCustomCollidableBehavior.GDCustomCollidableBehavior))).conditionWIthGroupActions)).groupWithActionsList))) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ &gt; 0) then do
            when ((jindex ((jio (CollidableCompositeLayer.getGroupInterface ownerLayer))) (0)) /= (jindex ((jio (CollidableCompositeLayer.getGroupInterface collisionLayer))) (0))) $ do
                collisionMackCustomGameLayer &lt;- jpure ((javaCast ownerLayer :: GDCustomGameLayer.GDCustomGameLayer))
                frame &lt;- (IndexedAnimation.getFrame ((jio (GDCustomGameLayer.getIndexedAnimationInterface collisionMackCustomGameLayer))))
                ownerMaskRectangle &lt;- jpure ((jindex ((jindex ((jget (javaCast (collisionMackCustomGameLayer) :: GDGameLayer.GDGameLayer).rectangleArrayOfArrays)) ((jget ((jget (javaCast (collisionMackCustomGameLayer) :: GDGameLayer.GDGameLayer).gdObject)).animation)))) (frame)))
                ownerMaskPoint &lt;- (Rectangle.getPoint ownerMaskRectangle)
                ownerViewPosition &lt;- (CollidableCompositeLayer.getViewPosition ownerLayer)
                ownerViewX &lt;- (ViewPositionBase.getX ownerViewPosition)
                ownerViewY &lt;- (ViewPositionBase.getY ownerViewPosition)
                viewPosition &lt;- (GDCustomGameLayer.getViewPosition customGameLayer)
                viewX &lt;- (ViewPositionBase.getX viewPosition)
                viewY &lt;- (ViewPositionBase.getY viewPosition)
                (GDCustomGameLayer.hasCollisionMask customGameLayer) &gt;&gt;= \javaGuardValue_ -&gt; if javaGuardValue_ then do
                    frame2 &lt;- (IndexedAnimation.getFrame ((jio (GDCustomGameLayer.getIndexedAnimationInterface customGameLayer))))
                    maskRectangle &lt;- jpure ((jindex ((jindex ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).rectangleArrayOfArrays)) ((jget ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).gdObject)).animation)))) (frame2)))
                    maskPoint &lt;- (Rectangle.getPoint maskRectangle)
                    javaReturn =&lt;&lt; (RectangleCollisionUtil.isCollision ((jget (this).rectangleCollisionUtil)) (ownerViewX + (jio (GPoint.getX ownerMaskPoint))) (ownerViewY + (jio (GPoint.getY ownerMaskPoint))) ((ownerViewX + (jio (GPoint.getX ownerMaskPoint))) + (jio (Rectangle.getWidth ownerMaskRectangle))) ((ownerViewY + (jio (GPoint.getY ownerMaskPoint))) + (jio (Rectangle.getHeight ownerMaskRectangle))) (viewX + (jio (GPoint.getX maskPoint))) (viewY + (jio (GPoint.getY maskPoint))) ((viewX + (jio (GPoint.getX maskPoint))) + (jio (Rectangle.getWidth maskRectangle))) ((viewY + (jio (GPoint.getY maskPoint))) + (jio (Rectangle.getHeight maskRectangle))))
                else do
                    javaReturn =&lt;&lt; (RectangleCollisionUtil.isCollision ((jget (this).rectangleCollisionUtil)) (ownerViewX + (jio (GPoint.getX ownerMaskPoint))) (ownerViewY + (jio (GPoint.getY ownerMaskPoint))) ((ownerViewX + (jio (GPoint.getX ownerMaskPoint))) + (jio (Rectangle.getWidth ownerMaskRectangle))) ((ownerViewY + (jio (GPoint.getY ownerMaskPoint))) + (jio (Rectangle.getHeight ownerMaskRectangle))) viewX viewY (viewX + (jio (GDCustomGameLayer.getWidth customGameLayer))) (viewY + (jio (GDCustomGameLayer.getHeight customGameLayer))))
        else do
            pure ()
        jpure (False)


-- throws Exception
collide :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (())
collide object_ a1 a2 = jmethod object_ "collide" (\() -&gt; (collide_impl (javaCast object_ :: GDCustomMaskCollidableBehavior))) () a1 a2

collide_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (())
collide_super object_ a1 a2 = (collide_impl (javaCast object_ :: GDCustomMaskCollidableBehavior)) a1 a2

collide_impl :: GDCustomMaskCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (())
collide_impl this ownerLayer collisionLayer = do
    javaCatchReturn $ do
        (CollidableDestroyableDamageableLayer.isDestroyed (((javaCast collisionLayer :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            javaReturn (())
        (CollidableDestroyableDamageableLayer.isDestroyed (((javaCast ownerLayer :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer)))) &gt;&gt;= \javaGuardValue_ -&gt; when javaGuardValue_ $ do
            javaReturn (())
        (BasicArrayList.size ((jget ((jget (this).conditionWIthGroupActions)).groupWithActionsList))) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ &gt; 0) then do
            groupInterfaceArray &lt;- (CollidableCompositeLayer.getGroupInterface collisionLayer)
            size &lt;- jpure ((jlength groupInterfaceArray))
            indexOfGroup &lt;- newIORef =&lt;&lt; jpure (0 :: Int)
            node &lt;- newIORef =&lt;&lt; jpure (javaNull)
            forM_ [0 .. size - 1] $ \index -&gt; javaIteration (pure ()) $ do
                assignedValue &lt;- (BasicArrayList.indexOf ((jget ((jget (this).conditionWIthGroupActions)).groupWithActionsList)) (jindex groupInterfaceArray (index)))
                jset indexOfGroup (assignedValue)
                readIORef indexOfGroup &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ &gt;= 0) $ do
                    jset node (((javaCast (jio (BasicArrayList.get ((jget ((jget (this).conditionWIthGroupActions)).actionForGroupsList)) (jget indexOfGroup))) :: GDNode.GDNode)))
                    when True $ do
                        javaThrow ((JavaException "RuntimeException" ""))
                    tempGameLayerUtil &lt;- (TempGameLayerUtil.getInstance)
                    Control.Monad.void (TempGameLayerUtil.clear tempGameLayerUtil)
                    jsetIndex ((jget (tempGameLayerUtil).gameLayerArray)) (0) (ownerLayer)
                    jsetIndex ((jget (tempGameLayerUtil).gameLayerArray)) (1) (collisionLayer)
                    Control.Monad.void (TempGameLayerUtil.clear2 tempGameLayerUtil)
        else do
            pure ()
    pure ()


isCollisionInterface :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (Bool)
isCollisionInterface object_ a1 a2 = jmethod object_ "isCollisionInterface" (\() -&gt; (isCollisionInterface_impl (javaCast object_ :: GDCustomMaskCollidableBehavior))) () a1 a2

isCollisionInterface_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (Bool)
isCollisionInterface_super object_ a1 a2 = (isCollisionInterface_impl (javaCast object_ :: GDCustomMaskCollidableBehavior)) a1 a2

isCollisionInterface_impl :: GDCustomMaskCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (Bool)
isCollisionInterface_impl this ownerLayer collidableInterfaceCompositeInterface = do
        Control.Monad.void (ForcedLogUtil.log "No Longer Used" this)
        jpure (False)


-- throws Exception
collideInterface :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (())
collideInterface object_ a1 a2 = jmethod object_ "collideInterface" (\() -&gt; (collideInterface_impl (javaCast object_ :: GDCustomMaskCollidableBehavior))) () a1 a2

collideInterface_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (())
collideInterface_super object_ a1 a2 = (collideInterface_impl (javaCast object_ :: GDCustomMaskCollidableBehavior)) a1 a2

collideInterface_impl :: GDCustomMaskCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (())
collideInterface_impl this ownerLayer collidableInterfaceCompositeInterface = do
        Control.Monad.void (ForcedLogUtil.log "No Longer Used" this)
        pure ()


paint :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; Graphics.Graphics -&gt; IO (())
paint object_ a1 a2 = jmethod object_ "paint" (\() -&gt; (paint_impl (javaCast object_ :: GDCustomMaskCollidableBehavior))) () a1 a2

paint_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; Graphics.Graphics -&gt; IO (())
paint_super object_ a1 a2 = (paint_impl (javaCast object_ :: GDCustomMaskCollidableBehavior)) a1 a2

paint_impl :: GDCustomMaskCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; Graphics.Graphics -&gt; IO (())
paint_impl this ownerLayer graphics = do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) ++ (jio (CollidableCompositeLayer.getName ownerLayer))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            customGameLayer &lt;- jpure ((javaCast ownerLayer :: GDCustomGameLayer.GDCustomGameLayer))
            frame &lt;- (IndexedAnimation.getFrame ((jio (GDCustomGameLayer.getIndexedAnimationInterface customGameLayer))))
            ownerMaskRectangle &lt;- jpure ((jindex ((jindex ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).rectangleArrayOfArrays)) ((jget ((jget (javaCast (customGameLayer) :: GDGameLayer.GDGameLayer).gdObject)).animation)))) (frame)))
            ownerMaskPoint &lt;- (Rectangle.getPoint ownerMaskRectangle)
            viewPosition &lt;- (CollidableCompositeLayer.getViewPosition ownerLayer)
            viewX &lt;- (ViewPositionBase.getX viewPosition)
            viewY &lt;- (ViewPositionBase.getY viewPosition)
            Control.Monad.void (BasicColorSetUtil.setBasicColorP ((jget (this).basicColorUtil)) graphics (jget this.cOLLISION_MASK_COLOR))
            Control.Monad.void (Graphics.drawRect graphics (viewX + (jio (GPoint.getX ownerMaskPoint))) (viewY + (jio (GPoint.getY ownerMaskPoint))) (jio (Rectangle.getWidth ownerMaskRectangle)) (jio (Rectangle.getHeight ownerMaskRectangle)))
        pure ()


toString :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; StringMaker.StringMaker -&gt; IO (String)
toString object_ a1 a2 a3 = jmethod object_ "toString" (\() -&gt; (toString_impl (javaCast object_ :: GDCustomMaskCollidableBehavior))) () a1 a2 a3

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; StringMaker.StringMaker -&gt; IO (String)
toString_super object_ a1 a2 a3 = (toString_impl (javaCast object_ :: GDCustomMaskCollidableBehavior)) a1 a2 a3

toString_impl :: GDCustomMaskCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; StringMaker.StringMaker -&gt; IO (String)
toString_impl this ownerLayer collisionLayer stringBuilder = do
        size &lt;- newIORef =&lt;&lt; jpure ((jlength (jio (CollidableCompositeLayer.getGroupInterface ownerLayer))) :: Int)
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            Control.Monad.void (StringMaker.append stringBuilder (jio (StringUtil.toString ((jget (this).stringUtil)) (jindex ((jio (CollidableCompositeLayer.getGroupInterface ownerLayer))) (index)))))
        Control.Monad.void (StringMaker.append stringBuilder " != ")
        jset size ((jlength (jio (CollidableCompositeLayer.getGroupInterface collisionLayer))))
        forM_ [0 .. (jget size) - 1] $ \index -&gt; javaIteration (pure ()) $ do
            Control.Monad.void (StringMaker.append stringBuilder (jio (StringUtil.toString ((jget (this).stringUtil)) (jindex ((jio (CollidableCompositeLayer.getGroupInterface collisionLayer))) (index)))))
        (StringMaker.toString stringBuilder)


</xsl:text>
</xsl:template>
</xsl:stylesheet>
