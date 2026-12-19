<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource
class_name GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound
extends CompositeSound

const jinterfaces_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound = " "
const jclassname_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound = "org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound"
static var soundInterface = null
static func jget_soundInterface():
    jclinit_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
    return soundInterface
static func jset_soundInterface(value):
    jclinit_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
    soundInterface = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound = false
static func jclinit_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound():
    if jclinitstate_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound = true
    soundInterface = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.new().jinit_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_0()

func jfields_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound():
    return self

func jinit_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_0():
    jclinit_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
    super.jinit_CompositeSound_1("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    self.jfields_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
    return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface

func getDuration_0():
    return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>

</xsl:text>
</xsl:template>
</xsl:stylesheet>
