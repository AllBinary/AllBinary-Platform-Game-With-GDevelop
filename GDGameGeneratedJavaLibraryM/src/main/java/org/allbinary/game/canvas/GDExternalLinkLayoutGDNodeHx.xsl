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
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//LayoutExternalEvent name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD0Game0ExternalLinkLayoutGDNode {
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
    public static function getInstance() : GD0Game0ExternalLinkLayoutGDNode {
        if (GD0Game0ExternalLinkLayoutGDNode.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game0ExternalLinkLayoutGDNode.instance = new GD0Game0ExternalLinkLayoutGDNode();
        }
        return (cast GD0Game0ExternalLinkLayoutGDNode.instance : GD0Game0ExternalLinkLayoutGDNode);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_106] != null) {
                throw new jre.lang.JavaException("106");
            }
            final NODE_106 : GDNode = new GD0G0ELLGDN_Anon_init_1_1ad8hpo(106);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_106] = NODE_106;
            this.globals.LandscapeBasesGDNode = NODE_106;
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}
// GD_MODULE GD0G0ELLGDN_Anon_init_1_1ad8hpo
/*
 *externalLayouts - externalLayoutsGDNodes
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

@:allow(org.allbinary.game.canvas) class GD0G0ELLGDN_Anon_init_1_1ad8hpo extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.imageResources = GD0SpecialAnimationImageResources.getInstance();
        this.resources = GD0SpecialAnimationGDResources.getInstance();
        this.EVENT_AS_STRING_106 = "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=";
    }

    private final imageResources : GD0SpecialAnimationImageResources;
    private final resources : GD0SpecialAnimationGDResources;
    private final EVENT_AS_STRING_106 : String;
    // throws Exception
    public override function process() : Bool {
        this.logUtil.putF(this.EVENT_AS_STRING_106 + "LandscapeBases", this, this.commonStrings.PROCESS);
        GD0GameExternal0CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal1CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal2CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal3CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal4CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal5CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal6CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal7CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal8CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal9CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal10CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal11CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal12CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal13CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal14CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal15CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal16CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal17CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal18CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal19CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal20CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal21CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal22CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal23CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal24CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal25CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal26CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal27CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal28CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal29CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal30CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal31CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal32CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal33CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal34CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal35CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal36CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal37CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal38CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal39CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal40CreateInstance.getInstance().init(this.imageResources, this.resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        GD0GameExternal41CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal42CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal43CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal44CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal45CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal46CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal47CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal48CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal49CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal50CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal51CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal52CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal53CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal54CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal55CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal56CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal57CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal58CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal59CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal60CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal61CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal62CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal63CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal64CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal65CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal66CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal67CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal68CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal69CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal70CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal71CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal72CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal73CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal74CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal75CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal76CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal77CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal78CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal79CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal80CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal81CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal82CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal83CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal84CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal85CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal86CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal87CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal88CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal89CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal90CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal91CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal92CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal93CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal94CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal95CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal96CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal97CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal98CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal99CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal100CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal101CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal102CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal103CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal104CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal105CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal106CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal107CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal108CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal109CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal110CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal111CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal112CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal113CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal114CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal115CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal116CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal117CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal118CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal119CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal120CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal121CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal122CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal123CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal124CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal125CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal126CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal127CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal128CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal129CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal130CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal131CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal132CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal133CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal134CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal135CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal136CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal137CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal138CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal139CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal140CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal141CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal142CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal143CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal144CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal145CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal146CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal147CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal148CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal149CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal150CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal151CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal152CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal153CreateInstance.getInstance().init(this.imageResources, this.resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        GD0GameExternal154CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal155CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal156CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal157CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal158CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal159CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal160CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal161CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal162CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal163CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal164CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal165CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal166CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal167CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal168CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal169CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal170CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal171CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal172CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal173CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal174CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal175CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal176CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal177CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal178CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal179CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal180CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal181CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal182CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal183CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal184CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal185CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal186CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal187CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal188CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal189CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal190CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal191CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal192CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal193CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal194CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal195CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal196CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal197CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal198CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal199CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal200CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal201CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal202CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal203CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal204CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal205CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal206CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal207CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal208CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal209CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal210CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal211CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal212CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal213CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal214CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal215CreateInstance.getInstance().init(this.imageResources, this.resources);
        return true;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//LayoutExternalEvent name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GD0Game1ExternalLinkLayoutGDNode {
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
    public static function getInstance() : GD0Game1ExternalLinkLayoutGDNode {
        if (GD0Game1ExternalLinkLayoutGDNode.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0Game1ExternalLinkLayoutGDNode.instance = new GD0Game1ExternalLinkLayoutGDNode();
        }
        return (cast GD0Game1ExternalLinkLayoutGDNode.instance : GD0Game1ExternalLinkLayoutGDNode);
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final nullUtil : NullUtil = NullUtil.getInstance();
    private final arrayUtil : ArrayUtil = ArrayUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final globals : GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance();
    private final gdObjectsFactory : GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance();
    public function new() {
    }

    public function init(imageResources : GD0SpecialAnimationImageResources, resources : GD0SpecialAnimationGDResources) : Void {
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_7074] != null) {
                throw new jre.lang.JavaException("7074");
            }
            final NODE_7074 : GDNode = new GD0G1ELLGDN_Anon_init_1_0b2sl2r(7074);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_7074] = NODE_7074;
            this.globals.PortraitBasesGDNode = NODE_7074;
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}
// GD_MODULE GD0G1ELLGDN_Anon_init_1_0b2sl2r
/*
 *externalLayouts - externalLayoutsGDNodes
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

@:allow(org.allbinary.game.canvas) class GD0G1ELLGDN_Anon_init_1_0b2sl2r extends GDNode {
    public function new(jarg0 : Any) {
        super(jarg0);
        this.imageResources = GD0SpecialAnimationImageResources.getInstance();
        this.resources = GD0SpecialAnimationGDResources.getInstance();
        this.EVENT_AS_STRING_7074 = "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=";
    }

    private final imageResources : GD0SpecialAnimationImageResources;
    private final resources : GD0SpecialAnimationGDResources;
    private final EVENT_AS_STRING_7074 : String;
    // throws Exception
    public override function process() : Bool {
        this.logUtil.putF(this.EVENT_AS_STRING_7074 + "PortraitBases", this, this.commonStrings.PROCESS);
        GD0GameExternal0CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal1CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal2CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal3CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal4CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal5CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal6CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal7CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal8CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal9CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal10CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal11CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal12CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal13CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal14CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal15CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal16CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal17CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal18CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal19CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal20CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal21CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal22CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal23CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal24CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal25CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal26CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal27CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal28CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal29CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal30CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal31CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal32CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal33CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal34CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal35CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal36CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal37CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal38CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal39CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal40CreateInstance.getInstance().init(this.imageResources, this.resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        GD0GameExternal41CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal42CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal43CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal44CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal45CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal46CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal47CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal48CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal49CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal50CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal51CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal52CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal53CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal54CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal55CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal56CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal57CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal58CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal59CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal60CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal61CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal62CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal63CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal64CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal65CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal66CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal67CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal68CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal69CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal70CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal71CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal72CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal73CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal74CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal75CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal76CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal77CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal78CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal79CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal80CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal81CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal82CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal83CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal84CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal85CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal86CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal87CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal88CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal89CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal90CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal91CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal92CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal93CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal94CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal95CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal96CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal97CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal98CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal99CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal100CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal101CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal102CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal103CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal104CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal105CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal106CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal107CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal108CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal109CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal110CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal111CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal112CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal113CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal114CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal115CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal116CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal117CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal118CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal119CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal120CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal121CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal122CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal123CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal124CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal125CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal126CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal127CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal128CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal129CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal130CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal131CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal132CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal133CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal134CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal135CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal136CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal137CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal138CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal139CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal140CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal141CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal142CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal143CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal144CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal145CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal146CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal147CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal148CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal149CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal150CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal151CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal152CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal153CreateInstance.getInstance().init(this.imageResources, this.resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        GD0GameExternal154CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal155CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal156CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal157CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal158CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal159CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal160CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal161CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal162CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal163CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal164CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal165CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal166CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal167CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal168CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal169CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal170CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal171CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal172CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal173CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal174CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal175CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal176CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal177CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal178CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal179CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal180CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal181CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal182CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal183CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal184CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal185CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal186CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal187CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal188CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal189CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal190CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal191CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal192CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal193CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal194CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal195CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal196CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal197CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal198CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal199CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal200CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal201CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal202CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal203CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal204CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal205CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal206CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal207CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal208CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal209CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal210CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal211CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal212CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal213CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal214CreateInstance.getInstance().init(this.imageResources, this.resources);
        GD0GameExternal215CreateInstance.getInstance().init(this.imageResources, this.resources);
        return true;
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
