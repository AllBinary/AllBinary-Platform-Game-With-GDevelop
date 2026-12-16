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
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="prefix" select="concat('GD', $index)" />
            <xsl:variable name="class" select="concat($prefix, 'SpecialAnimationBuilder')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
        <xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import 'package:allbinary/org/allbinary/animation/AnimationBehavior.dart';
import 'package:allbinary/org/allbinary/animation/special/SpecialAnimation.dart';
import 'package:allbinary/org/allbinary/canvas/GameGlobalsFactory.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessor.dart';
import 'package:allbinary/org/allbinary/game/input/GameInputProcessorUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/special/TempGameLayerUtil.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/MotionGestureInput.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobalsGDObjectsFactory.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobalsGDResources.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobalSpecialAnimationImageResources.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes.dart';
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance.dart';
</xsl:text>
            </xsl:for-each>
        <xsl:text>
class </xsl:text><xsl:value-of select="$class" /><xsl:text> extends SpecialAnimation {
    final gameGlobals = GDGameGlobals.getInstance();
    final globals = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals.getInstance();
    final gameGlobalsFactory = GameGlobalsFactory.getInstance();

    GDGlobalSpecialAnimationImageResources createGlobalSpecialAnimationImageResources() =>
        GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();

    GDGlobalsGDResources createGlobalsSpecialAnimationGDResources() =>
        GDGlobalsGDResources.getInstanceOrCreate();

    </xsl:text><xsl:value-of select="$class" /><xsl:text>() : super(AnimationBehavior.getInstance()) {
        GDGlobalsGDObjectsFactory.getInstanceOrCreate();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory.getInstanceOrCreate();
        globals.eventListenerInterfaceLastPoint = _MotionListener(globals);
        globals.lastPointGDNode = _PointerNode(</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>, -1);
</xsl:text>
            <xsl:for-each select="events//conditions | $external/events//conditions">
                <xsl:variable name="field"><xsl:call-template name="dart-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
        <xsl:text>        globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="$id" /><xsl:text> = _PointerNode(</xsl:text><xsl:value-of select="$id" /><xsl:text>, gameGlobals.NODE_</xsl:text><xsl:value-of select="$id" /><xsl:text>);
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>        createGlobalSpecialAnimationImageResources();
        final imageResources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate();
        createGlobalsSpecialAnimationGDResources();
        final resources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance();
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance.getInstance().init(imageResources, resources);
</xsl:text>
            </xsl:for-each>
        <xsl:text>        build();
    }

    void build() {
        TempGameLayerUtil.getInstance();
        GameTickDisplayInfoSingleton.getInstance().update();
</xsl:text>
            <xsl:for-each select="events/descendant-or-self::events[conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins']">
        <xsl:text>        gameGlobals.nodeArray[gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>]!.process();
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="events//conditions[type/value = 'AnyKeyPressed' or type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased']">
        <xsl:text>        gameGlobals.nodeArray[gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>]!.process();
</xsl:text>
            </xsl:for-each>
        <xsl:text>        globals.anyKeyProcessorArray[0] ??= GameInputProcessor.getInstance();
        GameInputProcessorUtil.init(globals.inputProcessorArray);
        GameInputProcessorUtil.init(globals.unmappedInputProcessorArray);
        gameGlobalsFactory.newCanvas = false;
        globals.eventListenerInterfaceLastPoint.initialized = true;
    }
}

class _MotionListener extends GDMotionGestureEventListener {
    final </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals globals;
    _MotionListener(this.globals);

    @override
    void onMotionGestureEvent(covariant MotionGestureEvent event) {
        if (!initialized) return;
        GameGlobalsFactory.getInstance().point = event.getCurrentPoint();
        globals.motionEventListOfList[globals.inUseMotionEventListIndex]!.add(event);
    }

    @override
    void onScrolledMotionGestureEvent(covariant MotionGestureEvent event) {
        globals.scrollingMotionEventListOfList[globals.inUseScrollingMotionEventListIndex]!.add(event);
    }
}

class _PointerNode extends GDNode {
    final int targetIndex;
    _PointerNode(int nodeId, this.targetIndex) : super(-nodeId);

    @override
    bool processMotion(MotionGestureEvent event, MotionGestureInput input) {
        if (targetIndex &lt; 0) return true;
        return GDGameGlobals.getInstance().nodeArray[targetIndex]!.processMotion(event, input);
    }

    @override
    bool processReleased$0() {
        if (targetIndex &lt; 0) return true;
        return GDGameGlobals.getInstance().nodeArray[targetIndex]!.processReleased();
    }

    @override
    bool processScrolling(MotionGestureEvent event, MotionGestureInput input) => processMotion(event, input);
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
