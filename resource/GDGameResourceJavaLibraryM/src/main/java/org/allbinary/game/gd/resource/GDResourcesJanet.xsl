<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class GDResources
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

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDResources" :jname "org.allbinary.game.gd.resource.GDResources" :f_currentLayoutRequiredTotal 0 :f_BLANK nil</xsl:text><xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text> :f_</xsl:text><xsl:value-of select="@name"/><xsl:text> nil</xsl:text></xsl:for-each><xsl:text> :f_resourceStringArray nil} jproto))
    
    (put this :f_BLANK "blank.png")
</xsl:text><xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    (put this :f_</xsl:text><xsl:value-of select="@name"/><xsl:text> "</xsl:text><xsl:value-of select="@value"/><xsl:text>")
</xsl:text></xsl:for-each><xsl:text>    (put this :f_resourceStringArray @[(this :f_BLANK)</xsl:text><xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text> (this :f_</xsl:text><xsl:value-of select="@name"/><xsl:text>)</xsl:text></xsl:for-each><xsl:text>])
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))

(set jproto @{:java-type "GDResources" :java-interfaces [] })


</xsl:text>
</xsl:template>
</xsl:stylesheet>
