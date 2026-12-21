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

(ns GDResources)

(JR/register 'GDResources nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDResources/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :currentLayoutRequiredTotal 0)
  (JR/fdefault this :BLANK nil)
  (JR/fdefault this :BASE nil)
  (JR/fdefault this :LEFT nil)
  (JR/fdefault this :RIGHT nil)
  (JR/fdefault this :FIRE nil)
  (JR/fdefault this :BG_2 nil)
  (JR/fdefault this :SPACESTATION_002 nil)
  (JR/fdefault this :BALACTIC_BACKGROUND_H_01_VH nil)
  (JR/fdefault this :PLAYER_18_25_SPACE_SHIPS_46 nil)
  (JR/fdefault this :LASER nil)
  (JR/fdefault this :BOMB nil)
  (JR/fdefault this :A18_25_SPACE_SHIPS_05 nil)
  (JR/fdefault this :A18_25_SPACE_SHIPS_29 nil)
  (JR/fdefault this :A18_25_SPACE_SHIPS_44 nil)
  (JR/fdefault this :resourceStringArray nil)
    (JR/fset this :BLANK "blank.png")
    (JR/fset this :BASE "base.png")
    (JR/fset this :LEFT "left.png")
    (JR/fset this :RIGHT "right.png")
    (JR/fset this :FIRE "fire.png")
    (JR/fset this :BG_2 "bg_2.png")
    (JR/fset this :SPACESTATION_002 "spacestation_002.png")
    (JR/fset this :BALACTIC_BACKGROUND_H_01_VH "balactic_background_h_01_vh.png")
    (JR/fset this :PLAYER_18_25_SPACE_SHIPS_46 "player_18_25_space_ships_46.png")
    (JR/fset this :LASER "laser.png")
    (JR/fset this :BOMB "bomb.png")
    (JR/fset this :A18_25_SPACE_SHIPS_05 "a18_25_space_ships_05.png")
    (JR/fset this :A18_25_SPACE_SHIPS_29 "a18_25_space_ships_29.png")
    (JR/fset this :A18_25_SPACE_SHIPS_44 "a18_25_space_ships_44.png")
    (JR/fset this :resourceStringArray (JR/afrom "String" 1 [(JR/fget this :BLANK) (JR/fget this :BASE) (JR/fget this :LEFT) (JR/fget this :RIGHT) (JR/fget this :FIRE) (JR/fget this :BG_2) (JR/fget this :SPACESTATION_002) (JR/fget this :BALACTIC_BACKGROUND_H_01_VH) (JR/fget this :PLAYER_18_25_SPACE_SHIPS_46) (JR/fget this :LASER) (JR/fget this :BOMB) (JR/fget this :A18_25_SPACE_SHIPS_05) (JR/fget this :A18_25_SPACE_SHIPS_29) (JR/fget this :A18_25_SPACE_SHIPS_44)]))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDResources)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDResources/jstatic_instance)))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
