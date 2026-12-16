<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite'] or layouts/objects/behaviors[type = 'PlatformBehavior::PlatformerObjectBehavior'] or .//behaviorsSharedData[type = 'PathfindingBehavior::PathfindingBehavior']">
            <xsl:message terminate="yes">Direct 2D Dart layers do not support tile maps, platform physics or pathfinding yet.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/text/TextInterface.dart';
import 'package:allbinary/org/allbinary/game/behavior/topview/TopViewCharacterInterface.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/form/GDSliderAnimationBehavior.dart';
import 'package:allbinary/org/allbinary/game/layout/GDConfig.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/game/physics/velocity/VelocityProperties.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/BasicGeographicMap.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/GeographicMapCellType.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/view/ViewPosition.dart';
</xsl:text>
        <xsl:for-each select="layouts">
<xsl:text>import 'package:allbinary/org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="position()-1" />LayoutUtil.dart';
</xsl:for-each>
class GDCustomGameLayer extends GDGameLayer implements TopViewCharacterInterface {
    late final double layoutScale;

    GDCustomGameLayer(int index, dynamic drawing, BasicArrayList layers, BasicArrayList destroyed,
        BasicArrayList behaviors, RemoteInfo remote, List&lt;Group?&gt; groups, dynamic name,
        List&lt;AnimationInterfaceFactoryInterface?&gt; animations,
        List&lt;BasicAnimationInterfaceFactoryInterface?&gt; procedural,
        Rectangle info, List&lt;List&lt;Rectangle?&gt;?&gt; masks, GDObject obj, dynamic behavior, bool resetAnimation)
        : super(drawing, layers, destroyed, behaviors, VelocityProperties(9600, 9600), remote, groups,
                name, animations, procedural, info, masks, ViewPosition.getInstanceD(), obj, behavior, resetAnimation) {
        switch (index) {
        <xsl:for-each select="layouts">
            <xsl:variable name="i" select="position()-1" />
            case <xsl:value-of select="$i" />:
                handleLayout<xsl:value-of select="$i" />();
                layoutScale = GDConfig.getInstance().getScaleThreed(GD<xsl:value-of select="$i" />LayoutUtil.getInstance().scale);
                break;
        </xsl:for-each>
            default: throw RangeError.value(index, 'layout');
        }
    }

    @override
    void onMeasure() {
        final text = initIndexedAnimationInterfaceArrayP[0] as TextInterface;
        gdObject.width = (text.getWidth() / layoutScale).toInt();
        gdObject.height = text.getFontHeight();
        setWidth(gdObject.width);
        setHeight(gdObject.height);
    }

    GDSliderAnimationBehavior get _slider =&gt;
        getDimensionalBehavior().getAnimationBehavior() as GDSliderAnimationBehavior;

    @override
    void setValue(int value) =&gt; _slider.setValue(value);
    @override
    int Value() =&gt; _slider.Value();

    // Plain top-view scenes do not bind movement or terrain hooks.
    void reset() {}
    void upp() {}
    void leftp() {}
    void rightp() {}
    void terrainMove(covariant List&lt;BasicGeographicMap?&gt; maps, covariant List&lt;GeographicMapCellType?&gt; cells, int dx, int dy) {}
    void terrainEvent(int dx, int dy, covariant List&lt;BasicGeographicMap?&gt; maps,
        covariant List&lt;GeographicMapCellType?&gt; cells, covariant GeographicMapCellPosition position) {}
        <xsl:for-each select="layouts">
    void handleLayout<xsl:value-of select="position()-1" />() {}
        </xsl:for-each>
}
    </xsl:template>
</xsl:stylesheet>