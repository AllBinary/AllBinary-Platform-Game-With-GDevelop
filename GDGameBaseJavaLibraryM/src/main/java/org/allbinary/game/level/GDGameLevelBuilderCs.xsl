<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:output method="text" />

    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite'] or //behaviorsSharedData[type = 'PathfindingBehavior::PathfindingBehavior']">
                <xsl:message terminate="yes">Direct C# level building requires map or pathfinding support for this layout.</xsl:message>
            </xsl:if>
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="layoutName">
                <xsl:call-template name="camelcase">
                    <xsl:with-param name="text" select="translate(name, '_', ' ')" />
                </xsl:call-template>
            </xsl:variable>
            <xsl:variable name="class" select="concat('GDGame', translate($layoutName, ' ', ''), 'LevelBuilder')" />
            <xsl:text>// Generated Code Do Not Modify
using System;
using System.Linq;
using ArtificialIntelligenceInterfaceFactoryInterfaceFactory = org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
using GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil = org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil;
using AllBinaryGameLayerManager = org.allbinary.game.layer.AllBinaryGameLayerManager;
using TempNoMapMovementBehavior = org.allbinary.game.layer.special.TempNoMapMovementBehavior;
using TempMovementBehaviorFactory = org.allbinary.game.layer.special.TempMovementBehaviorFactory;
using GDResources = org.allbinary.game.gd.resource.GDResources;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using AllBinaryLayer = org.allbinary.layer.AllBinaryLayer;
using LayerInterfaceFactory = org.allbinary.layer.LayerInterfaceFactory;
using LayerInterfaceVisitor = org.allbinary.layer.LayerInterfaceVisitor;
using CommonSeps = org.allbinary.@string.CommonSeps;
using CommonStrings = org.allbinary.@string.CommonStrings;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
</xsl:text>
            <xsl:if test="$index = 1">
                <xsl:text>using GDConfig = org.allbinary.game.layout.GDConfig;
</xsl:text>
            </xsl:if>
            <xsl:text>
namespace org.allbinary.game.level;

public class </xsl:text><xsl:value-of select="$class" /><xsl:text> : LayerInterfaceVisitor
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly CommonStrings commonStrings = CommonStrings.getInstance();
    private readonly CommonSeps commonSeps = CommonSeps.getInstance();
    private readonly BasicColor[] COLORS = new BasicColor[] { BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().GREEN };
    private readonly GDResources gdResources = GDResources.getInstance();
    private readonly AllBinaryGameLayerManager layerManager;
    private int generatedWidth = 0;
    private int generatedHeight = 0;

    public </xsl:text><xsl:value-of select="$class" /><xsl:text>(AllBinaryGameLayerManager layerManager)
    {
        this.layerManager = layerManager;
    }

    public virtual void init()
    {
        float scale = GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance().scale;
        int scaleLayout = </xsl:text><xsl:value-of select="1 + number(contains(name, 'Scaled'))" /><xsl:text>;
        float scaleTouchButtons = </xsl:text>
            <xsl:choose>
                <xsl:when test="$index = 1 and /game/properties/scale">
                    <xsl:text>GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android" /><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html" /><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se" /><xsl:text>)</xsl:text>
                </xsl:when>
                <xsl:otherwise>1.0f</xsl:otherwise>
            </xsl:choose>
            <xsl:text>;
        LayerInterfaceFactory layerInterfaceFactory = LayerInterfaceFactory.getInstance();
        layerInterfaceFactory.init();
        TempMovementBehaviorFactory.getInstance().movementBehavior = TempNoMapMovementBehavior.getInstance();
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear();
    }

    public virtual void build()
    {
        this.init();
    }

    public virtual void visit(AllBinaryLayer layerInterface)
    {
        layerInterface.setVisible(true);
        this.layerManager.append(layerInterface);
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
