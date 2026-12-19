<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=$GD_CURRENT_INDEX+1]"/>
<xsl:variable name="layouts" select="/game/externalLayouts[associatedLayout=$scene/name]"/>

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes (module GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, createSpecialAnimationImageResources, createSpecialAnimationImageResources_super, createSpecialAnimationImageResources_impl, createSpecialAnimationGDResources, createSpecialAnimationGDResources_super, createSpecialAnimationGDResources_impl, instance_, globals, layoutNameList, layoutGDNodeList)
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
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources -- same package or java.lang
import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources -- same package or java.lang
</xsl:text><xsl:for-each select="$layouts"><xsl:text>import qualified GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="position()-1"/><xsl:text>ExternalLinkLayoutGDNode -- same package or java.lang
</xsl:text></xsl:for-each><xsl:text>import qualified IndexedAnimation -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil

default (Int, Int64, Double)

data GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , globals :: IORef (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals)
    , layoutNameList :: IORef (BasicArrayList.BasicArrayList)
    , layoutGDNodeList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes where
    javaNull = javaNullRecord "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes"

instance JavaEquals GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals)) =&gt; JavaFieldOf.JFieldOf "globals" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes a where
    jfieldOf object = object.globals

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "layoutNameList" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes a where
    jfieldOf object = object.layoutNameList

instance (a ~ (BasicArrayList.BasicArrayList)) =&gt; JavaFieldOf.JFieldOf "layoutGDNodeList" GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes a where
    jfieldOf object = object.layoutGDNodeList

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    globals &lt;- newIORef javaNull
    layoutNameList &lt;- newIORef javaNull
    layoutGDNodeList &lt;- newIORef javaNull
    let this = GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes header_ base globals layoutNameList layoutGDNodeList
    jregisterLevel header_ this
    jregisterMethod header_ "createSpecialAnimationImageResources" (\() -&gt; createSpecialAnimationImageResources_impl this)
    jregisterMethod header_ "createSpecialAnimationGDResources" (\() -&gt; createSpecialAnimationGDResources_impl this)
    pure this

initFields_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes -&gt; IO ()
initFields_ this = do
    jset this.globals =&lt;&lt; (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGlobals.getInstance)
    jset this.layoutNameList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.layoutGDNodeList =&lt;&lt; (fmap (\value_ -&gt; javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()


getInstance :: IO (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes)
getInstance = do
        readIORef GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.instance_) :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes))


createSpecialAnimationImageResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources)
createSpecialAnimationImageResources object_ = jmethod object_ "createSpecialAnimationImageResources" (\() -&gt; (createSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes))) ()

createSpecialAnimationImageResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources)
createSpecialAnimationImageResources_super object_ = (createSpecialAnimationImageResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes))

createSpecialAnimationImageResources_impl :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes -&gt; IO (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources)
createSpecialAnimationImageResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION_LABEL) ++ "GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources") this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate)
        jpure (javaNull)


createSpecialAnimationGDResources :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources)
createSpecialAnimationGDResources object_ = jmethod object_ "createSpecialAnimationGDResources" (\() -&gt; (createSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes))) ()

createSpecialAnimationGDResources_super :: (JavaObjectClass this_) =&gt; this_ -&gt; IO (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources)
createSpecialAnimationGDResources_super object_ = (createSpecialAnimationGDResources_impl (javaCast object_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes))

createSpecialAnimationGDResources_impl :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes -&gt; IO (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources)
createSpecialAnimationGDResources_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            javaReturn =&lt;&lt; (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate)
        jpure (javaNull)

new_ :: IO GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
            imageResources &lt;- (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.createSpecialAnimationImageResources this)
            resources &lt;- (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationExternalLayoutGDNodes.createSpecialAnimationGDResources this)
</xsl:text><xsl:for-each select="$layouts"><xsl:text>            Control.Monad.void (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="position()-1"/><xsl:text>ExternalLinkLayoutGDNode.init ((jio (GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>Game</xsl:text><xsl:value-of select="position()-1"/><xsl:text>ExternalLinkLayoutGDNode.getInstance))) imageResources resources)
            Control.Monad.void (BasicArrayList.add ((jget (this).layoutNameList)) "</xsl:text><xsl:value-of select="name"/><xsl:text>")
            Control.Monad.void (BasicArrayList.add ((jget (this).layoutGDNodeList)) (jget ((jget (this).globals)).</xsl:text><xsl:value-of select="concat(translate(substring(name,1,1),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'),substring(name,2))"/><xsl:text>GDNode))
</xsl:text></xsl:for-each><xsl:text>            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


</xsl:text>
</xsl:template>
</xsl:stylesheet>
