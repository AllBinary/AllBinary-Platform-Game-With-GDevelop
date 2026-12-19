<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GDNodeStatsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(import ../../../../java/lang/Math :as Math)
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))

#Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
# Java class GDExtensionGDNodes
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_mod nil)
(var jm_round_1 nil)
(var jm_round_1 nil)
(var jm_round_1 nil)
(var jm_GetArgumentAsNumber nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDExtensionGDNodes" :jname "org.allbinary.game.canvas.GDExtensionGDNodes" :f_stringUtil nil :f_nullUtil nil :f_arrayUtil nil :f_gdUtil nil :f_gameGlobals nil :f_gdNodeStatsFactory nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))
    
(set jm_mod (fn jm_mod [this _value _mod]
        (% _value _mod)))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "INT" ] (fn  [this _value]
        _value)))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "LONG" ] (fn  [this _value]
        _value)))
    
(set jm_round_1 (JR/overload jm_round_1 ["Any" "FLOAT" ] (fn  [this _value]
        (math/round _value))))
    
(set jm_GetArgumentAsNumber (fn jm_GetArgumentAsNumber [this _value]
        _value))

(set jproto (table/setproto @{:java-type "GDExtensionGDNodes" :java-interfaces [] :jm_mod jm_mod :jm_mod_2 jm_mod :jm_round_1 jm_round_1 :jm_round_1 jm_round_1 :jm_round_1 jm_round_1 :jm_GetArgumentAsNumber jm_GetArgumentAsNumber :jm_GetArgumentAsNumber_1 jm_GetArgumentAsNumber} SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
