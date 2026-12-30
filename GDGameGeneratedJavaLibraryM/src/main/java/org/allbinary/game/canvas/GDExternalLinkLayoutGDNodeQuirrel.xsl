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
// package org.allbinary.game.canvas

//LayoutExternalEvent name=Phase1
::GD0Game0ExternalLinkLayoutGDNode &lt;- class(::JObject) {
    static jclassname = "GD0Game0ExternalLinkLayoutGDNode";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game0ExternalLinkLayoutGDNode"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game0ExternalLinkLayoutGDNode() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game0ExternalLinkLayoutGDNode.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game0ExternalLinkLayoutGDNode);
            if (!("GD0Game0ExternalLinkLayoutGDNode.instance" in ::jstatic)) {
                ::jstatic["GD0Game0ExternalLinkLayoutGDNode.instance"] &lt;- null;
                ::jstatic["GD0Game0ExternalLinkLayoutGDNode.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game0ExternalLinkLayoutGDNode.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game0ExternalLinkLayoutGDNode.jclinitstate[0] != 3) ::jclinit(::GD0Game0ExternalLinkLayoutGDNode);
        ::jstatic["GD0Game0ExternalLinkLayoutGDNode.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game0ExternalLinkLayoutGDNode, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game0ExternalLinkLayoutGDNode.jclinitstate[0] != 3) ::jclinit(::GD0Game0ExternalLinkLayoutGDNode);
        if ((::GD0Game0ExternalLinkLayoutGDNode.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game0ExternalLinkLayoutGDNode.staticSet_instance(::GD0Game0ExternalLinkLayoutGDNode().jinit_GD0Game0ExternalLinkLayoutGDNode_0());
        }
        return ::GD0Game0ExternalLinkLayoutGDNode.staticGet_instance();
    }
    

    function jinit_GD0Game0ExternalLinkLayoutGDNode_0() {
        if (::GD0Game0ExternalLinkLayoutGDNode.jclinitstate[0] != 3) ::jclinit(::GD0Game0ExternalLinkLayoutGDNode);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game0ExternalLinkLayoutGDNode();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_106] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("106");
            }
            local NODE_106 = ::GD0Game0ExternalLinkLayoutGDNode_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1().jinit_GD0Game0ExternalLinkLayoutGDNode_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1_1(106);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_106] = NODE_106;
            this.globals.LandscapeBasesGDNode = NODE_106;
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}

::GD0Game0ExternalLinkLayoutGDNode_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1 &lt;- class(::GDNode) {
    static jclassname = "GD0Game0ExternalLinkLayoutGDNode_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    imageResources = null;
    resources = null;
    EVENT_AS_STRING_106 = null;

    function initFields_GD0Game0ExternalLinkLayoutGDNode_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1() {
            ;
            ;
            ;
    }
        

        function jinit_GD0Game0ExternalLinkLayoutGDNode_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0Game0ExternalLinkLayoutGDNode_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.EVENT_AS_STRING_106 = "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=";
            return this;
        }
        

        function process_0() {
            this.logUtil.putF_3((this.EVENT_AS_STRING_106 + "LandscapeBases"), this, this.commonStrings.PROCESS);
            ::GD0GameExternal0CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal1CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal2CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal3CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal4CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal5CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal6CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal7CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal8CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal9CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal10CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal11CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal12CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal13CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal14CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal15CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal16CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal17CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal18CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal19CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal20CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal21CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal22CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal23CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal24CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal25CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal26CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal27CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal28CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal29CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal30CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal31CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal32CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal33CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal34CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal35CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal36CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal37CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal38CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal39CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal40CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal41CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal42CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal43CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal44CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal45CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal46CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal47CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal48CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal49CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal50CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal51CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            ::GD0GameExternal52CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal53CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal54CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal55CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal56CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal57CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal58CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal59CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal60CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal61CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal62CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal63CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal64CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal65CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal66CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal67CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal68CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal69CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal70CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal71CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal72CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal73CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal74CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal75CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal76CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal77CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal78CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal79CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal80CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal81CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal82CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal83CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal84CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal85CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal86CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal87CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal88CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal89CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal90CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal91CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal92CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal93CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal94CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal95CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal96CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal97CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal98CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal99CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal100CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal101CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal102CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal103CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal104CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal105CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal106CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal107CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal108CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal109CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal110CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal111CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal112CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal113CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal114CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal115CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal116CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal117CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal118CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal119CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal120CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal121CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal122CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal123CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal124CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal125CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal126CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal127CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal128CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal129CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal130CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal131CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal132CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal133CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal134CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal135CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal136CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal137CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal138CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal139CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal140CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal141CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal142CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal143CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal144CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal145CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal146CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal147CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal148CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal149CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal150CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal151CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal152CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal153CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal154CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            ::GD0GameExternal155CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal156CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal157CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal158CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal159CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal160CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal161CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal162CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal163CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal164CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal165CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal166CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal167CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal168CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal169CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal170CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal171CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal172CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal173CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal174CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal175CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal176CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal177CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal178CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal179CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal180CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal181CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal182CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal183CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal184CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal185CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal186CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal187CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal188CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal189CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal190CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal191CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal192CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal193CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal194CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal195CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal196CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal197CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal198CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal199CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal200CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal201CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal202CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal203CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal204CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal205CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal206CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal207CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal208CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal209CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal210CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal211CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal212CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal213CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal214CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal215CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            return true;
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutExternalEvent name=Phase1
::GD0Game1ExternalLinkLayoutGDNode &lt;- class(::JObject) {
    static jclassname = "GD0Game1ExternalLinkLayoutGDNode";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game1ExternalLinkLayoutGDNode"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game1ExternalLinkLayoutGDNode() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game1ExternalLinkLayoutGDNode.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game1ExternalLinkLayoutGDNode);
            if (!("GD0Game1ExternalLinkLayoutGDNode.instance" in ::jstatic)) {
                ::jstatic["GD0Game1ExternalLinkLayoutGDNode.instance"] &lt;- null;
                ::jstatic["GD0Game1ExternalLinkLayoutGDNode.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game1ExternalLinkLayoutGDNode.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game1ExternalLinkLayoutGDNode.jclinitstate[0] != 3) ::jclinit(::GD0Game1ExternalLinkLayoutGDNode);
        ::jstatic["GD0Game1ExternalLinkLayoutGDNode.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game1ExternalLinkLayoutGDNode, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game1ExternalLinkLayoutGDNode.jclinitstate[0] != 3) ::jclinit(::GD0Game1ExternalLinkLayoutGDNode);
        if ((::GD0Game1ExternalLinkLayoutGDNode.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game1ExternalLinkLayoutGDNode.staticSet_instance(::GD0Game1ExternalLinkLayoutGDNode().jinit_GD0Game1ExternalLinkLayoutGDNode_0());
        }
        return ::GD0Game1ExternalLinkLayoutGDNode.staticGet_instance();
    }
    

    function jinit_GD0Game1ExternalLinkLayoutGDNode_0() {
        if (::GD0Game1ExternalLinkLayoutGDNode.jclinitstate[0] != 3) ::jclinit(::GD0Game1ExternalLinkLayoutGDNode);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game1ExternalLinkLayoutGDNode();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            if ((this.gameGlobals.nodeArray[this.gameGlobals.NODE_7074] != null)) {
                throw ::RuntimeException().jinit_RuntimeException_1("7074");
            }
            local NODE_7074 = ::GD0Game1ExternalLinkLayoutGDNode_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1().jinit_GD0Game1ExternalLinkLayoutGDNode_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1_1(7074);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_7074] = NODE_7074;
            this.globals.PortraitBasesGDNode = NODE_7074;
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}

::GD0Game1ExternalLinkLayoutGDNode_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1 &lt;- class(::GDNode) {
    static jclassname = "GD0Game1ExternalLinkLayoutGDNode_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    imageResources = null;
    resources = null;
    EVENT_AS_STRING_7074 = null;

    function initFields_GD0Game1ExternalLinkLayoutGDNode_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1() {
            ;
            ;
            ;
    }
        

        function jinit_GD0Game1ExternalLinkLayoutGDNode_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0Game1ExternalLinkLayoutGDNode_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1();
            this.imageResources = ::GD0SpecialAnimationImageResources.getInstance_0();
            this.resources = ::GD0SpecialAnimationGDResources.getInstance_0();
            this.EVENT_AS_STRING_7074 = "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=";
            return this;
        }
        

        function process_0() {
            this.logUtil.putF_3((this.EVENT_AS_STRING_7074 + "PortraitBases"), this, this.commonStrings.PROCESS);
            ::GD0GameExternal0CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal1CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal2CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal3CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal4CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal5CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal6CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal7CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal8CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal9CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal10CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal11CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal12CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal13CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal14CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal15CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal16CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal17CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal18CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal19CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal20CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal21CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal22CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal23CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal24CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal25CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal26CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal27CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal28CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal29CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal30CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal31CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal32CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal33CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal34CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal35CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal36CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal37CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal38CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal39CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal40CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal41CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal42CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal43CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal44CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal45CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal46CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal47CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal48CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal49CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal50CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal51CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            ::GD0GameExternal52CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal53CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal54CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal55CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal56CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal57CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal58CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal59CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal60CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal61CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal62CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal63CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal64CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal65CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal66CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal67CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal68CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal69CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal70CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal71CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal72CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal73CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal74CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal75CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal76CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal77CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal78CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal79CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal80CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal81CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal82CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal83CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal84CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal85CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal86CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal87CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal88CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal89CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal90CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal91CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal92CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal93CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal94CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal95CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal96CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal97CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal98CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal99CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal100CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal101CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal102CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal103CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal104CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal105CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal106CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal107CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal108CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal109CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal110CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal111CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal112CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal113CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal114CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal115CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal116CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal117CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal118CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal119CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal120CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal121CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal122CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal123CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal124CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal125CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal126CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal127CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal128CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal129CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal130CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal131CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal132CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal133CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal134CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal135CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal136CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal137CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal138CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal139CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal140CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal141CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal142CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal143CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal144CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal145CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal146CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal147CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal148CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal149CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal150CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal151CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal152CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal153CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal154CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            ::GD0GameExternal155CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal156CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal157CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal158CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal159CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal160CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal161CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal162CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal163CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal164CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal165CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal166CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal167CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal168CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal169CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal170CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal171CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal172CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal173CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal174CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal175CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal176CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal177CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal178CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal179CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal180CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal181CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal182CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal183CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal184CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal185CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal186CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal187CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal188CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal189CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal190CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal191CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal192CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal193CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal194CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal195CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal196CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal197CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal198CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal199CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal200CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal201CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal202CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal203CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal204CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal205CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal206CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal207CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal208CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal209CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal210CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal211CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal212CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal213CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal214CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            ::GD0GameExternal215CreateInstance.getInstance_0().init_2(this.imageResources, this.resources);
            return true;
        }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
