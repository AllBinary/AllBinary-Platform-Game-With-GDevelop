<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonAngelScript.xsl" />
    <xsl:template match="/game">
        <xsl:if test="eventsFunctionsExtensions[eventsFunctions or eventsBasedObjects/eventsFunctions]">
            <xsl:message terminate="yes">Custom AngelScript functions are not supported yet.</xsl:message>
        </xsl:if>
        <xsl:call-template name="as-class">
            <xsl:with-param name="class" select="'GDExtensionGDNodes'" />
            <xsl:with-param name="base" select="'SpecialAnimation'" />
            <xsl:with-param name="body">
    int mod(int value, int divisor) { return value % divisor; }
    int round(int value) { return value; }
    int64 round(int64 value) { return value; }
    float round(float value) { return float(Math::round(value)); }
    int GetArgumentAsNumber(int value) { return value; }
            </xsl:with-param>
        </xsl:call-template>
<xsl:text>
enum GDInvocation { GD_NORMAL, GD_SELECTED, GD_INDEXED, GD_MOTION, GD_RELEASE, GD_CREATE, GD_CREATE_SELECTED, GD_END, GD_TICK }

// Each node owns its input state and the layer pending insertion at processEnd.
class GDDispatchNode : GDNode, Runnable
{
    GDGameGlobals@ game;
    GDUtil@ util;
    GDGameLayer@ pending;
    int nodeId;
    bool released = true;

    GDNode@ initialize(int id)
    {
        this.jinit_GDNode(id);
        @game = GDGameGlobals::getInstance();
        @util = GDUtil::getInstance();
        nodeId = id;
        return this;
    }

    bool process()
    {
        this.processStats();
        return dispatch(GD_NORMAL, game.tempGameLayerArray, -1, null, null);
    }

    bool processGD(GDGameLayer@[]@ layers)
    {
        this.processGDStats(layers);
        return dispatch(GD_SELECTED, layers, -1, null, null);
    }

    bool processIndex(int idx)
    {
        this.processIndexStats(idx);
        return dispatch(GD_INDEXED, game.tempGameLayerArray, idx, null, null);
    }

    bool processMotion(MotionGestureEvent@ gesture, MotionGestureInput@ last)
    {
        this.processMotionStats(gesture);
        return dispatch(GD_MOTION, game.tempGameLayerArray, -1, gesture, last);
    }

    bool processReleased()
    {
        this.processReleasedStats();
        return dispatch(GD_RELEASE, game.tempGameLayerArray, -1, null, null);
    }

    bool processCreate() { return dispatch(GD_CREATE, game.tempGameLayerArray, -1, null, null); }
    bool processCreateGD(GDGameLayer@[]@ layers) { return dispatch(GD_CREATE_SELECTED, layers, -1, null, null); }
    void processEnd()
    {
        this.processEndStats();
        dispatch(GD_END, game.tempGameLayerArray, -1, null, null);
    }
    void run() { dispatch(GD_TICK, game.tempGameLayerArray, -1, null, null); }

    bool invoke(GDNode@ child, GDInvocation mode, GDGameLayer@[]@ layers, int idx, MotionGestureEvent@ gesture, MotionGestureInput@ last)
    {
        if (mode == GD_SELECTED) return child.processGD(layers);
        if (mode == GD_INDEXED) return child.processIndex(idx);
        if (mode == GD_RELEASE) return child.processReleased();
        if (mode == GD_MOTION) return child.processMotion(gesture, last);
        return child.process();
    }

    bool dispatch(GDInvocation mode, GDGameLayer@[]@ layers, int idx, MotionGestureEvent@ gesture, MotionGestureInput@ last)
    {
        jthrow(RuntimeException().jinit_RuntimeException("Missing dispatch for GD node " + jstr(nodeId)));
        return false;
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>