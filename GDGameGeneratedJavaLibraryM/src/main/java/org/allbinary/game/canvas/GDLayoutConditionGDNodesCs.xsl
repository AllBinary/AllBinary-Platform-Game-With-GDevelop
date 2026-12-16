<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDLayoutNActionGDNodesCs.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/condition/GDConditionUtils.xsl" />
    <xsl:output method="text" />
    <xsl:template match="/game">
        <xsl:variable name="layout" select="layouts[position() = number($GD_CURRENT_INDEX) + 1]" />
        <xsl:variable name="prefix" select="concat('GD', number($GD_CURRENT_INDEX), 'SpecialAnimation')" />
        <xsl:variable name="name"><xsl:value-of select="$prefix" /><xsl:if test="$external">External</xsl:if>ConditionGDNodes</xsl:variable>
        <xsl:variable name="roots" select="$layout[not($external)] | externalEvents[$external and associatedLayout = $layout/name] | externalLayouts[$external and associatedLayout = $layout/name]" />
        <xsl:variable name="nodes" select="$roots//events/conditions | $roots//events/whileConditions | $roots//events/conditions//subInstructions" />
<xsl:text>// Generated Code Do Not Modify
using System;
using org.allbinary.animation;
using org.allbinary.animation.special;
using org.allbinary.canvas;
using org.allbinary.game.input;
using org.allbinary.game.input.@event;
using org.allbinary.game.layer;
using org.allbinary.game.layer.identification;
using org.allbinary.game.layout;
using org.allbinary.input.motion.gesture;
using org.allbinary.input.motion.gesture.observer;
using org.allbinary.layer;
using org.allbinary.math;
using org.allbinary.thread;
using org.allbinary.time;
using org.allbinary.util;
using Canvas = javax.microedition.lcdui.Canvas;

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
        var game = GDGameGlobals.getInstance();
        <xsl:for-each select="$nodes">
            <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
<xsl:text>        if (game.nodeArray[game.NODE_</xsl:text><xsl:value-of select="$id" />] != null) throw new InvalidOperationException("<xsl:value-of select="$id" />");
        game.nodeArray[game.NODE_<xsl:value-of select="$id" />] = new Condition<xsl:value-of select="$id" />();
<xsl:if test="type/value = 'SourisSurObjet'">        GDNodeUtil.getInstance().getOrCreateInstance(<xsl:value-of select="number($GD_CURRENT_INDEX)" />).runnableList.add(game.nodeArray[game.NODE_<xsl:value-of select="$id" />]);
</xsl:if>
        </xsl:for-each>
<xsl:text>    }
</xsl:text>
        <xsl:for-each select="$nodes">
            <xsl:variable name="type" select="type/value" />
            <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
            <xsl:variable name="target" select="parameters[1]" />
            <xsl:variable name="pointer" select="$type = 'SourisSurObjet' or $type = 'SourisBouton'" />
            <xsl:variable name="key" select="$type = 'KeyFromTextPressed' or $type = 'AnyKeyPressed'" />
            <xsl:variable name="logic" select="$type = 'BuiltinCommonInstructions::And' or $type = 'BuiltinCommonInstructions::Or'" />
            <xsl:variable name="position" select="$type = 'PosX' or $type = 'PosY'" />
            <xsl:if test="type/inverted = 'true'">
                <xsl:message terminate="yes">Inverted condition unsupported at <xsl:value-of select="$id" />.</xsl:message>
            </xsl:if>
<xsl:text>
    private sealed class Condition</xsl:text><xsl:value-of select="$id" /> : GDNode<xsl:if test="$type = 'SourisSurObjet'">, global::java.lang.Runnable</xsl:if>
    {
        public Condition<xsl:value-of select="$id" />() : base(<xsl:value-of select="$id" />) {}
            <xsl:call-template name="action-globals"><xsl:with-param name="layoutIndex" select="number($GD_CURRENT_INDEX)" /></xsl:call-template>
<xsl:text>
        public override bool process()
        {
            base.processStats();
</xsl:text>
            <xsl:choose>
                <xsl:when test="$type = 'DepartScene'">            return GameGlobalsFactory.getInstance().newCanvas;
</xsl:when>
                <xsl:when test="$type = 'VarScene' or $type = 'NumberVariable'">
                    <xsl:choose>
                        <xsl:when test="$layout/variables[name = $target]">            return this.globals.</xsl:when>
                        <xsl:when test="/game/variables[name = $target]">            return this.gameGlobals.</xsl:when>
                        <xsl:otherwise><xsl:message terminate="yes">Unknown condition variable <xsl:value-of select="$target" />.</xsl:message></xsl:otherwise>
                    </xsl:choose>
                    <xsl:value-of select="$target" /><xsl:call-template name="comparison" />
                </xsl:when>
                <xsl:when test="$type = 'Timer'">
                    <xsl:variable name="timer" select="translate(parameters[3], '&quot;', '')" />
            var timer = this.globals.<xsl:value-of select="$timer" />TimeDelayHelper;
            timer.delay = (int) (1000 * <xsl:call-template name="action-expression"><xsl:with-param name="value" select="parameters[2]" /></xsl:call-template>);
            return timer.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime);
                </xsl:when>
                <xsl:when test="$type = 'NbObjet'">
            return GroupLayerManagerListener.getInstance().getGroupSize(this.globals.<xsl:value-of select="$target" />GroupInterface)<xsl:call-template name="comparison" />
                </xsl:when>
                <xsl:when test="$position">
                    <xsl:if test="not(ancestor::events[type = 'BuiltinCommonInstructions::ForEach' and object = $target])">
            var list = this.globals.<xsl:value-of select="$target" />GDGameLayerList;
            for (int i = 0; i &lt; list.size(); i++)
                if (matches((GDGameLayer) list.get(i))) return true;
                    </xsl:if>
            return false;
        }

        private bool matches(GDGameLayer layer)
        {
            var <xsl:value-of select="$target" /> = layer.gdObject;
            return layer.get<xsl:value-of select="substring($type, 4)" />P()<xsl:call-template name="comparison" />
                </xsl:when>
                <xsl:when test="$key"><xsl:call-template name="key-condition"><xsl:with-param name="id" select="$id" /></xsl:call-template></xsl:when>
                <xsl:when test="$type = 'SourisSurObjet'">
            this.currentRunnable = this;
            return true;
        }

        public void run()
        {
                    <xsl:call-template name="dispatch"><xsl:with-param name="method" select="'process()'" /></xsl:call-template>
                </xsl:when>
                <xsl:when test="$type = 'SourisBouton'">
                    <xsl:call-template name="dispatch"><xsl:with-param name="method" select="'process()'" /></xsl:call-template>
            return true;
                </xsl:when>
                <xsl:when test="$logic">
                    <xsl:call-template name="logical-condition"><xsl:with-param name="method" select="'process()'" /></xsl:call-template>
                </xsl:when>
                <xsl:when test="$type = 'CollisionNP'">
            return collide(this.gameGlobals.tempGameLayerArray, -1);
        }

        public override bool processIndex(int index)
        {
            return collide(this.gameGlobals.tempGameLayerArray, index);
        }

        private bool collide(GDGameLayer[] layers, int selected)
        {
                    <xsl:call-template name="collide"><xsl:with-param name="layout" select="$layout" /></xsl:call-template>
                </xsl:when>
                <xsl:when test="$type = 'SoundStopped'">
            // GDSoundStoppedConditionGDNode.xsl always accepts this condition on J2SE.
            return true;
                </xsl:when>
                <xsl:otherwise><xsl:message terminate="yes">Unsupported C# condition <xsl:value-of select="$type" /> at <xsl:value-of select="$id" />.</xsl:message></xsl:otherwise>
            </xsl:choose>
<xsl:text>        }
</xsl:text>
            <xsl:if test="$pointer">
                <xsl:if test="$type = 'SourisBouton'">        private bool released = true;</xsl:if>

        public override bool processReleased()
        {
            base.processReleasedStats();
                <xsl:if test="$type = 'SourisSurObjet'">
            if (this.currentRunnable == NullRunnable.getInstance()) return true;
            this.currentRunnable = NullRunnable.getInstance();
                </xsl:if>
                <xsl:call-template name="dispatch"><xsl:with-param name="method" select="'processReleased()'" /></xsl:call-template>
            return true;
        }
            </xsl:if>

        public override bool processMotion(MotionGestureEvent motion, MotionGestureInput last)
        {
            base.processMotionStats(motion);
            <xsl:choose>
                <xsl:when test="$type = 'SourisBouton'">
            var touch = TouchMotionGestureFactory.getInstance();
            if (motion.getMotionGesture() == touch.RELEASED) this.released = true;
            if (motion.getMotionGesture() == touch.PRESSED) this.released = false;
            if (this.released) return false;
                    <xsl:call-template name="dispatch"><xsl:with-param name="method" select="'processMotion(motion, last)'" /></xsl:call-template>
            return true;
                </xsl:when>
                <xsl:when test="$type = 'SourisSurObjet'">
            var list = this.globals.<xsl:value-of select="$target" />GDGameLayerList;
            // SWT reports client pixels. Object bounds use the scaled scene dimensions.
            var point = motion.getCurrentPoint();
            var display = org.allbinary.graphics.displayable.DisplayInfoSingleton.getInstance();
            int[] full = display.getFull();
            int sceneWidth = this.gdUtil.SceneWindowWidth();
            int sceneHeight = this.gdUtil.SceneWindowHeight();
            int x = point.getX();
            int y = point.getY();
            if (full[display.WIDTH] &gt; 0 &amp;&amp; sceneWidth &gt; 0) x = (int) ((long) x * sceneWidth / full[display.WIDTH]);
            if (full[display.HEIGHT] &gt; 0 &amp;&amp; sceneHeight &gt; 0) y = (int) ((long) y * sceneHeight / full[display.HEIGHT]);
            for (int i = 0; i &lt; list.size(); i++)
            {
                var layer = (GDGameLayer) list.get(i);
                if (RectangleCollisionUtil.getInstance().isInside(layer.getXP(), layer.getYP() - 2,
                    layer.getX2(), layer.getY2() + 2, x, y)
                    &amp;&amp; last == TouchMotionGestureFactory.getInstance().PRESSED) return this.process();
            }
            this.processReleased();
            return false;
                </xsl:when>
                <xsl:when test="$logic"><xsl:call-template name="logical-condition"><xsl:with-param name="method" select="'processMotion(motion, last)'" /></xsl:call-template></xsl:when>
                <xsl:otherwise>            return this.process();
</xsl:otherwise>
            </xsl:choose>
<xsl:text>        }

        public override bool processGD(GDGameLayer[] layers)
        {
            base.processGDStats(layers);
</xsl:text>
            <xsl:choose>
                <xsl:when test="$position and ancestor::events[type = 'BuiltinCommonInstructions::ForEach' and object = $target]">
            return matches(layers[<xsl:call-template name="object-slot"><xsl:with-param name="layout" select="$layout" /><xsl:with-param name="name" select="$target" /></xsl:call-template>]);
                </xsl:when>
                <xsl:when test="$logic"><xsl:call-template name="logical-condition"><xsl:with-param name="method" select="'processGD(layers)'" /></xsl:call-template></xsl:when>
                <xsl:when test="$type = 'CollisionNP'">            return collide(layers, -1);
</xsl:when>
                <xsl:otherwise>            return this.process();
</xsl:otherwise>
            </xsl:choose>
<xsl:text>        }
    }
</xsl:text>
        </xsl:for-each>
<xsl:text>}
</xsl:text>
    </xsl:template>

    <xsl:template name="comparison">
        <xsl:text> </xsl:text>
        <xsl:choose>
            <xsl:when test="parameters[2] = '='">==</xsl:when>
            <xsl:when test="parameters[2] = '&lt;' or parameters[2] = '&gt;' or parameters[2] = '&lt;=' or parameters[2] = '&gt;=' or parameters[2] = '!='"><xsl:value-of select="parameters[2]" /></xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unknown condition operator <xsl:value-of select="parameters[2]" />.</xsl:message></xsl:otherwise>
        </xsl:choose>
        <xsl:text> </xsl:text>
        <!-- The condition class has no local tick helper. Normalize loader-qualified and raw timestamps. -->
        <xsl:variable name="rawTime">
            <xsl:call-template name="string-replace-all">
                <xsl:with-param name="text" select="parameters[3]" />
                <xsl:with-param name="find" select="'Time(&quot;timestamp&quot;)'" />
                <xsl:with-param name="replacementText" select="'gameTickTimeDelayHelper.startTime'" />
            </xsl:call-template>
        </xsl:variable>
        <xsl:variable name="expr">
            <xsl:call-template name="string-replace-all">
                <xsl:with-param name="text" select="string($rawTime)" />
                <xsl:with-param name="find" select="'gameTickTimeDelayHelper.startTime'" />
                <xsl:with-param name="replacementText" select="'GameTickTimeDelayHelperFactory.getInstance().startTime'" />
            </xsl:call-template>
        </xsl:variable>
        <xsl:call-template name="action-expression"><xsl:with-param name="value" select="$expr" /><xsl:with-param name="objectName" select="parameters[1]" /></xsl:call-template>
<xsl:text>;
</xsl:text>
    </xsl:template>

    <xsl:template name="dispatch">
        <xsl:param name="method" />
        <xsl:for-each select="../actions | ../events[type != 'BuiltinCommonInstructions::Comment' and not(disabled = 'true')]">
            <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id" />].<xsl:choose>
                <xsl:when test="type/value = 'Create' and ($method = 'process()' or starts-with($method, 'processMotion'))">processCreate()</xsl:when>
                <xsl:otherwise><xsl:value-of select="$method" /></xsl:otherwise>
            </xsl:choose>
<xsl:text>;
</xsl:text>
        </xsl:for-each>
        <xsl:if test="$method != 'processReleased()'">
            <xsl:for-each select="../actions[type/value = 'Create']">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />].processEnd();
</xsl:for-each>
        </xsl:if>
    </xsl:template>

    <xsl:template name="logical-condition">
        <xsl:param name="method" />
        <xsl:variable name="isAnd" select="type/value = 'BuiltinCommonInstructions::And'" />
        <xsl:text>            bool result = </xsl:text><xsl:value-of select="$isAnd" />;
        <xsl:for-each select="subInstructions">
<xsl:text>            result </xsl:text><xsl:choose><xsl:when test="$isAnd">&amp;= </xsl:when><xsl:otherwise>= result || </xsl:otherwise></xsl:choose>this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2)) - 65536" />].<xsl:value-of select="$method" />;
        </xsl:for-each>
            if (!result) return false;
        <xsl:call-template name="dispatch"><xsl:with-param name="method" select="$method" /></xsl:call-template>
            return true;
    </xsl:template>

    <xsl:template name="key-condition">
        <xsl:param name="id" />
        <xsl:variable name="any" select="type/value = 'AnyKeyPressed'" />
        <xsl:choose>
            <xsl:when test="$any">
            this.globals.anyKeyProcessorArray[0] = new Handler();
            </xsl:when>
            <xsl:otherwise>
                <xsl:variable name="canvasKey"><xsl:call-template name="generateCanvasKeyFromGDNameHack"><xsl:with-param name="key" select="parameters[2]" /></xsl:call-template></xsl:variable>
                <xsl:if test="$canvasKey = 'Canvas.UNKNOWN'"><xsl:message terminate="yes">No Canvas key for <xsl:value-of select="parameters[2]" />.</xsl:message></xsl:if>
            this.globals.inputProcessorArray[<xsl:value-of select="$canvasKey" />] = new Handler();
            for (int i = 0; i &lt; InputFactory.getInstance().MAX; i++)
                if (i != <xsl:value-of select="$canvasKey" />) this.globals.unmappedInputProcessorArray[i] = GameInputProcessor.getInstance();
            </xsl:otherwise>
        </xsl:choose>
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="$id" />] = new GDNode(<xsl:value-of select="$id" />);
            return true;
        }

        private sealed class Handler : GDRGameInputProcessor
        {
            private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

            public override void process<xsl:if test="not($any)">Event</xsl:if>(AllBinaryLayerManager manager, <xsl:choose><xsl:when test="$any">int?</xsl:when><xsl:otherwise>GameKeyEvent</xsl:otherwise></xsl:choose> key)
            {
                this.releasedGameInputProcessor.process<xsl:if test="not($any)">Event</xsl:if>(manager, key);
                <xsl:call-template name="dispatch"><xsl:with-param name="method" select="'process()'" /></xsl:call-template>
            }

            public override void processReleased<xsl:if test="not($any)">Event</xsl:if>(AllBinaryLayerManager manager, <xsl:choose><xsl:when test="$any">int?</xsl:when><xsl:otherwise>GameKeyEvent</xsl:otherwise></xsl:choose> key)
            {
                <xsl:call-template name="dispatch"><xsl:with-param name="method" select="'processReleased()'" /></xsl:call-template>
                this.releasedGameInputProcessor.processReleased<xsl:if test="not($any)">Event</xsl:if>(manager, key);
            }
    </xsl:template>

    <xsl:template name="collide">
        <xsl:param name="layout" />
        <xsl:variable name="left"><xsl:call-template name="object-slot"><xsl:with-param name="layout" select="$layout" /><xsl:with-param name="name" select="parameters[1]" /></xsl:call-template></xsl:variable>
        <xsl:variable name="right"><xsl:call-template name="object-slot"><xsl:with-param name="layout" select="$layout" /><xsl:with-param name="name" select="parameters[2]" /></xsl:call-template></xsl:variable>
        <xsl:text>            bool found = false;
</xsl:text>
        <xsl:for-each select="parameters[position() &lt;= 2]">
            <xsl:variable name="name" select="." />
            <xsl:variable name="list" select="concat('this.globals.', ., 'GDGameLayerList')" />
            <xsl:choose>
                <xsl:when test="$layout/objectsGroups[name = $name]">
            for (int g<xsl:value-of select="position()" /> = 0; g<xsl:value-of select="position()" /> &lt; <xsl:value-of select="$list" />OfList.size(); g<xsl:value-of select="position()" />++)
            {
                var list<xsl:value-of select="position()" /> = (BasicArrayList) <xsl:value-of select="$list" />OfList.get(g<xsl:value-of select="position()" />);
                </xsl:when>
                <xsl:otherwise>
            var list<xsl:value-of select="position()" /> = <xsl:value-of select="$list" />;
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
            for (int i = selected &lt; 0 ? 0 : selected; i &lt; list1.size(); i++)
            {
                var first = (GDGameLayer) list1.get(i);
                for (int j = 0; j &lt; list2.size(); j++)
                {
                    var second = (GDGameLayer) list2.get(j);
                    if (!first.getCollidableInferface().isCollision(first, second)) continue;
                    if (first.isDestroyed()) return found;
                    layers[0] = first;
                    layers[1] = second;
                    layers[<xsl:value-of select="$left" />] = first;
                    layers[<xsl:value-of select="number($right) + count(//objects | //objectsGroups)" />] = second;
                    found = true;
                }
                if (selected &gt;= 0) break;
            }
        <xsl:for-each select="parameters[position() &lt;= 2]">
            <xsl:variable name="name" select="." />
            <xsl:if test="$layout/objectsGroups[name = $name]">            }
</xsl:if>
        </xsl:for-each>
            return found;
    </xsl:template>
</xsl:stylesheet>
