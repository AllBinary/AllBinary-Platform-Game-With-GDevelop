<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//selectedNodeIdSet=1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD0BuiltIn0GDNodes {
        if (GD0BuiltIn0GDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0BuiltIn0GDNodes.instance = new GD0BuiltIn0GDNodes();
        }
        return (cast GD0BuiltIn0GDNodes.instance : GD0BuiltIn0GDNodes);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final imageResources : GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance();
    public function new() {
        this.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = new GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = new GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = new GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = new GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(this);
        this.NODE_17722 = new GD0BuiltIn0GDNodes_GD17722GDNode(this);
        this.NODE_17773 = new GD0BuiltIn0GDNodes_GD17773GDNode(this);
        this.NODE_17801 = new GD0BuiltIn0GDNodes_GD17801GDNode(this);
        this.NODE_17831 = new GD0BuiltIn0GDNodes_GD17831GDNode(this);
        this.NODE_17910 = new GD0BuiltIn0GDNodes_GD17910GDNode(this);
        this.NODE_18211 = new GD0BuiltIn0GDNodes_GD18211GDNode(this);
        this.NODE_18241 = new GD0BuiltIn0GDNodes_GD18241GDNode(this);
        this.NODE_18301 = new GD0BuiltIn0GDNodes_GD18301GDNode(this);
        this.NODE_18551 = new GD0BuiltIn0GDNodes_GD18551GDNode(this);
        this.NODE_18610 = new GD0BuiltIn0GDNodes_GD18610GDNode(this);
        this.NODE_18701 = new GD0BuiltIn0GDNodes_GD18701GDNode(this);
        this.NODE_18711 = new GD0BuiltIn0GDNodes_GD18711GDNode(this);
        this.NODE_18770 = new GD0BuiltIn0GDNodes_GD18770GDNode(this);
        this.NODE_18890 = new GD0BuiltIn0GDNodes_GD18890GDNode(this);
        this.NODE_18970 = new GD0BuiltIn0GDNodes_GD18970GDNode(this);
        this.NODE_19072 = new GD0BuiltIn0GDNodes_GD19072GDNode(this);
        this.NODE_19652 = new GD0BuiltIn0GDNodes_GD19652GDNode(this);
        this.NODE_19743 = new GD0BuiltIn0GDNodes_GD19743GDNode(this);
        this.NODE_19810 = new GD0BuiltIn0GDNodes_GD19810GDNode(this);
        this.NODE_19883 = new GD0BuiltIn0GDNodes_GD19883GDNode(this);
        this.NODE_20030 = new GD0BuiltIn0GDNodes_GD20030GDNode(this);
        this.NODE_20121 = new GD0BuiltIn0GDNodes_GD20121GDNode(this);
        this.NODE_20144 = new GD0BuiltIn0GDNodes_GD20144GDNode(this);
        this.NODE_20354 = new GD0BuiltIn0GDNodes_GD20354GDNode(this);
        this.NODE_20432 = new GD0BuiltIn0GDNodes_GD20432GDNode(this);
        this.NODE_20520 = new GD0BuiltIn0GDNodes_GD20520GDNode(this);
        this.NODE_20543 = new GD0BuiltIn0GDNodes_GD20543GDNode(this);
        this.NODE_20603 = new GD0BuiltIn0GDNodes_GD20603GDNode(this);
        this.NODE_20722 = new GD0BuiltIn0GDNodes_GD20722GDNode(this);
        this.NODE_20744 = new GD0BuiltIn0GDNodes_GD20744GDNode(this);
        this.NODE_20991 = new GD0BuiltIn0GDNodes_GD20991GDNode(this);
        this.NODE_21014 = new GD0BuiltIn0GDNodes_GD21014GDNode(this);
        this.NODE_21072 = new GD0BuiltIn0GDNodes_GD21072GDNode(this);
        this.NODE_21142 = new GD0BuiltIn0GDNodes_GD21142GDNode(this);
        this.NODE_21172 = new GD0BuiltIn0GDNodes_GD21172GDNode(this);
        this.NODE_21241 = new GD0BuiltIn0GDNodes_GD21241GDNode(this);
    }

    public var NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> : GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> : GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> : GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> : GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode;
    public var NODE_17722 : GD0BuiltIn0GDNodes_GD17722GDNode;
    public var NODE_17773 : GD0BuiltIn0GDNodes_GD17773GDNode;
    public var NODE_17801 : GD0BuiltIn0GDNodes_GD17801GDNode;
    public var NODE_17831 : GD0BuiltIn0GDNodes_GD17831GDNode;
    public var NODE_17910 : GD0BuiltIn0GDNodes_GD17910GDNode;
    public var NODE_18211 : GD0BuiltIn0GDNodes_GD18211GDNode;
    public var NODE_18241 : GD0BuiltIn0GDNodes_GD18241GDNode;
    public var NODE_18301 : GD0BuiltIn0GDNodes_GD18301GDNode;
    public var NODE_18551 : GD0BuiltIn0GDNodes_GD18551GDNode;
    public var NODE_18610 : GD0BuiltIn0GDNodes_GD18610GDNode;
    public var NODE_18701 : GD0BuiltIn0GDNodes_GD18701GDNode;
    public var NODE_18711 : GD0BuiltIn0GDNodes_GD18711GDNode;
    public var NODE_18770 : GD0BuiltIn0GDNodes_GD18770GDNode;
    public var NODE_18890 : GD0BuiltIn0GDNodes_GD18890GDNode;
    public var NODE_18970 : GD0BuiltIn0GDNodes_GD18970GDNode;
    public var NODE_19072 : GD0BuiltIn0GDNodes_GD19072GDNode;
    public var NODE_19652 : GD0BuiltIn0GDNodes_GD19652GDNode;
    public var NODE_19743 : GD0BuiltIn0GDNodes_GD19743GDNode;
    public var NODE_19810 : GD0BuiltIn0GDNodes_GD19810GDNode;
    public var NODE_19883 : GD0BuiltIn0GDNodes_GD19883GDNode;
    public var NODE_20030 : GD0BuiltIn0GDNodes_GD20030GDNode;
    public var NODE_20121 : GD0BuiltIn0GDNodes_GD20121GDNode;
    public var NODE_20144 : GD0BuiltIn0GDNodes_GD20144GDNode;
    public var NODE_20354 : GD0BuiltIn0GDNodes_GD20354GDNode;
    public var NODE_20432 : GD0BuiltIn0GDNodes_GD20432GDNode;
    public var NODE_20520 : GD0BuiltIn0GDNodes_GD20520GDNode;
    public var NODE_20543 : GD0BuiltIn0GDNodes_GD20543GDNode;
    public var NODE_20603 : GD0BuiltIn0GDNodes_GD20603GDNode;
    public var NODE_20722 : GD0BuiltIn0GDNodes_GD20722GDNode;
    public var NODE_20744 : GD0BuiltIn0GDNodes_GD20744GDNode;
    public var NODE_20991 : GD0BuiltIn0GDNodes_GD20991GDNode;
    public var NODE_21014 : GD0BuiltIn0GDNodes_GD21014GDNode;
    public var NODE_21072 : GD0BuiltIn0GDNodes_GD21072GDNode;
    public var NODE_21142 : GD0BuiltIn0GDNodes_GD21142GDNode;
    public var NODE_21172 : GD0BuiltIn0GDNodes_GD21172GDNode;
    public var NODE_21241 : GD0BuiltIn0GDNodes_GD21241GDNode;
}
// GD_MODULE GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17091"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> : String = "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17114"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> : String = "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processIndex(index3);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17461"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> : String = "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.RightGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.RightGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var RightGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            RightGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[11] = RightGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17551"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> : String = "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.ShipGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.ShipGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var ShipGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            ShipGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[7] = ShipGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD17722GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD17722GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(17722);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_17722 : String = "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.BackgroundGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.BackgroundGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var BackgroundGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            BackgroundGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[8] = BackgroundGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17727].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17748].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD17773GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD17773GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(17773);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_17773 : String = "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var BaseGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            BaseGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[19] = BaseGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17778].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD17801GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD17801GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(17801);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD17831GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD17831GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(17831);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_17831 : String = "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].process();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processIndex(index3);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].processIndex(index3);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].processIndex(index3);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].processGD(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910].processReleased();
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD17910GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD17910GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(17910);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_17910 : String = "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.BaseGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var BaseGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            BaseGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[19] = BaseGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17915].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17933].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18211GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18211GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18211);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18241GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18241GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18241);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18241 : String = "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18246].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18301GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18301GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18301);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18301 : String = "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].process();
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18306].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18551GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18551GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18551);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18551 : String = "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.Invader2GDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.Invader2GDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var Invader2GDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            Invader2GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[5] = Invader2GDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18574].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18592].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18610].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18701].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18610GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18610GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18610);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18610 : String = "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].process();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].processIndex(index3);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].processGD(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18615].processReleased();
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18701GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18701GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18701);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18701 : String = "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18711GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18711GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18711);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18711 : String = "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.Invader3GDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.Invader3GDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var Invader3GDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            Invader3GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[6] = Invader3GDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18716].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18734].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18752].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18770].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18770GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18770GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18770);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18770 : String = "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].process();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].processIndex(index3);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].processGD(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18775].processReleased();
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18890GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18890GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18890);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18890 : String = "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].process();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].processIndex(index3);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].processIndex(index3);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].processGD(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909].processReleased();
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD18970GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD18970GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(18970);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18970 : String = "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].processIndex(index3);
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18975].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD19072GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD19072GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(19072);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19072 : String = "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19077].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD19652GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD19652GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(19652);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19652 : String = "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].processMotion(motionGestureEvent, lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19657].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD19743GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD19743GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(19743);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19743 : String = "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19748].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD19810GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD19810GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(19810);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19810 : String = "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processEnd();
        }
        return true;
    }

    // throws Exception
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19815].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD19883GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD19883GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(19883);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19883 : String = "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20030GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20030GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20030);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20030 : String = "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20121GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20121GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20121);
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20121 : String = "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20144GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20144GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20144);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20144 : String = "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processGD(this.gameGlobals.tempGameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20149].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20354GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20354GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20354);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20354 : String = "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processGD(this.gameGlobals.tempGameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20359].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20432GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20432GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20432);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20432 : String = "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.BulletGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var BulletGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            BulletGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[9] = BulletGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20437].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20455].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20520GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20520GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20520);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20520 : String = "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList;
        this.processList(gdGameLayerList);
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.BombGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var BombGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            BombGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[16] = BombGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20525].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20543].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20543GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20543GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20543);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20543 : String = "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20548].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20603GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20603GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20603);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20603 : String = "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processGD(this.gameGlobals.tempGameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20608].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20722GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20722GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20722);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20722 : String = "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20727].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20744GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20744GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20744);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20744 : String = "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].processMotion(motionGestureEvent, lastMotionGestureInput)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20749].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD20991GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD20991GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(20991);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20991 : String = "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD21014GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD21014GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(21014);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_21014 : String = "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21019].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD21072GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD21072GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(21072);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_21072 : String = "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD21142GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD21142GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(21142);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD21172GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD21172GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(21172);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_21172 : String = "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].process();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].processIndex(index3);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].processGD(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21177].processReleased();
        return false;
    }

}
// GD_MODULE GD0BuiltIn0GDNodes_GD21241GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn0GDNodes_GD21241GDNode extends GDNode {
    public var jouter : GD0BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn0GDNodes) {
        super(21241);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_21241 : String = "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true";
}</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//selectedNodeIdSet=7
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD0BuiltIn1GDNodes {
        if (GD0BuiltIn1GDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0BuiltIn1GDNodes.instance = new GD0BuiltIn1GDNodes();
        }
        return (cast GD0BuiltIn1GDNodes.instance : GD0BuiltIn1GDNodes);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final imageResources : GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance();
    public function new() {
        this.NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(this);
        this.NODE_17658 = new GD0BuiltIn1GDNodes_GD17658GDNode(this);
        this.NODE_17688 = new GD0BuiltIn1GDNodes_GD17688GDNode(this);
        this.NODE_17859 = new GD0BuiltIn1GDNodes_GD17859GDNode(this);
        this.NODE_17956 = new GD0BuiltIn1GDNodes_GD17956GDNode(this);
        this.NODE_17979 = new GD0BuiltIn1GDNodes_GD17979GDNode(this);
        this.NODE_18127 = new GD0BuiltIn1GDNodes_GD18127GDNode(this);
        this.NODE_18188 = new GD0BuiltIn1GDNodes_GD18188GDNode(this);
        this.NODE_18375 = new GD0BuiltIn1GDNodes_GD18375GDNode(this);
        this.NODE_18397 = new GD0BuiltIn1GDNodes_GD18397GDNode(this);
        this.NODE_18456 = new GD0BuiltIn1GDNodes_GD18456GDNode(this);
        this.NODE_18935 = new GD0BuiltIn1GDNodes_GD18935GDNode(this);
        this.NODE_18965 = new GD0BuiltIn1GDNodes_GD18965GDNode(this);
        this.NODE_19029 = new GD0BuiltIn1GDNodes_GD19029GDNode(this);
        this.NODE_19136 = new GD0BuiltIn1GDNodes_GD19136GDNode(this);
        this.NODE_19166 = new GD0BuiltIn1GDNodes_GD19166GDNode(this);
        this.NODE_19206 = new GD0BuiltIn1GDNodes_GD19206GDNode(this);
        this.NODE_19236 = new GD0BuiltIn1GDNodes_GD19236GDNode(this);
        this.NODE_19296 = new GD0BuiltIn1GDNodes_GD19296GDNode(this);
        this.NODE_19356 = new GD0BuiltIn1GDNodes_GD19356GDNode(this);
        this.NODE_19416 = new GD0BuiltIn1GDNodes_GD19416GDNode(this);
        this.NODE_19476 = new GD0BuiltIn1GDNodes_GD19476GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(this);
        this.NODE_19559 = new GD0BuiltIn1GDNodes_GD19559GDNode(this);
        this.NODE_19676 = new GD0BuiltIn1GDNodes_GD19676GDNode(this);
        this.NODE_19719 = new GD0BuiltIn1GDNodes_GD19719GDNode(this);
        this.NODE_19786 = new GD0BuiltIn1GDNodes_GD19786GDNode(this);
        this.NODE_19906 = new GD0BuiltIn1GDNodes_GD19906GDNode(this);
        this.NODE_19925 = new GD0BuiltIn1GDNodes_GD19925GDNode(this);
        this.NODE_19968 = new GD0BuiltIn1GDNodes_GD19968GDNode(this);
        this.NODE_19987 = new GD0BuiltIn1GDNodes_GD19987GDNode(this);
        this.NODE_20049 = new GD0BuiltIn1GDNodes_GD20049GDNode(this);
        this.NODE_20258 = new GD0BuiltIn1GDNodes_GD20258GDNode(this);
        this.NODE_20455 = new GD0BuiltIn1GDNodes_GD20455GDNode(this);
        this.NODE_20497 = new GD0BuiltIn1GDNodes_GD20497GDNode(this);
        this.NODE_20699 = new GD0BuiltIn1GDNodes_GD20699GDNode(this);
        this.NODE_20805 = new GD0BuiltIn1GDNodes_GD20805GDNode(this);
        this.NODE_20828 = new GD0BuiltIn1GDNodes_GD20828GDNode(this);
        this.NODE_20877 = new GD0BuiltIn1GDNodes_GD20877GDNode(this);
        this.NODE_21095 = new GD0BuiltIn1GDNodes_GD21095GDNode(this);
        this.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(this);
        this.NODE_21267 = new GD0BuiltIn1GDNodes_GD21267GDNode(this);
    }

    public var NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> : GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> : GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> : GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> : GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> : GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> : GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode;
    public var NODE_17658 : GD0BuiltIn1GDNodes_GD17658GDNode;
    public var NODE_17688 : GD0BuiltIn1GDNodes_GD17688GDNode;
    public var NODE_17859 : GD0BuiltIn1GDNodes_GD17859GDNode;
    public var NODE_17956 : GD0BuiltIn1GDNodes_GD17956GDNode;
    public var NODE_17979 : GD0BuiltIn1GDNodes_GD17979GDNode;
    public var NODE_18127 : GD0BuiltIn1GDNodes_GD18127GDNode;
    public var NODE_18188 : GD0BuiltIn1GDNodes_GD18188GDNode;
    public var NODE_18375 : GD0BuiltIn1GDNodes_GD18375GDNode;
    public var NODE_18397 : GD0BuiltIn1GDNodes_GD18397GDNode;
    public var NODE_18456 : GD0BuiltIn1GDNodes_GD18456GDNode;
    public var NODE_18935 : GD0BuiltIn1GDNodes_GD18935GDNode;
    public var NODE_18965 : GD0BuiltIn1GDNodes_GD18965GDNode;
    public var NODE_19029 : GD0BuiltIn1GDNodes_GD19029GDNode;
    public var NODE_19136 : GD0BuiltIn1GDNodes_GD19136GDNode;
    public var NODE_19166 : GD0BuiltIn1GDNodes_GD19166GDNode;
    public var NODE_19206 : GD0BuiltIn1GDNodes_GD19206GDNode;
    public var NODE_19236 : GD0BuiltIn1GDNodes_GD19236GDNode;
    public var NODE_19296 : GD0BuiltIn1GDNodes_GD19296GDNode;
    public var NODE_19356 : GD0BuiltIn1GDNodes_GD19356GDNode;
    public var NODE_19416 : GD0BuiltIn1GDNodes_GD19416GDNode;
    public var NODE_19476 : GD0BuiltIn1GDNodes_GD19476GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> : GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode;
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    public var NODE_19559 : GD0BuiltIn1GDNodes_GD19559GDNode;
    public var NODE_19676 : GD0BuiltIn1GDNodes_GD19676GDNode;
    public var NODE_19719 : GD0BuiltIn1GDNodes_GD19719GDNode;
    public var NODE_19786 : GD0BuiltIn1GDNodes_GD19786GDNode;
    public var NODE_19906 : GD0BuiltIn1GDNodes_GD19906GDNode;
    public var NODE_19925 : GD0BuiltIn1GDNodes_GD19925GDNode;
    public var NODE_19968 : GD0BuiltIn1GDNodes_GD19968GDNode;
    public var NODE_19987 : GD0BuiltIn1GDNodes_GD19987GDNode;
    public var NODE_20049 : GD0BuiltIn1GDNodes_GD20049GDNode;
    public var NODE_20258 : GD0BuiltIn1GDNodes_GD20258GDNode;
    public var NODE_20455 : GD0BuiltIn1GDNodes_GD20455GDNode;
    public var NODE_20497 : GD0BuiltIn1GDNodes_GD20497GDNode;
    public var NODE_20699 : GD0BuiltIn1GDNodes_GD20699GDNode;
    public var NODE_20805 : GD0BuiltIn1GDNodes_GD20805GDNode;
    public var NODE_20828 : GD0BuiltIn1GDNodes_GD20828GDNode;
    public var NODE_20877 : GD0BuiltIn1GDNodes_GD20877GDNode;
    public var NODE_21095 : GD0BuiltIn1GDNodes_GD21095GDNode;
    public var NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> : GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode;
    public var NODE_21267 : GD0BuiltIn1GDNodes_GD21267GDNode;
}
// GD_MODULE GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17356"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17386"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17416"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> : String = "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.LeftGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>        final gdGameLayerList : BasicArrayList = this.globals.LeftGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var LeftGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            LeftGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[10] = LeftGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17506"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> : String = "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.FireGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.FireGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var FireGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            FireGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[12] = FireGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17596"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode extends GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(</xsl:text><xsl:value-of select="$node17626"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> : String = "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";
}
// GD_MODULE GD0BuiltIn1GDNodes_GD17658GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD17658GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(17658);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD17688GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD17688GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(17688);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_17688 : String = "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true";
}
// GD_MODULE GD0BuiltIn1GDNodes_GD17859GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD17859GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(17859);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_17859 : String = "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.BackgroundGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.BackgroundGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var BackgroundGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            BackgroundGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[8] = BackgroundGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17864].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17885].processGD(this.gameGlobals.tempGameLayerArray);
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD17956GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD17956GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(17956);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_17956 : String = "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17961].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD17979GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD17979GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(17979);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.gdStrings = GDStrings.getInstance();
        this.jouter = jouter;
    }

    private final gdStrings : GDStrings;
    private final EVENT_AS_STRING_17979 : String = "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=";
    private var iterationTotal : haxe.Int64 = haxe.Int64.ofInt(0);
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.iterationTotal = 0;
        while (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981].process()) {
            this.iterationTotal++;
            if (this.iterationTotal % 10000 == 0) {
                this.logUtil.putF(this.EVENT_AS_STRING_17979 + jre.lang.JavaField.text(this.gdStrings.LONG_RUNNING_WHILE_LOOP) + this.iterationTotal, this, this.commonStrings.PROCESS);
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processEnd();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        this.iterationTotal = 0;
        while (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981].processIndex(index3)) {
            this.iterationTotal++;
            if (this.iterationTotal % 10000 == 0) {
                this.logUtil.putF(this.EVENT_AS_STRING_17979 + jre.lang.JavaField.text(this.gdStrings.LONG_RUNNING_WHILE_LOOP) + this.iterationTotal, this, this.commonStrings.PROCESS);
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processEnd();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>        this.iterationTotal = 0;
        while (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.iterationTotal++;
            if (this.iterationTotal % 10000 == 0) {
                this.logUtil.putF(this.EVENT_AS_STRING_17979 + jre.lang.JavaField.text(this.gdStrings.LONG_RUNNING_WHILE_LOOP) + this.iterationTotal, this, this.commonStrings.PROCESS);
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processEnd();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.iterationTotal = 0;
        while (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17981].processGD(gameLayerArray)) {
            this.iterationTotal++;
            if (this.iterationTotal % 10000 == 0) {
                this.logUtil.putF(this.EVENT_AS_STRING_17979 + jre.lang.JavaField.text(this.gdStrings.LONG_RUNNING_WHILE_LOOP) + this.iterationTotal, this, this.commonStrings.PROCESS);
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].processEnd();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045].processEnd();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085].processEnd();
        }
        return true;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD18127GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD18127GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(18127);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18127 : String = "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].process();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].processIndex(index3);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].processIndex(index3);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].processIndex(index3);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].processGD(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168].processReleased();
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD18188GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD18188GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(18188);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18188 : String = "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD18375GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD18375GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(18375);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18375 : String = "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18380].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD18397GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD18397GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(18397);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18397 : String = "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.Invader1GDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.Invader1GDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var Invader1GDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            Invader1GDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[4] = Invader1GDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18402].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18420].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18438].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18456].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD18456GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD18456GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(18456);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18456 : String = "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].process();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].processIndex(index3);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].processGD(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_18461].processReleased();
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD18935GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD18935GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(18935);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD18965GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD18965GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(18965);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_18965 : String = "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final size3 : Int = this.globals.EnemyGDGameLayerListOfList.size();
        for (index3 in 0...size3) {
            final gdGameLayerList : BasicArrayList = (cast this.globals.EnemyGDGameLayerListOfList.get(index3) : BasicArrayList);
            this.processList(gdGameLayerList);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final size3 : Int = this.globals.EnemyGDGameLayerListOfList.size();
        for (index3 in 0...size3) {
            final gdGameLayerList : BasicArrayList = (cast this.globals.EnemyGDGameLayerListOfList.get(index3) : BasicArrayList);
            this.processList(gdGameLayerList);
        }
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var EnemyGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            EnemyGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[0] = EnemyGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18970].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19072].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19029GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19029GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19029);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19029 : String = "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19034].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19136GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19136GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19136);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19166GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19166GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19166);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19166 : String = "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processGD(this.gameGlobals.tempGameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19171].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19206GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19206GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19206);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19236GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19236GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19236);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19236 : String = "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19241].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19296GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19296GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19296);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19296 : String = "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19301].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19356GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19356GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19356);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19356 : String = "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].processGD(gameLayerArray);
        }
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19361].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19416GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19416GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19416);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19416 : String = "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19421].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19476GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19476GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19476);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19476 : String = "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19481].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517].processReleased();
            return true;
        }
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(</xsl:text><xsl:value-of select="$node19536"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> : String = "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19559GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19559GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19559);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19559 : String = "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19676GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19676GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19676);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19676 : String = "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19681].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19719GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19719GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19719);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19719 : String = "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19724].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19786GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19786GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19786);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19786 : String = "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19791].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19906GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19906GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19906);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19906 : String = "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19925GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19925GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19925);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19925 : String = "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].processGD(gameLayerArray)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19930].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19968GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19968GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19968);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19968 : String = "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD19987GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD19987GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(19987);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_19987 : String = "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19992].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD20049GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD20049GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(20049);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20049 : String = "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processCreate();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processEnd();
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20054].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD20258GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD20258GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(20258);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20258 : String = "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processGD(this.gameGlobals.tempGameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20263].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD20455GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD20455GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(20455);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20455 : String = "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20460].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD20497GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD20497GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(20497);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20497 : String = "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD20699GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD20699GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(20699);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20699 : String = "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD20805GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD20805GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(20805);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20805 : String = "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        final gdGameLayerList : BasicArrayList = this.globals.UFOGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return this.process();
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        final gdGameLayerList : BasicArrayList = this.globals.UFOGDGameLayerList;
        this.processList(gdGameLayerList);
        return true;
    }

    // throws Exception
    public function processList(gdGameLayerList : BasicArrayList) : Void {
        var UFOGDGameLayer : GDGameLayer = null;
        var index : Int = 0;
        while (index &lt; gdGameLayerList.size()) {
            final initialSize : Int = gdGameLayerList.size();
            UFOGDGameLayer = (cast gdGameLayerList.get(index) : GDGameLayer);
            this.gameGlobals.tempGameLayerArray[15] = UFOGDGameLayer;
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20810].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20828].processGD(this.gameGlobals.tempGameLayerArray);
            if (initialSize &gt; gdGameLayerList.size()) {
                index--;
            }
            index++;
        }
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD20828GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD20828GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(20828);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20828 : String = "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20833].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD20877GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD20877GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(20877);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_20877 : String = "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processGD(this.gameGlobals.tempGameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processGD(this.gameGlobals.tempGameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20882].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD21095GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD21095GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(21095);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_21095 : String = "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].process();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].processIndex(index3);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].processGD(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100].processReleased();
        return false;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(</xsl:text><xsl:value-of select="$node21119"/><xsl:text>);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> : String = "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        return true;
    }

}
// GD_MODULE GD0BuiltIn1GDNodes_GD21267GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD0BuiltIn1GDNodes_GD21267GDNode extends GDNode {
    public var jouter : GD0BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    public function new(jouter : GD0BuiltIn1GDNodes) {
        super(21267);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_21267 : String = "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].process();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].process();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].processIndex(index3);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].processIndex(index3);
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].processMotion(motionGestureEvent, lastMotionGestureInput);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].processMotion(motionGestureEvent, lastMotionGestureInput);
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].processGD(gameLayerArray);
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].processGD(gameLayerArray);
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272].processReleased();
        this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290].processReleased();
        return false;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//selectedNodeIdSet=4
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas.node.builtin) class GD1BuiltIn0GDNodes {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD1BuiltIn0GDNodes {
        if (GD1BuiltIn0GDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1BuiltIn0GDNodes.instance = new GD1BuiltIn0GDNodes();
        }
        return (cast GD1BuiltIn0GDNodes.instance : GD1BuiltIn0GDNodes);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final gdObjectsFactory : GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    private final imageResources : GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance();
    public function new() {
        this.NODE_22250 = new GD1BuiltIn0GDNodes_GD22250GDNode(this);
        this.NODE_22424 = new GD1BuiltIn0GDNodes_GD22424GDNode(this);
    }

    public var NODE_22250 : GD1BuiltIn0GDNodes_GD22250GDNode;
    public var NODE_22424 : GD1BuiltIn0GDNodes_GD22424GDNode;
}
// GD_MODULE GD1BuiltIn0GDNodes_GD22250GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD1BuiltIn0GDNodes_GD22250GDNode extends GDNode {
    public var jouter : GD1BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD1SpecialAnimationGlobals;
    public function new(jouter : GD1BuiltIn0GDNodes) {
        super(22250);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_22250 : String = "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].process()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].process();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].process();
        }
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].processIndex(index3)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].processIndex(index3);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].processIndex(index3);
        }
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].processMotion(motionGestureEvent, lastMotionGestureInput);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].processGD(gameLayerArray);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22255].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266].processReleased();
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320].processReleased();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338].processReleased();
            return true;
        }
        return false;
    }

}
// GD_MODULE GD1BuiltIn0GDNodes_GD22424GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD1BuiltIn0GDNodes_GD22424GDNode extends GDNode {
    public var jouter : GD1BuiltIn0GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD1SpecialAnimationGlobals;
    public function new(jouter : GD1BuiltIn0GDNodes) {
        super(22424);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_22424 : String = "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].processMotion(motionGestureEvent, lastMotionGestureInput);
        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440].processReleased();
            return true;
        }
        return false;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//selectedNodeIdSet=7
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas.node.builtin) class GD1BuiltIn1GDNodes {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD1BuiltIn1GDNodes {
        if (GD1BuiltIn1GDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1BuiltIn1GDNodes.instance = new GD1BuiltIn1GDNodes();
        }
        return (cast GD1BuiltIn1GDNodes.instance : GD1BuiltIn1GDNodes);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    private final gameGlobalsFactory : GameGlobalsFactory = GameGlobalsFactory.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final gdObjectsFactory : GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance();
    private final globals : GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance();
    private final imageResources : GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance();
    public function new() {
        this.NODE_22357 = new GD1BuiltIn1GDNodes_GD22357GDNode(this);
        this.NODE_22387 = new GD1BuiltIn1GDNodes_GD22387GDNode(this);
    }

    public var NODE_22357 : GD1BuiltIn1GDNodes_GD22357GDNode;
    public var NODE_22387 : GD1BuiltIn1GDNodes_GD22387GDNode;
}
// GD_MODULE GD1BuiltIn1GDNodes_GD22357GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD1BuiltIn1GDNodes_GD22357GDNode extends GDNode {
    public var jouter : GD1BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD1SpecialAnimationGlobals;
    public function new(jouter : GD1BuiltIn1GDNodes) {
        super(22357);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

}
// GD_MODULE GD1BuiltIn1GDNodes_GD22387GDNode
// Generated Code Do Not Modify
package org.allbinary.game.canvas.node.builtin;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDStrings;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.game.layout.GDUtil;

//BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
@:allow(org.allbinary.game.canvas.node.builtin) class GD1BuiltIn1GDNodes_GD22387GDNode extends GDNode {
    public var jouter : GD1BuiltIn1GDNodes;
    private final nullUtil : NullUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD1SpecialAnimationGlobals;
    public function new(jouter : GD1BuiltIn1GDNodes) {
        super(22387);
        this.nullUtil = NullUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.jouter = jouter;
    }

    private final EVENT_AS_STRING_22387 : String = "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=";
    // throws Exception
    public override function process() : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processIndex(index3 : Int) : Bool {
        super.processStats();
        return true;
    }

    // throws Exception
    public override function processMotion(motionGestureEvent : MotionGestureEvent, lastMotionGestureInput : MotionGestureInput) : Bool {
        super.processMotionStats(motionGestureEvent);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processMotion(motionGestureEvent, lastMotionGestureInput)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processMotion(motionGestureEvent, lastMotionGestureInput);
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>        }
        return true;
    }

    // throws Exception
    public override function processGD(gameLayerArray : haxe.ds.Vector&lt;GDGameLayer&gt;) : Bool {
        super.processGDStats(gameLayerArray);
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processGD(gameLayerArray)) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processGD(gameLayerArray);
        }
        return true;
    }

    // throws Exception
    public override function processReleased_() : Bool {
        super.processReleasedStats();
        if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processReleased()) {
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406].processReleased();
            return true;
        }
        return false;
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
