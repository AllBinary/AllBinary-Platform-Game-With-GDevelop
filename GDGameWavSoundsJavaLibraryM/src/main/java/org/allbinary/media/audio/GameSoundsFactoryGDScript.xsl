<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:variable name="used" select=".//events/actions[type/value = 'PlaySound' or type/value = 'PlaySoundCanal' or type/value = 'PreloadSound' or type/value = 'PlaySoundOnChannel']/parameters[2]"/>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory
extends JObject

const jinterfaces_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = " "
const jclassname_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = "org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory"
var logUtil_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = null
var commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = null
var soundList = null
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = false
static func jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory():
    if jclinitstate_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = true
    instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.new().jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_0()

func jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory():
    self.logUtil_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = LogUtil.getInstance_0()
    self.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = CommonStrings.getInstance_0()
    self.soundList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory()
    return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.instance

func jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory_0():
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory()
    super.jinit_JObject_0()
    self.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory()
    while true:
        self.logUtil_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.putF_3(self.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.CONSTRUCTOR, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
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
        <xsl:text>        if not self.soundList.contains_1(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance_0()):
            self.soundList.add_1(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance_0())
</xsl:text>
    </xsl:if>
</xsl:for-each>
<xsl:text>        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.put_4(self.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.EXCEPTION, self, self.commonStrings_pGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
