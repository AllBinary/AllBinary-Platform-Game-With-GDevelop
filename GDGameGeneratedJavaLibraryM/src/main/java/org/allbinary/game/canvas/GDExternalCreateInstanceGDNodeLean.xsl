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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance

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
    JR.setStatic "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" "instance" (&lt;- JR.new "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" "instance")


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
            let mut l_width : JV := (JR.asI (JR.toI (&lt;- JR.call (&lt;- JR.getField l_imageResources "BaseRectangle") "getWidth_0" #[])))
            let mut l_height : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField l_imageResources "BaseRectangle") "getHeight_0" #[]))
            let mut l_customScale : JV := (JR.asF (JV.float 1.0))
            let mut l_tempX : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) l_baseLayerScale))
            let mut l_tempY : JV := (JR.asF (&lt;- JR.mul (JV.float </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) l_baseLayerScale))
            let mut l_BaseX : JV := (JR.asI (JR.toI l_tempX))
            let mut l_BaseY : JV := (JR.asI (JR.toI l_tempY))
            if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList") "ensureCapacity_1" #[(JV.int 1)])
                pure ()
            let mut l_Base : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdObjectsFactory") "BaseGDObjectFactory") "get_3" #[l_width, l_height, (&lt;- JR.getField (&lt;- JR.getField this "globals") "BASE_OBJECT_NAME")])
            let _ := (&lt;- JR.call l_Base "set_4" #[(&lt;- JR.getField (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_BaseX, l_BaseY, (JV.int 201)])
            JR.setField l_Base "customScale" (JR.asF l_customScale)
            let mut l_index : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList") "size_0" #[]))
            let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
            let mut l_BaseGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField l_resources "BaseGDGameLayerFactory") "create_6" #[(JV.int 0), (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BASE_OBJECT_NAME")]) "append_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "CommonSeps" "getInstance_0" #[]) "UNDERSCORE")]) "appendint_1" #[l_index]) "toString_0" #[]), l_Base, l_scale, l_scale, (&lt;- JR.getStatic "GDConditionWithGroupActions" "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
            let _ := (&lt;- JR.call l_BaseGDGameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList") "add_1" #[l_BaseGDGameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDInstanceGDGameLayerList") "add_1" #[l_BaseGDGameLayer])
            let _ := (&lt;- JR.call l_BaseGDGameLayer "updateGDObject_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_BaseGDGameLayer])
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
    name := "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance",
    javaName := "org.allbinary.game.canvas.GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance",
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

end jclass_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance


</xsl:text>
</xsl:template>
</xsl:stylesheet>
