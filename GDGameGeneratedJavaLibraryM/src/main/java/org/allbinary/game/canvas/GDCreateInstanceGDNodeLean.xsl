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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game0CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0Game0CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game0CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game0CreateInstance" "instance" (&lt;- JR.new "GD0Game0CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game0CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JR.toI (&lt;- JR.call (&lt;- JR.getField l_imageResources "ShipRectangle") "getWidth_0" #[])))
            let mut l_height : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField l_imageResources "ShipRectangle") "getHeight_0" #[]))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_ShipX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_ShipY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Ship : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "ShipGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "SHIP_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Ship "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_ShipX, l_ShipY, (JV.int 201)])
            JR.setField l_Ship "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_ShipGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "ShipGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "SHIP_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Ship, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_ShipGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "add_1" #[l_ShipGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDInstanceGDGameLayerList") "add_1" #[l_ShipGDGameLayer])
            let _ := (&lt;- JR.call l_ShipGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_ShipGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game0CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0Game0CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game0CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game1CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0Game1CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game1CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game1CreateInstance" "instance" (&lt;- JR.new "GD0Game1CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game1CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JV.int 128))
            let mut l_height : JV := (JR.asI (JV.int 128))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_LeftX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_LeftY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Left : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "LeftGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "LEFT_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Left "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_LeftX, l_LeftY, (JV.int 604)])
            JR.setField l_Left "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_LeftGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "LeftGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "LEFT_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Left, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_LeftGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "add_1" #[l_LeftGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDInstanceGDGameLayerList") "add_1" #[l_LeftGDGameLayer])
            let _ := (&lt;- JR.call l_LeftGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_LeftGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game1CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0Game1CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game1CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game2CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0Game2CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game2CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game2CreateInstance" "instance" (&lt;- JR.new "GD0Game2CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game2CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JV.int 128))
            let mut l_height : JV := (JR.asI (JV.int 128))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_RightX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_RightY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Right : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "RightGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "RIGHT_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Right "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_RightX, l_RightY, (JV.int 604)])
            JR.setField l_Right "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_RightGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "RightGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "RIGHT_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Right, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_RightGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "add_1" #[l_RightGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDInstanceGDGameLayerList") "add_1" #[l_RightGDGameLayer])
            let _ := (&lt;- JR.call l_RightGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_RightGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game2CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0Game2CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game2CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game3CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0Game3CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game3CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game3CreateInstance" "instance" (&lt;- JR.new "GD0Game3CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game3CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JV.int 128))
            let mut l_height : JV := (JR.asI (JV.int 128))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_FireX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_FireY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Fire : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "FireGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "FIRE_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Fire "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_FireX, l_FireY, (JV.int 604)])
            JR.setField l_Fire "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_FireGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "FireGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "FIRE_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Fire, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_FireGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "add_1" #[l_FireGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDInstanceGDGameLayerList") "add_1" #[l_FireGDGameLayer])
            let _ := (&lt;- JR.call l_FireGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_FireGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game3CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0Game3CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game3CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game4CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0Game4CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game4CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game4CreateInstance" "instance" (&lt;- JR.new "GD0Game4CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game4CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JR.toI (&lt;- JR.call (&lt;- JR.getField l_imageResources "CountRectangle") "getWidth_0" #[])))
            let mut l_height : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField l_imageResources "CountRectangle") "getHeight_0" #[]))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_CountX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_CountY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Count : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "CountGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "COUNT_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Count "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_CountX, l_CountY, (JV.int 202)])
            JR.setField l_Count "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_CountGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "CountGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "COUNT_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Count, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_CountGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "add_1" #[l_CountGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDInstanceGDGameLayerList") "add_1" #[l_CountGDGameLayer])
            let _ := (&lt;- JR.call l_CountGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_CountGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game4CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0Game4CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game4CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game5CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0Game5CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game5CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game5CreateInstance" "instance" (&lt;- JR.new "GD0Game5CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game5CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JV.int 89))
            let mut l_height : JV := (JR.asI (JV.int 20))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_ScoreNUMX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_ScoreNUMY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_ScoreNUM : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "ScoreNUMGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "SCORENUM_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_ScoreNUM "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_ScoreNUMX, l_ScoreNUMY, (JV.int 202)])
            JR.setField l_ScoreNUM "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_ScoreNUMGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "ScoreNUMGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "SCORENUM_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_ScoreNUM, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_ScoreNUMGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "add_1" #[l_ScoreNUMGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDInstanceGDGameLayerList") "add_1" #[l_ScoreNUMGDGameLayer])
            let _ := (&lt;- JR.call l_ScoreNUMGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_ScoreNUMGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game5CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0Game5CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game5CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game6CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0Game6CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game6CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game6CreateInstance" "instance" (&lt;- JR.new "GD0Game6CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game6CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JR.toI (&lt;- JR.call (&lt;- JR.getField l_imageResources "ScoreTEXTRectangle") "getWidth_0" #[])))
            let mut l_height : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField l_imageResources "ScoreTEXTRectangle") "getHeight_0" #[]))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_ScoreTEXTX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_ScoreTEXTY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_ScoreTEXT : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "ScoreTEXTGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "SCORETEXT_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_ScoreTEXT "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_ScoreTEXTX, l_ScoreTEXTY, (JV.int 202)])
            JR.setField l_ScoreTEXT "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_ScoreTEXTGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "ScoreTEXTGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "SCORETEXT_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_ScoreTEXT, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_ScoreTEXTGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "add_1" #[l_ScoreTEXTGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDInstanceGDGameLayerList") "add_1" #[l_ScoreTEXTGDGameLayer])
            let _ := (&lt;- JR.call l_ScoreTEXTGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_ScoreTEXTGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game6CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0Game6CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game6CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game7CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0Game7CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game7CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game7CreateInstance" "instance" (&lt;- JR.new "GD0Game7CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game7CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JR.toI (&lt;- JR.call (&lt;- JR.getField l_imageResources "BombTextNUMRectangle") "getWidth_0" #[])))
            let mut l_height : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField l_imageResources "BombTextNUMRectangle") "getHeight_0" #[]))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_BombTextNUMX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_BombTextNUMY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_BombTextNUM : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "BombTextNUMGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "BOMBTEXTNUM_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_BombTextNUM "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_BombTextNUMX, l_BombTextNUMY, (JV.int 202)])
            JR.setField l_BombTextNUM "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_BombTextNUMGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "BombTextNUMGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BOMBTEXTNUM_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_BombTextNUM, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_BombTextNUMGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "add_1" #[l_BombTextNUMGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDInstanceGDGameLayerList") "add_1" #[l_BombTextNUMGDGameLayer])
            let _ := (&lt;- JR.call l_BombTextNUMGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_BombTextNUMGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game7CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0Game7CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game7CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game8CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0Game8CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game8CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game8CreateInstance" "instance" (&lt;- JR.new "GD0Game8CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game8CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JV.int 1000))
            let mut l_height : JV := (JR.asI (JV.int 600))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JR.toF (JV.int (-35))) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JR.toF (JV.int (-32))) l_baseLayerScale))
            let mut l_BackgroundX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_BackgroundY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Background : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "BackgroundGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "BACKGROUND_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Background "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_BackgroundX, l_BackgroundY, (JV.int 0)])
            JR.setField l_Background "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_BackgroundGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "BackgroundGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BACKGROUND_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Background, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_BackgroundGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "add_1" #[l_BackgroundGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDInstanceGDGameLayerList") "add_1" #[l_BackgroundGDGameLayer])
            let _ := (&lt;- JR.call l_BackgroundGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_BackgroundGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game8CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0Game8CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD0SpecialAnimationImageResources", "GD0SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game8CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1Game0CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1Game0CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1Game0CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1Game0CreateInstance" "instance" (&lt;- JR.new "GD1Game0CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1Game0CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JV.int 339))
            let mut l_height : JV := (JR.asI (JV.int 40))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_TitleX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_TitleY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Title : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "TitleGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "TITLE_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Title "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_TitleX, l_TitleY, (JV.int 201)])
            JR.setField l_Title "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_TitleGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "TitleGDGameLayerFactory") "create_6" #[(JV.int 1), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "TITLE_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Title, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_TitleGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "add_1" #[l_TitleGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDInstanceGDGameLayerList") "add_1" #[l_TitleGDGameLayer])
            let _ := (&lt;- JR.call l_TitleGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_TitleGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1Game0CreateInstance",
    javaName := "org.allbinary.game.canvas.GD1Game0CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1Game0CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1Game1CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1Game1CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1Game1CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1Game1CreateInstance" "instance" (&lt;- JR.new "GD1Game1CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1Game1CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JR.toI (&lt;- JR.call (&lt;- JR.getField l_imageResources "Instruction2Rectangle") "getWidth_0" #[])))
            let mut l_height : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField l_imageResources "Instruction2Rectangle") "getHeight_0" #[]))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_Instruction2X : JV := (JR.asI (JR.toI l_tempX))
            let mut l_Instruction2Y : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Instruction2 : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "Instruction2GDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "INSTRUCTION2_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Instruction2 "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_Instruction2X, l_Instruction2Y, (JV.int 202)])
            JR.setField l_Instruction2 "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_Instruction2GDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "Instruction2GDGameLayerFactory") "create_6" #[(JV.int 1), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "INSTRUCTION2_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Instruction2, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_Instruction2GDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "add_1" #[l_Instruction2GDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDInstanceGDGameLayerList") "add_1" #[l_Instruction2GDGameLayer])
            let _ := (&lt;- JR.call l_Instruction2GDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_Instruction2GDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1Game1CreateInstance",
    javaName := "org.allbinary.game.canvas.GD1Game1CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1Game1CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1Game2CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1Game2CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1Game2CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1Game2CreateInstance" "instance" (&lt;- JR.new "GD1Game2CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1Game2CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JV.int 1077))
            let mut l_height : JV := (JR.asI (JV.int 557))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JR.toF (JV.int (-15))) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JR.toF (JV.int (-14))) l_baseLayerScale))
            let mut l_BackgroundX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_BackgroundY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Background : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "BackgroundGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "BACKGROUND_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Background "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_BackgroundX, l_BackgroundY, (JV.int 197)])
            JR.setField l_Background "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_BackgroundGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "BackgroundGDGameLayerFactory") "create_6" #[(JV.int 1), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BACKGROUND_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Background, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_BackgroundGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "add_1" #[l_BackgroundGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDInstanceGDGameLayerList") "add_1" #[l_BackgroundGDGameLayer])
            let _ := (&lt;- JR.call l_BackgroundGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_BackgroundGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1Game2CreateInstance",
    javaName := "org.allbinary.game.canvas.GD1Game2CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1Game2CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1Game3CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1Game3CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1Game3CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1Game3CreateInstance" "instance" (&lt;- JR.new "GD1Game3CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1Game3CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JR.toI (&lt;- JR.call (&lt;- JR.getField l_imageResources "Instruction1Rectangle") "getWidth_0" #[])))
            let mut l_height : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField l_imageResources "Instruction1Rectangle") "getHeight_0" #[]))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_Instruction1X : JV := (JR.asI (JR.toI l_tempX))
            let mut l_Instruction1Y : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Instruction1 : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "Instruction1GDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "INSTRUCTION1_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Instruction1 "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_Instruction1X, l_Instruction1Y, (JV.int 204)])
            JR.setField l_Instruction1 "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_Instruction1GDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "Instruction1GDGameLayerFactory") "create_6" #[(JV.int 1), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "INSTRUCTION1_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Instruction1, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_Instruction1GDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "add_1" #[l_Instruction1GDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDInstanceGDGameLayerList") "add_1" #[l_Instruction1GDGameLayer])
            let _ := (&lt;- JR.call l_Instruction1GDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_Instruction1GDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1Game3CreateInstance",
    javaName := "org.allbinary.game.canvas.GD1Game3CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1Game3CreateInstance


</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1Game4CreateInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1Game4CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1Game4CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1Game4CreateInstance" "instance" (&lt;- JR.new "GD1Game4CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1Game4CreateInstance" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        let mut l_baseLayerScale : JV := (JR.asF l_scale)
        let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
        let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
        if JR.truth (JV.bool true) then
            let mut l_width : JV := (JR.asI (JR.toI (&lt;- JR.call (&lt;- JR.getField l_imageResources "Instruction1bRectangle") "getWidth_0" #[])))
            let mut l_height : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField l_imageResources "Instruction1bRectangle") "getHeight_0" #[]))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_Instruction1bX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_Instruction1bY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Instruction1b : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "Instruction1bGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "INSTRUCTION1B_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Instruction1b "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_Instruction1bX, l_Instruction1bY, (JV.int 205)])
            JR.setField l_Instruction1b "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_Instruction1bGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "Instruction1bGDGameLayerFactory") "create_6" #[(JV.int 1), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "INSTRUCTION1B_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Instruction1b, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_Instruction1bGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "add_1" #[l_Instruction1bGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDInstanceGDGameLayerList") "add_1" #[l_Instruction1bGDGameLayer])
            let _ := (&lt;- JR.call l_Instruction1bGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_Instruction1bGDGameLayer])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1Game4CreateInstance",
    javaName := "org.allbinary.game.canvas.GD1Game4CreateInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("stringUtil", JV.null), ("nullUtil", JV.null), ("arrayUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], false, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1Game4CreateInstance


</xsl:text>
</xsl:template>
</xsl:stylesheet>
