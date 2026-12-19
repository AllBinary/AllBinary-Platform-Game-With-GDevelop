<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.level

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ArtificialIntelligenceInterfaceFactoryInterfaceFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil" "jm_getInstance" args))
(defn- TempNoMapMovementBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/special/TempNoMapMovementBehavior" "jm_getInstance" args))
(defn- TempMovementBehaviorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/special/TempMovementBehaviorFactory" "jm_getInstance" args))
(defn- GDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/gd/resource/GDResources" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- LayerInterfaceFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/layer/LayerInterfaceFactory" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>
# Java class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
(var jproto nil)
(var jnew_1 nil)
(var jm_init nil)
(var jm_build nil)
(var jm_visit nil)

    
(set jnew_1 (fn jnew_1 [_layerManager]
    (var this (JR/constructorTable @{:jclass "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder" :jname "org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder" :f_logUtil nil :f_commonStrings nil :f_commonSeps nil :f_COLORS nil :f_gdResources nil :f_layerManager nil :f_generatedWidth 0 :f_generatedHeight 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_COLORS @[((BasicColorFactory/jm_getInstance) :f_RED) ((BasicColorFactory/jm_getInstance) :f_GREEN)])
    (put this :f_gdResources (GDResources/jm_getInstance))
    
    
    
        (set (this :f_layerManager) _layerManager)
    this))
    
(set jm_init (fn jm_init [this]
        (var _scale ((GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
        (var _scaleLayout </xsl:text><xsl:value-of select="1 + number(contains(name,'Scaled'))"/><xsl:text>)
        (var _scaleTouchButtons 1.0)
</xsl:text></xsl:when><xsl:otherwise><xsl:text>(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))

# Java class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
(var jproto nil)
(var jnew_1 nil)
(var jm_init nil)
(var jm_build nil)
(var jm_visit nil)

    
(set jnew_1 (fn jnew_1 [_layerManager]
    (var this (JR/constructorTable @{:jclass "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder" :jname "org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder" :f_logUtil nil :f_commonStrings nil :f_commonSeps nil :f_COLORS nil :f_gdResources nil :f_layerManager nil :f_generatedWidth 0 :f_generatedHeight 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_COLORS @[((BasicColorFactory/jm_getInstance) :f_RED) ((BasicColorFactory/jm_getInstance) :f_GREEN)])
    (put this :f_gdResources (GDResources/jm_getInstance))
    
    
    
        (set (this :f_layerManager) _layerManager)
    this))
    
(set jm_init (fn jm_init [this]
        (var _scale ((GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
        (var _scaleLayout </xsl:text><xsl:value-of select="1 + number(contains(name,'Scaled'))"/><xsl:text>)
        (var _scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>))
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>        (var _layerInterfaceFactory (LayerInterfaceFactory/jm_getInstance))
        (JR/invoke _layerInterfaceFactory :jm_init)
        (set ((TempMovementBehaviorFactory/jm_getInstance) :f_movementBehavior) (TempNoMapMovementBehavior/jm_getInstance))
        (var _artificialIntelligenceInterfaceFactoryInterfaceFactory (ArtificialIntelligenceInterfaceFactoryInterfaceFactory/jm_getInstance))
        (JR/invoke _artificialIntelligenceInterfaceFactoryInterfaceFactory :jm_clear)))
    
(set jm_build (fn jm_build [this]
        (JR/invoke this :jm_init)))
    
(set jm_visit (fn jm_visit [this _layerInterface]
        (JR/invoke _layerInterface :jm_setVisible true)
        (JR/invoke (this :f_layerManager) :jm_append _layerInterface)))

(set jproto @{:java-type "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder" :java-interfaces ["LayerInterfaceVisitor" ] :jm_init jm_init :jm_init_0 jm_init :jm_build jm_build :jm_build_0 jm_build :jm_visit jm_visit :types_jm_visit_1 ["Any" "AllBinaryLayer" ]  :jm_visit_1 jm_visit})


</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
