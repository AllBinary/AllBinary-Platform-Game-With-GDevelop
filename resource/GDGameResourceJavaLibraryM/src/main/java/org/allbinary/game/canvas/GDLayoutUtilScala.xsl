<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.game.layout.GDConfig

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil private() {
    import _root_.org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.{*}

    val scale : Float = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>)

}

object GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil {
    private val instance : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil = new GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()

    def getInstance() : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil = {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.instance
    }

}


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
