<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="GD_CURRENT_INDEX" select="0" />
    <xsl:param name="GD_NODE_IDS" />
    <xsl:variable name="index" select="number($GD_CURRENT_INDEX)" />
    <xsl:variable name="scene" select="/game/layouts[position() = $index + 1]" />
    <xsl:variable name="gd" select="concat('GD', $index)" />
    <xsl:variable name="prefix" select="concat($gd, 'SpecialAnimation')" />
    <xsl:variable name="externals" select="/game/externalLayouts[associatedLayout = $scene/name]" />
    <xsl:variable name="externalEvents" select="/game/externalEvents[associatedLayout = $scene/name]" />
    <xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'" />
    <xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />

    <xsl:template name="d-class">
        <xsl:param name="class" />
        <xsl:param name="package" select="'org.allbinary.game.canvas'" />
        <xsl:param name="base" select="'JObjectBase'" />
        <xsl:param name="fields" />
        <xsl:param name="setup" />
        <xsl:param name="body" />
<xsl:text>// Generated Code Do Not Modify
// package </xsl:text><xsl:value-of select="$package" />
module <xsl:value-of select="translate($package,'.','_')" />_<xsl:value-of select="$class" />;

import jall;
        <xsl:if test="$base='SpecialAnimation'">
static import org_allbinary_animation_special_SpecialAnimation;
static import org_allbinary_animation_AnimationBehavior;
        </xsl:if>

class <xsl:value-of select="$class" /> : <xsl:choose>
            <xsl:when test="$base='SpecialAnimation'">org_allbinary_animation_special_SpecialAnimation.SpecialAnimation</xsl:when>
            <xsl:otherwise>JObjectBase</xsl:otherwise>
        </xsl:choose>
{
    private static __gshared <xsl:value-of select="$class" /> singleton;
    static <xsl:value-of select="$class" /> getInstance()
    {
        if (singleton is null) singleton = new <xsl:value-of select="$class" />();
        return singleton;
    }

<xsl:value-of select="$fields" />
    this()
    {
        <xsl:if test="$base='SpecialAnimation'">
        super(org_allbinary_animation_AnimationBehavior.AnimationBehavior.getInstance());
        </xsl:if>
<xsl:value-of select="$setup" />
    }
<xsl:value-of select="$body" />
}
    </xsl:template>
    <xsl:template name="node-ref">
        <xsl:param name="id" select="number(substring(generate-id(),2)) - 65536" />
        <xsl:text>game.nodeArray[game.NODE_</xsl:text><xsl:value-of select="$id" /><xsl:text>]</xsl:text>
    </xsl:template>
    <xsl:template name="slot">
        <xsl:param name="name" />
        <xsl:variable name="target" select="($scene/objects | $scene/objectsGroups)[name = $name]" />
        <xsl:if test="count($target) != 1">
            <xsl:message terminate="yes">Unknown D scene object <xsl:value-of select="$name" />.</xsl:message>
        </xsl:if>
        <xsl:value-of select="count($target/preceding::objects | $target/preceding::objectsGroups)" />
    </xsl:template>
</xsl:stylesheet>
