<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDLayoutNActionGDNodesCs.xsl" />
    <xsl:output method="text" />
    <xsl:param name="part" select="'BuiltIn'" />
    <xsl:template match="/game">
        <xsl:variable name="index" select="number($GD_CURRENT_INDEX)" />
        <xsl:variable name="layout" select="layouts[position() = $index + 1]" />
        <xsl:variable name="others" select="externalEvents[associatedLayout = $layout/name] | externalLayouts[associatedLayout = $layout/name]" />
        <xsl:variable name="all" select="$layout | $others" />
        <xsl:variable name="events" select="$all//events" />
        <xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS, ','), ',')) mod 10) div 5)" />
        <xsl:variable name="owner" select="concat('GD', $index, 'BuiltIn', $partition, 'GDNodes')" />
        <xsl:choose>
            <xsl:when test="$part = 'EventIds' or $part = 'ActionIds'">
                <xsl:for-each select="$events[$part = 'EventIds'] | $all//events/actions[$part = 'ActionIds']">
                    <xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text> </xsl:text>
                </xsl:for-each>
            </xsl:when>
            <xsl:when test="$part = 'BuiltIn'">
<xsl:text>// Generated Code Do Not Modify
using org.allbinary.game.layer;
using org.allbinary.game.layout;
using org.allbinary.input.motion.gesture;
using org.allbinary.input.motion.gesture.observer;
using org.allbinary.util;

namespace org.allbinary.game.canvas.node.builtin;

public class </xsl:text><xsl:value-of select="$owner" />
{
    private static readonly <xsl:value-of select="$owner" /> instance = new <xsl:value-of select="$owner" />();
    public static <xsl:value-of select="$owner" /> getInstance() { return instance; }
                <xsl:for-each select="$events">
                    <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
                    <xsl:if test="contains($GD_NODE_IDS, concat(',', $id, ','))">
                        <xsl:call-template name="builtin">
                            <xsl:with-param name="layout" select="$layout" />
                            <xsl:with-param name="index" select="$index" />
                            <xsl:with-param name="id" select="$id" />
                        </xsl:call-template>
                    </xsl:if>
                </xsl:for-each>
<xsl:text>}
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:variable name="name" select="concat('GD', $index, 'SpecialAnimation', $part, 'GDNodes')" />
                <xsl:if test="($part = 'ExternalEvent' and /game/externalEvents[associatedLayout = $layout/name]) or $events[not(starts-with(type, 'BuiltinCommonInstructions::'))]">
                    <xsl:message terminate="yes">Unsupported custom or linked events in <xsl:value-of select="$layout/name" />.</xsl:message>
                </xsl:if>
<xsl:text>// Generated Code Do Not Modify
using System;
using org.allbinary.animation;
using org.allbinary.animation.special;
using org.allbinary.game.canvas.node.builtin;

namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$name" /> : SpecialAnimation
{
    private static <xsl:value-of select="$name" /> instance;
    public new static <xsl:value-of select="$name" /> getInstance()
    {
        if (instance == null) instance = new <xsl:value-of select="$name" />();
        return instance;
    }

    private <xsl:value-of select="$name" />() : base(AnimationBehavior.getInstance())
    {
                <xsl:if test="$part = 'OtherEvent' or $part = 'ExternalOtherEvent'">
        var game = GDGameGlobals.getInstance();
                    <xsl:for-each select="$events[type != 'BuiltinCommonInstructions::Comment'][($part = 'OtherEvent' and ancestor::layouts) or ($part = 'ExternalOtherEvent' and not(ancestor::layouts))]">
                        <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
<xsl:text>        if (game.nodeArray[game.NODE_</xsl:text><xsl:value-of select="$id" />] != null) throw new InvalidOperationException("<xsl:value-of select="$id" />");
        game.nodeArray[game.NODE_<xsl:value-of select="$id" />] = GD<xsl:value-of select="$index" />BuiltIn<xsl:value-of select="floor(($id mod 10) div 5)" />GDNodes.getInstance().NODE_<xsl:value-of select="$id" />;
                    </xsl:for-each>
                </xsl:if>
<xsl:text>    }
}
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="builtin">
        <xsl:param name="layout" />
        <xsl:param name="index" />
        <xsl:param name="id" />
        <xsl:variable name="kind" select="substring-after(type, 'BuiltinCommonInstructions::')" />
        <xsl:if test="not($kind = 'Comment' or $kind = 'Standard' or $kind = 'ForEach' or $kind = 'While' or $kind = 'Group') or ($kind = 'While' and not(whileConditions))">
            <xsl:message terminate="yes">Unsupported built-in event <xsl:value-of select="type" /> at <xsl:value-of select="$id" />.</xsl:message>
        </xsl:if>
<xsl:text>
    public readonly GD</xsl:text><xsl:value-of select="$id" />GDNode NODE_<xsl:value-of select="$id" /> = new GD<xsl:value-of select="$id" />GDNode();

    public sealed class GD<xsl:value-of select="$id" />GDNode : GDNode
    {
        public GD<xsl:value-of select="$id" />GDNode() : base(<xsl:value-of select="$id" />) {}
        <xsl:choose>
            <xsl:when test="disabled = 'true' or $kind = 'Comment' or $kind = 'Group'">
        // The layout builder schedules group members separately and skips disabled events.
            </xsl:when>
            <xsl:when test="$kind = 'ForEach'">
                <xsl:variable name="obj" select="object" />
                <xsl:variable name="slot"><xsl:call-template name="object-slot"><xsl:with-param name="layout" select="$layout" /><xsl:with-param name="name" select="$obj" /></xsl:call-template></xsl:variable>
                <xsl:call-template name="action-globals"><xsl:with-param name="layoutIndex" select="$index" /></xsl:call-template>

        public override bool process()
        {
            base.processStats();
                <xsl:choose>
                    <xsl:when test="$layout/objectsGroups[name = $obj]">
            var lists = this.globals.<xsl:value-of select="$obj" />GDGameLayerListOfList;
            for (int i = 0; i &lt; lists.size(); i++) processList((BasicArrayList) lists.get(i));
                    </xsl:when>
                    <xsl:otherwise>
            processList(this.globals.<xsl:value-of select="$obj" />GDGameLayerList);
                    </xsl:otherwise>
                </xsl:choose>
            return true;
        }

        public override bool processMotion(MotionGestureEvent motion, MotionGestureInput last) { return this.process(); }
        public override bool processGD(GDGameLayer[] layers) { return this.process(); }

        private void processList(BasicArrayList list)
        {
            int index = 0;
            while (index &lt; list.size())
            {
                int size = list.size();
                var layers = this.gameGlobals.tempGameLayerArray;
                layers[<xsl:value-of select="$slot" />] = (GDGameLayer) list.get(index);
                <xsl:call-template name="event-body"><xsl:with-param name="method" select="'processGD(layers)'" /></xsl:call-template>
                if (size &lt;= list.size()) index++;
            }
        }
            </xsl:when>
            <xsl:otherwise>
        private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

        public override bool process()
        {
            base.processStats();
                <xsl:call-template name="event-body"><xsl:with-param name="method" select="'process()'" /></xsl:call-template>
            return true;
        }

        public override bool processIndex(int index)
        {
            base.processIndexStats(index);
                <xsl:call-template name="event-body"><xsl:with-param name="method" select="'processIndex(index)'" /></xsl:call-template>
            return true;
        }

        public override bool processMotion(MotionGestureEvent motion, MotionGestureInput last)
        {
            base.processMotionStats(motion);
                <xsl:call-template name="event-body"><xsl:with-param name="method" select="'processMotion(motion, last)'" /></xsl:call-template>
            return true;
        }

        public override bool processGD(GDGameLayer[] layers)
        {
            base.processGDStats(layers);
                <xsl:call-template name="event-body"><xsl:with-param name="method" select="'processGD(layers)'" /></xsl:call-template>
            return true;
        }

                <xsl:if test="not(whileConditions)">
        public override bool processReleased()
        {
            base.processReleasedStats();
                <xsl:call-template name="event-body"><xsl:with-param name="method" select="'processReleased()'" /></xsl:call-template>
            return false;
        }
                </xsl:if>
            </xsl:otherwise>
        </xsl:choose>
<xsl:text>    }
</xsl:text>
    </xsl:template>

    <xsl:template name="event-body">
        <xsl:param name="method" />
        <xsl:variable name="input" select="conditions[type/value = 'AnyKeyPressed' or type/value = 'KeyFromTextPressed' or type/value = 'SourisBouton' or type/value = 'SourisSurObjet']" />
        <xsl:variable name="logical" select="conditions[type/value = 'BuiltinCommonInstructions::And' or type/value = 'BuiltinCommonInstructions::Or']" />
        <xsl:variable name="collision" select="conditions[type/value = 'CollisionNP']" />
        <xsl:variable name="release" select="$method = 'processReleased()'" />
        <xsl:variable name="selected" select="$method = 'processGD(layers)'" />
        <xsl:choose>
            <xsl:when test="$input and ($method = 'process()' or $method = 'processIndex(index)')">
            // Input callbacks are dispatched by the layout builder.
            </xsl:when>
            <xsl:when test="$logical">
                <xsl:for-each select="$logical"><xsl:call-template name="event-call"><xsl:with-param name="method" select="$method" /></xsl:call-template></xsl:for-each>
            </xsl:when>
            <xsl:otherwise>
                <xsl:if test="whileConditions or conditions">
                    <xsl:choose><xsl:when test="whileConditions and not($release)">            while (</xsl:when><xsl:otherwise>            if (</xsl:otherwise></xsl:choose>
                    <xsl:for-each select="whileConditions | conditions">
                        <xsl:if test="position() &gt; 1"> &amp;&amp; </xsl:if>this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />].<xsl:value-of select="$method" />
                    </xsl:for-each>)
            {
                </xsl:if>
                <xsl:for-each select="actions[not($release and type/value = 'Create')] | events[type != 'BuiltinCommonInstructions::Comment']">
                    <xsl:variable name="call">
                        <xsl:choose>
                            <xsl:when test="$release"><xsl:value-of select="$method" /></xsl:when>
                            <xsl:when test="type/value = 'Create' and $selected">processGD(this.gameGlobals.tempGameLayerArray)</xsl:when>
                            <xsl:when test="type/value = 'Create'">processCreate()</xsl:when>
                            <xsl:when test="not($selected) and (($collision and $method = 'process()') or (type/value = 'ResetTimer' and ../actions[type/value = 'Create']))">processGD(this.gameGlobals.tempGameLayerArray)</xsl:when>
                            <xsl:otherwise><xsl:value-of select="$method" /></xsl:otherwise>
                        </xsl:choose>
                    </xsl:variable>
                    <xsl:call-template name="event-call"><xsl:with-param name="method" select="$call" /></xsl:call-template>
                </xsl:for-each>
                <xsl:if test="not($release)">
                    <xsl:for-each select="actions[type/value = 'Create']">
                        <xsl:call-template name="event-call"><xsl:with-param name="method" select="'processEnd()'" /></xsl:call-template>
                    </xsl:for-each>
                </xsl:if>
                <xsl:if test="$release">
                    <xsl:for-each select="actions[type/value = 'Create']">
                        <xsl:call-template name="event-call"><xsl:with-param name="method" select="$method" /></xsl:call-template>
                    </xsl:for-each>
                    <xsl:if test="conditions">                return true;
</xsl:if>
                </xsl:if>
                <xsl:if test="whileConditions or conditions">
            }
                </xsl:if>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="event-call">
        <xsl:param name="method" />
<xsl:text>                this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />].<xsl:value-of select="$method" />;
    </xsl:template>
</xsl:stylesheet>
