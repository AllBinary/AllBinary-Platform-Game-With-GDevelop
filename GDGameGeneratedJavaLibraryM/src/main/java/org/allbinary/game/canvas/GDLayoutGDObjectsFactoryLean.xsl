<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0GDObjectsFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "gdBehaviorUtil" (&lt;- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "Invader1GDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "Invader2GDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "Invader3GDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "ShipGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "BackgroundGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "BulletGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "LeftGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "RightGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "FireGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "ScoreTEXTGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "ScoreNUMGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "UFOGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "BombGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "CountGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "BombTextNUMGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "BaseGDObjectFactory" (&lt;- JR.newWith "GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "EnemyGDObjectFactoryList" (&lt;- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0GDObjectsFactory" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0GDObjectsFactory" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0GDObjectsFactory" "instance" (&lt;- JR.new "GD0GDObjectsFactory" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0GDObjectsFactory" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD0GDObjectsFactory" "instance")


def m_getEnemyIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    if JR.truth (&lt;- JR.eq l_name (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER1_OBJECT_NAME")) then
        return (JR.asI (JV.int 0))
    else
        if JR.truth (&lt;- JR.eq l_name (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER2_OBJECT_NAME")) then
            return (JR.asI (JV.int 1))
        else
            if JR.truth (&lt;- JR.eq l_name (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER3_OBJECT_NAME")) then
                return (JR.asI (JV.int 2))
    throw (&lt;- JR.new "RuntimeException" #[(&lt;- JR.concat (JV.str "Missing index for Name: ") l_name)])


def m_getEnemyName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    if JR.truth (&lt;- JR.eq l_name (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER1_OBJECT_NAME")) then
        return (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER1_OBJECT_NAME")
    else
        if JR.truth (&lt;- JR.eq l_name (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER2_OBJECT_NAME")) then
            return (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER2_OBJECT_NAME")
        else
            if JR.truth (&lt;- JR.eq l_name (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER3_OBJECT_NAME")) then
                return (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER3_OBJECT_NAME")
            else
                if JR.truth (&lt;- JR.call l_name "equals_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER1_OBJECT_NAME")]) then
                    return (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER1_OBJECT_NAME")
                else
                    if JR.truth (&lt;- JR.call l_name "equals_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER2_OBJECT_NAME")]) then
                        return (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER2_OBJECT_NAME")
                    else
                        if JR.truth (&lt;- JR.call l_name "equals_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER3_OBJECT_NAME")]) then
                            return (&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER3_OBJECT_NAME")
    throw (&lt;- JR.new "RuntimeException" #[(&lt;- JR.concat (JV.str "Missing Name: ") l_name)])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDObjectFactoryList") "add_1" #[(&lt;- JR.getField this "Invader1GDObjectFactory")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDObjectFactoryList") "add_1" #[(&lt;- JR.getField this "Invader2GDObjectFactory")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDObjectFactoryList") "add_1" #[(&lt;- JR.getField this "Invader3GDObjectFactory")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("pointFactory", JV.null), ("basicColorUtil", JV.null), ("gdBehaviorUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("Invader1GDObjectFactory", JV.null), ("Invader2GDObjectFactory", JV.null), ("Invader3GDObjectFactory", JV.null), ("ShipGDObjectFactory", JV.null), ("BackgroundGDObjectFactory", JV.null), ("BulletGDObjectFactory", JV.null), ("LeftGDObjectFactory", JV.null), ("RightGDObjectFactory", JV.null), ("FireGDObjectFactory", JV.null), ("ScoreTEXTGDObjectFactory", JV.null), ("ScoreNUMGDObjectFactory", JV.null), ("UFOGDObjectFactory", JV.null), ("BombGDObjectFactory", JV.null), ("CountGDObjectFactory", JV.null), ("BombTextNUMGDObjectFactory", JV.null), ("BaseGDObjectFactory", JV.null), ("EnemyGDObjectFactoryList", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getEnemyIndex_1", #["String"], false, m_getEnemyIndex_1), 
        ("getEnemyName_1", #["String"], false, m_getEnemyName_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory


namespace jclass_GD0GDObjectsFactory_Enemy

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Enemy" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_type : JV := (JR.arg jargs 3)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, l_type]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Enemy",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Enemy",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_4", #["int", "int", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Enemy


namespace jclass_GD0GDObjectsFactory_Invader1

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil_GD0GDObjectsFactory_Invader1" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil_GD0GDObjectsFactory_Invader1" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "INVADER")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil_GD0GDObjectsFactory_Invader1") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Invader1" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Invader1" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GD0GDObjectsFactory_Enemy" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Invader1",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader1",
    super := "GD0GDObjectsFactory_Enemy",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil_GD0GDObjectsFactory_Invader1", JV.null), ("tsUtil_GD0GDObjectsFactory_Invader1", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Invader1


namespace jclass_GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Invader1" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader1GDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Invader2

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil_GD0GDObjectsFactory_Invader2" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil_GD0GDObjectsFactory_Invader2" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil_GD0GDObjectsFactory_Invader2") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil_GD0GDObjectsFactory_Invader2") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Invader2" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Invader2" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GD0GDObjectsFactory_Enemy" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Invader2",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader2",
    super := "GD0GDObjectsFactory_Enemy",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil_GD0GDObjectsFactory_Invader2", JV.null), ("tsUtil_GD0GDObjectsFactory_Invader2", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Invader2


namespace jclass_GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Invader2" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader2GDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>

namespace jclass_GD0GDObjectsFactory_Invader3

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil_GD0GDObjectsFactory_Invader3" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil_GD0GDObjectsFactory_Invader3" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil_GD0GDObjectsFactory_Invader3") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil_GD0GDObjectsFactory_Invader3") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Invader3" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Invader3" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GD0GDObjectsFactory_Enemy" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Invader3",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader3",
    super := "GD0GDObjectsFactory_Enemy",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil_GD0GDObjectsFactory_Invader3", JV.null), ("tsUtil_GD0GDObjectsFactory_Invader3", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Invader3


namespace jclass_GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Invader3" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Invader3GDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Ship

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "SHIP")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Ship" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Ship" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Ship" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Ship",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Ship",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Ship


namespace jclass_GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Ship" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory",
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$ShipGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Background

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Background" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Background" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Background" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Background",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Background",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Background


namespace jclass_GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Background" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Bullet

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Bullet" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Bullet" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Bullet" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Bullet",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Bullet",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Bullet


namespace jclass_GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Bullet" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$BulletGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Left

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Left" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Left" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Left" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Left",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Left",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Left


namespace jclass_GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Left" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$LeftGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Right

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Right" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Right" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Right" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Right",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Right",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Right


namespace jclass_GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Right" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$RightGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Fire

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Fire" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Fire" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Fire" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Fire",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Fire",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Fire


namespace jclass_GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Fire" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$FireGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_ScoreTEXT

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_ScoreTEXT" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_ScoreTEXT",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$ScoreTEXT",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_ScoreTEXT


namespace jclass_GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_ScoreTEXT" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$ScoreTEXTGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_ScoreNUM

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_ScoreNUM" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    name := "GD0GDObjectsFactory_ScoreNUM",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$ScoreNUM",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_ScoreNUM


namespace jclass_GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_ScoreNUM" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$ScoreNUMGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_UFO

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_UFO" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_UFO" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_UFO" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_UFO",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$UFO",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_UFO


namespace jclass_GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_UFO" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$UFOGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Bomb

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Bomb" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Bomb" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Bomb" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Bomb",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Bomb",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Bomb


namespace jclass_GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Bomb" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$BombGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Count

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Count" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Count",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Count",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Count


namespace jclass_GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Count" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$CountGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_BombTextNUM

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_BombTextNUM" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_BombTextNUM",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$BombTextNUM",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_BombTextNUM


namespace jclass_GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_BombTextNUM" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$BombTextNUMGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory


namespace jclass_GD0GDObjectsFactory_Base

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0GDObjectsFactory_Base" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0GDObjectsFactory_Base" "animation") l_index) then
                    JR.setInherited this "GD0GDObjectsFactory_Base" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>

def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_Base",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$Base",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_Base


namespace jclass_GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD0GDObjectsFactory_Base" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD0GDObjectsFactory$BaseGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory


</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1GDObjectsFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "gdBehaviorUtil" (&lt;- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "BackgroundGDObjectFactory" (&lt;- JR.newWith "GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "TitleGDObjectFactory" (&lt;- JR.newWith "GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "Instruction1GDObjectFactory" (&lt;- JR.newWith "GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "Instruction2GDObjectFactory" (&lt;- JR.newWith "GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory" this #[] #[])
    JR.setField this "Instruction1bGDObjectFactory" (&lt;- JR.newWith "GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1GDObjectsFactory" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1GDObjectsFactory" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1GDObjectsFactory" "instance" (&lt;- JR.new "GD1GDObjectsFactory" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1GDObjectsFactory" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD1GDObjectsFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("pointFactory", JV.null), ("basicColorUtil", JV.null), ("gdBehaviorUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("BackgroundGDObjectFactory", JV.null), ("TitleGDObjectFactory", JV.null), ("Instruction1GDObjectFactory", JV.null), ("Instruction2GDObjectFactory", JV.null), ("Instruction1bGDObjectFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory


namespace jclass_GD1GDObjectsFactory_Enemy

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1GDObjectsFactory_Enemy" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_type : JV := (JR.arg jargs 3)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, l_type]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_Enemy",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$Enemy",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_4", #["int", "int", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_Enemy


namespace jclass_GD1GDObjectsFactory_Background

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "ANIMATION_NAMES" (&lt;- JR.arrayOf "L" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1GDObjectsFactory_Background" "initialVariables") "reset_0" #[])
    pure JV.null


def m_getAnimationFromIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")


def m_getAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.call (&lt;- JR.getField this "tsUtil") "compareTo_2" #[(&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index), l_animationName]) (JV.int 0)) then
                return (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    throw (&lt;- JR.new "RuntimeException" #[l_animationName])


def m_setAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationName : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField this "ANIMATION_NAMES") l_index) l_animationName) then
                if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD1GDObjectsFactory_Background" "animation") l_index) then
                    JR.setInherited this "GD1GDObjectsFactory_Background" "animation" l_index
                    return (JV.bool true)
                else
                    if JR.truth (&lt;- JR.eq (&lt;- JR.alen (&lt;- JR.getField this "ANIMATION_NAMES")) (JV.int 1)) then
                        return (JV.bool true)
                    else
                        return (JV.bool false)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[]) "SPRITE")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_Background",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$Background",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null), ("ANIMATION_NAMES", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("getAnimationFromIndex_1", #["int"], false, m_getAnimationFromIndex_1), 
        ("getAnimation_1", #["String"], false, m_getAnimation_1), 
        ("setAnimation_1", #["String"], false, m_setAnimation_1), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_Background


namespace jclass_GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD1GDObjectsFactory_Background" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory",
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$BackgroundGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory


namespace jclass_GD1GDObjectsFactory_Title

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1GDObjectsFactory_Title" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_Title",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$Title",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_Title


namespace jclass_GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD1GDObjectsFactory_Title" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$TitleGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory


namespace jclass_GD1GDObjectsFactory_Instruction1

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1GDObjectsFactory_Instruction1" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_Instruction1",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_Instruction1


namespace jclass_GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD1GDObjectsFactory_Instruction1" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1GDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory


namespace jclass_GD1GDObjectsFactory_Instruction2

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1GDObjectsFactory_Instruction2" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_Instruction2",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction2",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_Instruction2


namespace jclass_GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD1GDObjectsFactory_Instruction2" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction2GDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory


namespace jclass_GD1GDObjectsFactory_Instruction1b

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "tsUtil" (&lt;- JR.callStatic "TsUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1GDObjectsFactory_Instruction1b" "initialVariables") "reset_0" #[])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_name : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "GDObject" this #[l_width, l_height, l_name, (&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_Instruction1b",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1b",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("stringUtil", JV.null), ("tsUtil", JV.null)],
    statics := #[],
    methods := #[
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_3", #["int", "int", "String"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_Instruction1b


namespace jclass_GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    let mut l_name : JV := (JR.arg jargs 2)
    return (&lt;- JR.newWith "GD1GDObjectsFactory_Instruction1b" this #[] #[l_width, l_height, l_name])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDObjectFactory" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory",
    javaName := "org.allbinary.game.canvas.GD1GDObjectsFactory$Instruction1bGDObjectClassGDObjectFactory",
    super := "GDObjectFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("get_3", #["int", "int", "String"], false, m_get_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory


</xsl:text>
</xsl:template>
</xsl:stylesheet>
