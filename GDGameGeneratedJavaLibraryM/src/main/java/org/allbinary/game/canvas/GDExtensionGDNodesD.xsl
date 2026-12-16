<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonD.xsl" />
    <xsl:template match="/game">
        <xsl:if test="eventsFunctionsExtensions[eventsFunctions or eventsBasedObjects/eventsFunctions]">
            <xsl:message terminate="yes">Custom D functions are not supported yet.</xsl:message>
        </xsl:if>
        <xsl:call-template name="d-class">
            <xsl:with-param name="class" select="'GDExtensionGDNodes'" />
            <xsl:with-param name="base" select="'SpecialAnimation'" />
            <xsl:with-param name="body">
    int mod(int value, int divisor) { return value % divisor; }
    int round(int value) { return value; }
    long round(long value) { return value; }
    float round(float value) { return cast(float)Math.round(value); }
    int GetArgumentAsNumber(int value) { return value; }
            </xsl:with-param>
        </xsl:call-template>
<xsl:text>
enum GDInvocation { normal, selected, indexed, motion, release, create, createSelected, end, tick }

// Each node owns its input state and the layer pending insertion at processEnd.
abstract class GDDispatchNode : GDNode, Runnable
{
    alias processReleased = GDNode.processReleased;
    GDGameGlobals game;
    GDUtil util;
    GDGameLayer pending;
    int nodeId;
    bool released = true;

    this(int id)
    {
        super(id);
        game = GDGameGlobals.getInstance();
        util = GDUtil.getInstance();
        nodeId = id;
    }

    override bool process()
    {
        this.processStats();
        return dispatch(GDInvocation.normal, game.tempGameLayerArray, -1, null, null);
    }

    override bool processGD(GDGameLayer[] layers)
    {
        this.processGDStats(layers);
        return dispatch(GDInvocation.selected, layers, -1, null, null);
    }

    override bool processIndex(int idx)
    {
        this.processIndexStats(idx);
        return dispatch(GDInvocation.indexed, game.tempGameLayerArray, idx, null, null);
    }

    override bool processMotion(MotionGestureEvent gesture, MotionGestureInput last)
    {
        this.processMotionStats(gesture);
        return dispatch(GDInvocation.motion, game.tempGameLayerArray, -1, gesture, last);
    }

    override bool processReleased()
    {
        this.processReleasedStats();
        return dispatch(GDInvocation.release, game.tempGameLayerArray, -1, null, null);
    }

    override bool processCreate() { return dispatch(GDInvocation.create, game.tempGameLayerArray, -1, null, null); }
    override bool processCreateGD(GDGameLayer[] layers) { return dispatch(GDInvocation.createSelected, layers, -1, null, null); }
    override void processEnd()
    {
        this.processEndStats();
        dispatch(GDInvocation.end, game.tempGameLayerArray, -1, null, null);
    }
    override void run() { dispatch(GDInvocation.tick, game.tempGameLayerArray, -1, null, null); }

    bool invoke(GDNode child, GDInvocation mode, GDGameLayer[] layers, int idx, MotionGestureEvent gesture, MotionGestureInput last)
    {
        if (mode == GDInvocation.selected) return child.processGD(layers);
        if (mode == GDInvocation.indexed) return child.processIndex(idx);
        if (mode == GDInvocation.release) return child.processReleased();
        if (mode == GDInvocation.motion) return child.processMotion(gesture, last);
        return child.process();
    }

    abstract bool dispatch(GDInvocation mode, GDGameLayer[] layers, int idx, MotionGestureEvent gesture, MotionGestureInput last);
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>