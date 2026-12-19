<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
  <xsl:choose>
    <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
    <xsl:otherwise><xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="properties/packageName"/>
      <xsl:with-param name="char" select="'.'"/>
    </xsl:call-template></xsl:otherwise>
  </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
  <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- SoftwareInformation/jnew_3 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/system/SoftwareInformation" "jnew_3" args))

# Java class GDGameSoftwareInfo
(var jproto nil)
(var jcell_TEMP_HACK_CLIENT_INFORMATION :jnone)
(var jstatic_TEMP_HACK_CLIENT_INFORMATION nil)
(var jsetstatic_TEMP_HACK_CLIENT_INFORMATION nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_setTempClientInformation nil)
(var jm_getInstance nil)

(set jstatic_TEMP_HACK_CLIENT_INFORMATION (fn jstatic_TEMP_HACK_CLIENT_INFORMATION []
  (when (= jcell_TEMP_HACK_CLIENT_INFORMATION :jnone) (set jcell_TEMP_HACK_CLIENT_INFORMATION ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_TEMP_HACK_CLIENT_INFORMATION))
(set jsetstatic_TEMP_HACK_CLIENT_INFORMATION (fn jsetstatic_TEMP_HACK_CLIENT_INFORMATION [value] (set jcell_TEMP_HACK_CLIENT_INFORMATION value)))

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (SoftwareInformation/jnew_3 "</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame" "1.2.0" "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>")))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameSoftwareInfo" :jname "org.allbinary.game.canvas.GDGameSoftwareInfo"} jproto))
    this))

    
(set jm_setTempClientInformation (fn jm_setTempClientInformation [_clientInformation]
        (set jcell_TEMP_HACK_CLIENT_INFORMATION _clientInformation)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))

(set jproto @{:java-type "GDGameSoftwareInfo" :java-interfaces [] })


</xsl:text>
</xsl:template>
</xsl:stylesheet>
