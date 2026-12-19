<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#instancesAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GDGlobalSpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDGlobalSpecialAnimationResources" "jm_getInstance" args))
(defn- GDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/gd/resource/GDResources" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- ImageCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- PlatformAssetManager/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/system/PlatformAssetManager" "jm_getInstance" args))
(defn- ImageCopyUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/image/ImageCopyUtil" "jm_getInstance" args))
(defn- ImageScaleUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/image/ImageScaleUtil" "jm_getInstance" args))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))

#Game name=Mini Space invaders
# Java class GDGlobalSpecialAnimationImageResources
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
    (var this (JR/constructorTable @{:jclass "GDGlobalSpecialAnimationImageResources" :jname "org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources" :f_imageCopyUtil nil :f_imageScaleUtil nil :f_imageCache nil :f_gdResources nil :f_animationInterfaceFactoryInterfaceFactory nil :f_platformAssetManager nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_imageCopyUtil (ImageCopyUtil/jm_getInstance))
    (put this :f_imageScaleUtil (ImageScaleUtil/jm_getInstance))
    (put this :f_imageCache (ImageCacheFactory/jm_getInstance))
    (put this :f_gdResources (GDResources/jm_getInstance))
    (put this :f_animationInterfaceFactoryInterfaceFactory (GDGlobalSpecialAnimationResources/jm_getInstance))
    (put this :f_platformAssetManager (PlatformAssetManager/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_CONSTRUCTOR) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _hashTable (JR/invoke (this :f_imageCache) :jm_getHashtableP))
        (var _scale (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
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

(set jproto (table/setproto @{:java-type "GDGlobalSpecialAnimationImageResources" :java-interfaces [] :jm_validateSprites jm_validateSprites :types_jm_validateSprites_3 ["Any" "String" "[String" "[Image" ]  :jm_validateSprites_3 jm_validateSprites} SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
