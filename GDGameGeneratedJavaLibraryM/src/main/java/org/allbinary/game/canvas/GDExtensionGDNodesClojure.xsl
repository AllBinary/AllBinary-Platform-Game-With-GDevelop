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

;;Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
(ns GDExtensionGDNodes)

(JR/register 'GDExtensionGDNodes 'SpecialAnimation '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDExtensionGDNodes/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDExtensionGDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDExtensionGDNodes)] (jinit_0 o) o))

    
(defn jm_mod_2 [this p_value p_mod]
  (let [ l_value p_value l_mod p_mod]
        (rem l_value l_mod)))
(JR/signature 'GDExtensionGDNodes :jm_mod_2 "II" 'jm_mod_2)

    
(defn jm_round_1_oI [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDExtensionGDNodes :jm_round_1 "I" 'jm_round_1_oI)

(declare jm_round_1_oI jm_round_1_oJ jm_round_1_oF)
(defn jm_round_1 [&amp; jargs]
  (JR/overload "jm_round_1" [["I" jm_round_1_oI]["J" jm_round_1_oJ]["F" jm_round_1_oF]] (rest jargs) jargs))

    
(defn jm_round_1_oJ [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDExtensionGDNodes :jm_round_1 "J" 'jm_round_1_oJ)

    
(defn jm_round_1_oF [this p_value]
  (let [ l_value p_value]
        (JR/f32 (java.lang.Math/round (double l_value)))))
(JR/signature 'GDExtensionGDNodes :jm_round_1 "F" 'jm_round_1_oF)

    
(defn jm_GetArgumentAsNumber_1 [this p_value]
  (let [ l_value p_value]
        l_value))
(JR/signature 'GDExtensionGDNodes :jm_GetArgumentAsNumber_1 "I" 'jm_GetArgumentAsNumber_1)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
