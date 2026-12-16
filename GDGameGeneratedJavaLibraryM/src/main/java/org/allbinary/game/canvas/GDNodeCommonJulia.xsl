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

    <xsl:template name="jl-class">
        <xsl:param name="class" />
        <xsl:param name="package" select="'org.allbinary.game.canvas'" />
        <xsl:param name="base" select="''" />
        <xsl:param name="fields" />
        <xsl:param name="setup" />
        <xsl:param name="imports" />
<xsl:text># Generated Code Do Not Modify
# package </xsl:text><xsl:value-of select="$package" /><xsl:text>
# java-import org.allbinary.game.canvas.*
# java-import org.allbinary.game.layout.GDNode
# java-import org.allbinary.game.layout.GDUtil
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.special.GDConditionWithGroupActions
# java-import org.allbinary.util.BasicArrayListD
</xsl:text>
        <xsl:value-of select="$imports" />
        <xsl:if test="string-length($base) &gt; 0">
<xsl:text># extends </xsl:text><xsl:value-of select="$base" /><xsl:text>: generated singleton
</xsl:text>
        </xsl:if>
<xsl:text>mutable struct </xsl:text><xsl:value-of select="$class" /> &lt;: JObject
<xsl:value-of select="$fields" /><xsl:text>    </xsl:text><xsl:value-of select="$class" />() = new()
end

const <xsl:value-of select="$class" />_instanceValue = Ref{Any}(nothing)
function getInstance(::Type{<xsl:value-of select="$class" />})
    if <xsl:value-of select="$class" />_instanceValue[] === nothing
        <xsl:value-of select="$class" />_instanceValue[] = AllBinary.new<xsl:value-of select="$class" />()
    end
    <xsl:value-of select="$class" />_instanceValue[]
end

function init<xsl:value-of select="$class" />(this::<xsl:value-of select="$class" />)
        <xsl:if test="$base='SpecialAnimation'">
    jInitBase(:SpecialAnimation, this, AllBinary.getInstance(AnimationBehavior))
        </xsl:if>
<xsl:value-of select="$setup" />
    nothing
end

function new<xsl:value-of select="$class" />()
    initializeJavaClass(<xsl:value-of select="$class" />)
    this = <xsl:value-of select="$class" />()
    init<xsl:value-of select="$class" />(this)
    this
end
    </xsl:template>

    <xsl:template name="node-ref">
        <xsl:param name="id" select="number(substring(generate-id(),2)) - 65536" />
        <xsl:text>game.nodeArray[game.NODE_</xsl:text><xsl:value-of select="$id" /><xsl:text> + 1]</xsl:text>
    </xsl:template>
    <xsl:template name="slot">
        <xsl:param name="name" />
        <xsl:variable name="target" select="($scene/objects | $scene/objectsGroups)[name = $name]" />
        <xsl:if test="count($target) != 1">
            <xsl:message terminate="yes">Unknown Julia scene object <xsl:value-of select="$name" />.</xsl:message>
        </xsl:if>
        <xsl:value-of select="count($target/preceding::objects | $target/preceding::objectsGroups)" />
    </xsl:template>
</xsl:stylesheet>
