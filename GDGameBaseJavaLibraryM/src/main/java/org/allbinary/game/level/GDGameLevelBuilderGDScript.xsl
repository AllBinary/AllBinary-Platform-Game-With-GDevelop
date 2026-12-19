<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">GDScript desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.level
class_name GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
extends JObject

const jinterfaces_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = " LayerInterfaceVisitor "
const jclassname_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = "org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder"
var logUtil = null
var commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = null
var commonSeps_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = null
var COLORS_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = null
var gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = null
var layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = null
var generatedWidth_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = 0
var generatedHeight_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = 0

func jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = CommonStrings.getInstance_0()
    self.commonSeps_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = CommonSeps.getInstance_0()
    self.COLORS_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = [BasicColorFactory.getInstance_0().RED, BasicColorFactory.getInstance_0().GREEN]
    self.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = GDResources.getInstance_0()
    return self

func jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_1(layerManager):
    super.jinit_JObject_0()
    self.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder()
    self.layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder = layerManager
    return self

func init_0():
    var scale = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.getInstance_0().scale
    if JThrowable.any_pending and JThrowable.pending != null: return
    var scaleLayout = </xsl:text><xsl:value-of select="1 + number(contains(name, 'Scaled'))"/><xsl:text>
    var scaleTouchButtons = </xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>GDConfig.getInstance_0().getGameScale_3(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>1.0</xsl:text></xsl:if>
<xsl:text>
    var layerInterfaceFactory = LayerInterfaceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    layerInterfaceFactory.init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    TempMovementBehaviorFactory.getInstance_0().movementBehavior = TempNoMapMovementBehavior.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    artificialIntelligenceInterfaceFactoryInterfaceFactory.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func build_0():
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func visit_1(layerInterface):
    layerInterface.setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.append_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
