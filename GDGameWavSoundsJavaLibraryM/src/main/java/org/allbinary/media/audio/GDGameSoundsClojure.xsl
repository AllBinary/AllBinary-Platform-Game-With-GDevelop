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
<xsl:text>;;game
;; Generated Code Do Not Modify
;; package org.allbinary.media.audio

(ns GDGameSounds)

(JR/register 'GDGameSounds 'BaseSoundsFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :soundInterfaceArray nil)
    (JR/fset this :soundInterfaceArray (JR/anew "Object" 1 0))
  this)

(defn jinit_0 [this]
  (BaseSoundsFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameSounds)] (jinit_0 o) o))

    
(defn jm_init_0 [this]
  (let [ l_index (volatile! nil) l_list (volatile! nil) l_gd0GameMusicFactory (volatile! nil) l_gd0GameSoundsFactory (volatile! nil) l_gd1GameMusicFactory (volatile! nil) l_gd1GameSoundsFactory (volatile! nil) l_size (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_index 0)
        (vreset! l_list (BasicArrayListD/jnew_0))
        (JR/invoke @l_list :jm_add_1 (JR/scall 'SelectSound :jm_getInstance_0))
        (JR/invoke @l_list :jm_add_1 (JR/scall 'ErrorSound :jm_getInstance_0))
        (vreset! l_gd0GameMusicFactory (JR/scall 'GD0GameMusicFactory :jm_getInstance_0))
        (JR/invoke @l_list :jm_addAllList_1 (JR/fget @l_gd0GameMusicFactory :soundList))
        (vreset! l_gd0GameSoundsFactory (JR/scall 'GD0GameSoundsFactory :jm_getInstance_0))
        (JR/invoke @l_list :jm_addAllList_1 (JR/fget @l_gd0GameSoundsFactory :soundList))
        (vreset! l_gd1GameMusicFactory (JR/scall 'GD1GameMusicFactory :jm_getInstance_0))
        (JR/invoke @l_list :jm_addAllList_1 (JR/fget @l_gd1GameMusicFactory :soundList))
        (vreset! l_gd1GameSoundsFactory (JR/scall 'GD1GameSoundsFactory :jm_getInstance_0))
        (JR/invoke @l_list :jm_addAllList_1 (JR/fget @l_gd1GameSoundsFactory :soundList))
        (vreset! l_size (JR/invoke @l_list :jm_size_0))
        (JR/fset this :soundInterfaceArray (JR/anew "Object" 1 @l_size))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 @l_size) (do (JR/vinc l_index2 1 :int false))
            (JR/aset* (JR/fget this :soundInterfaceArray) @l_index2 (JR/invoke @l_list :jm_get_1 @l_index2))))))

    
(defn jm_getSoundInterfaceArray_0 [this]
  (let []
        (JR/fget this :soundInterfaceArray)))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
