<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./BaseSoundsFactory" for BaseSoundsFactory

class GDGameSounds is BaseSoundsFactory {
  javaClassName { "org.allbinary.media.audio.GDGameSounds" }

  soundInterfaceArray { _soundInterfaceArray }
  soundInterfaceArray=(value) { _soundInterfaceArray = value }

  initZeroes_GDGameSounds() {
    _soundInterfaceArray = null
  }
  initFields_GDGameSounds() {
        _soundInterfaceArray = List.filled(0, null)
  }

  construct new() {
    initZeroes_GDGameSounds()
    super()
    initFields_GDGameSounds()
  }
    

    init() {
        var index = 0
        var list = BasicArrayListD.new()
        list.add(SelectSound.getInstance())
        list.add(ErrorSound.getInstance())
</xsl:text><xsl:for-each select="layouts"><xsl:text>        var gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory = GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory.getInstance()
        list.addAllList(gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory.soundList)
        var gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory = GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.getInstance()
        list.addAllList(gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.soundList)
</xsl:text></xsl:for-each><xsl:text>        var size = list.size()
        _soundInterfaceArray = List.filled(size, null)
        if (true) {
            var index2 = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index2 = JR.i32(index2 + 1)
                }
                jfirst = false
                if (!((index2 &lt; size))) break
            _soundInterfaceArray[index2] = list.get(index2)
            }
        }
    }
    

    getSoundInterfaceArray() {
        return _soundInterfaceArray
    }
}

import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "./SelectSound" for SelectSound
import "./ErrorSound" for ErrorSound
import "./GD0GameMusicFactory" for GD0GameMusicFactory
import "./GD0GameSoundsFactory" for GD0GameSoundsFactory
import "./GD1GameMusicFactory" for GD1GameMusicFactory
import "./GD1GameSoundsFactory" for GD1GameSoundsFactory

</xsl:text>
</xsl:template></xsl:stylesheet>
