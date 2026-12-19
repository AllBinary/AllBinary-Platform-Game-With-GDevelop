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
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.level

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder is JObject {
  javaClassName { "org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  commonSeps { _commonSeps }
  commonSeps=(value) { _commonSeps = value }
  COLORS { _COLORS }
  COLORS=(value) { _COLORS = value }
  gdResources { _gdResources }
  gdResources=(value) { _gdResources = value }
  layerManager { _layerManager }
  layerManager=(value) { _layerManager = value }
  generatedWidth { _generatedWidth }
  generatedWidth=(value) { _generatedWidth = value }
  generatedHeight { _generatedHeight }
  generatedHeight=(value) { _generatedHeight = value }

  initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder() {
    _logUtil = null
    _commonStrings = null
    _commonSeps = null
    _COLORS = null
    _gdResources = null
    _layerManager = null
    _generatedWidth = 0
    _generatedHeight = 0
  }
  initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _commonSeps = CommonSeps.getInstance()
        _COLORS = [BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN]
        _gdResources = GDResources.getInstance()
        
        
        
  }
    
    construct new(layerManager) {
    initZeroes_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder()
        super()
        initFields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder()
        _layerManager = layerManager
    }
    

    init() {
        var scale = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>        var scaleTouchButtons = 1.0
        var layerInterfaceFactory = LayerInterfaceFactory.getInstance()
        layerInterfaceFactory.init()
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance()
        var artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance()
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear()
    }
    

    build() {
        this.init()
    }
    

    visit(layerInterface) {
        layerInterface.setVisible(true)
        _layerManager.append(layerInterface)
    }
}

import "../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory" for ArtificialIntelligenceInterfaceFactoryInterfaceFactory
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
import "../../../../org/allbinary/game/layer/special/TempNoMapMovementBehavior" for TempNoMapMovementBehavior
import "../../../../org/allbinary/game/layer/special/TempMovementBehaviorFactory" for TempMovementBehaviorFactory
import "../../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/layer/LayerInterfaceFactory" for LayerInterfaceFactory
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
</xsl:text></xsl:when><xsl:otherwise><xsl:text>        var scaleTouchButtons = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)
        var layerInterfaceFactory = LayerInterfaceFactory.getInstance()
        layerInterfaceFactory.init()
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance()
        var artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance()
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear()
    }
    

    build() {
        this.init()
    }
    

    visit(layerInterface) {
        layerInterface.setVisible(true)
        _layerManager.append(layerInterface)
    }
}

import "../../../../org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory" for ArtificialIntelligenceInterfaceFactoryInterfaceFactory
import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
import "../../../../org/allbinary/game/layer/special/TempNoMapMovementBehavior" for TempNoMapMovementBehavior
import "../../../../org/allbinary/game/layer/special/TempMovementBehaviorFactory" for TempMovementBehaviorFactory
import "../../../../org/allbinary/game/gd/resource/GDResources" for GDResources
import "../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../org/allbinary/layer/LayerInterfaceFactory" for LayerInterfaceFactory
import "../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>
</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
