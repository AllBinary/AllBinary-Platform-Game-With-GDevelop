<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))

# Java class GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil" :f_scale 0.0} jproto))
    (put this :f_scale (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>))
    this))

(set jproto @{:java-type "GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil" :java-interfaces [] })


</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
