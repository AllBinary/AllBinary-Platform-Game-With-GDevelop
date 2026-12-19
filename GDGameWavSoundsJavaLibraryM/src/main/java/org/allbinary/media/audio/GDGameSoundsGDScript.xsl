<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.media.audio
class_name GDGameSounds
extends BaseSoundsFactory

const jinterfaces_GDGameSounds = " "
const jclassname_GDGameSounds = "org.allbinary.media.audio.GDGameSounds"
var soundInterfaceArray_pGDGameSounds = null

func jfields_GDGameSounds():
    self.soundInterfaceArray_pGDGameSounds = J.jnewarray(0, null)
    return self

func jinit_GDGameSounds_0():
    super.jinit_BaseSoundsFactory_0()
    self.jfields_GDGameSounds()
    return self

func init_0():
    var index = 0
    var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    list.add_1(SelectSound.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    list.add_1(ErrorSound.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    var gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    list.addAllList_1(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.soundList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    list.addAllList_1(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.soundList)
    if JThrowable.any_pending and JThrowable.pending != null: return
</xsl:text></xsl:for-each>
<xsl:text>    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.soundInterfaceArray_pGDGameSounds = J.jnewarray(size, null)
    if true:
        var index2 = 0
        while (index2 &lt; size):
            self.soundInterfaceArray_pGDGameSounds[index2] = list.get_1(index2)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index2 = J.jint(index2 + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSoundInterfaceArray_0():
    return self.soundInterfaceArray_pGDGameSounds

</xsl:text>
</xsl:template>
</xsl:stylesheet>
