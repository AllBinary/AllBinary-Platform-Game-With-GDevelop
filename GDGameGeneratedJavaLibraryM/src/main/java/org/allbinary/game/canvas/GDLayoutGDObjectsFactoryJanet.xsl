<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(import ../../../../org/allbinary/game/layout/GDObject :as GDObject)
(import ../../../../org/allbinary/game/layout/GDObjectFactory :as GDObjectFactory)
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- TsUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" "jm_getInstance" args))

#LayoutGDObjects name=Phase1
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstanceOrCreate nil)
(var jm_getInstance nil)
(var jm_getEnemyIndex nil)
(var jm_getEnemyName nil)
(JR/aliasClass (curenv) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/")
(var </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jnew_4 nil)
(var </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name6"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name6"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name6"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name6"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name6"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name6"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name7"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name7"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name7"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name7"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name7"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name7"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name8"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name8"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name8"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name8"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name8"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name8"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name9"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name9"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name9"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name9"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name9"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name9"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name10"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name10"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name10"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name11"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name11"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name11"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name12"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name12"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name12"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name12"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name12"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name12"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name13"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name13"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name13"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name13"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name13"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name13"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name14"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name14"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name14"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name15"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name15"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name15"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name16"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name16"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name16"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name16"/><xsl:text>/jm_getAnimationFromIndex_1 nil)
(var </xsl:text><xsl:value-of select="$name16"/><xsl:text>/jm_getAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name16"/><xsl:text>/jm_setAnimation_1 nil)
(var </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)

# Java member class </xsl:text><xsl:value-of select="$name0"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name0"/><xsl:text> (make-env (curenv)))
(each jform '[
#ObjectsGroups - GDObject
# Java class </xsl:text><xsl:value-of select="$name0"/><xsl:text>
(var jproto nil)
(var jnew_4 nil)
(var jm_reset_0 nil)

        
(set jnew_4 (fn jnew_4 [_width _height _name _type]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name0"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name0"/><xsl:text>" :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name _type)
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))
        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name0"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name0"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name0"/><xsl:text> "</xsl:text><xsl:value-of select="$name0"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name1"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name1"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name1"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jproto </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[((this :f_globals) :f_INVADER)])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_ANIMATION_NAMES) _index)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name1"/><xsl:text>" :java-interfaces [] :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text> "</xsl:text><xsl:value-of select="$name1"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name2"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name2"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name2"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jproto </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name2"/><xsl:text>" :java-interfaces [] :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text> "</xsl:text><xsl:value-of select="$name2"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name3"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name3"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name3"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jproto </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name3"/><xsl:text>" :java-interfaces [] :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } </xsl:text><xsl:value-of select="$name0"/><xsl:text>/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text> "</xsl:text><xsl:value-of select="$name3"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name4"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name4"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name4"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[((this :f_globals) :f_SHIP)])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_ANIMATION_NAMES) _index)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name4"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text> "</xsl:text><xsl:value-of select="$name4"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name5"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name5"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name5"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name5"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text> "</xsl:text><xsl:value-of select="$name5"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name6"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name6"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name6"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name6"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name6"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name6"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name6"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name6"/><xsl:text> "</xsl:text><xsl:value-of select="$name6"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name6"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name7"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name7"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name7"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name7"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name7"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name7"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name7"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name7"/><xsl:text> "</xsl:text><xsl:value-of select="$name7"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name7"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name8"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name8"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name8"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name8"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name8"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name8"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name8"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name8"/><xsl:text> "</xsl:text><xsl:value-of select="$name8"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name8"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name9"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name9"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name9"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name9"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name9"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name9"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name9"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name9"/><xsl:text> "</xsl:text><xsl:value-of select="$name9"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name9"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name10"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name10"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name10"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name10"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name10"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name10"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name10"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name10"/><xsl:text> "</xsl:text><xsl:value-of select="$name10"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name10"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name11"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name11"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name11"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name11"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name11"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name11"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name11"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name11"/><xsl:text> "</xsl:text><xsl:value-of select="$name11"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name11"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name12"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name12"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name12"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name12"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name12"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name12"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name12"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name12"/><xsl:text> "</xsl:text><xsl:value-of select="$name12"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name12"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name13"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name13"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name13"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name13"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name13"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name13"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name13"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name13"/><xsl:text> "</xsl:text><xsl:value-of select="$name13"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name13"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name14"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name14"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name14"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name14"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name14"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name14"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name14"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name14"/><xsl:text> "</xsl:text><xsl:value-of select="$name14"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name14"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name15"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name15"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name15"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name15"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name15"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name15"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name15"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name15"/><xsl:text> "</xsl:text><xsl:value-of select="$name15"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name15"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name16"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name16"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name16"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex_1 nil)
(var jm_getAnimation_1 nil)
(var jm_setAnimation_1 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name16"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name16"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex_1 (fn jm_getAnimationFromIndex_1 [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation_1 (fn jm_getAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation_1 (fn jm_setAnimation_1 [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name16"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex_1 :jm_getAnimation_1 jm_getAnimation_1 :types_jm_getAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation_1 :types_jm_setAnimation_1 ["Any" "String" ] } GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name16"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name16"/><xsl:text> "</xsl:text><xsl:value-of select="$name16"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name16"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory/")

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
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" :f_logUtil nil :f_commonStrings nil :f_stringUtil nil :f_pointFactory nil :f_basicColorUtil nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    (put this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList (BasicArrayListD/jnew_0))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR))
    this))
    
(set jm_getEnemyIndex (fn jm_getEnemyIndex [this _name]
        (if (= _name ((this :f_globals) :f_INVADER1_OBJECT_NAME))
            (do
            (break 0))
            (if (= _name ((this :f_globals) :f_INVADER2_OBJECT_NAME))
            (do
            (break 1))
            (if (= _name ((this :f_globals) :f_INVADER3_OBJECT_NAME))
            (do
            (break 2)))))
        (error (JR/newException "RuntimeException" (string "Missing index for Name: " _name)))))
    
(set jm_getEnemyName (fn jm_getEnemyName [this _name]
        (if (= _name ((this :f_globals) :f_INVADER1_OBJECT_NAME))
            (do
            (break ((this :f_globals) :f_INVADER1_OBJECT_NAME)))
            (if (= _name ((this :f_globals) :f_INVADER2_OBJECT_NAME))
            (do
            (break ((this :f_globals) :f_INVADER2_OBJECT_NAME)))
            (if (= _name ((this :f_globals) :f_INVADER3_OBJECT_NAME))
            (do
            (break ((this :f_globals) :f_INVADER3_OBJECT_NAME)))
            (if (= _name ((this :f_globals) :f_INVADER1_OBJECT_NAME))
            (do
            (break ((this :f_globals) :f_INVADER1_OBJECT_NAME)))
            (if (= _name ((this :f_globals) :f_INVADER2_OBJECT_NAME))
            (do
            (break ((this :f_globals) :f_INVADER2_OBJECT_NAME)))
            (if (= _name ((this :f_globals) :f_INVADER3_OBJECT_NAME))
            (do
            (break ((this :f_globals) :f_INVADER3_OBJECT_NAME)))))))))
        (error (JR/newException "RuntimeException" (string "Missing Name: " _name)))))

(set jproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" :java-interfaces [] :jm_getEnemyIndex jm_getEnemyIndex :types_jm_getEnemyIndex_1 ["Any" "String" ]  :jm_getEnemyIndex_1 jm_getEnemyIndex :jm_getEnemyName jm_getEnemyName :types_jm_getEnemyName_1 ["Any" "String" ]  :jm_getEnemyName_1 jm_getEnemyName})


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(import ../../../../org/allbinary/game/layout/GDObject :as GDObject)
(import ../../../../org/allbinary/game/layout/GDObjectFactory :as GDObjectFactory)
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- TsUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" "jm_getInstance" args))

#LayoutGDObjects name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstanceOrCreate nil)
(var jm_getInstance nil)
(JR/aliasClass (curenv) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/")
(var Enemy/jproto nil)
(var Enemy/jnew_4 nil)
(var Enemy/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jm_getAnimationFromIndex nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jm_getAnimation nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jm_setAnimation nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jproto nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jnew_3 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jm_reset_0 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/jproto nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0 nil)
(var </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/jm_get_3 nil)

# Java member class Enemy
(def- jenv_Enemy (make-env (curenv)))
(each jform '[
#ObjectsGroups - GDObject
# Java class Enemy
(var jproto nil)
(var jnew_4 nil)
(var jm_reset_0 nil)

        
(set jnew_4 (fn jnew_4 [_width _height _name _type]
    (var this (JR/constructorTable @{:jclass "Enemy" :jname "org.allbinary.game.canvas.Enemy" :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name _type)
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))
        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))

(set jproto (table/setproto @{:java-type "Enemy" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_Enemy))
(JR/mergeClass (curenv) jenv_Enemy "Enemy/")

# Java member class </xsl:text><xsl:value-of select="$name1"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name1"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)
(var jm_getAnimationFromIndex nil)
(var jm_getAnimation nil)
(var jm_setAnimation nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name1"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :f_ANIMATION_NAMES nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance) :f_SPRITE))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
        (put this :f_ANIMATION_NAMES @[])
    this))
        
(set jm_getAnimationFromIndex (fn jm_getAnimationFromIndex [this _index]
            ((this :f_stringUtil) :f_EMPTY_STRING)))
        
(set jm_getAnimation (fn jm_getAnimation [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= (JR/invoke (this :f_tsUtil) :jm_compareTo ((this :f_ANIMATION_NAMES) _index) _animationName) 0)
                    (do
                    (return jreturn ((this :f_ANIMATION_NAMES) _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (error (JR/newException "RuntimeException" _animationName)))))
        
(set jm_setAnimation (fn jm_setAnimation [this _animationName]
    (label jreturn
            (var _size (length (this :f_ANIMATION_NAMES)))
            (do
                (var _index 0)
                (while (&lt; _index _size)
                    (do
                (if (= ((this :f_ANIMATION_NAMES) _index) _animationName)
                    (do
                    (if (not= (this :f_animation) _index)
                        (do
                        (set (this :f_animation) _index)
                        (return jreturn true))
                        (if (= (length (this :f_ANIMATION_NAMES)) 1)
                        (do
                        (return jreturn true))
                        (do
                        (return jreturn false)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn false))))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name1"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0 :jm_getAnimationFromIndex jm_getAnimationFromIndex :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex :jm_getAnimation jm_getAnimation :types_jm_getAnimation_1 ["Any" "String" ]  :jm_getAnimation_1 jm_getAnimation :jm_setAnimation jm_setAnimation :types_jm_setAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text> "</xsl:text><xsl:value-of select="$name1"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name1"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name2"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name2"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name2"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name2"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text> "</xsl:text><xsl:value-of select="$name2"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name2"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name3"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name3"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name3"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name3"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text> "</xsl:text><xsl:value-of select="$name3"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name3"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name4"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name4"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name4"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name4"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text> "</xsl:text><xsl:value-of select="$name4"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name4"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/")

# Java member class </xsl:text><xsl:value-of select="$name5"/><xsl:text>
(def- jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text> (make-env (curenv)))
(each jform '[
#Generic GDObject
# Java class </xsl:text><xsl:value-of select="$name5"/><xsl:text>
(var jproto nil)
(var jnew_3 nil)
(var jm_reset_0 nil)

        
(set jm_reset_0 (fn jm_reset_0 [this]
            (JR/invoke (this :f_initialVariables) :jm_reset)))
        
(set jnew_3 (fn jnew_3 [_width _height _name]
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name5"/><xsl:text>" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>" :f_globals nil :f_stringUtil nil :f_tsUtil nil :java-outer (dyn :java-outer)} jproto))
            (JR/initReceiver this GDObject/jproto GDObject/jnew_4 _width _height _name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
        (put this :f_stringUtil (StringUtil/jm_getInstance))
        (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name5"/><xsl:text>" :java-interfaces [] :jm_reset_0 jm_reset_0} GDObject/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text>))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text> "</xsl:text><xsl:value-of select="$name5"/><xsl:text>/")

# Java member class </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
(def- jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory (make-env (curenv)))
(each jform '[
# Java class </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_get_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory" :jname "org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory" :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this GDObjectFactory/jproto GDObjectFactory/jnew_0)
    this))

        
(set jm_get_3 (fn jm_get_3 [this _width _height _name]
            (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name5"/><xsl:text>/jnew_3 _width _height _name)))

(set jproto (table/setproto @{:java-type "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory" :java-interfaces [] :jm_get_3 jm_get_3 :types_jm_get_3 ["Any" "INT" "INT" "String" ] } GDObjectFactory/jproto))

] (eval jform jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory))
(JR/mergeClass (curenv) jenv_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory "</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/")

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
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" :f_logUtil nil :f_commonStrings nil :f_stringUtil nil :f_pointFactory nil :f_basicColorUtil nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_globals nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    (put this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory (JR/newInner (JR/enclosing this "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory") </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory/jnew_0))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR))
    this))

(set jproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" :java-interfaces [] })


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
