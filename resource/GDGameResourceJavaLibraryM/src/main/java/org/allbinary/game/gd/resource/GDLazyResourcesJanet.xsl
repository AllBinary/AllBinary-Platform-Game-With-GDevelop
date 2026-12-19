<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDResources/jm_getInstance [&amp; args] (JR/call jfile "./GDResources" "jm_getInstance" args))

# Java class GDLazyResources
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
    (var this (JR/constructorTable @{:jclass "GDLazyResources" :jname "org.allbinary.game.gd.resource.GDLazyResources" :f_gdResources nil :f_imageResourceWidthArray nil :f_imageResourceHeightArray nil :f_requiredResourcesBeforeLoadingArray nil} jproto))
    (put this :f_gdResources (GDResources/jm_getInstance))
    (put this :f_imageResourceWidthArray @[32</xsl:text><xsl:for-each select="width"><xsl:text> </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>])
    (put this :f_imageResourceHeightArray @[32</xsl:text><xsl:for-each select="height"><xsl:text> </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>])
    (put this :f_requiredResourcesBeforeLoadingArray @[</xsl:text><xsl:for-each select="required"><xsl:text> ((this :f_gdResources) :f_</xsl:text><xsl:value-of select="@name"/><xsl:text>)</xsl:text></xsl:for-each><xsl:text>])
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))

(set jproto @{:java-type "GDLazyResources" :java-interfaces [] })


</xsl:text>
</xsl:template>
</xsl:stylesheet>
