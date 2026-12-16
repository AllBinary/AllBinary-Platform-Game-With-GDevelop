<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.gd.resource

import _root_.org.allbinary.media.audio.Sound
import _root_.org.allbinary.media.audio.CompositeSound

class GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound private() extends CompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") {
    import _root_.org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.{*}

    override def getDuration() : Int = {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
    }

}

object GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound {
    private var soundInterface : Sound = new GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()

    def getInstance() : Sound = {
        return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface
    }

}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
