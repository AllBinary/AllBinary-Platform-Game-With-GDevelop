<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GDNAME"/><xsl:param name="GD_FILE_NAME"/><xsl:param name="GD_DURATION"/>
<xsl:template match="/"><xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.gd.resource

(ns GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound)

(JR/register 'GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound 'CompositeSound '[])

(def jsv_soundInterface (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_soundInterface [] (JR/ensure-init jclinit-state jclinit) @jsv_soundInterface)
(defn jstatic_set_soundInterface [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_soundInterface v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_soundInterface (GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_0 [this]
  (let []
        (CompositeSound/jinit_1 this "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound/jstatic_soundInterface)))

    
(defn jm_getDuration_0 [this]
  (let []
        </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>))



</xsl:text></xsl:template>
</xsl:stylesheet>
