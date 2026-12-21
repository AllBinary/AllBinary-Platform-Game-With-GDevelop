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
<xsl:when test="$index = 0"><xsl:text>;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutGDObjects name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0GDObjectsFactory)

(JR/register 'GD0GDObjectsFactory nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :Invader1GDObjectFactory nil)
  (JR/fdefault this :Invader2GDObjectFactory nil)
  (JR/fdefault this :Invader3GDObjectFactory nil)
  (JR/fdefault this :ShipGDObjectFactory nil)
  (JR/fdefault this :BackgroundGDObjectFactory nil)
  (JR/fdefault this :BulletGDObjectFactory nil)
  (JR/fdefault this :LeftGDObjectFactory nil)
  (JR/fdefault this :RightGDObjectFactory nil)
  (JR/fdefault this :FireGDObjectFactory nil)
  (JR/fdefault this :ScoreTEXTGDObjectFactory nil)
  (JR/fdefault this :ScoreNUMGDObjectFactory nil)
  (JR/fdefault this :UFOGDObjectFactory nil)
  (JR/fdefault this :BombGDObjectFactory nil)
  (JR/fdefault this :CountGDObjectFactory nil)
  (JR/fdefault this :BombTextNUMGDObjectFactory nil)
  (JR/fdefault this :BaseGDObjectFactory nil)
  (JR/fdefault this :EnemyGDObjectFactoryList nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :Invader1GDObjectFactory (GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :Invader2GDObjectFactory (GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :Invader3GDObjectFactory (GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :ShipGDObjectFactory (GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :BackgroundGDObjectFactory (GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :BulletGDObjectFactory (GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :LeftGDObjectFactory (GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :RightGDObjectFactory (GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :FireGDObjectFactory (GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :ScoreTEXTGDObjectFactory (GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :ScoreNUMGDObjectFactory (GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :UFOGDObjectFactory (GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :BombGDObjectFactory (GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :CountGDObjectFactory (GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :BombTextNUMGDObjectFactory (GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :BaseGDObjectFactory (GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :EnemyGDObjectFactoryList (BasicArrayListD/jnew_0))
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (if (JR/eq (GD0GDObjectsFactory/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0GDObjectsFactory/jstatic_set_instance (GD0GDObjectsFactory/jnew_0))))
        (GD0GDObjectsFactory/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD0GDObjectsFactory/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        (JR/invoke (JR/fget this :EnemyGDObjectFactoryList) :jm_add_1 (JR/fget this :Invader1GDObjectFactory))
        (JR/invoke (JR/fget this :EnemyGDObjectFactoryList) :jm_add_1 (JR/fget this :Invader2GDObjectFactory))
        (JR/invoke (JR/fget this :EnemyGDObjectFactoryList) :jm_add_1 (JR/fget this :Invader3GDObjectFactory))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0GDObjectsFactory)] (jinit_0 o) o))

    
(defn jm_getEnemyIndex_1 [this p_name]
  (let [ l_name p_name](JR/method
        (if (JR/eq l_name (JR/fget (JR/fget this :globals) :INVADER1_OBJECT_NAME))
            (do
            (JR/jreturn 0))
            (if (JR/eq l_name (JR/fget (JR/fget this :globals) :INVADER2_OBJECT_NAME))
            (do
            (JR/jreturn 1))
            (if (JR/eq l_name (JR/fget (JR/fget this :globals) :INVADER3_OBJECT_NAME))
            (do
            (JR/jreturn 2)))))
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException (str (JR/s "Missing index for Name: ") (JR/s l_name)))))))
(JR/signature 'GD0GDObjectsFactory :jm_getEnemyIndex_1 "Ljava/lang/String;" 'jm_getEnemyIndex_1)

    
(defn jm_getEnemyName_1 [this p_name]
  (let [ l_name p_name](JR/method
        (if (JR/eq l_name (JR/fget (JR/fget this :globals) :INVADER1_OBJECT_NAME))
            (do
            (JR/jreturn (JR/fget (JR/fget this :globals) :INVADER1_OBJECT_NAME)))
            (if (JR/eq l_name (JR/fget (JR/fget this :globals) :INVADER2_OBJECT_NAME))
            (do
            (JR/jreturn (JR/fget (JR/fget this :globals) :INVADER2_OBJECT_NAME)))
            (if (JR/eq l_name (JR/fget (JR/fget this :globals) :INVADER3_OBJECT_NAME))
            (do
            (JR/jreturn (JR/fget (JR/fget this :globals) :INVADER3_OBJECT_NAME)))
            (if (JR/sequals l_name (JR/fget (JR/fget this :globals) :INVADER1_OBJECT_NAME))
            (do
            (JR/jreturn (JR/fget (JR/fget this :globals) :INVADER1_OBJECT_NAME)))
            (if (JR/sequals l_name (JR/fget (JR/fget this :globals) :INVADER2_OBJECT_NAME))
            (do
            (JR/jreturn (JR/fget (JR/fget this :globals) :INVADER2_OBJECT_NAME)))
            (if (JR/sequals l_name (JR/fget (JR/fget this :globals) :INVADER3_OBJECT_NAME))
            (do
            (JR/jreturn (JR/fget (JR/fget this :globals) :INVADER3_OBJECT_NAME)))))))))
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException (str (JR/s "Missing Name: ") (JR/s l_name)))))))
(JR/signature 'GD0GDObjectsFactory :jm_getEnemyName_1 "Ljava/lang/String;" 'jm_getEnemyName_1)


;;ObjectsGroups - GDObject
(ns GD0GDObjectsFactory_Enemy)

(JR/register 'GD0GDObjectsFactory_Enemy 'GDObject '[])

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
  (let [o (JR/alloc 'GD0GDObjectsFactory_Enemy)] (JR/fset o :jouter jouter) (jinit_4 o p_width p_height p_name p_type) o))

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))


;;Generic GDObject
(ns GD0GDObjectsFactory_Invader1)

(JR/register 'GD0GDObjectsFactory_Invader1 'GD0GDObjectsFactory_Enemy '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 [(JR/fget (JR/fget this :globals) :INVADER)]))
  this)

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Enemy/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]</xsl:text>
<xsl:text>
  (let [o (JR/alloc 'GD0GDObjectsFactory_Invader1)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/aget* (JR/fget this :ANIMATION_NAMES) l_index)))
(JR/signature 'GD0GDObjectsFactory_Invader1 :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Invader1 :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Invader1 :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Invader1/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Invader2)

(JR/register 'GD0GDObjectsFactory_Invader2 'GD0GDObjectsFactory_Enemy '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Enemy/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Invader2)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_Invader2 :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Invader2 :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Invader2 :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Invader2/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Invader3)

(JR/register 'GD0GDObjectsFactory_Invader3 'GD0GDObjectsFactory_Enemy '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Enemy/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Invader3)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_Invader3 :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))</xsl:text>
<xsl:text>
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Invader3 :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Invader3 :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Invader3/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Ship)

(JR/register 'GD0GDObjectsFactory_Ship 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 [(JR/fget (JR/fget this :globals) :SHIP)]))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Ship)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/aget* (JR/fget this :ANIMATION_NAMES) l_index)))
(JR/signature 'GD0GDObjectsFactory_Ship :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Ship :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Ship :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Ship/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Background)

(JR/register 'GD0GDObjectsFactory_Background 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Background)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_Background :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Background :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)</xsl:text>
<xsl:text>
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Background :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Background/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Bullet)

(JR/register 'GD0GDObjectsFactory_Bullet 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Bullet)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_Bullet :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Bullet :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Bullet :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Bullet/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Left)

(JR/register 'GD0GDObjectsFactory_Left 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Left)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_Left :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Left :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Left :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]</xsl:text>
<xsl:text>
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Left/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Right)

(JR/register 'GD0GDObjectsFactory_Right 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Right)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_Right :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Right :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Right :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Right/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Fire)

(JR/register 'GD0GDObjectsFactory_Fire 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Fire)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_Fire :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Fire :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Fire :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Fire/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_ScoreTEXT)

(JR/register 'GD0GDObjectsFactory_ScoreTEXT 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))</xsl:text>
<xsl:text>
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_ScoreTEXT)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))


(ns GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_ScoreTEXT/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_ScoreNUM)

(JR/register 'GD0GDObjectsFactory_ScoreNUM 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_ScoreNUM)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))


(ns GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_ScoreNUM/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_UFO)

(JR/register 'GD0GDObjectsFactory_UFO 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_UFO)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_UFO :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_UFO :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_UFO :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_UFO/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Bomb)

(JR/register 'GD0GDObjectsFactory_Bomb 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Bomb)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_Bomb :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))</xsl:text>
<xsl:text>
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Bomb :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Bomb :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Bomb/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Count)

(JR/register 'GD0GDObjectsFactory_Count 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Count)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))


(ns GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Count/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_BombTextNUM)

(JR/register 'GD0GDObjectsFactory_BombTextNUM 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_BombTextNUM)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))


(ns GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_BombTextNUM/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD0GDObjectsFactory_Base)

(JR/register 'GD0GDObjectsFactory_Base 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_Base)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD0GDObjectsFactory_Base :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD0GDObjectsFactory_Base :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)</xsl:text>
<xsl:text>
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD0GDObjectsFactory_Base :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory)

(JR/register 'GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD0GDObjectsFactory_Base/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutGDObjects name=Title
(ns GD1GDObjectsFactory)

(JR/register 'GD1GDObjectsFactory nil '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :BackgroundGDObjectFactory nil)
  (JR/fdefault this :TitleGDObjectFactory nil)
  (JR/fdefault this :Instruction1GDObjectFactory nil)
  (JR/fdefault this :Instruction2GDObjectFactory nil)
  (JR/fdefault this :Instruction1bGDObjectFactory nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :BackgroundGDObjectFactory (GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :TitleGDObjectFactory (GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :Instruction1GDObjectFactory (GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :Instruction2GDObjectFactory (GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory/jnew_0 this))
    (JR/fset this :Instruction1bGDObjectFactory (GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory/jnew_0 this))
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (if (JR/eq (GD1GDObjectsFactory/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1GDObjectsFactory/jstatic_set_instance (GD1GDObjectsFactory/jnew_0))))
        (GD1GDObjectsFactory/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD1GDObjectsFactory/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1GDObjectsFactory)] (jinit_0 o) o))


;;ObjectsGroups - GDObject
(ns GD1GDObjectsFactory_Enemy)

(JR/register 'GD1GDObjectsFactory_Enemy 'GDObject '[])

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
  (let [o (JR/alloc 'GD1GDObjectsFactory_Enemy)] (JR/fset o :jouter jouter) (jinit_4 o p_width p_height p_name p_type) o))

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))


;;Generic GDObject
(ns GD1GDObjectsFactory_Background)

(JR/register 'GD1GDObjectsFactory_Background 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
  (JR/fdefault this :ANIMATION_NAMES nil)
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
        (JR/fset this :ANIMATION_NAMES (JR/afrom "String" 1 []))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0) :SPRITE)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_Background)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))

        
(defn jm_getAnimationFromIndex_1 [this p_index]
  (let [ l_index p_index]
            (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING)))
(JR/signature 'GD1GDObjectsFactory_Background :jm_getAnimationFromIndex_1 "I" 'jm_getAnimationFromIndex_1)

        
(defn jm_getAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/invoke (JR/fget this :tsUtil) :jm_compareTo_2 (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName) 0)
                    (do
                    (JR/jreturn (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index))))))
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException l_animationName)))))
(JR/signature 'GD1GDObjectsFactory_Background :jm_getAnimation_1 "Ljava/lang/String;" 'jm_getAnimation_1)

        
(defn jm_setAnimation_1 [this p_animationName]
  (let [ l_animationName p_animationName l_size (volatile! nil) l_index (volatile! nil)](JR/method
            (vreset! l_size (JR/alen (JR/fget this :ANIMATION_NAMES)))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (if (JR/eq (JR/aget* (JR/fget this :ANIMATION_NAMES) @l_index) l_animationName)
                    (do
                    (if (not (JR/eq (JR/fget this :animation) @l_index))
                        (do
                        (JR/fset this :animation @l_index)
                        (JR/jreturn true))
                        (if (== (JR/alen (JR/fget this :ANIMATION_NAMES)) 1)
                        (do
                        (JR/jreturn true))
                        (do
                        (JR/jreturn false))))))))
            false)))
(JR/signature 'GD1GDObjectsFactory_Background :jm_setAnimation_1 "Ljava/lang/String;" 'jm_setAnimation_1)


(ns GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory)

(JR/register 'GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD1GDObjectsFactory_Background/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD1GDObjectsFactory_Title)

(JR/register 'GD1GDObjectsFactory_Title 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]</xsl:text>
<xsl:text>
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_Title)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))


(ns GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory)

(JR/register 'GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD1GDObjectsFactory_Title/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD1GDObjectsFactory_Instruction1)

(JR/register 'GD1GDObjectsFactory_Instruction1 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_Instruction1)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))


(ns GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory)

(JR/register 'GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD1GDObjectsFactory_Instruction1/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD1GDObjectsFactory_Instruction2)

(JR/register 'GD1GDObjectsFactory_Instruction2 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_Instruction2)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))


(ns GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory)

(JR/register 'GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD1GDObjectsFactory_Instruction2/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)


;;Generic GDObject
(ns GD1GDObjectsFactory_Instruction1b)

(JR/register 'GD1GDObjectsFactory_Instruction1b 'GDObject '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :globals nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :tsUtil nil)
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
        (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
        (JR/fset this :tsUtil (JR/scall 'TsUtil :jm_getInstance_0))
  this)

        
(defn jm_reset_0 [this]
  (let []
            (JR/invoke (JR/fget this :initialVariables) :jm_reset_0)))

        
(defn jinit_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GDObject/jinit_4 this l_width l_height l_name (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)) (jinitfields this))
  this)

(defn jnew_3 [jouter p_width p_height p_name ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_Instruction1b)] (JR/fset o :jouter jouter) (jinit_3 o p_width p_height p_name) o))


(ns GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory)

(JR/register 'GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory 'GDObjectFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDObjectFactory/jinit_0 this)
  (jinitfields this))

(defn jnew_0 [jouter ]
  (let [o (JR/alloc 'GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory)] (JR/fset o :jouter jouter) (jinit_0 o) o))

        
(defn jm_get_3 [this p_width p_height p_name]
  (let [ l_width p_width l_height p_height l_name p_name]
            (GD1GDObjectsFactory_Instruction1b/jnew_3 this l_width l_height l_name)))
(JR/signature 'GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory :jm_get_3 "IILjava/lang/String;" 'jm_get_3)



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
