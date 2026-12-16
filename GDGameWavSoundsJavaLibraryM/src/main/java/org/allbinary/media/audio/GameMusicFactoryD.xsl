<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:variable name="used" select=".//events/actions[type/value = 'PlayMusic' or type/value = 'PlayMusicCanal']/parameters[2]"/>
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
module org_allbinary_media_audio_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory;

import jall;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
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
        <xsl:text>static import org_allbinary_game_gd_resource_GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound;
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory : JObjectBase
{
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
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
        <xsl:text>    alias GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound = org_allbinary_game_gd_resource_GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound;
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>    private LogUtil logUtil;
    private CommonStrings commonStrings;
    BasicArrayList soundList;
    private static __gshared GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory jcell_instance;
    private static ref GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory()
{
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.soundList = new BasicArrayListD();
}
    

    static GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory getInstance()
    {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.instance;
    }
    

    this()
    {
        this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory();
        try {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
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
                this.soundList.add(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance());
            }
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
