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
    <xsl:template match="/game">
        <xsl:variable name="class" select="'GDGameGlobals'" />
        <xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters" />
        <xsl:variable name="count" select="count(//objectsGroups | //objects)" />
        <xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobals.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.dart';
import 'package:allbinary/org/allbinary/layer/AllBinaryLayer.dart';
import 'package:allbinary/org/allbinary/layer/event/LayerManagerEvent.dart';
import 'package:allbinary/org/allbinary/layer/event/LayerManagerEventHandler.dart';
import 'package:allbinary/org/allbinary/layer/event/LayerManagerEventListener.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayerStrings.dart';
import 'package:allbinary/org/allbinary/game/score/HighScoresHelperBase.dart';
import 'package:allbinary/org/allbinary/game/score/HighScoresHelper2.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorUtil.dart';
import 'package:allbinary/org/allbinary/graphics/color/SmallBasicColorCacheFactory.dart';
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
        <xsl:text>
class GDGameGlobals extends GDGlobals {
    static final GDGameGlobals instance = GDGameGlobals();
    static GDGameGlobals getInstance() => instance;

    final LogUtil logUtil = LogUtil.getInstance();
    final StringUtil stringUtil = StringUtil.getInstance();
    final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
    final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    final GDGameLayerStrings gameLayerStrings = GDGameLayerStrings.getInstance();
    final HighScoresHelperBase highScoresHelper = HighScoresHelper2();
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:text>    late int </xsl:text><xsl:call-template name="node-field" /><xsl:text>;&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>    final int MAX_NODES = </xsl:text><xsl:value-of select="count($nodes)" /><xsl:text>;
    late List&lt;GDNode?> nodeArray;
    late List&lt;BasicArrayList?> channelSoundArray;
</xsl:text>
        <xsl:call-template name="globals-fields" />
        <xsl:text>    late GDMotionGestureEventListener eventListenerInterfaceLastPoint;
</xsl:text>
        <xsl:call-template name="dart-variables"><xsl:with-param name="declare" select="true()" /></xsl:call-template>
        <xsl:text>    late List&lt;GDGameLayer?> tempGameLayerArray;
    late List&lt;int> creationIndex;
    late LayerManagerEventListener layerManagerEventListener;

    GDGameGlobals() {
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:variable name="ordinal" select="count(preceding::externalEvents) + count(ancestor::externalEvents) + count(preceding::externalLayouts) + count(ancestor::externalLayouts) + count(preceding::events) + count(ancestor::events) + count(preceding::conditions) + count(ancestor::conditions) + count(preceding::subInstructions) + count(ancestor::subInstructions) + count(preceding::whileConditions) + count(ancestor::whileConditions) + count(preceding::actions) + count(ancestor::actions) + count(preceding::parameters[parent::actions]) + count(ancestor::parameters[parent::actions])" />
            <xsl:text>        this.</xsl:text><xsl:call-template name="node-field" /><xsl:text> = </xsl:text><xsl:value-of select="$ordinal" /><xsl:text>;&#10;</xsl:text>
        </xsl:for-each>
        <xsl:text>        nodeArray = List&lt;GDNode?>.filled(MAX_NODES, null);
        channelSoundArray = List&lt;BasicArrayList?>.generate(16, (_) => BasicArrayListD(), growable: false);
</xsl:text>
        <xsl:call-template name="globals-init" />
        <xsl:call-template name="dart-variables" />
        <xsl:text>        tempGameLayerArray = List&lt;GDGameLayer?>.filled(</xsl:text><xsl:value-of select="2 * $count + 1" /><xsl:text>, null);
        creationIndex = jTagJavaArray('INT', List&lt;int>.filled(</xsl:text><xsl:value-of select="$count + 1" /><xsl:text>, 0));
        layerManagerEventListener = _LayerListener(this);
        LayerManagerEventHandler.getInstance().addListener(layerManagerEventListener);
    }

    void reset() {
</xsl:text>
        <xsl:for-each select="variables[name = 'RandomDungeon' and type = 'boolean']">
        <xsl:text>        this.RandomDungeon = true;
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }

    String VariableString(String value) => value;
</xsl:text>
        <xsl:call-template name="globals-listener"><xsl:with-param name="class" select="$class" /></xsl:call-template>
    </xsl:template>
    <xsl:template name="node-field">
        <xsl:if test="self::parameters">PARAM_</xsl:if>
        <xsl:text>NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />
    </xsl:template>
</xsl:stylesheet>
