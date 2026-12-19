<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="index" select="<GD_CURRENT_INDEX>"/><xsl:variable name="scene" select="layouts[position()=$index+1]"/><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources" "jm_getInstanceOrCreate" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" "jm_getInstanceOrCreate" args))
</xsl:text><xsl:for-each select="/game/externalLayouts[associatedLayout=$scene/name]"><xsl:text>(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="position()-1"/><xsl:text>ExternalLinkLayoutGDNode/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="position()-1"/><xsl:text>ExternalLinkLayoutGDNode" "jm_getInstance" args))
</xsl:text></xsl:for-each><xsl:text>
#LayoutExternalEvent name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_createSpecialAnimationImageResources nil)
(var jm_createSpecialAnimationGDResources nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jm_createSpecialAnimationImageResources (fn jm_createSpecialAnimationImageResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put (string (JR/str ((this :f_commonStrings) :f_EXCEPTION_LABEL)) "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources") this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jm_createSpecialAnimationGDResources (fn jm_createSpecialAnimationGDResources [this]
    (label jreturn
        (try
            (do
            (return jreturn (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources/jm_getInstanceOrCreate)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (return jreturn nil))))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes" :f_globals nil :f_layoutNameList nil :f_layoutGDNodeList nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    (put this :f_layoutNameList (BasicArrayListD/jnew_0))
    (put this :f_layoutGDNodeList (BasicArrayListD/jnew_0))
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (var _imageResources (JR/invoke this :jm_createSpecialAnimationImageResources))
            (var _resources (JR/invoke this :jm_createSpecialAnimationGDResources))
</xsl:text><xsl:for-each select="/game/externalLayouts[associatedLayout=$scene/name]"><xsl:text>            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="position()-1"/><xsl:text>ExternalLinkLayoutGDNode/jm_getInstance) :jm_init _imageResources _resources)
            (JR/invoke (this :f_layoutNameList) :jm_add "</xsl:text><xsl:value-of select="name"/><xsl:text>")
            (JR/invoke (this :f_layoutGDNodeList) :jm_add ((this :f_globals) :f_</xsl:text><xsl:value-of select="name"/><xsl:text>GDNode))
</xsl:text></xsl:for-each><xsl:text>            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes" :java-interfaces [] :jm_createSpecialAnimationImageResources jm_createSpecialAnimationImageResources :jm_createSpecialAnimationImageResources_0 jm_createSpecialAnimationImageResources :jm_createSpecialAnimationGDResources jm_createSpecialAnimationGDResources :jm_createSpecialAnimationGDResources_0 jm_createSpecialAnimationGDResources} SpecialAnimation/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
