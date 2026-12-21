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
<xsl:choose>
<xsl:when test="$index = 0"><xsl:text>;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.game.level

(ns GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder)

(JR/register 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder nil '[LayerInterfaceVisitor])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :commonSeps nil)
  (JR/fdefault this :COLORS nil)
  (JR/fdefault this :gdResources nil)
  (JR/fdefault this :layerManager nil)
  (JR/fdefault this :generatedWidth 0)
  (JR/fdefault this :generatedHeight 0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
    (JR/fset this :COLORS (JR/afrom "Object" 1 [(JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :GREEN)]))
    (JR/fset this :gdResources (JR/scall 'GDResources :jm_getInstance_0))
  this)

    
(defn jinit_1 [this p_layerManager]
  (let [ l_layerManager p_layerManager]
    nil (jinitfields this)
        (JR/fset this :layerManager l_layerManager))
  this)

(defn jnew_1 [p_layerManager ]
  (let [o (JR/alloc 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder)] (jinit_1 o p_layerManager) o))

    
(defn jm_init_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_layerInterfaceFactory (volatile! nil) l_artificialIntelligenceInterfaceFactoryInterfaceFactory (volatile! nil)]
        (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons 1.0)
        (vreset! l_layerInterfaceFactory (JR/scall 'LayerInterfaceFactory :jm_getInstance_0))
        (JR/invoke @l_layerInterfaceFactory :jm_init_0)
        (JR/fset (JR/scall 'TempMovementBehaviorFactory :jm_getInstance_0) :movementBehavior (JR/scall 'TempNoMapMovementBehavior :jm_getInstance_0))
        (vreset! l_artificialIntelligenceInterfaceFactoryInterfaceFactory (JR/scall 'ArtificialIntelligenceInterfaceFactoryInterfaceFactory :jm_getInstance_0))
        (JR/invoke @l_artificialIntelligenceInterfaceFactoryInterfaceFactory :jm_clear_0)))

    
(defn jm_build_0 [this]
  (let []
        (JR/invoke this :jm_init_0)))

    
(defn jm_visit_1 [this p_layerInterface]
  (let [ l_layerInterface p_layerInterface]
        (JR/invoke l_layerInterface :jm_setVisible_1 true)
        (JR/invoke (JR/fget this :layerManager) :jm_append_1 l_layerInterface)))
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder :jm_visit_1 "Lorg/allbinary/layer/AllBinaryLayer;" 'jm_visit_1)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.game.level

(ns GDGameTitleLevelBuilder)

(JR/register 'GDGameTitleLevelBuilder nil '[LayerInterfaceVisitor])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :commonSeps nil)
  (JR/fdefault this :COLORS nil)
  (JR/fdefault this :gdResources nil)
  (JR/fdefault this :layerManager nil)
  (JR/fdefault this :generatedWidth 0)
  (JR/fdefault this :generatedHeight 0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
    (JR/fset this :COLORS (JR/afrom "Object" 1 [(JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :GREEN)]))
    (JR/fset this :gdResources (JR/scall 'GDResources :jm_getInstance_0))
  this)

    
(defn jinit_1 [this p_layerManager]
  (let [ l_layerManager p_layerManager]
    nil (jinitfields this)
        (JR/fset this :layerManager l_layerManager))
  this)

(defn jnew_1 [p_layerManager ]
  (let [o (JR/alloc 'GDGameTitleLevelBuilder)] (jinit_1 o p_layerManager) o))

    
(defn jm_init_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_layerInterfaceFactory (volatile! nil) l_artificialIntelligenceInterfaceFactoryInterfaceFactory (volatile! nil)]
        (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
        (vreset! l_layerInterfaceFactory (JR/scall 'LayerInterfaceFactory :jm_getInstance_0))
        (JR/invoke @l_layerInterfaceFactory :jm_init_0)
        (JR/fset (JR/scall 'TempMovementBehaviorFactory :jm_getInstance_0) :movementBehavior (JR/scall 'TempNoMapMovementBehavior :jm_getInstance_0))
        (vreset! l_artificialIntelligenceInterfaceFactoryInterfaceFactory (JR/scall 'ArtificialIntelligenceInterfaceFactoryInterfaceFactory :jm_getInstance_0))
        (JR/invoke @l_artificialIntelligenceInterfaceFactoryInterfaceFactory :jm_clear_0)))

    
(defn jm_build_0 [this]
  (let []
        (JR/invoke this :jm_init_0)))

    
(defn jm_visit_1 [this p_layerInterface]
  (let [ l_layerInterface p_layerInterface]
        (JR/invoke l_layerInterface :jm_setVisible_1 true)
        (JR/invoke (JR/fget this :layerManager) :jm_append_1 l_layerInterface)))
(JR/signature 'GDGameTitleLevelBuilder :jm_visit_1 "Lorg/allbinary/layer/AllBinaryLayer;" 'jm_visit_1)



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
