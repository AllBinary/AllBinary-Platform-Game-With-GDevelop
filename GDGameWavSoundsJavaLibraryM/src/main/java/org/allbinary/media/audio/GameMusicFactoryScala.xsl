<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:variable name="used" select=".//events/actions[type/value = 'PlayMusic' or type/value = 'PlayMusicCanal']/parameters[2]"/>
<xsl:text>//game
/* Generated Code Do Not Modify */
package org.allbinary.media.audio

import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.logic.communication.log.LogFactory
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.ArrayUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
    <xsl:variable name="fileName">
        <xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="file"/>
            <xsl:with-param name="char" select="'/'"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="camel">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
    <xsl:if test="$sound != 'Select' and $sound != 'Error'">
        <xsl:text>import _root_.org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory() {
    import _root_.org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.{*}

    private val logUtil : LogUtil = LogUtil.getInstance()

    private val commonStrings : CommonStrings = CommonStrings.getInstance()

    val soundList : BasicArrayList = new BasicArrayListD()

    //Constructor
    {
        try {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
    <xsl:variable name="fileName">
        <xsl:call-template name="after-lastIndexOf">
            <xsl:with-param name="string" select="file"/>
            <xsl:with-param name="char" select="'/'"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="camel">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
    <xsl:if test="$sound != 'Select' and $sound != 'Error'">
        <xsl:text>            if (!this.soundList.contains(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance())) {
                this.soundList.add(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance())
            }
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>        } catch {
            case e : Exception =&gt; {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            }
        }
    }

}

object GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory {
    private val instance : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = new GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory()

    def getInstance() : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.instance
    }

}


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
