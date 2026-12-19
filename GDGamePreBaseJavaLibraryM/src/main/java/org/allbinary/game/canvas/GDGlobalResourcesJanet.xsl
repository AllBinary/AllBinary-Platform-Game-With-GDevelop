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

#Game name=Mini Space invaders
# Java class GDGlobalSpecialAnimationResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGlobalSpecialAnimationResources" :jname "org.allbinary.game.canvas.GDGlobalSpecialAnimationResources"} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    this))

(set jproto (table/setproto @{:java-type "GDGlobalSpecialAnimationResources" :java-interfaces [] } SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
