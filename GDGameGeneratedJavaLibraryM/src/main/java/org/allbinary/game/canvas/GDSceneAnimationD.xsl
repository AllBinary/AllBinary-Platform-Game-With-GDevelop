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
            <xsl:if test="behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>            this.removeOutside(this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList);
</xsl:text>
            </xsl:if>
        <xsl:text>            this.animateLayers(this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, timeDelta, </xsl:text><xsl:value-of select="boolean($state = 'globals' or behaviors)" /><xsl:text>);
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="animation-layer-methods">
        <xsl:param name="state" select="'globals'" />
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>    private void removeOutside(BasicArrayList layers, BasicArrayList removed) {
        if (layers.objectArray is this.nullUtil.NULL_OBJECT_ARRAY) return;
        removed.clear();
        int size = layers.size();
        for (int i = 0; i &lt; size; ++i) {
            if (this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.destroyOutsideBehavior.process(layers, i, this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.graphics)) removed.add(layers.get(i));
        }
        for (int i = 0; i &lt; removed.size(); ++i) {
            jcast!(GDGameLayer)(removed.get(i)).setDestroyed(true);
        }
        removed.clear();
    }
</xsl:text>
        </xsl:if>
        <xsl:if test="objects">
        <xsl:text>    private void animateLayers(BasicArrayList layers, long timeDelta, bool processLayer) {
        if (layers.objectArray is this.nullUtil.NULL_OBJECT_ARRAY) return;
        int size = layers.size();
        for (int i = 0; i &lt; size; ++i) {
            auto layer = jcast!(GDGameLayer)(layers.get(i));
            if (processLayer) layer.process(timeDelta);
            layer.animate(timeDelta);
        }
    }
</xsl:text>
        </xsl:if>
    </xsl:template>
    <xsl:template name="animation-color">
        <xsl:text>        auto red = BasicColorFactory.getInstance().RED;
        BasicColorSetUtil.getInstance().setBasicColorP3(graphics, red, red.intValue());
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
