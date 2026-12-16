<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeCommonScala.xsl" />
    <xsl:template match="/game">
        <xsl:if test="eventsFunctionsExtensions[eventsFunctions or eventsBasedObjects/eventsFunctions]">
            <xsl:message terminate="yes">Unsupported Scala custom event functions.</xsl:message>
        </xsl:if>
        <xsl:call-template name="scala-class">
            <xsl:with-param name="class" select="'GDExtensionGDNodes'" />
            <xsl:with-param name="base" select="'SpecialAnimation'" />
            <xsl:with-param name="imports">
import _root_.org.allbinary.game.layout.{GDNode, GDUtil}
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.input.motion.gesture.MotionGestureInput
import _root_.org.allbinary.input.motion.gesture.observer.MotionGestureEvent
            </xsl:with-param>
            <xsl:with-param name="body">
    def mod(value: Int, divisor: Int): Int = value % divisor
    def round(value: Int): Int = value
    def round(value: Long): Long = value
    def round(value: Float): Float = _root_.java.lang.Math.round(value).toFloat
    def GetArgumentAsNumber(value: Int): Int = value
            </xsl:with-param>
        </xsl:call-template>
<xsl:text>
enum GDInvocation {
    case Normal, Selected, Indexed, Motion, Release, Create, CreateSelected, End, Tick
}

abstract class GDDispatchNode(protected val dispatchId: Int) extends GDNode(dispatchId) with Runnable {
    protected val game = GDGameGlobals.getInstance()
    protected val util = GDUtil.getInstance()
    protected var pending: GDGameLayer = null
    protected var released = true

    override def process(): Boolean = {
        processStats()
        dispatch(GDInvocation.Normal, game.tempGameLayerArray, -1, null, null)
    }
    override def processGD(layers: Array[GDGameLayer]): Boolean = {
        processGDStats(layers)
        dispatch(GDInvocation.Selected, layers, -1, null, null)
    }
    override def processIndex(idx: Int): Boolean = {
        processIndexStats(idx)
        dispatch(GDInvocation.Indexed, game.tempGameLayerArray, idx, null, null)
    }
    override def processMotion(event: MotionGestureEvent, last: MotionGestureInput): Boolean = {
        processMotionStats(event)
        dispatch(GDInvocation.Motion, game.tempGameLayerArray, -1, event, last)
    }
    override def processReleased(): Boolean = {
        processReleasedStats()
        dispatch(GDInvocation.Release, game.tempGameLayerArray, -1, null, null)
    }
    override def processCreate(): Boolean =
        dispatch(GDInvocation.Create, game.tempGameLayerArray, -1, null, null)
    override def processCreateGD(layers: Array[GDGameLayer]): Boolean =
        dispatch(GDInvocation.CreateSelected, layers, -1, null, null)
    override def processEnd(): Unit = {
        processEndStats()
        dispatch(GDInvocation.End, game.tempGameLayerArray, -1, null, null)
    }
    override def run(): Unit = {
        dispatch(GDInvocation.Tick, game.tempGameLayerArray, -1, null, null)
    }

    protected def invoke(child: GDNode, mode: GDInvocation, layers: Array[GDGameLayer], idx: Int,
                         gesture: MotionGestureEvent, last: MotionGestureInput): Boolean = mode match {
        case GDInvocation.Selected =&gt; child.processGD(layers)
        case GDInvocation.Indexed =&gt; child.processIndex(idx)
        case GDInvocation.Release =&gt; child.processReleased()
        case GDInvocation.Motion =&gt; child.processMotion(gesture, last)
        case _ =&gt; child.process()
    }

    protected def dispatch(mode: GDInvocation, layers: Array[GDGameLayer], idx: Int,
                           gesture: MotionGestureEvent, last: MotionGestureInput): Boolean
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>