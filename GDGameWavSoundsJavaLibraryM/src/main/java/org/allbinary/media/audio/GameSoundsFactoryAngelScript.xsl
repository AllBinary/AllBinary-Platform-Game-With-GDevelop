<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:variable name="used" select=".//events/actions[type/value = 'PlaySound' or type/value = 'PlaySoundCanal' or type/value = 'PreloadSound' or type/value = 'PlaySoundOnChannel']/parameters[2]"/>
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory : JObjectBase
{
    LogUtil@ logUtil_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory;
    CommonStrings@ commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory;
    BasicArrayList@ soundList;

    // Java field initializers run after the super constructor
    void jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory()
    {
    @this.logUtil_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = LogUtil::getInstance();
    @this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = CommonStrings::getInstance();
    @this.soundList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory@ jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory()
    {
        this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory();
        try {
            this.logUtil_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.putF(this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.CONSTRUCTOR, this, this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.CONSTRUCTOR);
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
        <xsl:text>            this.soundList.add(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound::getInstance());
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>        } catch {
            Throwable@ jex0 = jcatch();
            if (cast&lt;Exception&gt;(jex0) !is null) {
                Exception@ e = cast&lt;Exception&gt;(jex0);
            this.logUtil_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.put(this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.EXCEPTION, this, this.commonStrings_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.CONSTRUCTOR, e);
            }
            else { jthrow(jex0); }
        }
        return this;
    }
}

namespace GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory().jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory();
    }

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory@ jcell_instance;
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory@ getInstance()
    {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory::instance;
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
