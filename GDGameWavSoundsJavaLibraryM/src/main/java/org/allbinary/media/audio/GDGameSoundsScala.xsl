<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>//game
/* Generated Code Do Not Modify */
package org.allbinary.media.audio

import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

class GDGameSounds extends BaseSoundsFactory {

    private var soundInterfaceArray : Array[Sound] = new Array[Sound](0)

    override def init() : Unit = {
        //soundInterfaceArray = new Sound[1];
        var index : Int = 0
        val list : BasicArrayList = new BasicArrayListD()
        list.add(SelectSound.getInstance())
        list.add(ErrorSound.getInstance())
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>        val gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.getInstance()
        list.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.soundList)
        val gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.getInstance()
        list.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.soundList)
</xsl:text></xsl:for-each>
<xsl:text>        val size : Int = list.size()
        this.soundInterfaceArray = new Array[Sound](size)

        {
            var index2 : Int = 0
            while (index2 &lt; size) {
                this.soundInterfaceArray(index2) = list.get(index2).asInstanceOf[Sound]
                index2 += 1
            }
        }
    }

    override def getSoundInterfaceArray() : Array[Sound] = {
        return this.soundInterfaceArray
    }

}

object GDGameSounds {
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
