<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonDart.xsl" />
    <xsl:template match="/game">
        <xsl:if test="eventsFunctionsExtensions[eventsFunctions or eventsBasedObjects/eventsFunctions]">
            <xsl:message terminate="yes">Unsupported Dart custom event functions.</xsl:message>
        </xsl:if>
        <xsl:call-template name="dart-class">
            <xsl:with-param name="class" select="'GDExtensionGDNodes'" />
            <xsl:with-param name="base" select="'SpecialAnimation'" />
            <xsl:with-param name="imports">
<xsl:text>import 'package:allbinary/org/allbinary/game/canvas/GDGameGlobals.dart';
import 'package:allbinary/org/allbinary/game/layout/GDNode.dart';
import 'package:allbinary/org/allbinary/game/layout/GDUtil.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/MotionGestureInput.dart';
import 'package:allbinary/org/allbinary/input/motion/gesture/observer/MotionGestureEvent.dart';
</xsl:text>
            </xsl:with-param>
            <xsl:with-param name="body">
    int mod(int value, int divisor) =&gt; value.remainder(divisor);
    num round(num value) =&gt; value is int ? value : JMath.round(value.toDouble()).toDouble();
    int GetArgumentAsNumber(int value) =&gt; value;
            </xsl:with-param>
        </xsl:call-template>
<xsl:text>
enum GDInvocation { normal, selected, indexed, motion, release, create, createSelected, end, tick }

abstract class GDDispatchNode extends GDNode implements Runnable {
    final GDGameGlobals game = GDGameGlobals.getInstance();
    final GDUtil util = GDUtil.getInstance();
    GDGameLayer? pending;
    final int nodeId;
    bool released = true;

    GDDispatchNode(this.nodeId) : super(nodeId);

    @override
    bool process() {
        processStats();
        return dispatch(GDInvocation.normal, game.tempGameLayerArray, -1, null, null);
    }

    @override
    bool processGD(List&lt;GDGameLayer?&gt; layers) {
        processGDStats(layers);
        return dispatch(GDInvocation.selected, layers, -1, null, null);
    }

    @override
    bool processIndex(int idx) {
        processIndexStats(idx);
        return dispatch(GDInvocation.indexed, game.tempGameLayerArray, idx, null, null);
    }

    @override
    bool processMotion(MotionGestureEvent gesture, MotionGestureInput last) {
        processMotionStats(gesture);
        return dispatch(GDInvocation.motion, game.tempGameLayerArray, -1, gesture, last);
    }

    @override
    bool processReleased$0() {
        processReleasedStats();
        return dispatch(GDInvocation.release, game.tempGameLayerArray, -1, null, null);
    }

    @override
    bool processCreate() =&gt; dispatch(GDInvocation.create, game.tempGameLayerArray, -1, null, null);
    @override
    bool processCreateGD(List&lt;GDGameLayer?&gt; layers) =&gt; dispatch(GDInvocation.createSelected, layers, -1, null, null);
    @override
    void processEnd() {
        processEndStats();
        dispatch(GDInvocation.end, game.tempGameLayerArray, -1, null, null);
    }
    @override
    void run() { dispatch(GDInvocation.tick, game.tempGameLayerArray, -1, null, null); }

    bool invoke(GDNode child, GDInvocation mode, List&lt;GDGameLayer?&gt; layers, int idx, MotionGestureEvent? gesture, MotionGestureInput? last) {
        switch (mode) {
            case GDInvocation.selected: return child.processGD(layers);
            case GDInvocation.indexed: return child.processIndex(idx);
            case GDInvocation.release: return child.processReleased();
            case GDInvocation.motion: return child.processMotion(gesture!, last!);
            default: return child.process();
        }
    }

    bool dispatch(GDInvocation mode, List&lt;GDGameLayer?&gt; layers, int idx, MotionGestureEvent? gesture, MotionGestureInput? last);
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>