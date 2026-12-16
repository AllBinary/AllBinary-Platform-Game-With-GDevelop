<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:variable name="reset" select="properties/resetAnimationBehavior" />
        <xsl:if test="$reset and not($reset = 'true' or $reset = 'false')">
            <xsl:message terminate="yes">Invalid resetAnimationBehavior in Dart game properties.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

import 'package:allbinary/javax/microedition/lcdui/NullGraphics.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/GDCustomGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDCustomCollidableBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDConditionWithGroupActions.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/multiplayer/layer/RemoteInfo.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';

class GDCustomGameLayerFactory extends GDGameLayerFactory {
    final AnimationInterfaceFactoryInterface primitiveDrawing;
    final int defaultWidth;
    final int defaultHeight;

    GDCustomGameLayerFactory(this.primitiveDrawing, BasicArrayList layers, BasicArrayList destroyed,
        List&lt;Group?&gt; groups, BasicArrayList behaviors, List&lt;AnimationInterfaceFactoryInterface?&gt; animations,
        List&lt;BasicAnimationInterfaceFactoryInterface?&gt; procedural, Rectangle info, List&lt;List&lt;Rectangle?&gt;?&gt; masks, dynamic factory)
        : defaultWidth = info.getWidth(), defaultHeight = info.getHeight(),
          super(layers, destroyed, groups, behaviors, animations, procedural, info, masks,
                factory, </xsl:text><xsl:value-of select="not($reset='false')" />);

    Rectangle init(dynamic obj, double sx, double sy) {
        obj.updateScale(sx, sy);
        return Rectangle(PointFactory.getInstance().ZERO_ZERO,
            (layerInfo.getWidth() * sx).toInt(), (layerInfo.getHeight() * sy).toInt());
    }

    @override
    GDGameLayer create(int index, dynamic name, covariant GDObject obj,
        double sx, double sy, covariant GDConditionWithGroupActions actions) {
        final width = obj.Width(NullGraphics.NULL_GRAPHICS);
        final height = obj.Height(NullGraphics.NULL_GRAPHICS);
        final sized = width != 0 &amp;&amp; height != 0;
        layerInfo.setWidth(sized ? width : defaultWidth);
        layerInfo.setHeight(sized ? height : defaultHeight);
        // Text factories measure content before the first positioning event.
        final bounds = init(obj, sx, sy);
        final layer = GDCustomGameLayer(index, primitiveDrawing.getInstance1(0),
            gameLayerList, gameLayerDestroyedList, behaviorList, RemoteInfo.REMOTE_INFO, groupInterface,
            name, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray,
            bounds, rectangleArrayOfArrays, obj, animationBehaviorFactory.create(), resetAnimationBehavior);
        if (layer.hasCollisionMask()) {
            layer.setCollidableInferface(GDCustomMaskCollidableBehavior(actions, true));
        } else {
            layer.setCollidableInferface(GDCustomCollidableBehavior(actions, true));
        }
        return layer;
    }
}
    </xsl:template>
</xsl:stylesheet>