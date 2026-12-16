<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/replace.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonScala.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionNodesScala.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDConditionNodesScala.xsl" />
    <xsl:output method="text" />
    <xsl:param name="part" select="'BuiltIn'" />
    <xsl:template match="/game">
        <xsl:variable name="external" select="starts-with($part, 'External')" />
        <xsl:variable name="action" select="$part = 'SplitAction' or $part = 'ExternalSplitAction'" />
        <xsl:variable name="event" select="$part = 'BuiltIn'" />
        <xsl:variable name="condition" select="$part = 'Condition' or $part = 'ExternalCondition'" />
        <xsl:variable name="roots" select="$scene[not($external) or $event or contains($part,'Ids')] | $externalEvents[$external or $event or contains($part,'Ids')] | $externals[$external or $event or contains($part,'Ids')]" />
        <xsl:variable name="events" select="$roots//events" />
        <xsl:variable name="nodes" select="$events[$event or $part='EventIds' or (contains($part,'OtherEvent') and type != 'BuiltinCommonInstructions::Comment')] | $events/actions[$action or $part='Action' or $part='ExternalAction' or $part='ActionIds'] | $events/conditions[$condition] | $events/whileConditions[$condition] | $events/conditions//subInstructions[$condition]" />
        <xsl:variable name="selected" select="$nodes[not($action or $event) or contains($GD_NODE_IDS, concat(',', number(substring(generate-id(),2)) - 65536, ','))]" />
        <xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)" />
        <xsl:variable name="kind"><xsl:if test="$external">External</xsl:if><xsl:choose><xsl:when test="$action">Action</xsl:when><xsl:otherwise>BuiltIn</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:variable name="class"><xsl:choose>
            <xsl:when test="$event or $action"><xsl:value-of select="concat($gd,$kind,$partition,'GDNodes')" /></xsl:when>
            <xsl:otherwise><xsl:value-of select="concat($prefix,$part,'GDNodes')" /></xsl:otherwise>
        </xsl:choose></xsl:variable>
        <xsl:choose>
            <xsl:when test="contains($part,'Ids')">
                <xsl:for-each select="$nodes"><xsl:value-of select="number(substring(generate-id(),2)) - 65536" /><xsl:text> </xsl:text></xsl:for-each>
            </xsl:when>
            <xsl:otherwise>
                <xsl:if test="$part = 'ExternalEvent' and $externalEvents">
                    <xsl:message terminate="yes">Linked custom Scala event groups are unsupported.</xsl:message>
                </xsl:if>
                <xsl:call-template name="scala-class">
                    <xsl:with-param name="class" select="$class" />
                    <xsl:with-param name="package">
                        <xsl:text>org.allbinary.game.canvas</xsl:text>
                        <xsl:if test="$action">.node.action</xsl:if>
                        <xsl:if test="$event">.node.builtin</xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="base"><xsl:if test="not($action or $event)">SpecialAnimation</xsl:if></xsl:with-param>
                    <xsl:with-param name="imports">
                        <xsl:if test="$selected">
import _root_.org.allbinary.game.layout.{GDNode, GDNodeUtil}
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.input.motion.gesture.{MotionGestureInput, TouchMotionGestureFactory}
import _root_.org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.time.GameTickTimeDelayHelperFactory
import _root_.org.allbinary.canvas.GameGlobalsFactory
                            <xsl:if test="$action or $event">
import _root_.org.allbinary.game.canvas.*
                            </xsl:if>
                            <xsl:if test="$action">
import _root_.org.allbinary.game.GDGameCommandFactory
import _root_.org.allbinary.game.gd.resource.*
import _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import _root_.org.allbinary.graphics.displayable.MyCanvas
import _root_.org.allbinary.media.audio.PlayerComposite
import _root_.org.allbinary.thread.PathFindingThreadPool
                            </xsl:if>
                            <xsl:if test="$part='Action' or $part='ExternalAction'">
import _root_.org.allbinary.game.canvas.node.action.*
                            </xsl:if>
                            <xsl:if test="contains($part,'OtherEvent')">
import _root_.org.allbinary.game.canvas.node.builtin.*
                            </xsl:if>
                            <xsl:if test="$condition">
import _root_.javax.microedition.lcdui.Canvas
import _root_.org.allbinary.game.input.{GameInputProcessor, GDRGameInputProcessor}
import _root_.org.allbinary.game.input.event.GameKeyEvent
import _root_.org.allbinary.game.layer.identification.GroupLayerManagerListener
import _root_.org.allbinary.layer.AllBinaryLayerManager
import _root_.org.allbinary.math.RectangleCollisionUtil
import _root_.org.allbinary.thread.NullRunnable
                            </xsl:if>
                        </xsl:if>
                    </xsl:with-param>
                    <xsl:with-param name="setup">
                        <xsl:if test="$selected and not($action or $event)">
    private val game = GDGameGlobals.getInstance()
</xsl:if>
                        <xsl:for-each select="$selected">
                            <xsl:variable name="id" select="number(substring(generate-id(),2)) - 65536" />
                            <xsl:variable name="p" select="floor(($id mod 10) div 5)" />
                            <xsl:choose>
                                <xsl:when test="$action or $event">
<xsl:text>    val NODE_</xsl:text><xsl:value-of select="$id" />: GDNode = new <xsl:value-of select="$class" />_Node(<xsl:value-of select="$id" />)
</xsl:when>
                                <xsl:otherwise>
<xsl:text>    if (</xsl:text><xsl:call-template name="node-ref" /> != null) throw new IllegalStateException("Duplicate node <xsl:value-of select="$id" />")
    <xsl:call-template name="node-ref" /> = <xsl:choose>
                                        <xsl:when test="$condition">new <xsl:value-of select="$class" />_Node(<xsl:value-of select="$id" />)</xsl:when>
                                        <xsl:otherwise><xsl:value-of select="$gd" /><xsl:choose><xsl:when test="self::actions"><xsl:value-of select="$part" /></xsl:when><xsl:otherwise>BuiltIn</xsl:otherwise></xsl:choose><xsl:value-of select="$p" />GDNodes.getInstance().NODE_<xsl:value-of select="$id" /></xsl:otherwise>
                                    </xsl:choose><xsl:text>
</xsl:text>
                                    <xsl:if test="type/value = 'SourisSurObjet'">
    GDNodeUtil.getInstance().getOrCreateInstance(<xsl:value-of select="$index" />).runnableList.add(<xsl:call-template name="node-ref" />)
</xsl:if>
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                    </xsl:with-param>
                </xsl:call-template>
                <xsl:if test="($action or $event or $condition) and $selected">
private final class <xsl:value-of select="$class" />_Node(id: Int) extends GDDispatchNode(id) {
    override protected def dispatch(initialMode: GDInvocation, selected: Array[GDGameLayer], idx: Int,
            gesture: MotionGestureEvent, last: MotionGestureInput): Boolean = {
        val scene = <xsl:value-of select="$prefix" />Globals.getInstance()
        var mode = initialMode
        var layers = selected
        dispatchId match {<xsl:text>
</xsl:text>
                    <xsl:for-each select="$selected">
<xsl:text>        case </xsl:text><xsl:value-of select="number(substring(generate-id(),2)) - 65536" /> =&gt; {
                        <xsl:choose>
                            <xsl:when test="self::actions"><xsl:call-template name="action" /></xsl:when>
                            <xsl:when test="self::events"><xsl:call-template name="event" /></xsl:when>
                            <xsl:otherwise><xsl:call-template name="condition" /></xsl:otherwise>
                        </xsl:choose>
<xsl:text>        }
</xsl:text>
                    </xsl:for-each>
        case _ =&gt; throw new IllegalArgumentException("Unknown GD node " + dispatchId)
        }
    }
}
                    <xsl:if test="$condition"><xsl:call-template name="key-handlers"><xsl:with-param name="nodes" select="$selected" /></xsl:call-template></xsl:if>
                </xsl:if>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="invoke"><xsl:text>invoke(</xsl:text><xsl:call-template name="node-ref" /><xsl:text>, mode, layers, idx, gesture, last)</xsl:text></xsl:template>

    <xsl:template name="event">
        <xsl:variable name="kind" select="substring-after(type, 'BuiltinCommonInstructions::')" />
        <xsl:choose>
            <xsl:when test="disabled = 'true' or $kind = 'Comment' or $kind = 'Group'">
            /* Group children run from the scene dispatcher. */
            return true
            </xsl:when>
            <xsl:when test="$kind = 'ForEach'">
                <xsl:variable name="target" select="object" />
                <xsl:variable name="group" select="$scene/objectsGroups[name = $target]" />
            if (mode == GDInvocation.Release || mode == GDInvocation.Indexed) return false
            layers = game.tempGameLayerArray
            mode = GDInvocation.Selected
                <xsl:choose>
                    <xsl:when test="$group">
            val lists = scene.<xsl:value-of select="$target" />GDGameLayerListOfList
            var g = 0
            while (g &lt; lists.size()) {
                val list = lists.get(g).asInstanceOf[BasicArrayList]
                    </xsl:when>
                    <xsl:otherwise>
            val list = scene.<xsl:value-of select="$target" />GDGameLayerList
                    </xsl:otherwise>
                </xsl:choose>
            var i = 0
            while (i &lt; list.size()) {
                val size = list.size()
                layers(<xsl:call-template name="slot"><xsl:with-param name="name" select="$target" /></xsl:call-template>) = list.get(i).asInstanceOf[GDGameLayer]
                <xsl:call-template name="children" />
                if (list.size() &gt;= size) i += 1
            }
                <xsl:if test="$group">                g += 1
            }
</xsl:if>
            return true
            </xsl:when>
            <xsl:when test="$kind = 'Standard' or ($kind = 'While' and whileConditions)">
                <xsl:if test="conditions[type/value='SourisBouton' or type/value='SourisSurObjet' or type/value='AnyKeyPressed' or type/value='KeyFromTextPressed']">
            if (mode == GDInvocation.Normal || mode == GDInvocation.Indexed) return true
                </xsl:if>
                <xsl:choose>
                    <xsl:when test="conditions[starts-with(type/value,'BuiltinCommonInstructions::')]">
                        <xsl:for-each select="conditions">
            <xsl:call-template name="invoke" /><xsl:text>
                </xsl:text>
</xsl:for-each>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:if test="conditions or whileConditions">
                            <xsl:choose><xsl:when test="whileConditions">
            if (mode == GDInvocation.Release || mode == GDInvocation.Indexed) return false
            while (</xsl:when><xsl:otherwise>
            if (</xsl:otherwise></xsl:choose>
                            <xsl:for-each select="conditions | whileConditions">
                                <xsl:if test="position() &gt; 1"> &amp;&amp; </xsl:if><xsl:call-template name="invoke" /></xsl:for-each>) {
                        </xsl:if>
                        <xsl:if test="conditions[type/value = 'CollisionNP']">
                if (mode == GDInvocation.Normal) mode = GDInvocation.Selected
                        </xsl:if>
                        <xsl:call-template name="children" />
                        <xsl:if test="conditions or whileConditions">
            }
                        </xsl:if>
                    </xsl:otherwise>
                </xsl:choose>
            return true
            </xsl:when>
            <xsl:otherwise><xsl:message terminate="yes">Unsupported Scala event <xsl:value-of select="type" /></xsl:message></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="children">
        <xsl:for-each select="actions | events[type != 'BuiltinCommonInstructions::Comment']">
            <xsl:variable name="id" select="number(substring(generate-id(),2))-65536" />
            <xsl:choose>
                <xsl:when test="type/value='Create'">
                if (mode == GDInvocation.Selected) <xsl:call-template name="node-ref" />.processGD(game.tempGameLayerArray)
                else if (mode != GDInvocation.Release) <xsl:call-template name="node-ref" />.processCreate()
                </xsl:when>
                <xsl:otherwise>
                <xsl:call-template name="invoke" /><xsl:text>
                </xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:for-each>
        <xsl:for-each select="actions[type/value='Create']">
                if (mode == GDInvocation.Release) <xsl:call-template name="invoke" /><xsl:text>
                </xsl:text>
                else <xsl:call-template name="node-ref" />.processEnd()
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
