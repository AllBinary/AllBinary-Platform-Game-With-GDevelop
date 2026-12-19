<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GDNAME"/><xsl:param name="GD_FILE_NAME"/><xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/media/audio/CompositeSound" for CompositeSound

class GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound is CompositeSound {
  javaClassName { "org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound" }

    static soundInterface {
    if (__soundInterface_set == null) {
      __soundInterface_set = true
      __soundInterface = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.new()
    }
    return __soundInterface
  }
  static soundInterface=(value) {
    __soundInterface_set = true
    __soundInterface = value
  }

  initZeroes_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound() {
  }
  initFields_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound() {
  }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface
    }
    

    getDuration() {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
