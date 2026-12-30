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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game0ExternalLinkLayoutGDNode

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
    JR.setStatic "GD0Game0ExternalLinkLayoutGDNode" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game0ExternalLinkLayoutGDNode" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game0ExternalLinkLayoutGDNode" "instance" (&lt;- JR.new "GD0Game0ExternalLinkLayoutGDNode" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game0ExternalLinkLayoutGDNode" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_106")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "106")])
        let mut l_NODE_106 : JV := (&lt;- JR.newWith "GD0Game0ExternalLinkLayoutGDNode_jAnon1" this #[] #[(JV.int 106)])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_106") l_NODE_106
        JR.setField (&lt;- JR.getField this "globals") "LandscapeBasesGDNode" l_NODE_106
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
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
    name := "GD0Game0ExternalLinkLayoutGDNode",
    javaName := "org.allbinary.game.canvas.GD0Game0ExternalLinkLayoutGDNode",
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

end jclass_GD0Game0ExternalLinkLayoutGDNode


namespace jclass_GD0Game0ExternalLinkLayoutGDNode_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_106" (JV.str "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.outer this 1) "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "EVENT_AS_STRING_106") (JV.str "LandscapeBases")), this, (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.outer this 1) "commonStrings") "PROCESS")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal0CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal1CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal2CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal3CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal4CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal5CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal6CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal7CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal8CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal9CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal10CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal11CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal12CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal13CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal14CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal15CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal16CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal17CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal18CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal19CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal20CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal21CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal22CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal23CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal24CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal25CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal26CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal27CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal28CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal29CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal30CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal31CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal32CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal33CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal34CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal35CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal36CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal37CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal38CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal39CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal40CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal41CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal42CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal43CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal44CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal45CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal46CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal47CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal48CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal49CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal50CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal51CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal52CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal53CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal54CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal55CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal56CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal57CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal58CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal59CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal60CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal61CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal62CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal63CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal64CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal65CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal66CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal67CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal68CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal69CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal70CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal71CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal72CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal73CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal74CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal75CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal76CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal77CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal78CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal79CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal80CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal81CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal82CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal83CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal84CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal85CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal86CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal87CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal88CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal89CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal90CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal91CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal92CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal93CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal94CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal95CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal96CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal97CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal98CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal99CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal100CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal101CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal102CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal103CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal104CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal105CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal106CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal107CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal108CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal109CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal110CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal111CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal112CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal113CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal114CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal115CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal116CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal117CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal118CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal119CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal120CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal121CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal122CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal123CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal124CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal125CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal126CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal127CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal128CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal129CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal130CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal131CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal132CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal133CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal134CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal135CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal136CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal137CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal138CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal139CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal140CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal141CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal142CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal143CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal144CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal145CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal146CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal147CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal148CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal149CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal150CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal151CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal152CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal153CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal154CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal155CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal156CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal157CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal158CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal159CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal160CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal161CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal162CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal163CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal164CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal165CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal166CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal167CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal168CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal169CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal170CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal171CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal172CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal173CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal174CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal175CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal176CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal177CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal178CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal179CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal180CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal181CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal182CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal183CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal184CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal185CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal186CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal187CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal188CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal189CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal190CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal191CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal192CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal193CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal194CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal195CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal196CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal197CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal198CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal199CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal200CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal201CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal202CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal203CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal204CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal205CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal206CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal207CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal208CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal209CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal210CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal211CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal212CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal213CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal214CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal215CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    return (JV.bool true)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game0ExternalLinkLayoutGDNode_jAnon1",
    javaName := "org.allbinary.game.canvas.GD0Game0ExternalLinkLayoutGDNode$1",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("imageResources", JV.null), ("resources", JV.null), ("EVENT_AS_STRING_106", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game0ExternalLinkLayoutGDNode_jAnon1


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0Game1ExternalLinkLayoutGDNode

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
    JR.setStatic "GD0Game1ExternalLinkLayoutGDNode" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0Game1ExternalLinkLayoutGDNode" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0Game1ExternalLinkLayoutGDNode" "instance" (&lt;- JR.new "GD0Game1ExternalLinkLayoutGDNode" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0Game1ExternalLinkLayoutGDNode" "instance")


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageResources : JV := (JR.arg jargs 0)
    let mut l_resources : JV := (JR.arg jargs 1)
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_7074")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "7074")])
        let mut l_NODE_7074 : JV := (&lt;- JR.newWith "GD0Game1ExternalLinkLayoutGDNode_jAnon1" this #[] #[(JV.int 7074)])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_7074") l_NODE_7074
        JR.setField (&lt;- JR.getField this "globals") "PortraitBasesGDNode" l_NODE_7074
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "CONSTRUCTOR")])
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
    name := "GD0Game1ExternalLinkLayoutGDNode",
    javaName := "org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode",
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

end jclass_GD0Game1ExternalLinkLayoutGDNode


namespace jclass_GD0Game1ExternalLinkLayoutGDNode_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_7074" (JV.str "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.outer this 1) "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "EVENT_AS_STRING_7074") (JV.str "PortraitBases")), this, (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.outer this 1) "commonStrings") "PROCESS")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal0CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal1CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal2CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal3CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal4CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal5CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal6CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal7CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal8CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal9CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal10CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal11CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal12CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal13CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal14CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal15CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal16CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal17CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal18CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal19CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal20CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal21CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal22CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal23CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal24CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal25CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal26CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal27CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal28CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal29CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal30CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal31CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal32CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal33CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal34CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal35CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal36CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal37CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal38CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal39CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal40CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal41CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal42CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal43CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal44CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal45CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal46CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal47CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal48CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal49CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal50CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal51CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal52CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal53CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal54CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal55CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal56CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal57CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal58CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal59CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal60CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal61CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal62CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal63CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal64CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal65CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal66CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal67CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal68CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal69CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal70CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal71CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal72CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal73CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal74CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal75CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal76CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal77CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal78CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal79CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal80CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal81CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal82CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal83CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal84CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal85CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal86CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal87CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal88CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal89CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal90CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal91CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal92CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal93CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal94CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal95CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal96CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal97CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal98CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal99CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal100CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal101CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal102CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal103CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal104CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal105CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal106CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal107CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal108CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal109CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal110CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal111CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal112CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal113CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal114CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal115CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal116CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal117CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal118CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal119CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal120CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal121CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal122CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal123CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal124CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal125CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal126CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal127CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal128CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal129CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal130CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal131CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal132CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal133CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal134CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal135CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal136CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal137CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal138CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal139CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal140CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal141CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal142CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal143CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal144CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal145CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal146CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal147CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal148CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal149CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal150CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal151CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal152CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal153CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal154CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal155CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal156CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal157CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal158CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal159CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal160CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal161CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal162CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal163CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal164CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal165CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal166CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal167CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal168CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal169CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal170CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal171CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal172CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal173CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal174CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal175CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal176CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal177CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal178CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal179CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal180CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal181CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal182CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal183CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal184CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal185CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal186CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal187CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal188CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal189CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal190CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal191CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal192CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal193CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal194CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal195CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal196CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal197CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal198CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal199CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal200CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal201CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal202CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal203CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal204CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal205CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal206CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal207CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal208CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal209CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal210CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal211CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal212CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal213CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal214CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0GameExternal215CreateInstance" "getInstance_0" #[]) "init_2" #[(&lt;- JR.getField this "imageResources"), (&lt;- JR.getField this "resources")])
    return (JV.bool true)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0Game1ExternalLinkLayoutGDNode_jAnon1",
    javaName := "org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode$1",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("imageResources", JV.null), ("resources", JV.null), ("EVENT_AS_STRING_7074", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0Game1ExternalLinkLayoutGDNode_jAnon1


</xsl:text>
</xsl:template>
</xsl:stylesheet>
