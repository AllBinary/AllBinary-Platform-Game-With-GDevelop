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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationExternalLayoutGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "layoutNameList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "layoutGDNodeList" (&lt;- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationExternalLayoutGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationExternalLayoutGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationExternalLayoutGDNodes" "instance" (&lt;- JR.new "GD0SpecialAnimationExternalLayoutGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationExternalLayoutGDNodes" "instance")


def m_createSpecialAnimationImageResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstanceOrCreate_0" #[])
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "EXCEPTION_LABEL") (JV.str "GD0SpecialAnimationImageResources")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    return JV.null


def m_createSpecialAnimationGDResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstanceOrCreate_0" #[])
    catch jex1 =&gt;
        if (&lt;- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex1
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_imageResources : JV := (&lt;- JR.call this "createSpecialAnimationImageResources_0" #[])
        let mut l_resources : JV := (&lt;- JR.call this "createSpecialAnimationGDResources_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game0ExternalLinkLayoutGDNode" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "layoutNameList") "add_1" #[(JV.str "LandscapeBases")])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "layoutGDNodeList") "add_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "LandscapeBasesGDNode")])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game1ExternalLinkLayoutGDNode" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "layoutNameList") "add_1" #[(JV.str "PortraitBases")])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "layoutGDNodeList") "add_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "PortraitBasesGDNode")])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex2 =&gt;
        if (&lt;- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex2
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationExternalLayoutGDNodes",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationExternalLayoutGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("globals", JV.null), ("layoutNameList", JV.null), ("layoutGDNodeList", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createSpecialAnimationImageResources_0", #[], false, m_createSpecialAnimationImageResources_0), 
        ("createSpecialAnimationGDResources_0", #[], false, m_createSpecialAnimationGDResources_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationExternalLayoutGDNodes


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationExternalLayoutGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "layoutNameList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "layoutGDNodeList" (&lt;- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationExternalLayoutGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationExternalLayoutGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationExternalLayoutGDNodes" "instance" (&lt;- JR.new "GD1SpecialAnimationExternalLayoutGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationExternalLayoutGDNodes" "instance")


def m_createSpecialAnimationImageResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD1SpecialAnimationImageResources" "getInstanceOrCreate_0" #[])
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "EXCEPTION_LABEL") (JV.str "GD1SpecialAnimationImageResources")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    return JV.null


def m_createSpecialAnimationGDResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD1SpecialAnimationGDResources" "getInstanceOrCreate_0" #[])
    catch jex1 =&gt;
        if (&lt;- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex1
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_imageResources : JV := (&lt;- JR.call this "createSpecialAnimationImageResources_0" #[])
        let mut l_resources : JV := (&lt;- JR.call this "createSpecialAnimationGDResources_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex2 =&gt;
        if (&lt;- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationExternalLayoutGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex2
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationExternalLayoutGDNodes",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationExternalLayoutGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("globals", JV.null), ("layoutNameList", JV.null), ("layoutGDNodeList", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("createSpecialAnimationImageResources_0", #[], false, m_createSpecialAnimationImageResources_0), 
        ("createSpecialAnimationGDResources_0", #[], false, m_createSpecialAnimationGDResources_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationExternalLayoutGDNodes


</xsl:text>
</xsl:template>
</xsl:stylesheet>
