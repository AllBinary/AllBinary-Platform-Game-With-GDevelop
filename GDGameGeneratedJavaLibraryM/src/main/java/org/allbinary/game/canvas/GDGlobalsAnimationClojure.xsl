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

;;Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
(ns GDGlobalsSpecialAnimation)

(JR/register 'GDGlobalsSpecialAnimation 'GDSpecialAnimation '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDGlobalsSpecialAnimation/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDGlobalsSpecialAnimation/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    (GDSpecialAnimation/jinit_0 this) (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGlobalsSpecialAnimation)] (jinit_0 o) o))

    
(defn jm_process_1 [this p_timeDelta]
  (let [ l_timeDelta p_timeDelta l_size (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_size 0))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))))
(JR/signature 'GDGlobalsSpecialAnimation :jm_process_1 "J" 'jm_process_1)

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_basicColorUtil (volatile! nil)]
        (vreset! l_basicColorUtil (JR/scall 'BasicColorSetUtil :jm_getInstance_0))
        (JR/invoke @l_basicColorUtil :jm_setBasicColorP3_3 l_graphics (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) (JR/invoke (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) :jm_intValue_0))))
(JR/signature 'GDGlobalsSpecialAnimation :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
