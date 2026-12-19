<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/gd/resource/GDResources" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- ImageCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- ImageCopyUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/image/ImageCopyUtil" "jm_getInstance" args))
(defn- ImageScaleUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/image/ImageScaleUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))

#Layout name=Phase1
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstanceOrCreate nil)
(var jm_getInstance nil)
(var jm_validateSprites nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstanceOrCreate (fn jm_getInstanceOrCreate []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" :f_imageCopyUtil nil :f_imageScaleUtil nil :f_imageCache nil :f_gdResources nil :f_animationInterfaceFactoryInterfaceFactory nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_imageCopyUtil (ImageCopyUtil/jm_getInstance))
    (put this :f_imageScaleUtil (ImageScaleUtil/jm_getInstance))
    (put this :f_imageCache (ImageCacheFactory/jm_getInstance))
    (put this :f_gdResources (GDResources/jm_getInstance))
    (put this :f_animationInterfaceFactoryInterfaceFactory (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_CONSTRUCTOR) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _hashTable (JR/invoke (this :f_imageCache) :jm_getHashtableP))
        (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
        (var _scaleLayout 1)
        (var _scaleTouchButtons 1.0)
        (var _size 0)
    this))
    
(set jm_validateSprites (fn jm_validateSprites [this _name _resourceArray _imageArray]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _size (length _imageArray))
        (var _image nil)
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _image (_imageArray _index))
            (if (and (&gt; (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight)) (not= (% (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight)) 0))
                (do
                (JR/invoke (this :f_logUtil) :jm_put (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_appendint _index) :jm_append _name) :jm_appendint (JR/invoke _image :jm_getWidth)) :jm_append (_commonSeps :f_COLON)) :jm_appendint (JR/invoke _image :jm_getHeight)) :jm_toString) this ((this :f_commonStrings) :f_PROCESS) (JR/newException "Exception")))))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" :java-interfaces [] :jm_validateSprites jm_validateSprites :types_jm_validateSprites_3 ["Any" "String" "[String" "[Image" ]  :jm_validateSprites_3 jm_validateSprites} SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>#instancesAsString=,:</xsl:text><xsl:value-of select="$name9"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/gd/resource/GDResources" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- ImageCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- ImageCopyUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/image/ImageCopyUtil" "jm_getInstance" args))
(defn- ImageScaleUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/image/ImageScaleUtil" "jm_getInstance" args))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))

#Layout name=</xsl:text><xsl:value-of select="$name9"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstanceOrCreate nil)
(var jm_getInstance nil)
(var jm_validateSprites nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstanceOrCreate (fn jm_getInstanceOrCreate []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" :f_imageCopyUtil nil :f_imageScaleUtil nil :f_imageCache nil :f_gdResources nil :f_animationInterfaceFactoryInterfaceFactory nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_imageCopyUtil (ImageCopyUtil/jm_getInstance))
    (put this :f_imageScaleUtil (ImageScaleUtil/jm_getInstance))
    (put this :f_imageCache (ImageCacheFactory/jm_getInstance))
    (put this :f_gdResources (GDResources/jm_getInstance))
    (put this :f_animationInterfaceFactoryInterfaceFactory (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_CONSTRUCTOR) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _hashTable (JR/invoke (this :f_imageCache) :jm_getHashtableP))
        (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
        (var _scaleLayout 1)
        (var _scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
        (var _size 0)
    this))
    
(set jm_validateSprites (fn jm_validateSprites [this _name _resourceArray _imageArray]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _size (length _imageArray))
        (var _image nil)
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _image (_imageArray _index))
            (if (and (&gt; (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight)) (not= (% (JR/invoke _image :jm_getWidth) (JR/invoke _image :jm_getHeight)) 0))
                (do
                (JR/invoke (this :f_logUtil) :jm_put (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_appendint _index) :jm_append _name) :jm_appendint (JR/invoke _image :jm_getWidth)) :jm_append (_commonSeps :f_COLON)) :jm_appendint (JR/invoke _image :jm_getHeight)) :jm_toString) this ((this :f_commonStrings) :f_PROCESS) (JR/newException "Exception")))))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources" :java-interfaces [] :jm_validateSprites jm_validateSprites :types_jm_validateSprites_3 ["Any" "String" "[String" "[Image" ]  :jm_validateSprites_3 jm_validateSprites} SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[4]/name"/>
<xsl:variable name="name1" select="$scene/objects[7]/name"/>
<xsl:variable name="name2" select="$scene/objects[8]/name"/>
<xsl:variable name="name3" select="$scene/objects[9]/name"/>
<xsl:variable name="name4" select="$scene/objects[14]/name"/>
<xsl:variable name="name5" select="$scene/objects[11]/name"/>
<xsl:variable name="name6" select="$scene/objects[10]/name"/>
<xsl:variable name="name7" select="$scene/objects[15]/name"/>
<xsl:variable name="name8" select="$scene/objects[5]/name"/>
<xsl:variable name="name9" select="$scene/objects[2]/name"/>
<xsl:variable name="name10" select="$scene/objects[1]/name"/>
<xsl:variable name="name11" select="$scene/objects[3]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
