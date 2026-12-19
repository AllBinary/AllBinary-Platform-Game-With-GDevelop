<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- BasicColorSetUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorSetUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- ArrayUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance" args))
(import ./GDSpecialAnimation :as GDSpecialAnimation)
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))

#Game name=Mini Space invaders
# Java class GDGlobalsSpecialAnimation
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_process nil)
(var jm_paint nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGlobalsSpecialAnimation" :jname "org.allbinary.game.canvas.GDGlobalsSpecialAnimation" :f_nullUtil nil :f_arrayUtil nil :f_pointFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil} jproto))
    (JR/initReceiver this GDSpecialAnimation/jproto GDSpecialAnimation/jnew_0)
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_CONSTRUCTOR) this ((this :f_commonStrings) :f_CONSTRUCTOR))
    this))
    
(set jm_process (fn jm_process [this _timeDelta]
        (try
            (do
            (var _size 0))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_PROCESS) _e))))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
        (var _basicColorUtil (BasicColorSetUtil/jm_getInstance))
        (JR/invoke _basicColorUtil :jm_setBasicColorP3 _graphics ((BasicColorFactory/jm_getInstance) :f_RED) (JR/invoke ((BasicColorFactory/jm_getInstance) :f_RED) :jm_intValue))))

(set jproto (table/setproto @{:java-type "GDGlobalsSpecialAnimation" :java-interfaces [] :jm_process jm_process :jm_process_1 jm_process :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint} GDSpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
