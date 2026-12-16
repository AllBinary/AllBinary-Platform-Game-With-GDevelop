<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">Dart desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.level

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/special/TempNoMapMovementBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/special/TempMovementBehaviorFactory.dart';
import 'package:allbinary/org/allbinary/game/gd/resource/GDResources.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/layer/LayerInterfaceVisitor.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';

</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>import 'package:allbinary/org/allbinary/game/layout/GDConfig.dart';
</xsl:text></xsl:if>
<xsl:text>class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder implements LayerInterfaceVisitor {
    late LogUtil logUtil;
    late CommonStrings commonStrings;
    late CommonSeps commonSeps;
    late List&lt;BasicColor?&gt; COLORS;
    late GDResources gdResources;
    dynamic layerManager;
    int generatedWidth = 0;
    int generatedHeight = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder() {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.commonSeps = CommonSeps.getInstance();
    this.COLORS = &lt;BasicColor?&gt;[BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN];
    this.gdResources = GDResources.getInstance();
    
    this.generatedWidth = 0;
    this.generatedHeight = 0;
    }
    

    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(dynamic layerManager) {
        this.initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder();
        this.layerManager = layerManager;
    }
    

    void init() {
        final double scale = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.getInstance().scale;
        final int scaleLayout = </xsl:text><xsl:value-of select="1 + number(contains(name, 'Scaled'))"/><xsl:text>;
        final double scaleTouchButtons = </xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>1.0</xsl:text></xsl:if>
<xsl:text>;
        final LayerInterfaceFactory layerInterfaceFactory = LayerInterfaceFactory.getInstance();
        layerInterfaceFactory.init();
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance();
        final ArtificialIntelligenceInterfaceFactoryInterfaceFactory artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear();
    }
    

    void build() {
        this.init();
    }
    

    @override
    void visit(dynamic layerInterface) {
        layerInterface.setVisible(true);
        this.layerManager.append(layerInterface);
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
