<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:choose>
<xsl:when test="string-length($GDNAME) &gt; 0"><xsl:text>/* Generated Code Do Not Modify */
package org.allbinary.game.gd.resource;

import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.CompositeSound;

@groovy.transform.CompileStatic
public class GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound extends CompositeSound {
    private static Sound soundInterface = new GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound();

    private GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound() {
        super('resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav');
    }

    public static Sound getInstance() {
        return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface;
    }

    @Override
    public int getDuration() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
