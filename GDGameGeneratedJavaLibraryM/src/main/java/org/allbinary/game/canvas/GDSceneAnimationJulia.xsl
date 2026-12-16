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
        <xsl:text>    jlRemoveOutside(this, </xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, </xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>RemoveList)
</xsl:text>
            </xsl:if>
        <xsl:text>    jlAnimateLayers(this, </xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, timeDelta, </xsl:text><xsl:value-of select="boolean($state = 'globals' or behaviors)" /><xsl:text>)
</xsl:text>
        </xsl:for-each>
    </xsl:template>
    <xsl:template name="animation-layer-methods">
        <xsl:param name="class" />
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>function jlRemoveOutside(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, layers, removed)
    layers.objectArray === this.sceneNullUtil.NULL_OBJECT_ARRAY &amp;&amp; return nothing
    AllBinary.clear(removed)
    n = AllBinary.size(layers)
    i = Int32(0)
    while i &lt; n
        if AllBinary.process(this.sceneGlobals.destroyOutsideBehavior, layers, i, this.sceneGlobals.graphics)
            AllBinary.add(removed, AllBinary.get(layers, i))
        end
        i += Int32(1)
    end
    i = Int32(0)
    while i &lt; AllBinary.size(removed)
        AllBinary.setDestroyed(AllBinary.get(removed, i), true)
        i += Int32(1)
    end
    AllBinary.clear(removed)
    nothing
end
</xsl:text>
        </xsl:if>
        <xsl:if test="objects">
        <xsl:text>function jlAnimateLayers(this::</xsl:text><xsl:value-of select="$class" /><xsl:text>, layers, timeDelta, processLayer)
    layers.objectArray === this.sceneNullUtil.NULL_OBJECT_ARRAY &amp;&amp; return nothing
    n = AllBinary.size(layers)
    i = Int32(0)
    while i &lt; n
        layer = AllBinary.get(layers, i)
        if processLayer
            AllBinary.process(layer, timeDelta)
        end
        AllBinary.animate(layer, timeDelta)
        i += Int32(1)
    end
    nothing
end
</xsl:text>
        </xsl:if>
    </xsl:template>
    <xsl:template name="animation-color">
        <xsl:text>    red = AllBinary.getInstance(BasicColorFactory).RED
    AllBinary.setBasicColorP3(AllBinary.getInstance(BasicColorSetUtil), graphics, red, AllBinary.intValue(red))
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
