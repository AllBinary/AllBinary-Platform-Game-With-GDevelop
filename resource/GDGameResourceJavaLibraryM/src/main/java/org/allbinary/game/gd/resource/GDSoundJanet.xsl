<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GDNAME"/><xsl:param name="GD_FILE_NAME"/><xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/media/audio/CompositeSound :as CompositeSound)

# Java class GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound
(var jproto nil)
(var jcell_soundInterface :jnone)
(var jstatic_soundInterface nil)
(var jsetstatic_soundInterface nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getDuration nil)

(set jstatic_soundInterface (fn jstatic_soundInterface []
  (when (= jcell_soundInterface :jnone) (set jcell_soundInterface (jnew_0)))
  jcell_soundInterface))
(set jsetstatic_soundInterface (fn jsetstatic_soundInterface [value] (set jcell_soundInterface value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound" :jname "org.allbinary.game.gd.resource.GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound"} jproto))
        (JR/initReceiver this CompositeSound/jproto CompositeSound/jnew_1 "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
    this))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_soundInterface)))
    
(set jm_getDuration (fn jm_getDuration [this]
        </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound" :java-interfaces [] :jm_getDuration jm_getDuration :jm_getDuration_0 jm_getDuration} CompositeSound/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
