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
<xsl:text>;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(ns GDGlobalsGDObjectsFactory)

(JR/register 'GDGlobalsGDObjectsFactory nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDGlobalsGDObjectsFactory/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (GDGlobalsGDObjectsFactory/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDGlobalsGDObjectsFactory/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGlobalsGDObjectsFactory)] (jinit_0 o) o))


;;ObjectsGroups - GDObject
(ns GDGlobalsGDObjectsFactory_Enemy)

(JR/register 'GDGlobalsGDObjectsFactory_Enemy 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

        
(defn jinit_4 [this p_width p_height p_name p_type]
  (let [ l_width p_width l_height p_height l_name p_name l_type p_type]
            (GDObject/jinit_4 this l_width l_height l_name l_type) (jinitfields this))
  this)

(defn jnew_4 [jouter p_width p_height p_name p_type ]
  (let [o (JR/alloc 'GDGlobalsGDObjectsFactory_Enemy)] (JR/fset o :jouter jouter) (jinit_4 o p_width p_height p_name p_type) o))

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
