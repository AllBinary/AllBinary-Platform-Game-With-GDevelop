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
;; package org.allbinary.game.gd.resource

(ns GDLazyResources)

(JR/register 'GDLazyResources nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDLazyResources/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gdResources nil)
  (JR/fdefault this :imageResourceWidthArray nil)
  (JR/fdefault this :imageResourceHeightArray nil)
  (JR/fdefault this :requiredResourcesBeforeLoadingArray nil)
    (JR/fset this :gdResources (JR/scall 'GDResources :jm_getInstance_0))
    (JR/fset this :imageResourceWidthArray (JR/afrom "INT" 1 [32 5 512 512 512 2048 64 2048 48 8 16 48 48 48]))
    (JR/fset this :imageResourceHeightArray (JR/afrom "INT" 1 [32 8 512 512 512 1365 64 1583 48 8 16 48 48 48]))
    (JR/fset this :requiredResourcesBeforeLoadingArray (JR/afrom "String" 1 []))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDLazyResources)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDLazyResources/jstatic_instance)))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
