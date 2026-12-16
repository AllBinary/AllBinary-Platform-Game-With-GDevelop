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
// package org.allbinary.media.audio

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory : JObjectBase
{
    LogUtil@ logUtil_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory;
    CommonStrings@ commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory;
    BasicArrayList@ soundList;

    // Java field initializers run after the super constructor
    void jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory()
    {
    @this.logUtil_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = LogUtil::getInstance();
    @this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = CommonStrings::getInstance();
    @this.soundList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory@ jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory()
    {
        this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory();
        try {
            this.logUtil_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.putF(this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.CONSTRUCTOR, this, this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.CONSTRUCTOR);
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
        <xsl:text>            if (!this.soundList.contains(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound::getInstance())) {
                this.soundList.add(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound::getInstance());
            }
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>        } catch {
            Throwable@ jex0 = jcatch();
            if (cast&lt;Exception&gt;(jex0) !is null) {
                Exception@ e = cast&lt;Exception&gt;(jex0);
            this.logUtil_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.put(this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.EXCEPTION, this, this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.CONSTRUCTOR, e);
            }
            else { jthrow(jex0); }
        }
        return this;
    }
}

namespace GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory().jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory();
    }

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory@ jcell_instance;
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory@ getInstance()
    {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory::instance;
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
