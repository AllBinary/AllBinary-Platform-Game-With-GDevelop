<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:if test="layouts/objects[type='TileMap::TileMap' or type='TiledSpriteObject::TiledSprite']"><xsl:message terminate="yes">This Haskell desktop layer supports non-tiled layouts.</xsl:message></xsl:if><xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.special
module GDCustomCollidableBehavior (module GDCustomCollidableBehavior, module CollidableBaseBehavior) where

import CollidableBaseBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, isCollision, isCollision_super, isCollision_impl, isCollision2, isCollision2_super, isCollision2_impl, collide, collide_super, collide_impl, isCollisionInterface, isCollisionInterface_super, isCollisionInterface_impl, collideInterface, collideInterface_super, collideInterface_impl, toString, toString_super, toString_impl, stringUtil, conditionWIthGroupActions)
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
import qualified CollidableDestroyableDamageableLayer -- same package or java.lang
import qualified TempGameLayerUtil -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified GDGameLayer -- same package or java.lang
import qualified GDGameGlobals -- org.allbinary.game.canvas.GDGameGlobals
</xsl:text><xsl:for-each select="layouts"><xsl:text>import qualified GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>SpecialAnimationGlobals -- org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>SpecialAnimationGlobals
</xsl:text></xsl:for-each><xsl:text>import qualified CollidableBaseBehavior -- org.allbinary.game.collision.CollidableBaseBehavior
import qualified CollidableInterfaceCompositeInterface -- org.allbinary.game.collision.CollidableInterfaceCompositeInterface
import qualified Group -- org.allbinary.game.identification.Group
import qualified GroupInterface -- org.allbinary.game.identification.GroupInterface
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified GDCustomGameLayer -- org.allbinary.game.layer.GDCustomGameLayer
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified ForcedLogUtil -- org.allbinary.logic.communication.log.ForcedLogUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCellType -- org.allbinary.media.graphics.geography.map.GeographicMapCellType
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified SimpleGeographicMapCellPositionFactory -- org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

default (Int, Int64, Double)

data GDCustomCollidableBehavior = GDCustomCollidableBehavior
    { header_ :: JavaHeader
    , base :: CollidableBaseBehavior.CollidableBaseBehavior
    , stringUtil :: IORef (StringUtil.StringUtil)
    , conditionWIthGroupActions :: IORef (GDConditionWithGroupActions.GDConditionWithGroupActions)
    }

instance JavaNull GDCustomCollidableBehavior where
    javaNull = javaNullRecord "GDCustomCollidableBehavior"

instance JavaEquals GDCustomCollidableBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDCustomCollidableBehavior where
    (==) = jrecordEquals

instance JavaObjectClass GDCustomCollidableBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.special.GDCustomCollidableBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CollidableBaseBehavior.CollidableBaseBehavior) a =&gt; JavaFieldOf.JFieldOf n GDCustomCollidableBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (StringUtil.StringUtil)) =&gt; JavaFieldOf.JFieldOf "stringUtil" GDCustomCollidableBehavior a where
    jfieldOf object = object.stringUtil

instance (a ~ (GDConditionWithGroupActions.GDConditionWithGroupActions)) =&gt; JavaFieldOf.JFieldOf "conditionWIthGroupActions" GDCustomCollidableBehavior a where
    jfieldOf object = object.conditionWIthGroupActions

newRecord_ :: IO GDCustomCollidableBehavior
newRecord_ = do
    base &lt;- CollidableBaseBehavior.newRecord_
    let header_ = base.header_
    stringUtil &lt;- newIORef javaNull
    conditionWIthGroupActions &lt;- newIORef javaNull
    let this = GDCustomCollidableBehavior header_ base stringUtil conditionWIthGroupActions
    jregisterLevel header_ this
    jregisterMethod header_ "isCollision" (\() -&gt; isCollision_impl this)
    jregisterMethod header_ "isCollision2" (\() -&gt; isCollision2_impl this)
    jregisterMethod header_ "collide" (\() -&gt; collide_impl this)
    jregisterMethod header_ "isCollisionInterface" (\() -&gt; isCollisionInterface_impl this)
    jregisterMethod header_ "collideInterface" (\() -&gt; collideInterface_impl this)
    jregisterMethod header_ "toString" (\() -&gt; toString_impl this)
    pure this

initFields_ :: GDCustomCollidableBehavior -&gt; IO ()
initFields_ this = do
    jset this.stringUtil =&lt;&lt; (StringUtil.getInstance)
    pure ()

new_2 :: GDConditionWithGroupActions.GDConditionWithGroupActions -&gt; Bool -&gt; IO GDCustomCollidableBehavior
new_2 collidableBehavior collidable = do
    this &lt;- newRecord_
    init_2 this collidableBehavior collidable
    pure this

init_2 :: GDCustomCollidableBehavior -&gt; GDConditionWithGroupActions.GDConditionWithGroupActions -&gt; Bool -&gt; IO ()
init_2 this collidableBehavior collidable = do
        CollidableBaseBehavior.init_1 this.base (collidable)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).conditionWIthGroupActions (collidableBehavior)
        pure ()


isCollision :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision object_ a1 a2 = jmethod object_ "isCollision" (\() -&gt; (isCollision_impl (javaCast object_ :: GDCustomCollidableBehavior))) () a1 a2

isCollision_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision_super object_ a1 a2 = (isCollision_impl (javaCast object_ :: GDCustomCollidableBehavior)) a1 a2

isCollision_impl :: GDCustomCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision_impl this ownerLayer collisionLayer = do
        collisionMaskCustomGameLayer &lt;- jpure (((javaCast collisionLayer :: GDCustomGameLayer.GDCustomGameLayer)))
        (CollidableBaseBehavior.isCollision_super this.base ownerLayer collisionLayer)


isCollision2 :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision2 object_ a1 a2 = jmethod object_ "isCollision2" (\() -&gt; (isCollision2_impl (javaCast object_ :: GDCustomCollidableBehavior))) () a1 a2

isCollision2_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision2_super object_ a1 a2 = (isCollision2_impl (javaCast object_ :: GDCustomCollidableBehavior)) a1 a2

isCollision2_impl :: GDCustomCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (Bool)
isCollision2_impl this ownerLayer collisionLayer = do
    javaCatchReturn $ do
        (BasicArrayList.size ((jget ((jget (((javaCast (jio (CollidableCompositeLayer.getCollidableInferface collisionLayer)) :: GDCustomCollidableBehavior))).conditionWIthGroupActions)).groupWithActionsList))) &gt;&gt;= \javaGuardValue_ -&gt; if (javaGuardValue_ &gt; 0) then do
            when ((jindex ((jio (CollidableCompositeLayer.getGroupInterface ownerLayer))) (0)) /= (jindex ((jio (CollidableCompositeLayer.getGroupInterface collisionLayer))) (0))) $ do
                javaReturn =&lt;&lt; (CollidableBaseBehavior.isCollision_super this.base ownerLayer collisionLayer)
        else do
            pure ()
        jpure (False)


-- throws Exception
collide :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (())
collide object_ a1 a2 = jmethod object_ "collide" (\() -&gt; (collide_impl (javaCast object_ :: GDCustomCollidableBehavior))) () a1 a2

collide_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (())
collide_super object_ a1 a2 = (collide_impl (javaCast object_ :: GDCustomCollidableBehavior)) a1 a2

collide_impl :: GDCustomCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; IO (())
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
isCollisionInterface object_ a1 a2 = jmethod object_ "isCollisionInterface" (\() -&gt; (isCollisionInterface_impl (javaCast object_ :: GDCustomCollidableBehavior))) () a1 a2

isCollisionInterface_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (Bool)
isCollisionInterface_super object_ a1 a2 = (isCollisionInterface_impl (javaCast object_ :: GDCustomCollidableBehavior)) a1 a2

isCollisionInterface_impl :: GDCustomCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (Bool)
isCollisionInterface_impl this ownerLayer collidableInterfaceCompositeInterface = do
        Control.Monad.void (ForcedLogUtil.log "No Longer Used" this)
        jpure (False)


-- throws Exception
collideInterface :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (())
collideInterface object_ a1 a2 = jmethod object_ "collideInterface" (\() -&gt; (collideInterface_impl (javaCast object_ :: GDCustomCollidableBehavior))) () a1 a2

collideInterface_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (())
collideInterface_super object_ a1 a2 = (collideInterface_impl (javaCast object_ :: GDCustomCollidableBehavior)) a1 a2

collideInterface_impl :: GDCustomCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -&gt; IO (())
collideInterface_impl this ownerLayer collidableInterfaceCompositeInterface = do
        Control.Monad.void (ForcedLogUtil.log "No Longer Used" this)
        pure ()


toString :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; StringMaker.StringMaker -&gt; IO (String)
toString object_ a1 a2 a3 = jmethod object_ "toString" (\() -&gt; (toString_impl (javaCast object_ :: GDCustomCollidableBehavior))) () a1 a2 a3

toString_super :: (JavaObjectClass this_) =&gt; this_ -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; StringMaker.StringMaker -&gt; IO (String)
toString_super object_ a1 a2 a3 = (toString_impl (javaCast object_ :: GDCustomCollidableBehavior)) a1 a2 a3

toString_impl :: GDCustomCollidableBehavior -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; CollidableCompositeLayer.CollidableCompositeLayer -&gt; StringMaker.StringMaker -&gt; IO (String)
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
