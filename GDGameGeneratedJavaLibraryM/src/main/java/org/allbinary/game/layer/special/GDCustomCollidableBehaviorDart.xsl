<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />
    <xsl:param name="mask" select="false()" />
    <xsl:template match="/game">
        <xsl:if test="layouts/objects[type='TileMap::TileMap']">
            <xsl:message terminate="yes">Dart tile-map collisions are not supported yet.</xsl:message>
        </xsl:if>
        <xsl:variable name="name">GDCustom<xsl:if test="$mask">Mask</xsl:if>CollidableBehavior</xsl:variable>
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

import 'package:allbinary/org/allbinary/game/collision/CollidableBaseBehavior.dart';
import 'package:allbinary/org/allbinary/game/collision/CollidableInterfaceCompositeInterface.dart';
import 'package:allbinary/org/allbinary/game/layer/CollidableCompositeLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDConditionWithGroupActions.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/ForcedLogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
</xsl:text>
        <xsl:if test="$mask">
<xsl:text>import 'package:allbinary/org/allbinary/game/layer/GDCustomGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/special/GDCustomCollidableBehavior.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorSetUtil.dart';
import 'package:allbinary/org/allbinary/math/RectangleCollisionUtil.dart';
</xsl:text>
        </xsl:if>
class <xsl:value-of select="$name" /> extends CollidableBaseBehavior {
    final GDConditionWithGroupActions conditionWIthGroupActions;

    <xsl:value-of select="$name" />(this.conditionWIthGroupActions, bool enabled) : super(enabled);

        <xsl:choose>
            <xsl:when test="$mask">
    Rectangle _maskFor(GDCustomGameLayer layer) {
        final frame = layer.getIndexedAnimationInterface().getFrame();
        return layer.rectangleArrayOfArrays[layer.gdObject.animation]![frame]!;
    }

    @override
    bool isCollision(covariant CollidableCompositeLayer owner, covariant CollidableCompositeLayer other) {
        if (identical(owner, other)) return false;
        final target = other as GDCustomGameLayer;
        final bounds = _maskFor(owner as GDCustomGameLayer);
        final left = owner.getViewPosition().getX() + bounds.getPoint().getX();
        final top = owner.getViewPosition().getY() + bounds.getPoint().getY();
        int x = target.getViewPosition().getX();
        int y = target.getViewPosition().getY();
        int w = target.getWidth();
        int h = target.getHeight();
        if (target.hasCollisionMask()) {
            final otherBounds = _maskFor(target);
            x += otherBounds.getPoint().getX();
            y += otherBounds.getPoint().getY();
            w = otherBounds.getWidth();
            h = otherBounds.getHeight();
        }
        return RectangleCollisionUtil.getInstance().isCollision(left, top,
            left + bounds.getWidth(), top + bounds.getHeight(), x, y, x + w, y + h);
    }

    @override
    void paint(dynamic owner, dynamic graphics) {
        final layer = owner as GDCustomGameLayer;
        final bounds = _maskFor(layer);
        BasicColorSetUtil.getInstance().setBasicColorP(graphics, BasicColorFactory.getInstance().YELLOW);
        graphics.drawRect(layer.getViewPosition().getX() + bounds.getPoint().getX(),
            layer.getViewPosition().getY() + bounds.getPoint().getY(), bounds.getWidth(), bounds.getHeight());
    }

    @override
    void update() =&gt; throw UnsupportedError('Mask update not implemented');
            </xsl:when>
            <xsl:otherwise>
    @override
    bool isCollision(covariant CollidableCompositeLayer owner, covariant CollidableCompositeLayer other) {
        return super.isCollision(owner, other);
    }
            </xsl:otherwise>
        </xsl:choose>

    bool isCollision2(CollidableCompositeLayer owner, CollidableCompositeLayer other) {
        final peer = other.getCollidableInferface() as GDCustomCollidableBehavior;
        return peer.conditionWIthGroupActions.groupWithActionsList.size() &gt; 0
            &amp;&amp; !identical(owner.getGroupInterface()[0], other.getGroupInterface()[0]) &amp;&amp; isCollision(owner, other);
    }

    @override
    void collide(covariant CollidableCompositeLayer owner, covariant CollidableCompositeLayer other) {
        if ((owner as CollidableDestroyableDamageableLayer).isDestroyed()) return;
        if ((other as CollidableDestroyableDamageableLayer).isDestroyed()) return;
        final actions = conditionWIthGroupActions.groupWithActionsList;
        if (actions.size() == 0) return;
        for (final group in other.getGroupInterface()) {
            if (actions.indexOf(group) &gt;= 0) throw StateError('Use GDevelop collision event dispatch');
        }
    }

    @override
    bool isCollisionInterface(covariant CollidableCompositeLayer owner, covariant CollidableInterfaceCompositeInterface other) {
        ForcedLogUtil.log('No Longer Used', this);
        return false;
    }

    @override
    void collideInterface(covariant CollidableCompositeLayer owner, covariant CollidableInterfaceCompositeInterface other) {
        ForcedLogUtil.log('No Longer Used', this);
    }

    String toString3(CollidableCompositeLayer owner, CollidableCompositeLayer other, StringMaker builder) {
        for (final group in owner.getGroupInterface()) {
            builder.append(StringUtil.getInstance().toString1(group));
        }
        builder.append(' != ');
        for (final group in other.getGroupInterface()) {
            builder.append(StringUtil.getInstance().toString1(group));
        }
        return builder.toString();
    }
}
    </xsl:template>
</xsl:stylesheet>