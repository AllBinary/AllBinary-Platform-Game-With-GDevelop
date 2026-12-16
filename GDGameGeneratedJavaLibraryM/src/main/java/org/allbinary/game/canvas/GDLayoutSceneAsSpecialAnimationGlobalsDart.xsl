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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonDart.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalsStateDart.xsl" />
    <xsl:key name="asTimer" match="conditions[type/value = 'Timer']" use="concat(ancestor::layouts/name | ancestor::externalEvents/associatedLayout | ancestor::externalLayouts/associatedLayout, ':', parameters[3])" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimationGlobals')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
            <xsl:variable name="instanceNames" select="instances/name | $external/instances/name" />
            <xsl:variable name="cached" select="objects[name = $instanceNames] | ../objects[name = $instanceNames]" />
            <xsl:variable name="conditions" select="events//conditions | $external/events//conditions" />
            <xsl:variable name="timers" select="$conditions[type/value = 'Timer'][generate-id() = generate-id(key('asTimer', concat($layout, ':', parameters[3]))[1])]" />
        <xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDSceneGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDExtensionGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.dart';
import 'package:allbinary/org/allbinary/game/identification/GroupFactory.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/event/LayerManagerEvent.dart';
import 'package:allbinary/org/allbinary/layer/event/LayerManagerEventHandler.dart';
import 'package:allbinary/org/allbinary/layer/event/LayerManagerEventListener.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/NullUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNodeUtil.dart';
import 'package:allbinary/org/allbinary/game/layout/GDUtil.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/MotionGestureInput.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/TouchMotionGestureFactory.dart';
</xsl:text>
        <xsl:if test="objects or objectsGroups">
        <xsl:text>import 'package:allbinary/org/allbinary/game/identification/Group.dart';
</xsl:text>
        </xsl:if>
        <xsl:if test="objects/behaviors[type = 'DestroyOutsideBehavior::DestroyOutside']">
        <xsl:text>import 'package:allbinary/org/allbinary/game/layer/behavior/GDBehavior.dart';
import 'package:allbinary/org/allbinary/game/layer/behavior/DestroyOutsideBehavior.dart';
</xsl:text>
        </xsl:if>
        <xsl:if test="$timers">
        <xsl:text>import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
</xsl:text>
        </xsl:if>
        <xsl:text>
class </xsl:text><xsl:value-of select="$class" /><xsl:text> extends GDSceneGlobals {
</xsl:text>
            <xsl:call-template name="dart-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:text>    final LogUtil logUtil = LogUtil.getInstance();
    final StringUtil stringUtil = StringUtil.getInstance();
    final NullUtil nullUtil = NullUtil.getInstance();
    final GroupFactory groupFactory = GroupFactory.getInstance();
    final GDNodeUtil gdNodeUtil = GDNodeUtil.getInstance();
    final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    final String PROCESS_RELEASE = 'processReleased';
    bool highscoreSubmissionComplete = false;
</xsl:text>
            <xsl:for-each select="$external">
        <xsl:text>    late GDNode </xsl:text><xsl:value-of select="name" /><xsl:text>GDNode;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    final Graphics graphics = Graphics();
</xsl:text>
            <xsl:call-template name="globals-fields" />
            <xsl:for-each select="$cached">
        <xsl:text>    late BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    final GDUtil gdUtil = GDUtil.getInstance();
    final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
    final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
</xsl:text>
            <xsl:call-template name="dart-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
            <xsl:for-each select="$timers">
        <xsl:text>    late TimeDelayHelper </xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper;
</xsl:text>
            </xsl:for-each>
            <xsl:apply-templates select="$conditions" mode="motion-node" />
        <xsl:text>    late GDMotionGestureEventListener eventListenerInterfaceLastPoint;
    late GDNode lastPointGDNode;
    int inUseMotionEventListIndex = 0;
    int processingMotionEventListIndex = 0;
    final List&lt;BasicArrayList?> motionEventListOfList = [BasicArrayListD(), BasicArrayListD()];
    int inUseScrollingMotionEventListIndex = 0;
    int processingScrollingMotionEventListIndex = 0;
    final List&lt;BasicArrayList?> scrollingMotionEventListOfList = [BasicArrayListD(), BasicArrayListD()];
    late MotionGestureInput lastMotionGestureInput;
    late MotionGestureInput lastScrollingMotionGestureInput;
    late LayerManagerEventListener layerManagerEventListener;

    void reset() {
</xsl:text>
            <xsl:call-template name="dart-variables" />
        <xsl:text>    }

    </xsl:text><xsl:value-of select="$class" /><xsl:text>() {
</xsl:text>
            <xsl:for-each select="$external">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDNode = gdNodeUtil.NULL_GDNODE;
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="globals-init" />
            <xsl:for-each select="$cached">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList = BasicArrayList(nullUtil.NULL_OBJECT_ARRAY);
</xsl:text>
            </xsl:for-each>
        <xsl:text>        reset();
</xsl:text>
            <xsl:for-each select="$timers">
                <xsl:text>        this.</xsl:text><xsl:value-of select="translate(parameters[3], '&quot;', '')" /><xsl:text>TimeDelayHelper = TimeDelayHelper((1000 * </xsl:text>
                <xsl:variable name="duration"><xsl:call-template name="timer-unqualified"><xsl:with-param name="text" select="parameters[2]" /></xsl:call-template></xsl:variable>
                <xsl:call-template name="timer-expression"><xsl:with-param name="text" select="string($duration)" /></xsl:call-template>
        <xsl:text>).toInt());
</xsl:text>
            </xsl:for-each>
            <xsl:apply-templates select="$conditions" mode="motion-node"><xsl:with-param name="init" select="true()" /></xsl:apply-templates>
        <xsl:text>        lastPointGDNode = gdNodeUtil.NULL_GDNODE;
        lastMotionGestureInput = touchMotionGestureFactory.NO_MOTION;
        lastScrollingMotionGestureInput = touchMotionGestureFactory.NO_MOTION;
        GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance();
        layerManagerEventListener = _LayerListener(this);
        LayerManagerEventHandler.getInstance().addListener(layerManagerEventListener);
    }
</xsl:text>
            <xsl:call-template name="globals-listener"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        </xsl:for-each>
    </xsl:template>
    <xsl:template match="conditions" mode="motion-node">
        <xsl:param name="init" select="false()" />
        <xsl:variable name="prefix"><xsl:call-template name="dart-motion-field" /></xsl:variable>
        <xsl:if test="string-length($prefix)">
            <xsl:variable name="field" select="concat($prefix, 'GDNode_', number(substring(generate-id(), 2)) - 65536)" />
            <xsl:choose>
                <xsl:when test="$init">
        <xsl:text>        this.</xsl:text><xsl:value-of select="$field" /><xsl:text> = this.gdNodeUtil.NULL_GDNODE;
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>    late GDNode </xsl:text><xsl:value-of select="$field" /><xsl:text>;
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:if>
    </xsl:template>
    <!-- The full layout generator qualifies expressions before XSLT. Raw game.xml does not. -->
    <xsl:template name="timer-unqualified">
        <xsl:param name="text" />
        <xsl:choose>
            <xsl:when test="contains($text, 'this.')">
                <xsl:value-of select="substring-before($text, 'this.')" />
                <xsl:variable name="rest" select="substring-after($text, 'this.')" />
                <xsl:variable name="tail">
                    <xsl:choose>
                        <xsl:when test="starts-with($rest, 'gdUtil.') or starts-with($rest, 'gameGlobals.') or starts-with($rest, 'globals.')">
                            <xsl:value-of select="substring-after($rest, '.')" />
                        </xsl:when>
                        <xsl:otherwise><xsl:value-of select="$rest" /></xsl:otherwise>
                    </xsl:choose>
                </xsl:variable>
                <xsl:call-template name="timer-unqualified"><xsl:with-param name="text" select="string($tail)" /></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text" /></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
    <xsl:template name="timer-expression">
        <xsl:param name="text" />
        <xsl:choose>
            <xsl:when test="contains($text, 'Variable(')">
                <xsl:variable name="before" select="substring-before($text, 'Variable(')" />
                <xsl:choose>
                    <xsl:when test="substring($before, string-length($before) - 5) = 'Global'">
                        <xsl:value-of select="substring($before, 1, string-length($before) - 6)" />
                        <xsl:text>this.gdUtil.GlobalVariable(this.gameGlobals.</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$before" /><xsl:text>this.gdUtil.Variable(this.</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
                <xsl:call-template name="timer-expression"><xsl:with-param name="text" select="substring-after($text, 'Variable(')" /></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text" /></xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
