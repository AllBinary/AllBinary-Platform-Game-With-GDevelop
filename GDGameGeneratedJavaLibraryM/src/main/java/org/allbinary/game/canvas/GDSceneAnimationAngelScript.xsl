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
        <xsl:text>        {
            BasicArrayList@ layers = this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList;
            if (layers.objectArray !is this.nullUtil.NULL_OBJECT_ARRAY) {
                int size = layers.size();
</xsl:text>
            <xsl:if test="behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>                BasicArrayList@ removed = this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList;
                removed.clear();
                for (int i = 0; i &lt; size; ++i) {
                    if (this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.destroyOutsideBehavior.process(layers, i, this.globals.graphics)) {
                        removed.add(layers.get(i));
                    }
                }
                for (int i = 0; i &lt; removed.size(); ++i) {
                    cast&lt;GDGameLayer>(removed.get(i)).setDestroyed(true);
                }
                removed.clear();
                size = layers.size();
</xsl:text>
            </xsl:if>
        <xsl:text>                for (int i = 0; i &lt; size; ++i) {
                    GDGameLayer@ layer = cast&lt;GDGameLayer>(layers.get(i));
</xsl:text>
            <xsl:if test="$state = 'globals' or behaviors">
        <xsl:text>                    layer.process(timeDelta);
</xsl:text>
            </xsl:if>
        <xsl:text>                    layer.animate(timeDelta);
                }
            }
        }
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="animation-color">
        <xsl:text>        BasicColor@ red = BasicColorFactory::getInstance().RED;
        BasicColorSetUtil::getInstance().setBasicColorP3(graphics, red, red.intValue());
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
