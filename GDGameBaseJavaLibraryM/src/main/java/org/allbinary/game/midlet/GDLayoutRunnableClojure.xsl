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
;; package org.allbinary.game.midlet

(ns GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable)

(JR/register 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable nil '[java.lang.Runnable])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :demoGameMidlet nil)
  (JR/fdefault this :hashtable nil)
  (JR/fdefault this :startGameMidletEvent nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
  this)

    
(defn jinit_2 [this p_demoGameMidlet p_hashtable]
  (let [ l_demoGameMidlet p_demoGameMidlet l_hashtable p_hashtable]
    nil (jinitfields this)
        (JR/fset this :demoGameMidlet l_demoGameMidlet)
        (JR/fset this :hashtable l_hashtable)
        (JR/fset this :startGameMidletEvent (DemoGameMidletEvent/jnew_2 this (JR/fget (JR/scall 'DemoGameMidletStateFactory :jm_getInstance_0) :START_GAME))))
  this)

(defn jnew_2 [p_demoGameMidlet p_hashtable ]
  (let [o (JR/alloc 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnable)] (jinit_2 o p_demoGameMidlet p_hashtable) o))

    
(defn jm_run_0 [this]
  (let [ l_e (volatile! nil)]
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START_RUNNABLE) this (JR/fget (JR/fget this :commonStrings) :RUN))
            (JR/invoke (JR/fget this :demoGameMidlet) :jm_commandAction_2 (JR/fget (JR/scall 'MyCommandsFactory :jm_getInstance_0) :SET_DISPLAYABLE) (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
            (JR/invoke (JR/fget this :demoGameMidlet) :jm_stopGameCanvasRunnableInterface_0)
            (JR/invoke (JR/fget this :demoGameMidlet) :jm_setGameCanvasRunnableInterface_1 (JR/invoke (JR/fget this :demoGameMidlet) :jm_createGDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>CanvasRunnableInterface_0))
            (JR/invoke (JR/invoke (JR/fget this :demoGameMidlet) :jm_getGameCanvasRunnableInterface_0) :jm_setLoadStateHashtable_1 (JR/fget this :hashtable))
            (JR/invoke (JR/fget this :demoGameMidlet) :jm_startGameCanvasRunnableInterface_0)
            (JR/invoke (JR/scall 'DemoGameMidletEventHandler :jm_getInstance_0) :jm_fireEvent_1 (JR/fget this :startGameMidletEvent))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END_RUNNABLE) this (JR/fget (JR/fget this :commonStrings) :RUN)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :RUN) @l_e)) :else (throw jt)))))))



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
;; package org.allbinary.game.midlet

(ns GDGameTitleCanvasRunnable)

(JR/register 'GDGameTitleCanvasRunnable nil '[java.lang.Runnable])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :demoGameMidlet nil)
  (JR/fdefault this :hashtable nil)
  (JR/fdefault this :startGameMidletEvent nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
  this)

    
(defn jinit_2 [this p_demoGameMidlet p_hashtable]
  (let [ l_demoGameMidlet p_demoGameMidlet l_hashtable p_hashtable]
    nil (jinitfields this)
        (JR/fset this :demoGameMidlet l_demoGameMidlet)
        (JR/fset this :hashtable l_hashtable)
        (JR/fset this :startGameMidletEvent (DemoGameMidletEvent/jnew_2 this (JR/fget (JR/scall 'DemoGameMidletStateFactory :jm_getInstance_0) :START_GAME))))
  this)

(defn jnew_2 [p_demoGameMidlet p_hashtable ]
  (let [o (JR/alloc 'GDGameTitleCanvasRunnable)] (jinit_2 o p_demoGameMidlet p_hashtable) o))

    
(defn jm_run_0 [this]
  (let [ l_e (volatile! nil)]
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START_RUNNABLE) this (JR/fget (JR/fget this :commonStrings) :RUN))
            (JR/invoke (JR/fget this :demoGameMidlet) :jm_commandAction_2 (JR/fget (JR/scall 'MyCommandsFactory :jm_getInstance_0) :SET_DISPLAYABLE) (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
            (JR/invoke (JR/fget this :demoGameMidlet) :jm_stopGameCanvasRunnableInterface_0)
            (JR/invoke (JR/fget this :demoGameMidlet) :jm_setGameCanvasRunnableInterface_1 (JR/invoke (JR/fget this :demoGameMidlet) :jm_createGDGameTitleCanvasRunnableInterface_0))
            (JR/invoke (JR/invoke (JR/fget this :demoGameMidlet) :jm_getGameCanvasRunnableInterface_0) :jm_setLoadStateHashtable_1 (JR/fget this :hashtable))
            (JR/invoke (JR/fget this :demoGameMidlet) :jm_startGameCanvasRunnableInterface_0)
            (JR/invoke (JR/scall 'DemoGameMidletEventHandler :jm_getInstance_0) :jm_fireEvent_1 (JR/fget this :startGameMidletEvent))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END_RUNNABLE) this (JR/fget (JR/fget this :commonStrings) :RUN)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :RUN) @l_e)) :else (throw jt)))))))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
