<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:template name="animation-objects">
        <xsl:param name="state" select="'globals'" />
        <xsl:for-each select="objects">
            <xsl:choose>
                <xsl:when test="behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>            removeOutside(</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList)
</xsl:text>
                </xsl:when>
            </xsl:choose>
        <xsl:text>            animateLayers(</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, timeDelta, </xsl:text><xsl:value-of select="boolean($state = 'globals' or behaviors)" /><xsl:text>)
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="animation-layer-methods">
        <xsl:param name="state" select="'globals'" />
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>    private def removeOutside(layers: BasicArrayList, removed: BasicArrayList): Unit = {
        if (layers.objectArray eq nullUtil.NULL_OBJECT_ARRAY) return
        removed.clear()
        val size = layers.size()
        var i = 0
        while (i &lt; size) {
            if (</xsl:text><xsl:value-of select="$state" /><xsl:text>.destroyOutsideBehavior.process(layers, i, </xsl:text><xsl:value-of select="$state" /><xsl:text>.graphics)) removed.add(layers.get(i))
            i += 1
        }
        i = 0
        while (i &lt; removed.size()) {
            removed.get(i).asInstanceOf[GDGameLayer].setDestroyed(true)
            i += 1
        }
        removed.clear()
    }
</xsl:text>
        </xsl:if>
        <xsl:if test="objects">
        <xsl:text>    private def animateLayers(layers: BasicArrayList, timeDelta: Long, processLayer: Boolean): Unit = {
        if (layers.objectArray eq nullUtil.NULL_OBJECT_ARRAY) return
        val size = layers.size()
        var i = 0
        while (i &lt; size) {
            val layer = layers.get(i).asInstanceOf[GDGameLayer]
            if (processLayer) layer.process(timeDelta)
            layer.animate(timeDelta)
            i += 1
        }
    }
</xsl:text>
        </xsl:if>
    </xsl:template>
    <xsl:template name="animation-color">
        <xsl:text>        val red = BasicColorFactory.getInstance().RED
        BasicColorSetUtil.getInstance().setBasicColorP3(graphics, red, red.intValue())
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
