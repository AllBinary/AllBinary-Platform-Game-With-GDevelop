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
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes;

//LayoutOtherEvent name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0SpecialAnimationOtherEventGDNodes extends SpecialAnimation {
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
    public static function getInstance() : GD0SpecialAnimationOtherEventGDNodes {
        if (GD0SpecialAnimationOtherEventGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimationOtherEventGDNodes.instance = new GD0SpecialAnimationOtherEventGDNodes();
        }
        return (cast GD0SpecialAnimationOtherEventGDNodes.instance : GD0SpecialAnimationOtherEventGDNodes);
    }

    private final stringUtil : StringUtil;
    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final objectStrings : GDObjectStrings;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD0SpecialAnimationGlobals;
    private final gdObjectsFactory : GD0GDObjectsFactory;
    private final imageResources : GD0SpecialAnimationImageResources;
    private final resources : GD0SpecialAnimationGDResources;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.stringUtil = StringUtil.getInstance();
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.objectStrings = GDObjectStrings.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
        this.imageResources = GD0SpecialAnimationImageResources.getInstance();
        this.resources = GD0SpecialAnimationGDResources.getInstance();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>] != null) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>] = GD0BuiltIn0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688] != null) {
                throw new jre.lang.JavaException("17688");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17688] = GD0BuiltIn1GDNodes.getInstance().NODE_17688;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17722] != null) {
                throw new jre.lang.JavaException("17722");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17722] = GD0BuiltIn0GDNodes.getInstance().NODE_17722;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17773] != null) {
                throw new jre.lang.JavaException("17773");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17773] = GD0BuiltIn0GDNodes.getInstance().NODE_17773;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831] != null) {
                throw new jre.lang.JavaException("17831");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17831] = GD0BuiltIn0GDNodes.getInstance().NODE_17831;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859] != null) {
                throw new jre.lang.JavaException("17859");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17859] = GD0BuiltIn1GDNodes.getInstance().NODE_17859;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910] != null) {
                throw new jre.lang.JavaException("17910");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17910] = GD0BuiltIn0GDNodes.getInstance().NODE_17910;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956] != null) {
                throw new jre.lang.JavaException("17956");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17956] = GD0BuiltIn1GDNodes.getInstance().NODE_17956;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979] != null) {
                throw new jre.lang.JavaException("17979");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17979] = GD0BuiltIn1GDNodes.getInstance().NODE_17979;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127] != null) {
                throw new jre.lang.JavaException("18127");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18127] = GD0BuiltIn1GDNodes.getInstance().NODE_18127;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18188] != null) {
                throw new jre.lang.JavaException("18188");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18188] = GD0BuiltIn1GDNodes.getInstance().NODE_18188;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18241] != null) {
                throw new jre.lang.JavaException("18241");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18241] = GD0BuiltIn0GDNodes.getInstance().NODE_18241;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18301] != null) {
                throw new jre.lang.JavaException("18301");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18301] = GD0BuiltIn0GDNodes.getInstance().NODE_18301;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18375] != null) {
                throw new jre.lang.JavaException("18375");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18375] = GD0BuiltIn1GDNodes.getInstance().NODE_18375;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397] != null) {
                throw new jre.lang.JavaException("18397");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18397] = GD0BuiltIn1GDNodes.getInstance().NODE_18397;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18456] != null) {
                throw new jre.lang.JavaException("18456");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18456] = GD0BuiltIn1GDNodes.getInstance().NODE_18456;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551] != null) {
                throw new jre.lang.JavaException("18551");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18551] = GD0BuiltIn0GDNodes.getInstance().NODE_18551;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18610] != null) {
                throw new jre.lang.JavaException("18610");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18610] = GD0BuiltIn0GDNodes.getInstance().NODE_18610;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18701] != null) {
                throw new jre.lang.JavaException("18701");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18701] = GD0BuiltIn0GDNodes.getInstance().NODE_18701;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711] != null) {
                throw new jre.lang.JavaException("18711");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18711] = GD0BuiltIn0GDNodes.getInstance().NODE_18711;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18770] != null) {
                throw new jre.lang.JavaException("18770");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18770] = GD0BuiltIn0GDNodes.getInstance().NODE_18770;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890] != null) {
                throw new jre.lang.JavaException("18890");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18890] = GD0BuiltIn0GDNodes.getInstance().NODE_18890;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965] != null) {
                throw new jre.lang.JavaException("18965");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18965] = GD0BuiltIn1GDNodes.getInstance().NODE_18965;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18970] != null) {
                throw new jre.lang.JavaException("18970");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18970] = GD0BuiltIn0GDNodes.getInstance().NODE_18970;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029] != null) {
                throw new jre.lang.JavaException("19029");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19029] = GD0BuiltIn1GDNodes.getInstance().NODE_19029;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19072] != null) {
                throw new jre.lang.JavaException("19072");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19072] = GD0BuiltIn0GDNodes.getInstance().NODE_19072;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166] != null) {
                throw new jre.lang.JavaException("19166");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19166] = GD0BuiltIn1GDNodes.getInstance().NODE_19166;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19236] != null) {
                throw new jre.lang.JavaException("19236");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19236] = GD0BuiltIn1GDNodes.getInstance().NODE_19236;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19296] != null) {
                throw new jre.lang.JavaException("19296");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19296] = GD0BuiltIn1GDNodes.getInstance().NODE_19296;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19356] != null) {
                throw new jre.lang.JavaException("19356");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19356] = GD0BuiltIn1GDNodes.getInstance().NODE_19356;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19416] != null) {
                throw new jre.lang.JavaException("19416");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19416] = GD0BuiltIn1GDNodes.getInstance().NODE_19416;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19476] != null) {
                throw new jre.lang.JavaException("19476");
            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19476] = GD0BuiltIn1GDNodes.getInstance().NODE_19476;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19559] != null) {
                throw new jre.lang.JavaException("19559");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19559] = GD0BuiltIn1GDNodes.getInstance().NODE_19559;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652] != null) {
                throw new jre.lang.JavaException("19652");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19652] = GD0BuiltIn0GDNodes.getInstance().NODE_19652;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676] != null) {
                throw new jre.lang.JavaException("19676");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19676] = GD0BuiltIn1GDNodes.getInstance().NODE_19676;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719] != null) {
                throw new jre.lang.JavaException("19719");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19719] = GD0BuiltIn1GDNodes.getInstance().NODE_19719;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743] != null) {
                throw new jre.lang.JavaException("19743");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19743] = GD0BuiltIn0GDNodes.getInstance().NODE_19743;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786] != null) {
                throw new jre.lang.JavaException("19786");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19786] = GD0BuiltIn1GDNodes.getInstance().NODE_19786;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810] != null) {
                throw new jre.lang.JavaException("19810");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19810] = GD0BuiltIn0GDNodes.getInstance().NODE_19810;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19883] != null) {
                throw new jre.lang.JavaException("19883");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19883] = GD0BuiltIn0GDNodes.getInstance().NODE_19883;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19906] != null) {
                throw new jre.lang.JavaException("19906");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19906] = GD0BuiltIn1GDNodes.getInstance().NODE_19906;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925] != null) {
                throw new jre.lang.JavaException("19925");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19925] = GD0BuiltIn1GDNodes.getInstance().NODE_19925;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19968] != null) {
                throw new jre.lang.JavaException("19968");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19968] = GD0BuiltIn1GDNodes.getInstance().NODE_19968;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987] != null) {
                throw new jre.lang.JavaException("19987");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19987] = GD0BuiltIn1GDNodes.getInstance().NODE_19987;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20030] != null) {
                throw new jre.lang.JavaException("20030");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20030] = GD0BuiltIn0GDNodes.getInstance().NODE_20030;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049] != null) {
                throw new jre.lang.JavaException("20049");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20049] = GD0BuiltIn1GDNodes.getInstance().NODE_20049;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20121] != null) {
                throw new jre.lang.JavaException("20121");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20121] = GD0BuiltIn0GDNodes.getInstance().NODE_20121;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20144] != null) {
                throw new jre.lang.JavaException("20144");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20144] = GD0BuiltIn0GDNodes.getInstance().NODE_20144;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20258] != null) {
                throw new jre.lang.JavaException("20258");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20258] = GD0BuiltIn1GDNodes.getInstance().NODE_20258;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20354] != null) {
                throw new jre.lang.JavaException("20354");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20354] = GD0BuiltIn0GDNodes.getInstance().NODE_20354;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20432] != null) {
                throw new jre.lang.JavaException("20432");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20432] = GD0BuiltIn0GDNodes.getInstance().NODE_20432;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20455] != null) {
                throw new jre.lang.JavaException("20455");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20455] = GD0BuiltIn1GDNodes.getInstance().NODE_20455;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20497] != null) {
                throw new jre.lang.JavaException("20497");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20497] = GD0BuiltIn1GDNodes.getInstance().NODE_20497;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20520] != null) {
                throw new jre.lang.JavaException("20520");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20520] = GD0BuiltIn0GDNodes.getInstance().NODE_20520;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20543] != null) {
                throw new jre.lang.JavaException("20543");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20543] = GD0BuiltIn0GDNodes.getInstance().NODE_20543;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20603] != null) {
                throw new jre.lang.JavaException("20603");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20603] = GD0BuiltIn0GDNodes.getInstance().NODE_20603;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20699] != null) {
                throw new jre.lang.JavaException("20699");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20699] = GD0BuiltIn1GDNodes.getInstance().NODE_20699;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20722] != null) {
                throw new jre.lang.JavaException("20722");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20722] = GD0BuiltIn0GDNodes.getInstance().NODE_20722;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744] != null) {
                throw new jre.lang.JavaException("20744");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20744] = GD0BuiltIn0GDNodes.getInstance().NODE_20744;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20805] != null) {
                throw new jre.lang.JavaException("20805");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20805] = GD0BuiltIn1GDNodes.getInstance().NODE_20805;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20828] != null) {
                throw new jre.lang.JavaException("20828");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20828] = GD0BuiltIn1GDNodes.getInstance().NODE_20828;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20877] != null) {
                throw new jre.lang.JavaException("20877");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20877] = GD0BuiltIn1GDNodes.getInstance().NODE_20877;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20991] != null) {
                throw new jre.lang.JavaException("20991");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20991] = GD0BuiltIn0GDNodes.getInstance().NODE_20991;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21014] != null) {
                throw new jre.lang.JavaException("21014");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21014] = GD0BuiltIn0GDNodes.getInstance().NODE_21014;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21072] != null) {
                throw new jre.lang.JavaException("21072");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21072] = GD0BuiltIn0GDNodes.getInstance().NODE_21072;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21095] != null) {
                throw new jre.lang.JavaException("21095");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21095] = GD0BuiltIn1GDNodes.getInstance().NODE_21095;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>] = GD0BuiltIn1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21172] != null) {
                throw new jre.lang.JavaException("21172");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21172] = GD0BuiltIn0GDNodes.getInstance().NODE_21172;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21241] != null) {
                throw new jre.lang.JavaException("21241");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21241] = GD0BuiltIn0GDNodes.getInstance().NODE_21241;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21267] != null) {
                throw new jre.lang.JavaException("21267");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21267] = GD0BuiltIn1GDNodes.getInstance().NODE_21267;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes;
import org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes;
import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes;

//LayoutOtherEvent name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1SpecialAnimationOtherEventGDNodes extends SpecialAnimation {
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
    public static function getInstance() : GD1SpecialAnimationOtherEventGDNodes {
        if (GD1SpecialAnimationOtherEventGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimationOtherEventGDNodes.instance = new GD1SpecialAnimationOtherEventGDNodes();
        }
        return (cast GD1SpecialAnimationOtherEventGDNodes.instance : GD1SpecialAnimationOtherEventGDNodes);
    }

    private final stringUtil : StringUtil;
    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton;
    private final smallIntegerSingletonFactory : SmallIntegerSingletonFactory;
    private final objectStrings : GDObjectStrings;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final globals : GD1SpecialAnimationGlobals;
    private final gdObjectsFactory : GD1GDObjectsFactory;
    private final imageResources : GD1SpecialAnimationImageResources;
    private final resources : GD1SpecialAnimationGDResources;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.stringUtil = StringUtil.getInstance();
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
        this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        this.objectStrings = GDObjectStrings.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
        this.imageResources = GD1SpecialAnimationImageResources.getInstance();
        this.resources = GD1SpecialAnimationGDResources.getInstance();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22250] != null) {
                throw new jre.lang.JavaException("22250");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22250] = GD1BuiltIn0GDNodes.getInstance().NODE_22250;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22387] != null) {
                throw new jre.lang.JavaException("22387");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22387] = GD1BuiltIn1GDNodes.getInstance().NODE_22387;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22424] != null) {
                throw new jre.lang.JavaException("22424");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22424] = GD1BuiltIn0GDNodes.getInstance().NODE_22424;
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
