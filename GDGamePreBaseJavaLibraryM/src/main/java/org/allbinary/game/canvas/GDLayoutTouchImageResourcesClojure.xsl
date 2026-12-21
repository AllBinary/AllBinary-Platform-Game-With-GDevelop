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
<xsl:when test="$index = 0"><xsl:text>;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationTouchImageResources)

(JR/register 'GD0SpecialAnimationTouchImageResources 'SpecialAnimation '[])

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
  (JR/fdefault this :imageCopyUtil nil)
  (JR/fdefault this :imageScaleUtil nil)
  (JR/fdefault this :imageCache nil)
  (JR/fdefault this :gdResources nil)
  (JR/fdefault this :animationInterfaceFactoryInterfaceFactory nil)
    (JR/fset this :imageCopyUtil (JR/scall 'ImageCopyUtil :jm_getInstance_0))
    (JR/fset this :imageScaleUtil (JR/scall 'ImageScaleUtil :jm_getInstance_0))
    (JR/fset this :imageCache (JR/scall 'ImageCacheFactory :jm_getInstance_0))
    (JR/fset this :gdResources (JR/scall 'GDResources :jm_getInstance_0))
    (JR/fset this :animationInterfaceFactoryInterfaceFactory (JR/scall 'GD0SpecialAnimationResources :jm_getInstance_0))
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (if (JR/eq (GD0SpecialAnimationTouchImageResources/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0SpecialAnimationTouchImageResources/jstatic_set_instance (GD0SpecialAnimationTouchImageResources/jnew_0))))
        (GD0SpecialAnimationTouchImageResources/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD0SpecialAnimationTouchImageResources/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_pointFactory (volatile! nil) l_hashTable (volatile! nil) l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_size (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        (vreset! l_pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
        (vreset! l_hashTable (JR/invoke (JR/fget this :imageCache) :jm_getHashtableP_0))
        (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons 1.0)
        (vreset! l_size 0))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationTouchImageResources)] (jinit_0 o) o))

    
(defn jm_validateSprites_3 [this p_name p_resourceArray p_imageArray]
  (let [ l_name p_name l_resourceArray p_resourceArray l_imageArray p_imageArray l_commonSeps (volatile! nil) l_size (volatile! nil) l_image (volatile! nil) l_index (volatile! nil)]
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (vreset! l_size (JR/alen l_imageArray))
        (vreset! l_image nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_image (JR/aget* l_imageArray @l_index))
            (if (and (&gt; (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0)) (not (JR/eq (rem (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0)) 0)))
                (do
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_appendint_1 @l_index) :jm_append_1 l_name) :jm_appendint_1 (JR/i32 (JR/invoke @l_image :jm_getWidth_0))) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendint_1 (JR/i32 (JR/invoke @l_image :jm_getHeight_0)))) this (JR/fget (JR/fget this :commonStrings) :PROCESS) (JR/jvm-new java.lang.Exception))))))))
(JR/signature 'GD0SpecialAnimationTouchImageResources :jm_validateSprites_3 "Ljava/lang/String;[Ljava/lang/String;[Ljavax/microedition/lcdui/Image;" 'jm_validateSprites_3)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;Layout name=Title
(ns GD1SpecialAnimationTouchImageResources)

(JR/register 'GD1SpecialAnimationTouchImageResources 'SpecialAnimation '[])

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
  (JR/fdefault this :imageCopyUtil nil)
  (JR/fdefault this :imageScaleUtil nil)
  (JR/fdefault this :imageCache nil)
  (JR/fdefault this :gdResources nil)
  (JR/fdefault this :animationInterfaceFactoryInterfaceFactory nil)
    (JR/fset this :imageCopyUtil (JR/scall 'ImageCopyUtil :jm_getInstance_0))
    (JR/fset this :imageScaleUtil (JR/scall 'ImageScaleUtil :jm_getInstance_0))
    (JR/fset this :imageCache (JR/scall 'ImageCacheFactory :jm_getInstance_0))
    (JR/fset this :gdResources (JR/scall 'GDResources :jm_getInstance_0))
    (JR/fset this :animationInterfaceFactoryInterfaceFactory (JR/scall 'GD1SpecialAnimationResources :jm_getInstance_0))
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (if (JR/eq (GD1SpecialAnimationTouchImageResources/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1SpecialAnimationTouchImageResources/jstatic_set_instance (GD1SpecialAnimationTouchImageResources/jnew_0))))
        (GD1SpecialAnimationTouchImageResources/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD1SpecialAnimationTouchImageResources/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_pointFactory (volatile! nil) l_hashTable (volatile! nil) l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_size (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        (vreset! l_pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
        (vreset! l_hashTable (JR/invoke (JR/fget this :imageCache) :jm_getHashtableP_0))
        (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
        (vreset! l_size 0))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationTouchImageResources)] (jinit_0 o) o))

    
(defn jm_validateSprites_3 [this p_name p_resourceArray p_imageArray]
  (let [ l_name p_name l_resourceArray p_resourceArray l_imageArray p_imageArray l_commonSeps (volatile! nil) l_size (volatile! nil) l_image (volatile! nil) l_index (volatile! nil)]
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (vreset! l_size (JR/alen l_imageArray))
        (vreset! l_image nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_image (JR/aget* l_imageArray @l_index))
            (if (and (&gt; (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0)) (not (JR/eq (rem (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0)) 0)))
                (do
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_appendint_1 @l_index) :jm_append_1 l_name) :jm_appendint_1 (JR/i32 (JR/invoke @l_image :jm_getWidth_0))) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendint_1 (JR/i32 (JR/invoke @l_image :jm_getHeight_0)))) this (JR/fget (JR/fget this :commonStrings) :PROCESS) (JR/jvm-new java.lang.Exception))))))))
(JR/signature 'GD1SpecialAnimationTouchImageResources :jm_validateSprites_3 "Ljava/lang/String;[Ljava/lang/String;[Ljavax/microedition/lcdui/Image;" 'jm_validateSprites_3)



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
