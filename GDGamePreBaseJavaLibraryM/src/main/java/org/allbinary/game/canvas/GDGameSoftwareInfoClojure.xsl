<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:template match="/"><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(ns GDGameSoftwareInfo)

(JR/register 'GDGameSoftwareInfo nil '[])

(def jsv_TEMP_HACK_CLIENT_INFORMATION (atom nil))
(def jsv_SINGLETON (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_TEMP_HACK_CLIENT_INFORMATION [] (JR/ensure-init jclinit-state jclinit) @jsv_TEMP_HACK_CLIENT_INFORMATION)
(defn jstatic_set_TEMP_HACK_CLIENT_INFORMATION [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_TEMP_HACK_CLIENT_INFORMATION v))
(defn jstatic_SINGLETON [] (JR/ensure-init jclinit-state jclinit) @jsv_SINGLETON)
(defn jstatic_set_SINGLETON [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SINGLETON v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_TEMP_HACK_CLIENT_INFORMATION (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    (reset! jsv_SINGLETON (SoftwareInformation/jnew_3 "</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame" "1.2.0" "invaders"))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameSoftwareInfo)] (jinit_0 o) o))

    
(defn jm_setTempClientInformation_1 [p_clientInformation]
  (let [this nil l_clientInformation p_clientInformation]
        (GDGameSoftwareInfo/jstatic_set_TEMP_HACK_CLIENT_INFORMATION l_clientInformation)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDGameSoftwareInfo/jstatic_SINGLETON)))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
