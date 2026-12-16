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
            final layers = </xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList;
            if (!identical(layers.objectArray, nullUtil.NULL_OBJECT_ARRAY)) {
                var size = layers.size();
</xsl:text>
            <xsl:if test="behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>                final removed = </xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList;
                removed.clear();
                for (int i = 0; i &lt; size; ++i) {
                    if (</xsl:text><xsl:value-of select="$state" /><xsl:text>.destroyOutsideBehavior.process(layers, i, </xsl:text><xsl:value-of select="$state" /><xsl:text>.graphics)) {
                        removed.add(layers.get(i));
                    }
                }
                for (int i = 0; i &lt; removed.size(); ++i) {
                    (removed.get(i) as GDGameLayer).setDestroyed(true);
                }
                removed.clear();
                size = layers.size();
</xsl:text>
            </xsl:if>
        <xsl:text>                for (int i = 0; i &lt; size; ++i) {
                    final layer = layers.get(i) as GDGameLayer;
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
        <xsl:text>        final red = BasicColorFactory.getInstance().RED;
        BasicColorSetUtil.getInstance().setBasicColorP3(graphics, red, red.intValue());
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
